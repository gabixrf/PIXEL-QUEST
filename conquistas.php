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

$proxima = null;
foreach ($conquistas as $c) {
    if ((int) $c['desbloqueada'] !== 1) {
        $proxima = $c;
        break;
    }
}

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
    <link rel="stylesheet" href="css/perfil.css?v=<?= (int) @filemtime(__DIR__ . '/css/perfil.css') ?>">
</head>

<body class="pagina-dashboard pagina-perfil">
    <?php pq_nav('conquistas'); ?>

    <main class="pq-pagina">

        <!-- ===== CABEÇALHO: REGISTRO DE CONQUISTAS ===== -->
        <section class="pq-janela pq-cab-cq" aria-labelledby="pq-cq">
            <span class="pq-etiqueta">SALA DE TROFÉUS</span>

            <div class="pq-cab-texto">
                <h1 id="pq-cq">Conquistas</h1>
                <div class="pq-ornamento" aria-hidden="true"><i></i></div>
                <p class="pq-mensagem"><?= conquistas_e($mensagem) ?></p>
                <p class="pq-dica">Conclua exercícios, aulas e missões para ganhar medalhas.</p>
                <a class="pq-botao claro" href="perfil.php">Voltar ao perfil</a>
            </div>

            <div class="pq-placar">
                <small>MEDALHAS</small>
                <strong class="pq-placar-num"><?= $desbloqueadas ?><i>/<?= $total ?></i></strong>
                <div class="pq-barra" style="--v: <?= $pct ?>%" role="progressbar" aria-label="Conquistas desbloqueadas"
                    aria-valuemin="0" aria-valuemax="100" aria-valuenow="<?= $pct ?>"><span></span></div>
                <p class="pq-exp-nota"><?= $pct ?>% da coleção</p>
            </div>
        </section>

        <?php if ($novas): ?>
            <p class="pq-aviso" role="status">
                <?= pq_icone('estrela') ?>
                <span><small>NOVA CONQUISTA</small><b><?= conquistas_e(implode(', ', $novas)) ?></b></span>
            </p>
        <?php endif; ?>

        <?php if (!$conquistas): ?>
            <p class="pq-vazio">Ainda não há conquistas cadastradas no jogo.</p>
        <?php else: ?>
            <div class="pq-corpo-cq">

                <!-- ===== LISTA ===== -->
                <section class="pq-janela pq-lista-janela" aria-label="Lista de conquistas">
                    <div class="pq-abas" role="group" aria-label="Filtrar conquistas">
                        <button type="button" class="pq-filtro" data-filtro="todas" aria-pressed="true">Todas <b><?= $total ?></b></button>
                        <button type="button" class="pq-filtro" data-filtro="ok" aria-pressed="false">Desbloqueadas <b><?= $desbloqueadas ?></b></button>
                        <button type="button" class="pq-filtro" data-filtro="off" aria-pressed="false">Bloqueadas <b><?= $faltam ?></b></button>
                    </div>

                    <div class="pq-lista">
                        <?php foreach ($conquistas as $c):
                            $ok = (int) $c['desbloqueada'] === 1;
                            $data = $c['desbloqueada_em'];
                            $dataFmt = ($ok && $data && strtotime($data) !== false) ? date('d/m/Y', strtotime($data)) : null;
                            ?>
                            <article class="pq-item <?= $ok ? 'ok' : 'off' ?>" data-estado="<?= $ok ? 'ok' : 'off' ?>">
                                <div class="pq-item-icone">
                                    <span class="pq-medalha grande<?= $ok ? '' : ' off' ?>"><?= icone_conquista((string) $c['criterio']) ?></span>
                                    <?php if (!$ok): ?><span class="pq-cadeado"><?= pq_icone('cadeado') ?></span><?php endif; ?>
                                </div>
                                <div class="pq-item-texto">
                                    <h2>
                                        <?= conquistas_e($c['nome']) ?>
                                        <?php if ($ok && conquista_recente($data)): ?><span class="pq-nova">NOVA</span><?php endif; ?>
                                    </h2>
                                    <p><?= conquistas_e($c['descricao']) ?></p>
                                </div>
                                <div class="pq-estado">
                                    <?php if ($ok): ?>
                                        <b>Desbloqueada</b>
                                        <?php if ($dataFmt): ?><small>em <?= conquistas_e($dataFmt) ?></small><?php endif; ?>
                                    <?php else: ?>
                                        <b>Bloqueada</b>
                                    <?php endif; ?>
                                </div>
                            </article>
                        <?php endforeach; ?>
                        <p class="pq-vazio" id="pq-filtro-vazio" hidden>Nenhuma conquista nesta categoria ainda.</p>
                    </div>
                </section>

                <!-- ===== LATERAL ===== -->
                <aside class="pq-lateral-cq">
                    <section class="pq-janela pq-objetivo" aria-labelledby="pq-obj">
                        <h2 class="pq-titulo pq-titulo-peq" id="pq-obj">Próximo objetivo</h2>
                        <?php if ($proxima): ?>
                            <div class="pq-objetivo-corpo">
                                <span class="pq-medalha enorme off"><?= icone_conquista((string) $proxima['criterio']) ?></span>
                                <h3><?= conquistas_e($proxima['nome']) ?></h3>
                                <p><?= conquistas_e($proxima['descricao']) ?></p>
                            </div>
                        <?php else: ?>
                            <p class="pq-objetivo-fim">Coleção completa. Você desbloqueou todas as medalhas disponíveis.</p>
                        <?php endif; ?>
                    </section>

                    <section class="pq-janela pq-colecao" aria-labelledby="pq-col">
                        <div class="pq-titulo-linha">
                            <h2 class="pq-titulo pq-titulo-peq" id="pq-col">Coleção</h2>
                            <strong class="pq-contador"><?= $desbloqueadas ?>/<?= $total ?></strong>
                        </div>
                        <ul class="pq-slots">
                            <?php foreach ($conquistas as $c): $ok = (int) $c['desbloqueada'] === 1; ?>
                                <li class="<?= $ok ? 'ok' : 'off' ?>" title="<?= conquistas_e($c['nome']) ?>">
                                    <span class="pq-medalha<?= $ok ? '' : ' off' ?>"><?= icone_conquista((string) $c['criterio']) ?></span>
                                </li>
                            <?php endforeach; ?>
                        </ul>
                    </section>
                </aside>
            </div>
        <?php endif; ?>
    </main>

    <script>
        (function () {
            var botoes = document.querySelectorAll('.pq-filtro');
            var itens = document.querySelectorAll('.pq-item');
            var vazio = document.getElementById('pq-filtro-vazio');
            if (!botoes.length) return;
            botoes.forEach(function (b) {
                b.addEventListener('click', function () {
                    var f = b.getAttribute('data-filtro'), n = 0;
                    botoes.forEach(function (x) { x.setAttribute('aria-pressed', x === b ? 'true' : 'false'); });
                    itens.forEach(function (c) {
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