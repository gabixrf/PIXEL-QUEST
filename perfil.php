<?php
session_start();
require_once __DIR__ . '/conexao.php';
require_once __DIR__ . '/includes/gamificacao.php';

if (!isset($_SESSION['usuario_id'])) {
    header('Location: login.php');
    exit;
}

$uid = (int) $_SESSION['usuario_id'];
$novasConquistas = conceder_conquistas($conexao, $uid);

function perfil_e($valor): string
{
    return htmlspecialchars((string) ($valor ?? ''), ENT_QUOTES, 'UTF-8');
}

// Dados básicos e XP são lidos do banco, não apenas da sessão.
$st = $conexao->prepare(
    'SELECT nome, usuario, email, xp, criado_em FROM usuarios WHERE id = ? LIMIT 1'
);
$st->execute([$uid]);
$usuario = $st->fetch(PDO::FETCH_ASSOC);
if (!$usuario) {
    session_destroy();
    header('Location: login.php');
    exit;
}

$xp = (int) $usuario['xp'];
// Regra inicial de níveis: cada 100 XP completos avançam um nível.
$xpPorNivel = 100;
$nivel = intdiv($xp, $xpPorNivel) + 1;
$xpNoNivel = $xp % $xpPorNivel;
$pctNivel = (int) floor(($xpNoNivel / $xpPorNivel) * 100);

// Atividades gerais: exercícios de código + questões teóricas.
$st = $conexao->prepare(
    "SELECT
        (SELECT COUNT(*) FROM exercicios e
         INNER JOIN aulas a ON a.id = e.aula_id
         WHERE e.ativo = 1 AND a.publicada = 1) AS total_exercicios,
        (SELECT COUNT(*) FROM progresso p
         INNER JOIN exercicios e ON e.id = p.exercicio_id
         INNER JOIN aulas a ON a.id = e.aula_id
         WHERE p.usuario_id = ? AND p.concluido = 1
           AND e.ativo = 1 AND a.publicada = 1) AS exercicios_feitos,
        (SELECT COUNT(*) FROM questoes q
         INNER JOIN aulas a ON a.id = q.aula_id
         WHERE q.ativa = 1 AND a.publicada = 1) AS total_questoes,
        (SELECT COUNT(*) FROM progresso_questoes pq
         INNER JOIN questoes q ON q.id = pq.questao_id
         INNER JOIN aulas a ON a.id = q.aula_id
         WHERE pq.usuario_id = ? AND q.ativa = 1 AND a.publicada = 1) AS questoes_feitas,
        (SELECT COUNT(*) FROM missoes m
         WHERE m.ativa = 1) AS total_missoes,
        (SELECT COUNT(*) FROM progresso p
         INNER JOIN missoes m ON m.id = p.missao_id
         WHERE p.usuario_id = ? AND p.concluido = 1 AND m.ativa = 1) AS missoes_feitas"
);
$st->execute([$uid, $uid, $uid]);
$estatisticas = $st->fetch(PDO::FETCH_ASSOC) ?: [];
$totalAtividades = (int) ($estatisticas['total_exercicios'] ?? 0) + (int) ($estatisticas['total_questoes'] ?? 0);
$atividadesFeitas = (int) ($estatisticas['exercicios_feitos'] ?? 0) + (int) ($estatisticas['questoes_feitas'] ?? 0);
$pctAtividades = $totalAtividades > 0 ? min(100, (int) floor($atividadesFeitas * 100 / $totalAtividades)) : 0;

// Progresso regional segue a mesma regra usada na tela de regiões: exercícios + questões.
$st = $conexao->prepare(
    "SELECT r.id, r.nome, r.ordem,
        (SELECT COUNT(*) FROM aulas a
         INNER JOIN exercicios e ON e.aula_id = a.id
         WHERE a.regiao_id = r.id AND a.publicada = 1 AND e.ativo = 1) +
        (SELECT COUNT(*) FROM aulas a
         INNER JOIN questoes q ON q.aula_id = a.id
         WHERE a.regiao_id = r.id AND a.publicada = 1 AND q.ativa = 1) AS total,
        (SELECT COUNT(*) FROM progresso p
         INNER JOIN exercicios e ON e.id = p.exercicio_id
         INNER JOIN aulas a ON a.id = e.aula_id
         WHERE a.regiao_id = r.id AND a.publicada = 1 AND e.ativo = 1
           AND p.usuario_id = ? AND p.concluido = 1) +
        (SELECT COUNT(*) FROM progresso_questoes pq
         INNER JOIN questoes q ON q.id = pq.questao_id
         INNER JOIN aulas a ON a.id = q.aula_id
         WHERE a.regiao_id = r.id AND a.publicada = 1 AND q.ativa = 1
           AND pq.usuario_id = ?) AS feitos
     FROM regioes r WHERE r.ativa = 1 ORDER BY r.ordem"
);
$st->execute([$uid, $uid]);
$regioes = $st->fetchAll(PDO::FETCH_ASSOC);

$st = $conexao->prepare('SELECT COUNT(*) FROM usuario_conquistas WHERE usuario_id = ?');
$st->execute([$uid]);
$totalConquistas = (int) $st->fetchColumn();
$st = $conexao->query('SELECT COUNT(*) FROM conquistas');
$catalogoConquistas = (int) $st->fetchColumn();

$nomeExibicao = trim((string) $usuario['nome']) !== '' ? $usuario['nome'] : $usuario['usuario'];
$dataCadastro = $usuario['criado_em'] ? date('d/m/Y', strtotime($usuario['criado_em'])) : '—';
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
    <header class="cabecalho-dashboard">
        <h2>PIXEL QUEST</h2>
        <nav>
            <?php if (($_SESSION['tipo'] ?? '') === 'admin'): ?><a href="admin/index.php">Admin</a><?php endif; ?>
            <a href="dashboard.php">Início</a>
            <a href="regioes.php">Regiões</a>
            <a href="perfil.php" class="ativo" aria-current="page">Perfil</a>
            <a href="conquistas.php">Conquistas</a>
            <a href="logout.php">Sair</a>
        </nav>
    </header>
    <main class="pf-conteudo">
        <section class="pf-hero">
            <div class="pf-avatar" aria-hidden="true">
                <span><?= perfil_e(mb_strtoupper(mb_substr($nomeExibicao, 0, 1))) ?></span></div>
            <div class="pf-identidade">
                <p class="pf-etiqueta">REGISTRO DO AVENTUREIRO</p>
                <h1><?= perfil_e($nomeExibicao) ?></h1>
                <p class="pf-usuario">@<?= perfil_e($usuario['usuario']) ?> <span>•</span> Aventureiro desde
                    <?= perfil_e($dataCadastro) ?></p>
            </div>
            <div class="pf-nivel">
                <span>NÍVEL</span><strong><?= $nivel ?></strong><small><?= number_format($xp, 0, ',', '.') ?> XP
                    total</small></div>
        </section>

        <section class="pf-xp painel-pf" aria-labelledby="pf-xp-titulo">
            <div class="pf-titulo-linha">
                <div>
                    <p class="pf-etiqueta">EVOLUÇÃO</p>
                    <h2 id="pf-xp-titulo">Experiência</h2>
                </div><strong><?= $xpNoNivel ?> <small>/ <?= $xpPorNivel ?> XP</small></strong>
            </div>
            <div class="pf-barra" role="progressbar" aria-label="Progresso para o próximo nível" aria-valuemin="0"
                aria-valuemax="100" aria-valuenow="<?= $pctNivel ?>"><span style="width: <?= $pctNivel ?>%"></span>
            </div>
            <p class="pf-ajuda">Faltam <?= $xpPorNivel - $xpNoNivel ?> XP para alcançar o nível <?= $nivel + 1 ?>.</p>
        </section>

        <section class="pf-estatisticas" aria-label="Estatísticas do jogador">
            <article class="pf-stat"><span
                    class="pf-stat-icone">✦</span><strong><?= number_format($xp, 0, ',', '.') ?></strong><small>XP
                    acumulado</small></article>
            <article class="pf-stat"><span
                    class="pf-stat-icone">⌘</span><strong><?= $atividadesFeitas ?>/<?= $totalAtividades ?></strong><small>Atividades
                    concluídas</small></article>
            <article class="pf-stat"><span
                    class="pf-stat-icone">⚑</span><strong><?= (int) ($estatisticas['missoes_feitas'] ?? 0) ?>/<?= (int) ($estatisticas['total_missoes'] ?? 0) ?></strong><small>Missões
                    concluídas</small></article>
            <article class="pf-stat"><span
                    class="pf-stat-icone">◆</span><strong><?= $totalConquistas ?>/<?= $catalogoConquistas ?></strong><small>Conquistas
                    obtidas</small></article>
        </section>

        <section class="pf-progresso painel-pf">
            <div class="pf-titulo-linha">
                <div>
                    <p class="pf-etiqueta">SUA JORNADA</p>
                    <h2>Progresso por região</h2>
                </div><strong><?= $pctAtividades ?>%</strong>
            </div>
            <div class="pf-barra pf-barra-geral" role="progressbar" aria-label="Progresso geral das atividades"
                aria-valuemin="0" aria-valuemax="100" aria-valuenow="<?= $pctAtividades ?>"><span
                    style="width: <?= $pctAtividades ?>%"></span></div>
            <div class="pf-regioes">
                <?php foreach ($regioes as $regiao):
                    $total = (int) $regiao['total'];
                    $feitos = (int) $regiao['feitos'];
                    $pct = $total > 0 ? min(100, (int) floor($feitos * 100 / $total)) : 0;
                    ?>
                    <article class="pf-regiao">
                        <div class="pf-regiao-topo">
                            <h3><?= perfil_e($regiao['nome']) ?></h3><span><?= $feitos ?> / <?= $total ?></span>
                        </div>
                        <div class="pf-barra" role="progressbar" aria-label="Progresso em <?= perfil_e($regiao['nome']) ?>"
                            aria-valuemin="0" aria-valuemax="100" aria-valuenow="<?= $pct ?>"><span
                                style="width: <?= $pct ?>%"></span></div>
                        <small><?= $total === 0 ? 'Atividades em preparação' : ($pct === 100 ? 'Região concluída!' : $pct . '% concluído') ?></small>
                    </article>
                <?php endforeach; ?>
            </div>
        </section>

        <section class="pf-acoes">
            <a href="conquistas.php" class="pf-botao">Ver minhas conquistas <span>→</span></a>
            <a href="regioes.php" class="pf-link">Continuar aprendendo</a>
        </section>
    </main>
</body>

</html>