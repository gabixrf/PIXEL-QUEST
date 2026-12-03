<?php
session_start();
require_once __DIR__ . "/includes/conexao.php";
require_once __DIR__ . "/includes/missao_status.php";
require_once __DIR__ . "/includes/pq_nav.php";

if (!isset($_SESSION["usuario_id"])) {
    header("Location: login.php");
    exit;
}

$uid = (int) $_SESSION["usuario_id"];
$eh_admin = ($_SESSION["tipo"] ?? "") === "admin";

$id = filter_input(INPUT_GET, "id", FILTER_VALIDATE_INT);

if (!$id) {
    header("Location: regioes.php");
    exit;
}

/* FUNÇÕES AUXILIARES */

function e(?string $texto): string
{
    return htmlspecialchars($texto ?? "", ENT_QUOTES, "UTF-8");
}

function versao_arquivo(string $caminho): int
{
    $t = @filemtime(__DIR__ . "/" . $caminho);
    return $t ?: 1;
}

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

function imagem_do_tema(string $tema): ?string
{
    $mapa = [
        "floresta" => "imagens/floresta-sequencia.png",
        "vale" => "imagens/vale-variaveis.png",
        "montanhas" => "imagens/montanhas-decisoes.png",
        "cavernas" => "imagens/cavernas-repeticao.png",
    ];

    $arquivo = $mapa[$tema] ?? null;

    return ($arquivo && is_file(__DIR__ . "/" . $arquivo))
        ? $arquivo
        : null;
}

const CORES_TEMA = [
    "floresta" => ["#4ade80", "#facc15"],
    "vale" => ["#38bdf8", "#a3e635"],
    "montanhas" => ["#c4b5fd", "#e0f2fe"],
    "cavernas" => ["#a855f7", "#22d3ee"],
];

function estado_aula(array $a): string
{
    if ($a["total"] === 0) return "vazia";
    if ($a["feitos"] >= $a["total"]) return "feita";

    return $a["feitos"] > 0 ? "andamento" : "nova";
}

const ROTULO_AULA = [
    "feita" => "Concluída",
    "andamento" => "Em andamento",
    "nova" => "Nova",
    "vazia" => "Sem exercícios",
];

/* DADOS DAS REGIÕES */

$lista = $conexao->query(
    "SELECT id, nome, descricao, ordem
     FROM regioes
     WHERE ativa = 1
     ORDER BY ordem"
)->fetchAll();

$st = $conexao->prepare(
    "SELECT a.id, a.regiao_id, a.titulo,

        ((SELECT COUNT(*)
          FROM exercicios e
          WHERE e.aula_id = a.id
          AND e.ativo = 1) +
         (SELECT COUNT(*)
          FROM questoes q
          WHERE q.aula_id = a.id
          AND q.ativa = 1)) AS total,

        ((SELECT COUNT(*)
          FROM progresso p
          INNER JOIN exercicios e ON e.id = p.exercicio_id
          WHERE e.aula_id = a.id
          AND e.ativo = 1
          AND p.usuario_id = ?
          AND p.concluido = 1) +
         (SELECT COUNT(*)
          FROM progresso_questoes pq
          INNER JOIN questoes q ON q.id = pq.questao_id
          WHERE q.aula_id = a.id
          AND q.ativa = 1
          AND pq.usuario_id = ?)) AS feitos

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

/* DESBLOQUEIO DAS REGIÕES */

$infos = [];
$anterior_ok = true;

foreach ($lista as $r) {
    $rid = (int) $r["id"];
    $as = $aulas[$rid] ?? [];

    $total = array_sum(array_column($as, "total"));
    $feitos = array_sum(array_column($as, "feitos"));

    $bloqueada = !$anterior_ok && !$eh_admin;

    $completa = (
        !$bloqueada &&
        $total > 0 &&
        $feitos >= $total
    );

    $infos[] = [
        "id" => $rid,
        "nome" => $r["nome"],
        "descricao" => $r["descricao"] ?? "",
        "tema" => tema_da_regiao($r["nome"], (int) $r["ordem"]),
        "aulas" => $as,
        "total" => $total,
        "feitos" => $feitos,
        "bloqueada" => $bloqueada,
        "completa" => $completa,
    ];

    $anterior_ok = $completa;
}

/* REGIÃO ATUAL */

$pos = null;

foreach ($infos as $i => $inf) {
    if ($inf["id"] === $id) {
        $pos = $i;
        break;
    }
}

if ($pos === null || $infos[$pos]["bloqueada"]) {
    header("Location: regioes.php");
    exit;
}

$regiao = $infos[$pos];

$anterior = $infos[$pos - 1] ?? null;
$proxima = $infos[$pos + 1] ?? null;

$total_regioes = count($infos);

/* MISSÃO */

$statusMissao = status_missao($conexao, $uid, (int) $id);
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

$missao_texto = [
    "trancada" => "Conclua todas as atividades da região para abrir a missão.",
    "aberta" => "Missão disponível. Você já pode enfrentar este desafio!",
    "feita" => "Missão concluída. Bom trabalho, aventureiro!",
];

$missao_rotulo = [
    "trancada" => "Trancada",
    "aberta" => "Disponível",
    "feita" => "Concluída",
];

/* PROGRESSO */

$pct = $regiao["total"]
    ? (int) round($regiao["feitos"] / $regiao["total"] * 100)
    : 0;

$tema = $regiao["tema"];

[$cor1, $cor2] = CORES_TEMA[$tema] ?? CORES_TEMA["floresta"];

$imagem = imagem_do_tema($tema);

/* PRÓXIMA AULA */

$proxima_aula = null;

foreach ($regiao["aulas"] as $a) {
    if ($a["total"] > 0 && $a["feitos"] < $a["total"]) {
        $proxima_aula = $a;
        break;
    }
}

if (!$proxima_aula) {
    foreach ($regiao["aulas"] as $a) {
        if ($a["total"] === 0) {
            $proxima_aula = $a;
            break;
        }
    }
}

$total_aulas = count($regiao["aulas"]);

$aulas_feitas = count(array_filter(
    $regiao["aulas"],
    fn($a) => estado_aula($a) === "feita"
));

?>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="theme-color" content="#000000">
    <title>PIXEL QUEST | <?= e($regiao["nome"]) ?></title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/perfil.css?v=<?= versao_arquivo("css/perfil.css") ?>">
</head>
<body class="pagina-dashboard pagina-perfil pagina-regiao r<?= (int) $id ?>" style="--a: <?= e($cor1) ?>; --a2: <?= e($cor2) ?>;">
<?php
$stNome = $conexao->prepare("SELECT nome, usuario FROM usuarios WHERE id = ? LIMIT 1");
$stNome->execute([$uid]);
$usuarioNav = $stNome->fetch(PDO::FETCH_ASSOC) ?: [];
$nomeNav = trim((string) ($usuarioNav['nome'] ?? '')) !== '' ? $usuarioNav['nome'] : ($usuarioNav['usuario'] ?? 'P');
$inicial = mb_strtoupper(mb_substr((string) $nomeNav, 0, 1));
pq_nav('regioes', $inicial);
?>
<main class="rg-page">
    <section class="rg-hero" aria-labelledby="rg-titulo">
        <?php if ($imagem): ?>
            <img class="rg-hero-img" src="<?= e($imagem) ?>" alt="Paisagem da região <?= e($regiao['nome']) ?>">
        <?php endif; ?>
        <div class="rg-hero-shade" aria-hidden="true"></div>
        <div class="rg-hero-content">
            <p class="rg-breadcrumb"><a href="regioes.php">Regiões</a><span>/</span><?= e($regiao['nome']) ?></p>
            <span class="rg-region-tag"><i></i> REGIÃO <?= (int) ($pos + 1) ?> DE <?= (int) $total_regioes ?></span>
            <p class="rg-world-label">CRÔNICAS DO MUNDO · SETOR <?= (int) ($pos + 1) ?></p>
            <h1 id="rg-titulo"><?= e($regiao['nome']) ?></h1>
            <?php if ($regiao['descricao'] !== ''): ?>
                <p class="rg-hero-desc"><?= e($regiao['descricao']) ?></p>
            <?php endif; ?>
            <?php if ($proxima_aula): ?>
                <a class="pq-botao rg-hero-cta" href="aula.php?id=<?= (int) $proxima_aula['id'] ?>">
                    <?= $regiao['feitos'] > 0 ? 'CONTINUAR AVENTURA' : 'COMEÇAR AVENTURA' ?> <span aria-hidden="true">▶</span>
                </a>
            <?php else: ?>
                <span class="rg-hero-complete">✦ REGIÃO CONCLUÍDA ✦</span>
            <?php endif; ?>
        </div>
        <div class="rg-progress-orb" role="progressbar" aria-label="Progresso da região" aria-valuemin="0" aria-valuemax="100" aria-valuenow="<?= $pct ?>" style="--rg-progress:<?= $pct ?>%">
            <div><strong><?= $pct ?>%</strong><span>CONCLUÍDO</span></div>
        </div>
        <div class="rg-hero-corners" aria-hidden="true"><i></i><i></i><i></i><i></i></div>
    </section>

    
    <section class="rg-journey" aria-labelledby="rg-journey-title">
        <header class="rg-section-heading">
            <span class="rg-overline">SUA AVENTURA CONTINUA</span>
            <h2 id="rg-journey-title">Jornada da região</h2>
            <p>Siga a trilha na ordem. Cada aula concluída leva você mais perto da missão final.</p>
            <div class="rg-heading-ornament" aria-hidden="true">—— ◆ ——</div>
        </header>

        <div class="rg-guide pq-dialogo" role="note">
            <span class="pq-dialogo-ico" aria-hidden="true"><?= pq_icone('gema') ?></span>
            <div><b>CRISTAL GUIA</b><p>Olá, aventureiro! Siga as pedras luminosas e complete suas aulas.</p></div>
        </div>

        <?php if ($regiao['aulas']): ?>
            <ol class="rg-path">
                <?php foreach ($regiao['aulas'] as $i => $a):
                    $estado = estado_aula($a);
                    $atual = $proxima_aula && $proxima_aula['id'] === $a['id'];
                    $acao = $estado === 'feita' ? 'REVISAR' : ($estado === 'andamento' ? 'CONTINUAR' : 'COMEÇAR');
                    $lado = $i % 2 === 0 ? 'left' : 'right';
                    $pa = $a['total'] ? (int) round($a['feitos'] / $a['total'] * 100) : 0;
                ?>
                    <li class="rg-path-step <?= e($estado) ?> <?= $atual ? 'atual' : '' ?> <?= $lado ?>">
                        <span class="rg-path-node" aria-hidden="true"><?= $estado === 'feita' ? '✓' : (int) ($i + 1) ?></span>
                        <a class="rg-path-card" href="aula.php?id=<?= (int) $a['id'] ?>">
                            <span class="rg-card-top"><small>ETAPA <?= str_pad((string) ($i + 1), 2, '0', STR_PAD_LEFT) ?></small><?php if ($estado !== 'vazia'): ?><span class="pq-selo <?= $estado === 'feita' ? 'ok' : '' ?>"><?= e(ROTULO_AULA[$estado]) ?></span><?php endif; ?></span>
                            <strong class="rg-card-title"><?= e($a['titulo']) ?></strong>
                            <span class="rg-card-bottom"><small><?= $a['total'] ? (int) $a['feitos'] . ' de ' . (int) $a['total'] . ' atividades' : 'Conteúdo teórico' ?></small><b><?= $acao ?> <i aria-hidden="true">›</i></b></span>
                            <?php if ($atual): ?><span class="rg-you-are-here">VOCÊ ESTÁ AQUI</span><?php endif; ?>
                        </a>
                    </li>
                <?php endforeach; ?>
            </ol>
        <?php else: ?>
            <p class="rg-no-lessons">As aulas desta região ainda não foram publicadas. Volte em breve!</p>
        <?php endif; ?>
    </section>

    <?php if ($missao !== 'nenhuma'): ?>
        <section class="rg-mission-strip" aria-labelledby="rg-mission-title">
            <span class="rg-mission-flag" aria-hidden="true">⚑</span>
            <div class="rg-mission-copy"><small>DESAFIO FINAL DA REGIÃO</small><h2 id="rg-mission-title"><?= e($m['titulo'] ?: 'Missão da região') ?></h2><p><?= e($missao_texto[$missao]) ?></p></div>
            <?php if ($missao === 'trancada'): ?><span class="pq-selo">TRANCADA</span>
            <?php else: ?><a class="pq-botao claro" href="missao.php?id=<?= (int) $id ?>"><?= $missao === 'feita' ? 'REVER MISSÃO' : 'INICIAR MISSÃO' ?> <span aria-hidden="true">›</span></a><?php endif; ?>
        </section>
    <?php endif; ?>

    <?php if ($proxima): ?>
        <div class="rg-next-region <?= $proxima['bloqueada'] ? 'bloqueada' : '' ?>">
            <small>PRÓXIMA REGIÃO</small>
            <strong><?= $proxima['bloqueada'] ? '🔒 ' : '◆ ' ?><?= e($proxima['nome']) ?></strong>
            <span><?= $proxima['bloqueada'] ? 'Conclua esta região para desbloquear' : 'Sua próxima aventura espera por você' ?></span>
        </div>
    <?php endif; ?>

    <div class="rg-footer-action"><a href="regioes.php" class="pq-botao claro">← VOLTAR PARA AS REGIÕES</a></div>
</main>



<script>
(() => {
    function iniciarParallaxRegiao() {
        const hero = document.querySelector('body.pagina-regiao .rg-hero');
        const img = hero?.querySelector('.rg-hero-img');
        if (!hero || !img || hero.dataset.parallaxReady === '1') return;
        hero.dataset.parallaxReady = '1';

        const reduzir = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
        if (reduzir) return;

        let frame = 0;
        let x = 0;
        let y = 0;

        function mover(event) {
            const rect = hero.getBoundingClientRect();
            if (!rect.width || !rect.height) return;

            x = (event.clientX - rect.left) / rect.width - 0.5;
            y = (event.clientY - rect.top) / rect.height - 0.5;

            if (frame) cancelAnimationFrame(frame);
            frame = requestAnimationFrame(() => {
                const tx = (-x * 18).toFixed(2);
                const ty = (-y * 12).toFixed(2);
                img.style.setProperty(
                    'transform',
                    `translate3d(${tx}px, ${ty}px, 0) scale(1.045)`,
                    'important'
                );
                frame = 0;
            });
        }

        function resetar() {
            if (frame) cancelAnimationFrame(frame);
            frame = 0;
            img.style.removeProperty('transform');
        }

        // pointermove cobre mouse, caneta e touchpad; mousemove funciona como fallback.
        hero.addEventListener('pointermove', mover, { passive: true });
        hero.addEventListener('mousemove', mover, { passive: true });
        hero.addEventListener('pointerleave', resetar);
        hero.addEventListener('mouseleave', resetar);
    }

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', iniciarParallaxRegiao, { once: true });
    } else {
        iniciarParallaxRegiao();
    }
})();
</script>
</body>
</html>