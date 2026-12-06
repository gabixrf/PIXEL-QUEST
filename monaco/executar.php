<?php

session_start();

require_once __DIR__ . "/../includes/conexao.php";
require_once __DIR__ . "/../includes/gamificacao.php";

header("Content-Type: application/json; charset=utf-8");

/*
|--------------------------------------------------------------------------
| RESPOSTAS JSON
|--------------------------------------------------------------------------
*/

function responder(array $dados, int $status = 200): void
{
    http_response_code($status);

    echo json_encode(
        $dados,
        JSON_UNESCAPED_UNICODE | JSON_INVALID_UTF8_SUBSTITUTE
    );

    exit;
}

/*
|--------------------------------------------------------------------------
| CONFIGURAÇÃO DA API
|--------------------------------------------------------------------------
*/

// Procura o arquivo com a chave da API (ele não faz parte do repositório):
//  1) XAMPP local: C:/xampp/private/onlinecompiler.php (fora da htdocs)
//  2) Hospedagem online, fora da pasta pública: <raiz da conta>/private/onlinecompiler.php
//  3) Hospedagem online, dentro do projeto: includes/onlinecompiler.php
$candidatos = [
    "C:/xampp/private/onlinecompiler.php",
    __DIR__ . "/../../private/onlinecompiler.php",
    __DIR__ . "/../includes/onlinecompiler.php"
];

$configPath = null;

foreach ($candidatos as $caminho) {
    if (@is_file($caminho)) {
        $configPath = $caminho;
        break;
    }
}

if ($configPath === null) {
    responder([
        "mensagem" => "Arquivo de configuração do executor não encontrado."
    ], 500);
}

$config = require $configPath;

if (
    !is_array($config) ||
    empty($config["api_key"])
) {
    responder([
        "mensagem" => "Chave da API não configurada."
    ], 500);
}

$apiKey = trim($config["api_key"]);

/*
|--------------------------------------------------------------------------
| REQUISIÇÃO AO ONLINECOMPILER
|--------------------------------------------------------------------------
*/

function executar_python(
    string $codigo,
    string $entrada,
    string $apiKey
): array {

    if (!function_exists("curl_init")) {
        throw new Exception(
            "A extensão cURL do PHP não está habilitada."
        );
    }

    $url = "https://api.onlinecompiler.io/api/run-code-sync/";

    $corpo = [
        "compiler" => "python-3.14",
        "code" => $codigo,
        "input" => $entrada,
        "time_limit" => 10
    ];

    $jsonCorpo = json_encode(
        $corpo,
        JSON_UNESCAPED_UNICODE
    );

    if ($jsonCorpo === false) {
        throw new Exception(
            "Não foi possível preparar o código Python."
        );
    }

    $curl = curl_init($url);

    curl_setopt_array($curl, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_POST => true,
        CURLOPT_POSTFIELDS => $jsonCorpo,

        CURLOPT_HTTPHEADER => [
            "Authorization: " . $apiKey,
            "Content-Type: application/json",
            "Accept: application/json"
        ],

        CURLOPT_CONNECTTIMEOUT => 10,
        CURLOPT_TIMEOUT => 40,

        CURLOPT_SSL_VERIFYPEER => true,
        CURLOPT_SSL_VERIFYHOST => 2
    ]);

    $resposta = curl_exec($curl);

    $erroCurl = curl_error($curl);

    $statusHTTP = curl_getinfo(
        $curl,
        CURLINFO_HTTP_CODE
    );

    curl_close($curl);

    if ($resposta === false) {
        throw new Exception(
            "Falha na comunicação com o executor: " . $erroCurl
        );
    }

    $resultado = json_decode($resposta, true);

    if (!is_array($resultado)) {
        throw new Exception(
            "O executor retornou uma resposta inválida."
        );
    }

    if ($statusHTTP < 200 || $statusHTTP >= 300) {

        $mensagem = $resultado["error"]
            ?? $resultado["message"]
            ?? "Erro HTTP " . $statusHTTP;

        throw new Exception(
            "OnlineCompiler: " . $mensagem
        );
    }

    return $resultado;
}

/*
|--------------------------------------------------------------------------
| VERIFICAÇÃO DE LOGIN
|--------------------------------------------------------------------------
*/

if (!isset($_SESSION["usuario_id"])) {
    responder([
        "mensagem" => "Faça login para executar os exercícios."
    ], 401);
}

/*
|--------------------------------------------------------------------------
| RECEBIMENTO DOS DADOS
|--------------------------------------------------------------------------
*/

$dados = json_decode(
    file_get_contents("php://input"),
    true
);

if (!is_array($dados)) {
    responder([
        "mensagem" => "Dados enviados inválidos."
    ], 400);
}

$codigo = $dados["codigo"] ?? "";

$exercicio_id = (int) ($dados["exercicio_id"] ?? 0);

$missao_id = (int) ($dados["missao_id"] ?? 0);

$uid = (int) $_SESSION["usuario_id"];

/*
|--------------------------------------------------------------------------
| PROTEÇÃO CSRF
|--------------------------------------------------------------------------
*/

$csrfSessao = (string) (
    $_SESSION["csrf_aluno"] ?? ""
);

$csrfRecebido = (string) (
    $dados["csrf"] ?? ""
);

if (
    $csrfSessao === "" ||
    !hash_equals($csrfSessao, $csrfRecebido)
) {
    responder([
        "mensagem" => "Sessão expirada. Atualize a página."
    ], 403);
}

/*
|--------------------------------------------------------------------------
| VALIDAÇÃO DO CÓDIGO
|--------------------------------------------------------------------------
*/

if (!is_string($codigo) || trim($codigo) === "") {
    responder([
        "mensagem" => "Digite um código Python."
    ], 400);
}

if (strlen($codigo) > 10000) {
    responder([
        "mensagem" => "Código muito grande."
    ], 400);
}

if (!$exercicio_id && !$missao_id) {
    responder([
        "mensagem" => "Exercício inválido."
    ], 400);
}

if ($exercicio_id && $missao_id) {
    responder([
        "mensagem" => "Envie apenas um exercício ou uma missão."
    ], 400);
}

/*
|--------------------------------------------------------------------------
| BUSCA DO EXERCÍCIO OU DA MISSÃO
|--------------------------------------------------------------------------
*/

try {

    if ($missao_id) {

        require_once __DIR__ . "/../includes/missao_status.php";

        $st = $conexao->prepare(
            "SELECT regiao_id
             FROM missoes
             WHERE id = ? AND ativa = 1"
        );

        $st->execute([$missao_id]);

        $regiao_da_missao = (int) $st->fetchColumn();

        $info = $regiao_da_missao
            ? status_missao(
                $conexao,
                $uid,
                $regiao_da_missao
            )
            : null;

        if (
            !$info ||
            !$info["missao"] ||
            (int) $info["missao"]["id"] !== $missao_id
        ) {
            responder([
                "mensagem" => "Esta missão não está disponível."
            ], 404);
        }

        if (!$info["liberada"]) {
            responder([
                "mensagem" => "Esta missão ainda está trancada. Conclua as atividades da região primeiro."
            ], 403);
        }

        if (
            trim(
                (string) $info["missao"]["saida_esperada"]
            ) === ""
        ) {
            responder([
                "mensagem" => "Esta missão ainda está sendo preparada."
            ], 404);
        }

        $exercicio = [
            "id" => $missao_id,
            "saida_esperada" => $info["missao"]["saida_esperada"],
            "entrada_teste" => $info["missao"]["entrada_teste"] ?? "",
            "xp" => (int) $info["missao"]["xp"]
        ];

    } else {

        $st = $conexao->prepare(
            "SELECT
                e.id,
                e.saida_esperada,
                e.entrada_teste,
                e.xp
             FROM exercicios e
             INNER JOIN aulas a ON a.id = e.aula_id
             WHERE
                e.id = ?
                AND e.ativo = 1
                AND a.publicada = 1"
        );

        $st->execute([$exercicio_id]);

        $exercicio = $st->fetch(PDO::FETCH_ASSOC);

        if (!$exercicio) {
            responder([
                "mensagem" => "Este exercício não está disponível."
            ], 404);
        }

        $exercicio["xp"] = (int) $exercicio["xp"];
    }

    /*
    |--------------------------------------------------------------------------
    | PREPARAÇÃO DO INPUT()
    |--------------------------------------------------------------------------
    |
    | Cada linha representa uma resposta para input().
    | Preservamos linhas vazias e espaços.
    |
    */

    $entrada = str_replace(
        ["\r\n", "\r"],
        "\n",
        (string) ($exercicio["entrada_teste"] ?? "")
    );

    /*
    |--------------------------------------------------------------------------
    | EXECUÇÃO DO PYTHON
    |--------------------------------------------------------------------------
    */

    $resultado = executar_python(
        $codigo,
        $entrada,
        $apiKey
    );

    $saida = (string) (
        $resultado["output"] ?? ""
    );

    $erro = (string) (
        $resultado["error"] ?? ""
    );

    $exitCode = (int) (
        $resultado["exit_code"] ?? -1
    );

    $statusExecucao = (string) (
        $resultado["status"] ?? ""
    );

    /*
    |--------------------------------------------------------------------------
    | TRATAMENTO DE ERROS DO PYTHON
    |--------------------------------------------------------------------------
    */

    if (
        $statusExecucao !== "success" ||
        $exitCode !== 0
    ) {

        responder([
            "correto" => false,
            "mensagem" => "O código apresentou um erro durante a execução.",
            "erro" => $erro !== ""
                ? $erro
                : "Código de encerramento: " . $exitCode,
            "saida" => $saida
        ]);
    }

    /*
    |--------------------------------------------------------------------------
    | COMPARAÇÃO DA SAÍDA
    |--------------------------------------------------------------------------
    */

    $saidaComparacao = str_replace(
        ["\r\n", "\r"],
        "\n",
        $saida
    );

    $esperada = str_replace(
        ["\r\n", "\r"],
        "\n",
        (string) $exercicio["saida_esperada"]
    );

    $correto = trim($saidaComparacao) === trim($esperada);

    /*
    |--------------------------------------------------------------------------
    | REGISTRO DE PROGRESSO E XP
    |--------------------------------------------------------------------------
    */

    $col = $missao_id
        ? "missao_id"
        : "exercicio_id";

    $alvo_id = $missao_id
        ? $missao_id
        : $exercicio_id;

    $xpGanho = 0;

    if ($correto) {

        $conexao->beginTransaction();

        try {

            $st = $conexao->prepare(
                "SELECT id, concluido
                 FROM progresso
                 WHERE usuario_id = ? AND $col = ?
                 FOR UPDATE"
            );

            $st->execute([
                $uid,
                $alvo_id
            ]);

            $progresso = $st->fetch(PDO::FETCH_ASSOC);

            if (!$progresso) {

                $xpGanho = (int) $exercicio["xp"];

                $st = $conexao->prepare(
                    "INSERT INTO progresso
                    (
                        usuario_id,
                        $col,
                        concluido,
                        tentativas,
                        xp_concedido,
                        concluido_em
                    )
                    VALUES (?, ?, 1, 1, ?, NOW())"
                );

                $st->execute([
                    $uid,
                    $alvo_id,
                    $xpGanho
                ]);

            } else {

                $jaConcluido = (int) $progresso["concluido"];

                $st = $conexao->prepare(
                    "UPDATE progresso
                     SET
                        concluido = 1,
                        tentativas = tentativas + 1,
                        concluido_em = COALESCE(concluido_em, NOW()),
                        xp_concedido = IF(xp_concedido = 0, ?, xp_concedido)
                     WHERE id = ?"
                );

                $st->execute([
                    (int) $exercicio["xp"],
                    $progresso["id"]
                ]);

                if (!$jaConcluido) {
                    $xpGanho = (int) $exercicio["xp"];
                }
            }

            if ($xpGanho > 0) {

                $st = $conexao->prepare(
                    "UPDATE usuarios
                     SET xp = xp + ?
                     WHERE id = ?"
                );

                $st->execute([
                    $xpGanho,
                    $uid
                ]);
            }

            $conexao->commit();

        } catch (Throwable $e) {

            if ($conexao->inTransaction()) {
                $conexao->rollBack();
            }

            throw $e;
        }

    } else {

        $st = $conexao->prepare(
            "INSERT INTO progresso
            (
                usuario_id,
                $col,
                concluido,
                tentativas,
                xp_concedido
            )
            VALUES (?, ?, 0, 1, 0)
            ON DUPLICATE KEY UPDATE
                tentativas = tentativas + 1"
        );

        $st->execute([
            $uid,
            $alvo_id
        ]);
    }

    /*
    |--------------------------------------------------------------------------
    | RESPOSTA FINAL
    |--------------------------------------------------------------------------
    */

    $conquistasNovas = [];
    if ($correto) {
        try {
            $conquistasNovas = conceder_conquistas($conexao, $uid);
        } catch (Throwable $erroConquista) {
            // Uma falha no registro de medalhas não deve invalidar exercício/XP já concluído.
            error_log("PIXEL QUEST — falha ao verificar conquistas: " . $erroConquista->getMessage());
        }
    }

    responder([
        "correto" => $correto,
        "saida" => $saida,
        "mensagem" => $correto
            ? (
                $missao_id
                ? "Missão cumprida! Você restaurou esta região."
                : "Parabéns! Você concluiu o exercício."
            )
            : "A saída ainda não corresponde ao esperado. Revise seu código e tente novamente.",
        "xp_ganho" => $xpGanho,
        "conquistas_novas" => $conquistasNovas
    ]);

} catch (Throwable $e) {

    error_log(
        "ERRO PIXEL QUEST: " . $e->getMessage()
    );

    responder([
        "mensagem" => "Não foi possível executar o código agora. Tente novamente em instantes.",
        "diagnostico" => $e->getMessage()
    ], 502);
}
