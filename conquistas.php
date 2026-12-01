<?php
session_start();
require_once __DIR__ . '/conexao.php';
require_once __DIR__ . '/includes/gamificacao.php';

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

function conquistas_e($valor): string
{
    return htmlspecialchars((string) ($valor ?? ''), ENT_QUOTES, 'UTF-8');
}

function icone_conquista(string $criterio): string
{
    return match ($criterio) {
        'primeiro_exercicio' => '▤',
        'aula_completa' => '✦',
        'primeira_missao' => '⚑',
        'todas_regioes' => '♛',
        default => '◆',
    };
}

function conquista_recente(?string $data): bool
{
    return $data !== null && strtotime($data) !== false && strtotime($data) >= time() - 3 * 86400;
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
    <header class="cabecalho-dashboard">
        <h2>PIXEL QUEST</h2>
        <nav>
            <?php if (($_SESSION['tipo'] ?? '') === 'admin'): ?><a href="admin/index.php">Admin</a><?php endif; ?>
            <a href="dashboard.php">Início</a>
            <a href="regioes.php">Regiões</a>
            <a href="perfil.php">Perfil</a>
            <a href="conquistas.php" class="ativo" aria-current="page">Conquistas</a>
            <a href="logout.php">Sair</a>
        </nav>
    </header>
    <main class="pf-conteudo">
        <section class="cq-cabecalho">
            <div>
                <p class="pf-etiqueta">SALÃO DE TROFÉUS</p>
                <h1>Conquistas</h1>
                <p>Complete aulas, exercícios e missões para registrar suas vitórias.</p>
            </div>
            <div class="cq-resumo">
                <strong><?= $desbloqueadas ?><span>/<?= $total ?></span></strong><small>desbloqueadas</small>
                <div class="pf-barra" role="progressbar" aria-label="Conquistas desbloqueadas" aria-valuemin="0"
                    aria-valuemax="100" aria-valuenow="<?= $pct ?>"><span style="width: <?= $pct ?>%"></span></div>
            </div>
        </section>

        <?php if ($novas): ?>
            <p class="cq-aviso">Nova conquista desbloqueada: <?= conquistas_e(implode(', ', $novas)) ?>!</p>
        <?php endif; ?>

        <?php if (!$conquistas): ?>
            <p class="cq-vazio">Ainda não há conquistas cadastradas no jogo.</p>
        <?php else: ?>
            <section class="cq-grade" aria-label="Lista de conquistas">
                <?php foreach ($conquistas as $conquista):
                    $ok = (int) $conquista['desbloqueada'] === 1;
                    $data = $conquista['desbloqueada_em'];
                    ?>
                    <article class="cq-card <?= $ok ? 'desbloqueada' : 'bloqueada' ?>">
                        <?php if ($ok && conquista_recente($data)): ?><span class="cq-nova">NOVA!</span><?php endif; ?>
                        <div class="cq-icone" aria-hidden="true">
                            <?= conquistas_e(icone_conquista((string) $conquista['criterio'])) ?></div>
                        <div class="cq-info">
                            <h2><?= conquistas_e($conquista['nome']) ?></h2>
                            <p><?= conquistas_e($conquista['descricao']) ?></p>
                        </div>
                        <?php if ($ok): ?>
                            <span class="cq-status ok">✓ Desbloqueada em <?= conquistas_e(date('d/m/Y', strtotime($data))) ?></span>
                        <?php else: ?>
                            <span class="cq-status">▣ Ainda bloqueada</span>
                        <?php endif; ?>
                    </article>
                <?php endforeach; ?>
            </section>
        <?php endif; ?>
        <a class="pf-voltar" href="perfil.php">← Voltar ao perfil</a>
    </main>
</body>

</html>