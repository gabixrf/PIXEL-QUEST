<?php
session_start();
require_once __DIR__ . '/includes/conexao.php';
require_once __DIR__ . '/includes/gamificacao.php';
require_once __DIR__ . '/includes/pq_icones.php';
require_once __DIR__ . '/includes/pq_nav.php';

if (!isset($_SESSION['usuario_id'])) {
    header('Location: login.php');
    exit;
}

$uid = (int) $_SESSION['usuario_id'];
$novas = conceder_conquistas($conexao, $uid);
$conquistas = lista_conquistas($conexao, $uid);
$total = count($conquistas);
$desbloqueadas = count(array_filter($conquistas, static fn($c) => (int) $c['desbloqueada'] === 1));
$pct = $total > 0 ? (int) floor($desbloqueadas * 100 / $total) : 0;
$faltam = $total - $desbloqueadas;

function conquistas_e($valor): string
{
    return htmlspecialchars((string) ($valor ?? ''), ENT_QUOTES, 'UTF-8');
}

function conquista_recente(?string $data): bool
{
    return $data !== null && strtotime($data) !== false && strtotime($data) >= time() - 3 * 86400;
}

if ($total === 0) {
    $mensagem = 'As conquistas ainda não foram cadastradas no jogo.';
} elseif ($faltam === 0) {
    $mensagem = 'Coleção completa. Você desbloqueou todas as medalhas.';
} elseif ($desbloqueadas === 0) {
    $mensagem = 'Sua vitrine está vazia. Resolva um exercício para ganhar a primeira medalha.';
} else {
    $mensagem = 'Faltam ' . $faltam . ($faltam === 1 ? ' medalha' : ' medalhas') . ' para completar a coleção.';
}
?>
<!DOCTYPE html>
<html lang="pt-br">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PIXEL QUEST | Conquistas</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/perfil.css">
</head>

<body class="pagina-dashboard pagina-perfil">
  <?php pq_nav('conquistas'); ?>

    <main class="pq-pagina">

        <section class="pq-hero pq-hero-cq" aria-labelledby="pq-cq">
            <div class="pq-hero-cq-texto">
                <h1 id="pq-cq">Conquistas</h1>
                <p class="pq-mensagem"><?= conquistas_e($mensagem) ?></p>
                <p class="pq-dica">Conclua exercícios, aulas e missões para ganhar medalhas.</p>
                <a class="pq-botao claro" href="perfil.php">Voltar ao perfil</a>
            </div>

            <div class="pq-xp pq-placar">
                <strong class="pq-placar-num"><?= $desbloqueadas ?><i>/<?= $total ?></i></strong>
                <div class="pq-barra pq-barra-xp" style="--n: <?= max(1, $total) ?>; --v: <?= $pct ?>%"
                    role="progressbar" aria-label="Conquistas desbloqueadas" aria-valuemin="0" aria-valuemax="100"
                    aria-valuenow="<?= $pct ?>"><span></span></div>
                <p class="pq-xp-nota"><?= $pct ?>% da coleção</p>
            </div>
        </section>

        <?php if ($novas): ?>
            <p class="pq-aviso" role="status">
                <?= pq_icone('estrela') ?>
                <span>Nova conquista: <b><?= conquistas_e(implode(', ', $novas)) ?></b></span>
            </p>
        <?php endif; ?>

        <?php if (!$conquistas): ?>
            <p class="pq-vazio">Ainda não há conquistas cadastradas no jogo.</p>
        <?php else: ?>
            <div class="pq-filtros" role="group" aria-label="Filtrar conquistas">
                <button type="button" class="pq-filtro" data-filtro="todas" aria-pressed="true">Todas <b><?= $total ?></b></button>
                <button type="button" class="pq-filtro" data-filtro="ok" aria-pressed="false">Desbloqueadas <b><?= $desbloqueadas ?></b></button>
                <button type="button" class="pq-filtro" data-filtro="off" aria-pressed="false">Bloqueadas <b><?= $faltam ?></b></button>
            </div>

            <section class="pq-vitrine-grade" aria-label="Lista de conquistas">
                <?php foreach ($conquistas as $c):
                    $ok = (int) $c['desbloqueada'] === 1;
                    $data = $c['desbloqueada_em'];
                    $dataFmt = ($ok && $data && strtotime($data) !== false) ? date('d/m/Y', strtotime($data)) : null;
                    ?>
                    <article class="pq-conq <?= $ok ? 'ok' : 'off' ?>" data-estado="<?= $ok ? 'ok' : 'off' ?>">
                        <?php if ($ok && conquista_recente($data)): ?><span class="pq-nova">Nova</span><?php endif; ?>
                        <div class="pq-pedestal">
                            <div class="pq-medalha enorme<?= $ok ? '' : ' off' ?>"><?= icone_conquista((string) $c['criterio']) ?></div>
                            <?php if (!$ok): ?><span class="pq-cadeado"><?= pq_icone('cadeado') ?></span><?php endif; ?>
                        </div>
                        <h2><?= conquistas_e($c['nome']) ?></h2>
                        <p><?= conquistas_e($c['descricao']) ?></p>
                        <em><?= $ok ? 'Desbloqueada' . ($dataFmt ? ' em ' . conquistas_e($dataFmt) : '') : 'Bloqueada' ?></em>
                    </article>
                <?php endforeach; ?>
            </section>

            <p class="pq-vazio" id="pq-filtro-vazio" hidden>Nenhuma conquista nesta categoria ainda.</p>
        <?php endif; ?>
    </main>

    <script>
        (function () {
            var botoes = document.querySelectorAll('.pq-filtro');
            var cartas = document.querySelectorAll('.pq-conq');
            var vazio = document.getElementById('pq-filtro-vazio');
            if (!botoes.length) return;
            botoes.forEach(function (b) {
                b.addEventListener('click', function () {
                    var f = b.getAttribute('data-filtro'), n = 0;
                    botoes.forEach(function (x) { x.setAttribute('aria-pressed', x === b ? 'true' : 'false'); });
                    cartas.forEach(function (c) {
                        var mostrar = f === 'todas' || c.getAttribute('data-estado') === f;
                        c.hidden = !mostrar;
                        if (mostrar) n++;
                    });
                    if (vazio) vazio.hidden = n > 0;
                });
            });
        })();
    </script>
</body>

</html>