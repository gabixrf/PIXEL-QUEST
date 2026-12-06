<?php
session_start();
require_once __DIR__ . "/includes/conexao.php";
require_once __DIR__ . "/includes/gamificacao.php";
require_once __DIR__ . "/includes/missao_status.php";
require_once __DIR__ . "/includes/pq_icones.php";
require_once __DIR__ . "/includes/pq_nav.php";

if (!isset($_SESSION["usuario_id"])) {
    header("Location: login.php");
    exit;
}

$uid = (int) $_SESSION["usuario_id"];
$eh_admin = ($_SESSION["tipo"] ?? "") === "admin";

// Versão do arquivo: força o navegador a atualizar CSS e JS quando forem modificados
function versao_arquivo(string $caminho): int
{
    $t = @filemtime(__DIR__ . "/" . $caminho);
    return $t ?: 1;
}

function regioes_e($valor): string
{
    return htmlspecialchars((string) ($valor ?? ""), ENT_QUOTES, "UTF-8");
}

// Define o visual da ilha pelo nome da região ou pela ordem
function tema_da_regiao(string $nome, int $ordem): string
{
    $n = mb_strtolower($nome);

    foreach ([
        "floresta" => "floresta",
        "vale" => "vale",
        "montanha" => "montanhas",
        "caverna" => "cavernas"
    ] as $chave => $tema) {
        if (str_contains($n, $chave)) {
            return $tema;
        }
    }

    return ["floresta", "vale", "montanhas", "cavernas"][
        max(0, $ordem - 1) % 4
    ];
}

// Usuário (inicial da navbar)
$st = $conexao->prepare("SELECT nome, usuario FROM usuarios WHERE id = ? LIMIT 1");
$st->execute([$uid]);
$usuario = $st->fetch(PDO::FETCH_ASSOC);
if (!$usuario) {
    session_destroy();
    header("Location: login.php");
    exit;
}
$nomeUsuario = trim((string) $usuario["nome"]) !== "" ? $usuario["nome"] : $usuario["usuario"];
$inicial = mb_strtoupper(mb_substr((string) $nomeUsuario, 0, 1));

// Busca as regiões ativas
$lista = $conexao->query(
    "SELECT id, nome, descricao, ordem
     FROM regioes
     WHERE ativa = 1
     ORDER BY ordem"
)->fetchAll();

// Busca as aulas publicadas e o progresso do aluno
$st = $conexao->prepare(
    "SELECT a.id, a.regiao_id, a.titulo,

        (
            (SELECT COUNT(*)
             FROM exercicios e
             WHERE e.aula_id = a.id
             AND e.ativo = 1)

            +

            (SELECT COUNT(*)
             FROM questoes q
             WHERE q.aula_id = a.id
             AND q.ativa = 1)
        ) AS total,

        (
            (SELECT COUNT(*)
             FROM progresso p
             INNER JOIN exercicios e ON e.id = p.exercicio_id
             WHERE e.aula_id = a.id
             AND e.ativo = 1
             AND p.usuario_id = ?
             AND p.concluido = 1)

            +

            (SELECT COUNT(*)
             FROM progresso_questoes pq
             INNER JOIN questoes q ON q.id = pq.questao_id
             WHERE q.aula_id = a.id
             AND q.ativa = 1
             AND pq.usuario_id = ?)
        ) AS feitos

     FROM aulas a
     WHERE a.publicada = 1
     ORDER BY a.regiao_id, a.ordem"
);

$st->execute([$uid, $uid]);

$aulas = [];

foreach ($st->fetchAll() as $a) {
    $aulas[$a["regiao_id"]][] = [
        "id" => (int) $a["id"],
        "titulo" => $a["titulo"],
        "total" => (int) $a["total"],
        "feitos" => (int) $a["feitos"],
    ];
}

// Missões ativas (a mais recente de cada região) e missões já concluídas pelo aluno.
// Buscadas UMA vez aqui, em vez de chamar status_missao() para cada região
// (que repetia as consultas pesadas de aulas/progresso 4 vezes).
$missoes_por_regiao = [];
foreach ($conexao->query(
    "SELECT m.*
     FROM missoes m
     INNER JOIN (
         SELECT regiao_id, MAX(id) AS id
         FROM missoes
         WHERE ativa = 1
         GROUP BY regiao_id
     ) u ON u.id = m.id"
) as $mm) {
    $missoes_por_regiao[(int) $mm["regiao_id"]] = $mm;
}

$st = $conexao->prepare(
    "SELECT missao_id FROM progresso
     WHERE usuario_id = ? AND concluido = 1 AND missao_id IS NOT NULL"
);
$st->execute([$uid]);
$missoes_feitas = array_flip(array_map("intval", array_column($st->fetchAll(), "missao_id")));

// Monta os dados das regiões
$regioes = [];

$anterior_ok = true;
$nome_anterior = "";

foreach ($lista as $r) {

    $rid = (int) $r["id"];
    $as = $aulas[$rid] ?? [];

    $total = array_sum(array_column($as, "total"));
    $feitos = array_sum(array_column($as, "feitos"));

    // Regra de desbloqueio: é necessário concluir a região anterior
    $bloqueada = !$anterior_ok && !$eh_admin;

    $completa = !$bloqueada
        && $total > 0
        && $feitos >= $total;

    // Mesma regra de status_missao(): a missão só libera com todas as atividades concluídas
    $m = $missoes_por_regiao[$rid] ?? null;
    $liberada = $m !== null && !$bloqueada && $total > 0 && $feitos >= $total;

    if (!$m) {
        $missao = "nenhuma";

    } elseif (!$liberada) {
        $missao = "trancada";

    } elseif (isset($missoes_feitas[(int) $m["id"]])) {
        $missao = "feita";

    } else {
        $missao = "aberta";
    }

    // Armazena todas as informações da região
    $regioes[] = [
        "id" => $rid,
        "nome" => $r["nome"],
        "descricao" => $r["descricao"] ?? "",
        "tema" => tema_da_regiao(
            $r["nome"],
            (int) $r["ordem"]
        ),
        "total" => $total,
        "feitos" => $feitos,
        "bloqueada" => $bloqueada,
        "completa" => $completa,
        "missao" => $missao,
        "missaoTitulo" => $m["titulo"] ?? "",
        "anterior" => $nome_anterior,
        "aulas" => $as,
    ];

    // Atualiza o estado da próxima região
    $anterior_ok = $completa;
    $nome_anterior = $r["nome"];
}

$n_regioes = count($regioes);

// Cor de destaque de cada região (.r1 a .r4 do perfil.css)
$corDoTema = ["floresta" => "r1", "vale" => "r2", "montanhas" => "r3", "cavernas" => "r4"];

// Região em andamento: a primeira liberada que ainda não foi concluída
$atual_idx = -1;
foreach ($regioes as $i => $x) {
    if (!$x["bloqueada"] && !$x["completa"]) {
        $atual_idx = $i;
        break;
    }
}
?>

<!DOCTYPE html>
<html lang="pt-br">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>PIXEL QUEST | Regiões</title>

        <link rel="preconnect" href="https://cdn.jsdelivr.net" crossorigin>
    <link rel="modulepreload" href="https://cdn.jsdelivr.net/npm/three@0.180.0/build/three.module.js">

    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/perfil.css?v=<?= versao_arquivo("css/perfil.css") ?>">
    <link rel="stylesheet" href="css/selecao-regioes.css?v=<?= versao_arquivo("css/selecao-regioes.css") ?>">
</head>

<body class="pagina-dashboard pagina-perfil pagina-regioes">
    <?php pq_nav('regioes', $inicial); ?>

    <!-- Ícones reutilizáveis -->
    <svg width="0" height="0" style="position:absolute" aria-hidden="true" focusable="false">
        <defs>
            <linearGradient id="lk-corpo" x1="0" y1="0" x2="0" y2="1">
                <stop offset="0" stop-color="#ffe19a" />
                <stop offset="1" stop-color="#f5b82e" />
            </linearGradient>
        </defs>

        <symbol id="ico-cadeado" viewBox="0 0 24 28">
            <path d="M7 12.5V8.5a5 5 0 0 1 10 0v4" fill="none" stroke="#ddd6f4" stroke-width="3.2"
                stroke-linecap="round" />

            <rect x="2.5" y="11.5" width="19" height="15" rx="3.5" fill="url(#lk-corpo)" />

            <circle cx="12" cy="17.6" r="2.6" fill="#0e0929" />

            <path d="M10.9 18.8h2.2l.8 4.6h-3.8z" fill="#0e0929" />
        </symbol>
    </svg>

    <main class="pq-pagina tabuleiro" aria-labelledby="reg-titulo">

        <h1 id="reg-titulo" class="reg-oculto">Regiões do reino</h1>

        <div class="reg-mapa">

            <?php if ($regioes): ?>

                <div class="ilhas" style="--n: <?= min(4, max(1, $n_regioes)) ?>">

                    <?php foreach ($regioes as $i => $r):

                        $pct = $r["total"]
                            ? (int) round($r["feitos"] / $r["total"] * 100)
                            : 0;

                        $cor = $corDoTema[$r["tema"]] ?? "r1";

                        $status = $r["bloqueada"]
                            ? "trancada"
                            : ($r["completa"]
                                ? "concluída"
                                : ($r["feitos"] > 0 ? "em andamento" : "disponível"));

                        $rotulo = $r["nome"] . ": " . $status;
                        if (!$r["bloqueada"] && $r["total"] > 0) {
                            $rotulo .= ", " . $r["feitos"] . " de " . $r["total"] . " atividades";
                        }

                        ?>

                        <button type="button"
                            class="ilha <?= $cor ?> <?= $r["bloqueada"] ? "bloqueada" : "livre" ?><?= $r["completa"] ? " completa" : "" ?><?= $i === $atual_idx ? " atual" : "" ?>"
                            style="--i: <?= (int) $i ?>"
                            data-id="<?= (int) $r["id"] ?>" aria-haspopup="dialog"
                            aria-keyshortcuts="<?= (int) ($i + 1) ?>"
                            aria-label="<?= regioes_e($rotulo) ?>. Ver informações">

                            <span class="ilha-arte" data-ilha data-tema="<?= regioes_e($r["tema"]) ?>"></span>

                            <?php if ($r["bloqueada"]): ?>
                                <span class="cadeado" aria-hidden="true">
                                    <svg>
                                        <use href="#ico-cadeado" />
                                    </svg>
                                </span>
                            <?php endif; ?>

                            <span class="info">

                                <?php if ($i === $atual_idx): ?>
                                    <span class="aqui" aria-hidden="true">AQUI</span>
                                <?php endif; ?>

                                <span class="selo"><b><?= str_pad((string) ($i + 1), 2, "0", STR_PAD_LEFT) ?></b></span>

                                <span class="info-nome">
                                    <span class="nome"><?= regioes_e($r["nome"]) ?></span>

                                    <span class="info-meta" aria-hidden="true">
                                        <span class="mini-barra"><i style="width: <?= $r["bloqueada"] ? 0 : $pct ?>%"></i></span>

                                        <?php if ($r["bloqueada"]): ?>
                                            <span class="info-num">
                                                <svg class="ico"><use href="#ico-cadeado" /></svg>
                                            </span>
                                        <?php elseif ($r["completa"]): ?>
                                            <span class="info-num ok">✓</span>
                                        <?php else: ?>
                                            <span class="info-num"><?= (int) $r["feitos"] ?>/<?= (int) $r["total"] ?></span>
                                        <?php endif; ?>
                                    </span>
                                </span>

                            </span>

                        </button>

                    <?php endforeach; ?>

                </div>

            <?php else: ?>

                <p class="pq-vazio">
                    Nenhuma região disponível por enquanto. Volte em breve!
                </p>

            <?php endif; ?>

        </div>

    </main>

    <!-- Painel de informações da região -->
    <dialog id="painel" aria-labelledby="painel-titulo">

        <div class="p-corpo"></div>

        <form method="dialog">
            <button class="p-fechar" aria-label="Fechar">
                ✕
            </button>
        </form>

    </dialog>

    <!-- Dados enviados ao JavaScript -->
    <script id="dados" type="application/json">
        <?= json_encode(
            $regioes,
            JSON_HEX_TAG | JSON_HEX_AMP | JSON_UNESCAPED_UNICODE
        ) ?>
    </script>

    <!-- JavaScript das regiões: ilhas 3D e modal (sem alterações) -->
    <script type="module" src="js/selecao-regioes.js?v=<?= versao_arquivo("js/selecao-regioes.js") ?>"></script>

    <!-- JavaScript da interface: atalhos de teclado -->
    <script type="module" src="js/regioes-ui.js?v=<?= versao_arquivo("js/regioes-ui.js") ?>"></script>

</body>

</html>