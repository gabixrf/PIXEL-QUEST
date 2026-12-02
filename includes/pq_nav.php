<?php
/**
 * PIXEL QUEST - navbar compartilhada (perfil.php e conquistas.php).
 * Mesmo visual da navbar do dashboard.
 *
 * Uso:  pq_nav('perfil', $inicial);      // $inicial é opcional
 * $ativo: 'inicio' | 'regioes' | 'perfil' | 'conquistas'
 */

require_once __DIR__ . '/pq_icones.php';

if (!function_exists('pq_nav')) {
    function pq_nav(string $ativo, string $inicial = ''): void
    {
        $itens = [
            ['inicio', 'dashboard.php', 'Início', 'casa'],
            ['regioes', 'regioes.php', 'Regiões', 'mapa'],
            ['perfil', 'perfil.php', 'Perfil', 'usuario'],
            ['conquistas', 'conquistas.php', 'Conquistas', 'taca'],
        ];
        $esc = static fn(string $v): string => htmlspecialchars($v, ENT_QUOTES, 'UTF-8');
        ?>
        <header class="pq-nav">
            <a class="pq-nav-logo" href="dashboard.php">
                <?= pq_icone('gema') ?>
                <span>PIXEL QUEST</span>
            </a>

            <nav class="pq-nav-menu" id="pq-menu" aria-label="Menu principal">
                <?php if (($_SESSION['tipo'] ?? '') === 'admin'): ?>
                    <a href="admin/index.php"><?= pq_icone('coroa') ?>Admin</a>
                <?php endif; ?>

                <?php foreach ($itens as [$id, $url, $rotulo, $icone]): ?>
                    <a href="<?= $esc($url) ?>"<?= $id === $ativo ? ' class="ativo" aria-current="page"' : '' ?>>
                        <?= pq_icone($icone) ?><?= $esc($rotulo) ?>
                    </a>
                <?php endforeach; ?>

                <a class="pq-nav-sair" href="php/logout.php"><?= pq_icone('sair') ?>Sair</a>
            </nav>

            <a class="pq-nav-avatar" href="perfil.php" aria-label="Meu perfil">
                <?= $inicial !== '' ? $esc($inicial) : pq_icone('usuario') ?>
            </a>

            <button type="button" class="pq-nav-toggle" aria-label="Abrir menu" aria-expanded="false"
                aria-controls="pq-menu"><span></span></button>
        </header>
        <script>
            (function () {
                var b = document.querySelector('.pq-nav-toggle');
                var m = document.getElementById('pq-menu');
                if (!b || !m) return;
                b.addEventListener('click', function () {
                    var aberto = m.classList.toggle('aberto');
                    b.setAttribute('aria-expanded', aberto ? 'true' : 'false');
                });
            })();
        </script>
        <?php
    }
}