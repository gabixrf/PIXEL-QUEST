<?php
/**
 * PIXEL QUEST - História de abertura (5 cenas contínuas, Three.js + Web Audio).
 *
 * - Todo o 3D, o áudio e a máquina de estados ficam em js/historia.js.
 * - Todos os estilos ficam em css/style.css, isolados sob .pagina-historia.
 * - PULAR e COMEÇAR são links reais para cadastro_usuario.php: se o JavaScript
 *   (ou o módulo do Three.js) falhar, a navegação continua funcionando.
 */
$destino = 'cadastro_usuario.php';

// Versão do arquivo na URL: o navegador não prende cache antigo depois de editar.
$versao = static function (string $arquivo): string {
    $caminho = __DIR__ . '/' . $arquivo;
    return is_file($caminho) ? (string) filemtime($caminho) : '1';
};
?>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
    <meta name="theme-color" content="#000000">
    <title>Uma nova jornada | Pixel Quest</title>

    <link rel="stylesheet" href="css/style.css?v=<?= $versao('css/style.css') ?>">
</head>

<body class="pagina-historia h-carregando">

    <!-- Topo: som (discreto) ao lado do PULAR -->
    <div class="h-topo">
        <button type="button" class="h-som" id="som" data-estado="espera" aria-pressed="false" aria-label="Ativar som">
            <span class="h-som-ico" aria-hidden="true">&#9834;</span>
            <span class="h-som-txt" id="somTxt">ATIVAR SOM</span>
        </button>
        <a class="h-pular" id="pular" href="<?= $destino ?>">PULAR</a>
    </div>

    <!-- Palco 3D (Three.js): uma única cena, um único renderer -->
    <canvas class="h-canvas" id="cena3d" aria-hidden="true"></canvas>

    <!-- Palco alternativo 2D (sem WebGL, sem Three.js ou prefers-reduced-motion) -->
    <div class="h-fb" id="fallback" aria-hidden="true" hidden>
        <div class="h-fb-estrelas"></div>
        <div class="h-fb-mapa" id="fbMapa">
            <div class="h-fb-mapa-img"></div>
            <div class="h-fb-onda"></div>
            <canvas class="h-fb-cristal" id="fbCristal"></canvas>
            <canvas class="h-fb-caco" data-i="0" style="--cx:17%;--cy:52%;--cor:#4ade80"></canvas>
            <canvas class="h-fb-caco" data-i="1" style="--cx:41%;--cy:30%;--cor:#38bdf8"></canvas>
            <canvas class="h-fb-caco" data-i="2" style="--cx:80%;--cy:22%;--cor:#c4a5ff"></canvas>
            <canvas class="h-fb-caco" data-i="3" style="--cx:79%;--cy:72%;--cor:#7c8cff"></canvas>
        </div>
        <div class="h-fb-tunel"><i></i><i></i></div>
        <div class="h-fb-ilha" id="fbIlha"></div>
    </div>

    <div class="h-flash" id="flash" aria-hidden="true"></div>
    <p class="h-carga" id="carga">CARREGANDO ASTERIA</p>

    <!-- Texto, cards e botões: HTML puro, não dependem de WebGL -->
    <main class="h-ui" id="ui" data-cena="0" aria-live="polite">
        <div class="h-bloco">

            <div class="h-narra" id="narra">
                <p class="h-cap" id="narraCap"></p>
                <h1 class="h-titulo" id="narraTit"></h1>
                <p class="h-texto" id="narraTxt"></p>
            </div>

            <div class="h-escolhas" id="escolhas" role="group" aria-label="Escolha como começar sua jornada">
                <button type="button" class="h-card" data-caminho="explorador" data-i="0">
                    <span class="h-card-ico" aria-hidden="true">&#9876;</span>
                    <span class="h-card-tit">Explorar o desconhecido</span>
                    <span class="h-card-sub">Enfrente os desafios de cabeça erguida e aprenda na prática.</span>
                    <span class="h-card-tecla" aria-hidden="true">1</span>
                </button>
                <button type="button" class="h-card" data-caminho="sabio" data-i="1">
                    <span class="h-card-ico" aria-hidden="true">&#10022;</span>
                    <span class="h-card-tit">Buscar conhecimento</span>
                    <span class="h-card-sub">Estude os segredos do código antes de enfrentar os desafios.</span>
                    <span class="h-card-tecla" aria-hidden="true">2</span>
                </button>
            </div>

            <p class="h-resposta" id="resposta"></p>

            <div class="h-conceito" id="conceito">
                <span class="h-conceito-reg" id="conceitoReg"></span>
                <strong class="h-conceito-pal" id="conceitoPal"></strong>
                <span class="h-conceito-sub" id="conceitoSub"></span>
            </div>

            <a href="<?= $destino ?>" class="h-final" id="final" hidden>COMEÇAR</a>
        </div>
    </main>

    <noscript>
        <p class="h-noscript">
            <a href="<?= $destino ?>">Continuar para o cadastro &raquo;</a>
        </p>
    </noscript>

    <!-- O Three.js é importado dinamicamente dentro do módulo: se falhar, a história segue em 2D -->
    <script type="module" src="js/historia.js?v=<?= $versao('js/historia.js') ?>"></script>
</body>
</html>
