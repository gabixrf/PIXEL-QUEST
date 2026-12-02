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
$pctMiss = $totalMiss > 0 ? min(100, (int) floor($feitasMiss * 100 / $totalMiss)) : 0;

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
$pctConq = $totalConq > 0 ? (int) floor($okConq * 100 / $totalConq) : 0;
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
    <link rel="stylesheet" href="css/perfil.css">
</head>

<body class="pagina-dashboard pagina-perfil">
   <?php pq_nav('perfil', $inicial); ?>

    <main class="pq-pagina">

        <!-- HERÓI: quem é o jogador e quanto falta para o próximo nível -->
        <section class="pq-hero" aria-labelledby="pq-nome">
            <div class="pq-hero-topo">
                <div class="pq-avatar" aria-hidden="true">
                    <?= perfil_e($inicial) ?>
                    <span class="pq-lv">NV <?= $nivel ?></span>
                </div>

                <div class="pq-hero-texto">
                    <h1 id="pq-nome"><?= perfil_e($nome) ?></h1>
                    <p class="pq-meta">
                        <span>@<?= perfil_e($usuario['usuario']) ?></span>
                        <span>jogando desde <?= perfil_e($desde) ?></span>
                    </p>
                    <p class="pq-mensagem"><?= perfil_e($mensagem) ?></p>
                </div>

                <a href="regioes.php" class="pq-botao"><?= perfil_e($textoBotao) ?></a>
            </div>

            <div class="pq-xp">
                <div class="pq-xp-linha">
                    <span class="pq-xp-rank"><?= perfil_e($rank) ?></span>
                    <strong><?= $xpNoNivel ?> de <?= $xpPorNivel ?> XP</strong>
                </div>
                <div class="pq-barra pq-barra-xp" style="--n: 10; --v: <?= $pctNivel ?>%" role="progressbar"
                    aria-label="Progresso para o nível <?= $nivel + 1 ?>" aria-valuemin="0" aria-valuemax="100"
                    aria-valuenow="<?= $pctNivel ?>"><span></span></div>
                <p class="pq-xp-nota">
                    Faltam <b><?= $xpPorNivel - $xpNoNivel ?> XP</b> para o nível <?= $nivel + 1 ?>.
                    Total acumulado: <?= number_format($xp, 0, ',', '.') ?> XP.
                </p>
            </div>
        </section>

        <!-- NÚMEROS: faixa única, sem caixas repetidas -->
        <section class="pq-faixa" aria-label="Estatísticas">
            <div class="pq-num">
                <span class="pq-num-rotulo"><?= pq_icone('raio') ?>XP total</span>
                <strong><?= number_format($xp, 0, ',', '.') ?></strong>
                <small>Nível <?= $nivel ?></small>
            </div>
            <div class="pq-num">
                <span class="pq-num-rotulo"><?= pq_icone('livro') ?>Atividades</span>
                <strong><?= $feitasAtiv ?><i>/<?= $totalAtiv ?></i></strong>
                <div class="pq-barra fina" style="--v: <?= $pctGeral ?>%"><span></span></div>
            </div>
            <div class="pq-num">
                <span class="pq-num-rotulo"><?= pq_icone('bandeira') ?>Missões</span>
                <strong><?= $feitasMiss ?><i>/<?= $totalMiss ?></i></strong>
                <div class="pq-barra fina" style="--v: <?= $pctMiss ?>%"><span></span></div>
            </div>
            <div class="pq-num">
                <span class="pq-num-rotulo"><?= pq_icone('taca') ?>Conquistas</span>
                <strong><?= $okConq ?><i>/<?= $totalConq ?></i></strong>
                <div class="pq-barra fina" style="--v: <?= $pctConq ?>%"><span></span></div>
            </div>
        </section>

        <div class="pq-colunas">
            <div class="pq-principal">

                <!-- JORNADA -->
                <section aria-labelledby="pq-j">
                    <div class="pq-titulo-linha">
                        <div>
                            <h2 class="pq-titulo" id="pq-j">Jornada por região</h2>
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
                                <span class="pq-regiao-num" aria-hidden="true"><?= $ord ?></span>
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
                                    <div class="pq-barra" style="--v: <?= $p ?>%" role="progressbar"
                                        aria-label="Progresso em <?= perfil_e($r['nome']) ?>" aria-valuemin="0"
                                        aria-valuemax="100" aria-valuenow="<?= $p ?>"><span></span></div>
                                </div>
                            </li>
                        <?php endforeach; ?>
                    </ol>
                </section>

                <!-- RANKS -->
                <section aria-labelledby="pq-rk">
                    <h2 class="pq-titulo" id="pq-rk">Sua escalada</h2>
                    <p class="pq-sub">Cada 100 XP é um nível novo. Os ranks mudam conforme você evolui.</p>
                    <ol class="pq-ranks">
                        <?php foreach ($ranks as $i => $nomeRank):
                            $cls = $i < $idxRank ? 'feito' : ($i === $idxRank ? 'atual' : '');
                            ?>
                            <li class="<?= $cls ?>"<?= $cls === 'atual' ? ' aria-current="step"' : '' ?>>
                                <span class="pq-rank-ponto"><?= $i + 1 ?></span>
                                <b><?= perfil_e($nomeRank) ?></b>
                            </li>
                        <?php endforeach; ?>
                    </ol>
                </section>
            </div>

            <aside class="pq-lateral">

                <!-- PRÓXIMA CONQUISTA -->
                <section class="pq-proxima" aria-labelledby="pq-p">
                    <h2 class="pq-titulo" id="pq-p">Próxima conquista</h2>
                    <?php if ($proxima): ?>
                        <div class="pq-proxima-corpo">
                            <div class="pq-medalha grande"><?= icone_conquista((string) $proxima['criterio']) ?></div>
                            <div>
                                <h3><?= perfil_e($proxima['nome']) ?></h3>
                                <p><?= perfil_e($proxima['descricao']) ?></p>
                            </div>
                        </div>
                    <?php elseif ($totalConq > 0): ?>
                        <p class="pq-proxima-fim">Coleção completa. Você desbloqueou todas as conquistas disponíveis.</p>
                    <?php else: ?>
                        <p class="pq-proxima-fim">As conquistas ainda não foram cadastradas no jogo.</p>
                    <?php endif; ?>
                    <a class="pq-link" href="conquistas.php">Ver todas as conquistas</a>
                </section>

                <!-- VITRINE -->
                <section class="pq-vitrine" aria-labelledby="pq-t">
                    <div class="pq-titulo-linha">
                        <h2 class="pq-titulo" id="pq-t">Troféus</h2>
                        <strong class="pq-contador"><?= $okConq ?>/<?= $totalConq ?></strong>
                    </div>
                    <ul class="pq-trofeus">
                        <?php foreach ($conquistas as $c): $ok = (int) $c['desbloqueada'] === 1; ?>
                            <li class="<?= $ok ? 'ok' : 'off' ?>">
                                <span class="pq-medalha<?= $ok ? '' : ' off' ?>"><?= icone_conquista((string) $c['criterio']) ?></span>
                                <div>
                                    <b><?= perfil_e($c['nome']) ?></b>
                                    <small><?= $ok ? 'Desbloqueada' : 'Bloqueada' ?></small>
                                </div>
                            </li>
                        <?php endforeach; ?>
                    </ul>
                </section>
            </aside>
        </div>
    </main>
</body>

</html>