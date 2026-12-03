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
conceder_conquistas($conexao, $uid);

function perfil_e($valor): string
{
    return htmlspecialchars((string) ($valor ?? ''), ENT_QUOTES, 'UTF-8');
}

/**
 * Personagem em pixel art (SVG). A cor da capa vem do nome de usuário,
 * então cada jogador tem o seu, e é sempre a mesma.
 */
function perfil_avatar(string $semente): string
{
    static $grade = [
        '....HHHH....',
        '...HHHHHH...',
        '..HHHHHHHH..',
        '..HSSSSSSH..',
        '..HSESSESH..',
        '..HSSSSSSH..',
        '..HHSSSSHH..',
        '...HHHHHH...',
        '..CCCCCCCC..',
        '.CCCCCCCCCC.',
        '.CCCBBBBCCC.',
        '.CCCCCCCCCC.',
        '..LL....LL..',
        '..LL....LL..',
    ];
    $paletas = [
        ['#8b5cf6', '#5b3bc4'],
        ['#4ade80', '#23a05a'],
        ['#60a5fa', '#2f6fcf'],
        ['#ff7ac6', '#c94a98'],
        ['#f59e0b', '#b36f05'],
    ];
    [$capuz, $capa] = $paletas[abs(crc32($semente)) % count($paletas)];
    $cores = ['H' => $capuz, 'C' => $capa, 'S' => '#140a2a', 'E' => '#ffe19a', 'B' => '#ffe19a', 'L' => '#2a1a4a'];

    $rects = '';
    foreach ($grade as $y => $linha) {
        $x = 0;
        $n = strlen($linha);
        while ($x < $n) {
            $ch = $linha[$x];
            if ($ch === '.') {
                $x++;
                continue;
            }
            $ini = $x;
            while ($x < $n && $linha[$x] === $ch) {
                $x++;
            }
            $rects .= '<rect x="' . $ini . '" y="' . $y . '" width="' . ($x - $ini) . '" height="1" fill="' . $cores[$ch] . '"/>';
        }
    }

    return '<svg class="pq-sprite" viewBox="0 0 12 14" shape-rendering="crispEdges" aria-hidden="true" focusable="false">'
        . $rects . '</svg>';
}

$st = $conexao->prepare('SELECT nome, usuario, xp, criado_em FROM usuarios WHERE id = ? LIMIT 1');
$st->execute([$uid]);
$usuario = $st->fetch(PDO::FETCH_ASSOC);
if (!$usuario) {
    session_destroy();
    header('Location: login.php');
    exit;
}

/* ---------- nível e rank ---------- */
$xp = (int) $usuario['xp'];
$xpPorNivel = 100;
$nivel = intdiv($xp, $xpPorNivel) + 1;
$xpNoNivel = $xp % $xpPorNivel;
$pctNivel = (int) floor($xpNoNivel * 100 / $xpPorNivel);
$ranks = ['Novato', 'Aprendiz', 'Explorador', 'Veterano', 'Mestre'];
$idxRank = min($nivel - 1, count($ranks) - 1);
$rank = $ranks[$idxRank];

/* ---------- progresso geral ---------- */
$st = $conexao->prepare(
    "SELECT
        (SELECT COUNT(*) FROM exercicios e INNER JOIN aulas a ON a.id = e.aula_id
         WHERE e.ativo = 1 AND a.publicada = 1) AS total_exercicios,
        (SELECT COUNT(*) FROM progresso p INNER JOIN exercicios e ON e.id = p.exercicio_id
         INNER JOIN aulas a ON a.id = e.aula_id
         WHERE p.usuario_id = ? AND p.concluido = 1 AND e.ativo = 1 AND a.publicada = 1) AS exercicios_feitos,
        (SELECT COUNT(*) FROM questoes q INNER JOIN aulas a ON a.id = q.aula_id
         WHERE q.ativa = 1 AND a.publicada = 1) AS total_questoes,
        (SELECT COUNT(*) FROM progresso_questoes pq INNER JOIN questoes q ON q.id = pq.questao_id
         INNER JOIN aulas a ON a.id = q.aula_id
         WHERE pq.usuario_id = ? AND q.ativa = 1 AND a.publicada = 1) AS questoes_feitas,
        (SELECT COUNT(*) FROM missoes m WHERE m.ativa = 1) AS total_missoes,
        (SELECT COUNT(*) FROM progresso p INNER JOIN missoes m ON m.id = p.missao_id
         WHERE p.usuario_id = ? AND p.concluido = 1 AND m.ativa = 1) AS missoes_feitas"
);
$st->execute([$uid, $uid, $uid]);
$e = $st->fetch(PDO::FETCH_ASSOC) ?: [];

$totalAtiv = (int) ($e['total_exercicios'] ?? 0) + (int) ($e['total_questoes'] ?? 0);
$feitasAtiv = (int) ($e['exercicios_feitos'] ?? 0) + (int) ($e['questoes_feitas'] ?? 0);
$pctGeral = $totalAtiv > 0 ? min(100, (int) floor($feitasAtiv * 100 / $totalAtiv)) : 0;
$totalMiss = (int) ($e['total_missoes'] ?? 0);
$feitasMiss = (int) ($e['missoes_feitas'] ?? 0);

/* ---------- regiões ---------- */
$st = $conexao->prepare(
    "SELECT r.id, r.nome, r.ordem,
        (SELECT COUNT(*) FROM aulas a INNER JOIN exercicios e ON e.aula_id = a.id
         WHERE a.regiao_id = r.id AND a.publicada = 1 AND e.ativo = 1) +
        (SELECT COUNT(*) FROM aulas a INNER JOIN questoes q ON q.aula_id = a.id
         WHERE a.regiao_id = r.id AND a.publicada = 1 AND q.ativa = 1) AS total,
        (SELECT COUNT(*) FROM progresso p INNER JOIN exercicios e ON e.id = p.exercicio_id
         INNER JOIN aulas a ON a.id = e.aula_id
         WHERE a.regiao_id = r.id AND a.publicada = 1 AND e.ativo = 1
           AND p.usuario_id = ? AND p.concluido = 1) +
        (SELECT COUNT(*) FROM progresso_questoes pq INNER JOIN questoes q ON q.id = pq.questao_id
         INNER JOIN aulas a ON a.id = q.aula_id
         WHERE a.regiao_id = r.id AND a.publicada = 1 AND q.ativa = 1
           AND pq.usuario_id = ?) AS feitos
     FROM regioes r WHERE r.ativa = 1 ORDER BY r.ordem"
);
$st->execute([$uid, $uid]);
$regioes = $st->fetchAll(PDO::FETCH_ASSOC);

/* ---------- conquistas ---------- */
$conquistas = lista_conquistas($conexao, $uid);
$totalConq = count($conquistas);
$okConq = count(array_filter($conquistas, static fn($c) => (int) $c['desbloqueada'] === 1));
$proxima = null;
foreach ($conquistas as $c) {
    if ((int) $c['desbloqueada'] !== 1) {
        $proxima = $c;
        break;
    }
}

/* ---------- textos ---------- */
$nome = trim((string) $usuario['nome']) !== '' ? $usuario['nome'] : $usuario['usuario'];
$desde = $usuario['criado_em'] ? date('d/m/Y', strtotime($usuario['criado_em'])) : '—';
$inicial = mb_strtoupper(mb_substr($nome, 0, 1));

if ($totalAtiv > 0 && $pctGeral >= 100) {
    $mensagem = 'Você concluiu tudo o que está disponível. Aguarde as próximas regiões!';
} elseif ($xp === 0) {
    $mensagem = 'Sua aventura começa agora. Resolva o primeiro exercício e ganhe seus primeiros XP.';
} elseif ($pctGeral >= 50) {
    $mensagem = 'Mais da metade do caminho feita. Falta pouco para dominar a lógica.';
} else {
    $mensagem = 'Bom ritmo. Cada exercício resolvido te deixa mais perto do próximo nível.';
}
$textoBotao = $xp === 0 ? 'Começar minha jornada' : 'Continuar aprendendo';
?>
<!DOCTYPE html>
<html lang="pt-br">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PIXEL QUEST | Meu Perfil</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/perfil.css?v=<?= (int) @filemtime(__DIR__ . '/css/perfil.css') ?>">
</head>

<body class="pagina-dashboard pagina-perfil">
    <?php pq_nav('perfil', $inicial); ?>

    <main class="pq-pagina">
        <div class="pq-colunas">

            <!-- ===== JANELA: PERSONAGEM ===== -->
            <section class="pq-janela pq-personagem" aria-labelledby="pq-nome">
                <span class="pq-etiqueta">PERSONAGEM</span>

                <div class="pq-retrato">
                    <div class="pq-moldura"><?= perfil_avatar((string) $usuario['usuario']) ?></div>
                    <span class="pq-nivel" aria-label="Nível <?= $nivel ?>"><b><small>NV</small><?= $nivel ?></b></span>
                </div>

                <p class="pq-classe">« <?= perfil_e($rank) ?> »</p>
                <h1 id="pq-nome"><?= perfil_e($nome) ?></h1>
                <p class="pq-meta">@<?= perfil_e($usuario['usuario']) ?> · jogando desde <?= perfil_e($desde) ?></p>

                <div class="pq-ornamento" aria-hidden="true"><i></i></div>

                <div class="pq-exp">
                    <div class="pq-exp-linha">
                        <span>EXP</span>
                        <strong><?= $xpNoNivel ?> / <?= $xpPorNivel ?></strong>
                    </div>
                    <div class="pq-barra" style="--v: <?= $pctNivel ?>%" role="progressbar"
                        aria-label="Progresso para o nível <?= $nivel + 1 ?>" aria-valuemin="0" aria-valuemax="100"
                        aria-valuenow="<?= $pctNivel ?>"><span></span></div>
                    <p class="pq-exp-nota">Faltam <b><?= $xpPorNivel - $xpNoNivel ?> XP</b> para o nível <?= $nivel + 1 ?></p>
                </div>

                <h2 class="pq-titulo pq-titulo-peq">Atributos</h2>
                <dl class="pq-atributos">
                    <div>
                        <dt><?= pq_icone('raio') ?>XP total</dt>
                        <dd><?= number_format($xp, 0, ',', '.') ?></dd>
                    </div>
                    <div>
                        <dt><?= pq_icone('livro') ?>Atividades</dt>
                        <dd><?= $feitasAtiv ?><i>/<?= $totalAtiv ?></i></dd>
                    </div>
                    <div>
                        <dt><?= pq_icone('bandeira') ?>Missões</dt>
                        <dd><?= $feitasMiss ?><i>/<?= $totalMiss ?></i></dd>
                    </div>
                    <div>
                        <dt><?= pq_icone('taca') ?>Conquistas</dt>
                        <dd><?= $okConq ?><i>/<?= $totalConq ?></i></dd>
                    </div>
                </dl>

                <a href="regioes.php" class="pq-botao"><?= perfil_e($textoBotao) ?></a>
            </section>

            <!-- ===== COLUNA DA DIREITA ===== -->
            <div class="pq-direita">

                <div class="pq-dialogo" role="note">
                    <span class="pq-dialogo-ico"><?= pq_icone('gema') ?></span>
                    <div>
                        <b>CRISTAL GUIA</b>
                        <p><?= perfil_e($mensagem) ?></p>
                    </div>
                </div>

                <!-- ===== JANELA COM ABAS ===== -->
                <section class="pq-janela pq-abas-janela" aria-label="Diário do aventureiro">
                    <div class="pq-abas" role="tablist" aria-label="Seções do perfil">
                        <button type="button" class="pq-aba" role="tab" id="aba-jornada" aria-controls="painel-jornada"
                            aria-selected="true">Jornada</button>
                        <button type="button" class="pq-aba" role="tab" id="aba-ranks" aria-controls="painel-ranks"
                            aria-selected="false" tabindex="-1">Ranks</button>
                        <button type="button" class="pq-aba" role="tab" id="aba-trofeus" aria-controls="painel-trofeus"
                            aria-selected="false" tabindex="-1">Troféus</button>
                    </div>

                    <!-- JORNADA -->
                    <div class="pq-painel" role="tabpanel" id="painel-jornada" aria-labelledby="aba-jornada">
                        <div class="pq-titulo-linha">
                            <div>
                                <h2 class="pq-titulo">Jornada por região</h2>
                                <p class="pq-sub">Exercícios e questões concluídos em cada região.</p>
                            </div>
                            <strong class="pq-pct"><?= $pctGeral ?>%</strong>
                        </div>

                        <ol class="pq-regioes">
                            <?php foreach ($regioes as $r):
                                $t = (int) $r['total'];
                                $f = (int) $r['feitos'];
                                $p = $t > 0 ? min(100, (int) floor($f * 100 / $t)) : 0;
                                $ord = (int) $r['ordem'];
                                $tema = ($ord >= 1 && $ord <= 4) ? $ord : 1;
                                $classe = 'pq-regiao r' . $tema . ($t === 0 ? ' vazia' : '') . ($t > 0 && $p === 100 ? ' completa' : '');
                                ?>
                                <li class="<?= $classe ?>">
                                    <span class="pq-regiao-num" aria-hidden="true"><b><?= $ord ?></b></span>
                                    <div class="pq-regiao-corpo">
                                        <div class="pq-regiao-topo">
                                            <h3><?= perfil_e($r['nome']) ?></h3>
                                            <?php if ($t === 0): ?>
                                                <span class="pq-selo">Em breve</span>
                                            <?php elseif ($p === 100): ?>
                                                <span class="pq-selo ok">Concluída</span>
                                            <?php else: ?>
                                                <span class="pq-regiao-status"><?= $f ?> de <?= $t ?> (<?= $p ?>%)</span>
                                            <?php endif; ?>
                                        </div>
                                        <div class="pq-barra fina" style="--v: <?= $p ?>%" role="progressbar"
                                            aria-label="Progresso em <?= perfil_e($r['nome']) ?>" aria-valuemin="0"
                                            aria-valuemax="100" aria-valuenow="<?= $p ?>"><span></span></div>
                                    </div>
                                </li>
                            <?php endforeach; ?>
                        </ol>
                    </div>

                    <!-- RANKS -->
                    <div class="pq-painel" role="tabpanel" id="painel-ranks" aria-labelledby="aba-ranks">
                        <h2 class="pq-titulo">Sua escalada</h2>
                        <p class="pq-sub">Cada 100 XP é um nível novo. O rank muda conforme você evolui.</p>
                        <ol class="pq-ranks">
                            <?php foreach ($ranks as $i => $nomeRank):
                                $cls = $i < $idxRank ? 'feito' : ($i === $idxRank ? 'atual' : '');
                                ?>
                                <li class="<?= $cls ?>"<?= $cls === 'atual' ? ' aria-current="step"' : '' ?>>
                                    <span class="pq-rank-ponto"><b><?= $i + 1 ?></b></span>
                                    <strong><?= perfil_e($nomeRank) ?></strong>
                                    <small>Nível <?= $i + 1 ?><?= $i === count($ranks) - 1 ? '+' : '' ?></small>
                                </li>
                            <?php endforeach; ?>
                        </ol>
                    </div>

                    <!-- TROFÉUS -->
                    <div class="pq-painel" role="tabpanel" id="painel-trofeus" aria-labelledby="aba-trofeus">
                        <div class="pq-titulo-linha">
                            <h2 class="pq-titulo">Troféus</h2>
                            <strong class="pq-contador"><?= $okConq ?>/<?= $totalConq ?></strong>
                        </div>

                        <div class="pq-proxima">
                            <?php if ($proxima): ?>
                                <span class="pq-medalha grande off"><?= icone_conquista((string) $proxima['criterio']) ?></span>
                                <div>
                                    <small>PRÓXIMO OBJETIVO</small>
                                    <h3><?= perfil_e($proxima['nome']) ?></h3>
                                    <p><?= perfil_e($proxima['descricao']) ?></p>
                                </div>
                            <?php elseif ($totalConq > 0): ?>
                                <div>
                                    <small>COLEÇÃO COMPLETA</small>
                                    <p>Você desbloqueou todas as conquistas disponíveis.</p>
                                </div>
                            <?php else: ?>
                                <div>
                                    <p>As conquistas ainda não foram cadastradas no jogo.</p>
                                </div>
                            <?php endif; ?>
                        </div>

                        <?php if ($conquistas): ?>
                            <ul class="pq-slots">
                                <?php foreach ($conquistas as $c): $ok = (int) $c['desbloqueada'] === 1; ?>
                                    <li class="<?= $ok ? 'ok' : 'off' ?>">
                                        <span class="pq-medalha<?= $ok ? '' : ' off' ?>"><?= icone_conquista((string) $c['criterio']) ?></span>
                                        <b><?= perfil_e($c['nome']) ?></b>
                                    </li>
                                <?php endforeach; ?>
                            </ul>
                        <?php endif; ?>

                        <a class="pq-link" href="conquistas.php">Abrir todas as conquistas</a>
                    </div>
                </section>
            </div>
        </div>
    </main>

    <script>
        (function () {
            var janela = document.querySelector('.pq-abas-janela');
            if (!janela) return;
            var abas = janela.querySelectorAll('[role="tab"]');
            var paineis = janela.querySelectorAll('[role="tabpanel"]');

            function ativar(aba) {
                abas.forEach(function (a) {
                    var on = a === aba;
                    a.setAttribute('aria-selected', on ? 'true' : 'false');
                    a.tabIndex = on ? 0 : -1;
                });
                paineis.forEach(function (p) { p.hidden = p.id !== aba.getAttribute('aria-controls'); });
            }

            abas.forEach(function (aba, i) {
                aba.addEventListener('click', function () { ativar(aba); });
                aba.addEventListener('keydown', function (ev) {
                    var d = ev.key === 'ArrowRight' ? 1 : ev.key === 'ArrowLeft' ? -1 : 0;
                    if (!d) return;
                    var prox = abas[(i + d + abas.length) % abas.length];
                    prox.focus();
                    ativar(prox);
                });
            });

            janela.classList.add('js');
            ativar(abas[0]);
        })();
    </script>
</body>

</html>