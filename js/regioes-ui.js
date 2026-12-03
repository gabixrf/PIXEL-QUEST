/*
 * PIXEL QUEST — Interface da tela de regiões (js/regioes-ui.js)
 *  - Fundo de galáxia suave: braços girando devagar, estrelinhas de pixel em
 *    duas camadas, leve efeito de profundidade com o mouse e uma estrela
 *    cadente de vez em quando. O fundo continua preto.
 *  - Setas ← → (e Home/End) navegam entre as regiões; teclas 1 a 4 abrem a região.
 * Independente do 3D e do modal: se falhar, a página continua funcionando.
 */

const painel = document.getElementById("painel");
const botoes = [...document.querySelectorAll(".ilhas .ilha")];
const reduzir = window.matchMedia("(prefers-reduced-motion: reduce)").matches;

// ---------- fundo de galáxia ----------

function criarGalaxia() {
    const g = document.createElement("div");
    g.className = "reg-galaxia";
    g.setAttribute("aria-hidden", "true");
    g.innerHTML = '<div class="reg-nebulosa"></div><div class="reg-estrelas a"></div><div class="reg-estrelas b"></div>';
    document.body.prepend(g);

    if (reduzir) return;

    // profundidade: as camadas acompanham o mouse de leve
    let alvoX = 0, alvoY = 0, x = 0, y = 0, rodando = false;

    function passo() {
        x += (alvoX - x) * .06;
        y += (alvoY - y) * .06;
        g.style.setProperty("--mx", x.toFixed(3));
        g.style.setProperty("--my", y.toFixed(3));
        if (Math.abs(alvoX - x) > .002 || Math.abs(alvoY - y) > .002) {
            requestAnimationFrame(passo);
        } else {
            rodando = false;
        }
    }

    window.addEventListener("pointermove", e => {
        alvoX = e.clientX / window.innerWidth * 2 - 1;
        alvoY = e.clientY / window.innerHeight * 2 - 1;
        if (!rodando) {
            rodando = true;
            requestAnimationFrame(passo);
        }
    }, { passive: true });

    // estrela cadente rara e discreta
    function cometa() {
        if (!document.hidden && !(painel && painel.open)) {
            const c = document.createElement("i");
            c.className = "reg-cometa";
            c.style.left = (5 + Math.random() * 60) + "vw";
            c.style.top = (4 + Math.random() * 38) + "vh";
            g.append(c);

            const dist = 260 + Math.random() * 200;
            const anim = c.animate([
                { transform: "rotate(28deg) translateX(0)", opacity: 0 },
                { transform: `rotate(28deg) translateX(${dist * .15}px)`, opacity: 1, offset: .15 },
                { transform: `rotate(28deg) translateX(${dist}px)`, opacity: 0 }
            ], { duration: 1100, easing: "steps(18, end)" });
            anim.onfinish = () => c.remove();
        }
        setTimeout(cometa, 9000 + Math.random() * 9000);
    }
    setTimeout(cometa, 3500);
}

criarGalaxia();

// ---------- teclado ----------

document.addEventListener("keydown", e => {
    if (e.ctrlKey || e.metaKey || e.altKey || (painel && painel.open) || !botoes.length) return;

    const i = botoes.indexOf(document.activeElement);

    if (e.key === "ArrowRight" || e.key === "ArrowLeft") {
        e.preventDefault();
        const passo = e.key === "ArrowRight" ? 1 : -1;
        const prox = i < 0 ? 0 : (i + passo + botoes.length) % botoes.length;
        botoes[prox].focus();
    } else if (e.key === "Home") {
        e.preventDefault();
        botoes[0].focus();
    } else if (e.key === "End") {
        e.preventDefault();
        botoes[botoes.length - 1].focus();
    } else if (/^[1-9]$/.test(e.key) && botoes[Number(e.key) - 1]) {
        botoes[Number(e.key) - 1].click();
    }
});