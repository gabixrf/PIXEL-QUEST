<?php
session_start();
require_once __DIR__ . "/includes/conexao.php";
require_once __DIR__ . "/includes/missao_status.php";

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

    // Consulta o status da missão pela função centralizada
    $statusMissao = status_missao($conexao, $uid, $rid);

    $m = $statusMissao["missao"] ?? null;

    if (!$m) {
        $missao = "nenhuma";

    } elseif (!$statusMissao["liberada"]) {
        $missao = "trancada";

    } elseif ($statusMissao["concluida"]) {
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

// Resumo geral do progresso
$n_regioes = count($regioes);

$n_livres = count(array_filter(
    $regioes,
    fn($x) => !$x["bloqueada"]
));

$n_completas = count(array_filter(
    $regioes,
    fn($x) => $x["completa"]
));

$feitos_geral = array_sum(
    array_column($regioes, "feitos")
);

$total_geral = array_sum(
    array_column($regioes, "total")
);
?>

<!DOCTYPE html>
<html lang="pt-br">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>PIXEL QUEST | Regiões</title>

    <link rel="stylesheet" href="css/selecao-regioes.css?v=<?= versao_arquivo("css/selecao-regioes.css") ?>">
</head>

<body class="tela-ilhas">

    <!-- Fundo animado -->
    <div class="fundo" aria-hidden="true">
        <div class="aurora"></div>
        <div class="feixe"></div>
        <div class="lua"></div>
        <div class="estrelas"></div>
        <div class="estrelas b"></div>
        <div class="pixels"></div>
        <div class="pixels b"></div>

        <div class="horizonte">
            <div class="piso"></div>
        </div>
    </div>

    <!-- Ícones reutilizáveis -->
    <svg width="0" height="0" style="position:absolute" aria-hidden="true" focusable="false">
        <defs>
            <linearGradient id="lk-corpo" x1="0" y1="0" x2="0" y2="1">
                <stop offset="0" stop-color="#e6dcff" />
                <stop offset="1" stop-color="#a78bfa" />
            </linearGradient>
        </defs>

        <symbol id="ico-cadeado" viewBox="0 0 24 28">
            <path d="M7 12.5V8.5a5 5 0 0 1 10 0v4" fill="none" stroke="#d8dcef" stroke-width="3.2"
                stroke-linecap="round" />

            <rect x="2.5" y="11.5" width="19" height="15" rx="3.5" fill="url(#lk-corpo)" />

            <circle cx="12" cy="17.6" r="2.6" fill="#10172b" />

            <path d="M10.9 18.8h2.2l.8 4.6h-3.8z" fill="#10172b" />
        </symbol>
    </svg>

    <main class="tabuleiro">

        <a href="dashboard.php" class="fechar" aria-label="Voltar ao mapa">
            ✕
        </a>

        <header class="topo-ilhas">

            <p class="subtitulo">
                EXPLORE NOVOS TERRITÓRIOS
            </p>

            <h1>Regiões do reino</h1>

            <?php if ($regioes): ?>

                <ul class="resumo" aria-label="Resumo da jornada">

                    <li class="stat">
                        <strong>
                            <?= $n_livres ?>/<?= $n_regioes ?>
                        </strong>
                        <span>Liberadas</span>
                    </li>

                    <li class="stat">
                        <strong>
                            <?= $n_completas ?>
                        </strong>
                        <span>Concluídas</span>
                    </li>

                    <li class="stat">
                        <strong>
                            <?= $feitos_geral ?>/<?= $total_geral ?>
                        </strong>
                        <span>Atividades</span>
                    </li>

                </ul>

            <?php endif; ?>

        </header>

        <?php if ($regioes): ?>

            <div class="ilhas" style="--n: <?= min(4, max(1, $n_regioes)) ?>">

                <?php foreach ($regioes as $i => $r):

                    $estado = $r["bloqueada"]
                        ? ["bloq", "Bloqueada"]
                        : (
                            $r["completa"]
                            ? ["completa", "Concluída"]
                            : ["livre", "Desbloqueada"]
                        );

                    $pct = $r["total"]
                        ? (int) round(
                            $r["feitos"] / $r["total"] * 100
                        )
                        : 0;

                    ?>

                    <button type="button" class="ilha <?= $r["bloqueada"] ? "bloqueada" : "livre" ?>" data-id="<?= $r["id"] ?>"
                        aria-haspopup="dialog" aria-label="<?= htmlspecialchars($r["nome"]) ?>: ver informações">

                        <span class="ilha-arte" data-ilha data-tema="<?= htmlspecialchars($r["tema"]) ?>"></span>

                        <?php if ($r["bloqueada"]): ?>

                            <span class="cadeado" aria-hidden="true">
                                <svg>
                                    <use href="#ico-cadeado" />
                                </svg>
                            </span>

                        <?php endif; ?>

                        <span class="info">

                            <span class="info-topo">

                                <span class="selo">
                                    <?= str_pad(
                                        (string) ($i + 1),
                                        2,
                                        "0",
                                        STR_PAD_LEFT
                                    ) ?>
                                </span>

                                <span class="info-nome">

                                    <span class="nome">
                                        <?= htmlspecialchars($r["nome"]) ?>
                                    </span>

                                    <span class="estado <?= $estado[0] ?>">
                                        <?= $estado[1] ?>
                                    </span>

                                </span>

                            </span>

                            <span class="info-stats">

                                <span class="stat-cel atividades <?= $r["completa"] && $r["total"] > 0 ? "feita" : "" ?>">

                                    <small>Atividades</small>

                                    <b>

                                        <?php if ($r["bloqueada"]): ?>

                                            <svg class="ico">
                                                <use href="#ico-cadeado" />
                                            </svg>

                                        <?php else: ?>

                                            ✦ <?= $r["feitos"] ?>/<?= $r["total"] ?>

                                        <?php endif; ?>

                                    </b>

                                </span>

                                <?php if ($r["missao"] !== "nenhuma"): ?>

                                    <span class="stat-cel missao <?= $r["missao"] ?>">

                                        <small>Missão</small>

                                        <b>

                                            <?php if ($r["missao"] === "trancada"): ?>

                                                <svg class="ico">
                                                    <use href="#ico-cadeado" />
                                                </svg>
                                                Trancada

                                            <?php elseif ($r["missao"] === "feita"): ?>

                                                ✓ Concluída

                                            <?php else: ?>

                                                ✦ Disponível

                                            <?php endif; ?>

                                        </b>

                                    </span>

                                <?php endif; ?>

                            </span>

                            <span class="info-prog" aria-hidden="true" style="width: <?= $r["bloqueada"] ? 0 : $pct ?>%"></span>

                        </span>

                    </button>

                <?php endforeach; ?>

            </div>

        <?php else: ?>

            <p class="vazio">
                Nenhuma região disponível por enquanto. Volte em breve!
            </p>

        <?php endif; ?>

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

    <!-- JavaScript das regiões -->
    <script type="module" src="js/selecao-regioes.js?v=<?= versao_arquivo("js/selecao-regioes.js") ?>"></script>

</body>

</html>