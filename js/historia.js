/* =====================================================
   PIXEL QUEST - HISTÓRIA DE ABERTURA
   5 cenas contínuas: mapa 3D -> a Grande Falha -> escolha ->
   salto no espaço-tempo -> plot + COMEÇAR.

   Organização deste arquivo:
     1) Constantes e dados da narrativa
     2) Utilidades (ouvintes, fila de tempo, texto)
     3) Áudio (Web Audio API, tudo procedural)
     4) Palco 3D (Three.js, carregado sob demanda)
     5) Palco 2D alternativo (sem WebGL / sem Three.js / movimento reduzido)
     6) Diretor: máquina de estados, cenas e limpeza
===================================================== */

const THREE_URL = "https://cdn.jsdelivr.net/npm/three@0.180.0/build/three.module.js";
const DESTINO = "cadastro_usuario.php";

/* ---------- 1) DADOS ---------- */

const REGIOES = [
    { nome: "Floresta da Sequência", palavra: "SEQUÊNCIA", sub: "lógica: a ordem exata de cada passo", cor: "#4ade80", img: "imagens/floresta-sequencia.png" },
    { nome: "Vale das Variáveis", palavra: "VARIÁVEIS", sub: "guardar e transformar valores", cor: "#38bdf8", img: "imagens/vale-variaveis.png" },
    { nome: "Montanhas das Decisões", palavra: "DECISÕES", sub: "escolhas e caminhos", cor: "#c4a5ff", img: "imagens/montanhas-decisoes.png" },
    { nome: "Cavernas da Repetição", palavra: "REPETIÇÃO", sub: "ciclos até resolver", cor: "#7c8cff", img: "imagens/cavernas-repeticao.png" }
];

// [[ ]] marca o destaque dourado
const TEXTOS = {
    c1: { cap: "CAPÍTULO I", tit: "O Reino de Asteria", txt: "Além das montanhas existe [[Asteria]], um reino feito de código e imaginação. No coração dele flutua o [[Cristal do Conhecimento]]." },
    c2: { cap: "CAPÍTULO II", tit: "A Grande Falha", txt: "Um dia, o [[cristal se partiu]]. Seus fragmentos se espalharam pelas [[quatro regiões]] e a luz do reino se apagou." },
    c3: { cap: "CAPÍTULO III", tit: "Uma Escolha", txt: "Os guardiões procuram alguém para recuperar os fragmentos. Como você quer começar?" },
    c4: { cap: "CAPÍTULO IV", tit: "O Salto", txt: "Os fragmentos chamam você. [[Segure firme.]]" },
    c5: { cap: "CAPÍTULO V", tit: "A Luz de Asteria", txt: "Cada [[fragmento]] espalhado pelas regiões é um [[desafio]]. Quando a jornada começar, cada um que você vencer reacende a [[luz de Asteria]]." }
};

const RESPOSTAS = {
    explorador: "Coragem não falta! Você parte sem medo dos desafios que vêm pela frente.",
    sabio: "Boa ideia! Você vai aprender os segredos do código antes de enfrentar os desafios."
};

// Pixel art preservada da versão anterior (usada no palco 2D alternativo)
const PIXEL_CORES = {
    k: "#12143a", w: "#ffffff", p: "#c4a5ff", P: "#a77bff", d: "#7855e8"
};
const PIXEL_SPRITES = {
    cristal: [
        ".....kk.....", "....kppk....", "...kpwppk...", "..kpwpPPPk..", ".kpwpPPPPPk.", "kpwpPPPPPPPk",
        "kpwPPPPPPPdk", "kpPPPPPPPPdk", ".kPPPPPPPdk.", "..kPPPPPdk..", "...kPPPdk...", "....kPdk....", ".....kk....."
    ],
    cristalPartido: [
        ".....kk.....", "....kppk....", "...kpwkpk...", "..kpwpkPPk..", ".kpwpPkPPPk.", "kpwpPPkPPPdk",
        "kpwPPkkPPPdk", "kpPPPkPPPPdk", ".kPPPPkPPdk.", "..kPPkPPdk..", "...kPkPdk...", "....kkdk....", ".....kk....."
    ],
    caco: [".kk..", "kppk.", "kwPdk", ".kPdk", "..kdk", "...k."]
};

/* ---------- 2) UTILIDADES ---------- */

const reduzir = matchMedia("(prefers-reduced-motion: reduce)").matches;
// Celular/tablet fraco: menos objetos, menos partículas, menos pixels
const leve = matchMedia("(pointer: coarse)").matches ||
    Math.min(window.innerWidth, window.innerHeight) < 600 ||
    (navigator.hardwareConcurrency || 8) <= 4;

const $ = (id) => document.getElementById(id);
const clamp = (v, a, b) => Math.min(b, Math.max(a, v));

// Registro de ouvintes: tudo que entra aqui sai em removerOuvintes()
const ouvintes = [];
function on(alvo, tipo, fn, opcoes) {
    alvo.addEventListener(tipo, fn, opcoes);
    ouvintes.push([alvo, tipo, fn, opcoes]);
}
function removerOuvintes() {
    for (const [alvo, tipo, fn, opcoes] of ouvintes) alvo.removeEventListener(tipo, fn, opcoes);
    ouvintes.length = 0;
}

// Fila de tempo em "tempo de jogo": só avança quando o loop roda.
// Aba oculta => loop parado => nenhum timer da história dispara.
const fila = [];
let relogio = 0;
function depois(segundos, fn) { fila.push({ t: relogio + segundos, fn }); }
function limparFila() { fila.length = 0; }
function rodarFila() {
    for (let i = 0; i < fila.length;) {
        if (fila[i].t <= relogio) fila.splice(i, 1)[0].fn();
        else i++;
    }
}

// Texto palavra por palavra (sem pulos de layout); [[ ]] vira destaque dourado
function escrever(el, texto, atraso = 0, passo = 0.075) {
    el.textContent = "";
    let n = 0;
    let destaque = false;
    texto.split(/(\[\[|\]\])/).forEach((parte) => {
        if (parte === "[[") { destaque = true; return; }
        if (parte === "]]") { destaque = false; return; }
        const pai = destaque ? Object.assign(document.createElement("em"), { className: "h-hl" }) : el;
        parte.split(/(\s+)/).forEach((p) => {
            if (!p) return;
            if (/^\s+$/.test(p)) { pai.appendChild(document.createTextNode(" ")); return; }
            const s = document.createElement("span");
            s.className = "h-pal";
            s.textContent = p;
            s.style.setProperty("--d", (atraso + n * passo).toFixed(2) + "s");
            n++;
            pai.appendChild(s);
        });
        if (destaque) el.appendChild(pai);
    });
}

/* ---------- 3) ÁUDIO (Web Audio API, sem arquivos) ---------- */

const Som = (() => {
    const HUM = {
        c1: { bpm: 72, ac: [[45, 52, 57, 60, 64], [41, 48, 53, 57, 60], [48, 55, 60, 64, 67], [43, 50, 55, 59, 62]], arp: 2, onda: "square", vol: 0.026, baixo: 16, pad: 0.03, corte: 1700 },
        c2: { bpm: 60, ac: [[40, 47, 52, 55], [39, 46, 51, 54]], arp: 0, onda: "triangle", vol: 0, baixo: 32, pad: 0.04, corte: 520 },
        c3: { bpm: 76, ac: [[48, 55, 60, 64, 67], [43, 50, 55, 59, 62], [45, 52, 57, 60, 64], [41, 48, 53, 57, 60]], arp: 2, onda: "triangle", vol: 0.06, baixo: 16, pad: 0.032, corte: 3200 },
        c4: { bpm: 144, ac: [[45, 52, 57, 60, 64], [45, 52, 57, 60, 64], [41, 48, 53, 57, 60], [43, 50, 55, 59, 62]], arp: 1, onda: "square", vol: 0.028, baixo: 4, pad: 0.018, corte: 4200, bumbo: 4 },
        c5: { bpm: 92, ac: [[48, 55, 60, 64, 67], [43, 50, 55, 59, 62], [45, 52, 57, 60, 64], [41, 48, 53, 57, 60]], arp: 1, onda: "square", vol: 0.026, baixo: 8, pad: 0.045, corte: 4600 }
    };
    const ARP = [0, 1, 2, 3, 2, 1, 4, 3];
    const PASSOS_ACORDE = 32;

    let ctx = null, mestre = null, filtro = null, ruido = null;
    let timer = 0, ligado = true, humor = "c1", prox = 0, passo = 0, iniciado = false;
    const hz = (m) => 440 * Math.pow(2, (m - 69) / 12);

    function pronto() { return ctx && ligado && ctx.state === "running"; }

    function tom(freq, t, dur, tipo, vol, destino) {
        const o = ctx.createOscillator();
        const g = ctx.createGain();
        o.type = tipo;
        o.frequency.setValueAtTime(freq, t);
        g.gain.setValueAtTime(0.0001, t);
        g.gain.exponentialRampToValueAtTime(Math.max(vol, 0.0002), t + 0.012);
        g.gain.exponentialRampToValueAtTime(0.0001, t + dur);
        o.connect(g);
        g.connect(destino || filtro);
        o.start(t);
        o.stop(t + dur + 0.05);
        o.onended = () => { o.disconnect(); g.disconnect(); };
        return o;
    }

    function pad(acorde, t, dur, vol) {
        acorde.slice(1).forEach((m) => {
            [-7, 7].forEach((det) => {
                const o = ctx.createOscillator();
                const g = ctx.createGain();
                o.type = "sawtooth";
                o.detune.value = det;
                o.frequency.value = hz(m);
                g.gain.setValueAtTime(0.0001, t);
                g.gain.linearRampToValueAtTime(vol / 3, t + 1.6);
                g.gain.setValueAtTime(vol / 3, t + dur - 1.6);
                g.gain.linearRampToValueAtTime(0.0001, t + dur);
                o.connect(g);
                g.connect(filtro);
                o.start(t);
                o.stop(t + dur + 0.05);
                o.onended = () => { o.disconnect(); g.disconnect(); };
            });
        });
    }

    function bumbo(t) {
        const o = ctx.createOscillator();
        const g = ctx.createGain();
        o.type = "sine";
        o.frequency.setValueAtTime(130, t);
        o.frequency.exponentialRampToValueAtTime(42, t + 0.12);
        g.gain.setValueAtTime(0.16, t);
        g.gain.exponentialRampToValueAtTime(0.0001, t + 0.16);
        o.connect(g);
        g.connect(mestre);
        o.start(t);
        o.stop(t + 0.2);
        o.onended = () => { o.disconnect(); g.disconnect(); };
    }

    function ruidoFiltrado(t, dur, f0, f1, vol, q = 0.9, tipo = "bandpass") {
        const s = ctx.createBufferSource();
        const f = ctx.createBiquadFilter();
        const g = ctx.createGain();
        s.buffer = ruido;
        s.loop = true;
        f.type = tipo;
        f.Q.value = q;
        f.frequency.setValueAtTime(f0, t);
        f.frequency.exponentialRampToValueAtTime(f1, t + dur);
        g.gain.setValueAtTime(0.0001, t);
        g.gain.exponentialRampToValueAtTime(vol, t + Math.min(0.05, dur / 4));
        g.gain.exponentialRampToValueAtTime(0.0001, t + dur);
        s.connect(f);
        f.connect(g);
        g.connect(mestre);
        s.start(t);
        s.stop(t + dur + 0.05);
        s.onended = () => { s.disconnect(); f.disconnect(); g.disconnect(); };
    }

    function nota(p, t) {
        const h = HUM[humor];
        const dur = 60 / h.bpm / 4;
        const ac = h.ac[Math.floor(p / PASSOS_ACORDE) % h.ac.length];
        if (p % PASSOS_ACORDE === 0) pad(ac, t, PASSOS_ACORDE * dur + 1.8, h.pad);
        if (h.baixo && p % h.baixo === 0) tom(hz(ac[0]), t, dur * Math.min(h.baixo, 8) * 0.9, "triangle", 0.1, filtro);
        if (h.bumbo && p % h.bumbo === 0) bumbo(t);
        if (h.arp && p % h.arp === 0) {
            const idx = Math.floor(p / h.arp);
            const n = ac[1 + (ARP[idx % ARP.length] % (ac.length - 1))] + 12 * (1 + ((idx >> 3) & 1));
            tom(hz(n), t, dur * h.arp * 0.8, h.onda, h.vol);
        }
    }

    function agendar() {
        if (!ctx) return;
        const h = HUM[humor];
        const dur = 60 / h.bpm / 4;
        while (prox < ctx.currentTime + 0.18) {
            nota(passo, prox);
            prox += dur;
            passo++;
        }
    }

    function ligarRelogio() {
        clearInterval(timer);
        if (!ctx || !ligado) return;
        prox = Math.max(prox, ctx.currentTime + 0.05);
        timer = setInterval(agendar, 30);
    }

    function iniciar() {
        if (ctx || iniciado) return;
        const AC = window.AudioContext || window.webkitAudioContext;
        if (!AC) return;
        iniciado = true;
        try {
            ctx = new AC();
            mestre = ctx.createGain();
            mestre.gain.value = 0;
            const comp = ctx.createDynamicsCompressor();
            filtro = ctx.createBiquadFilter();
            filtro.type = "lowpass";
            filtro.frequency.value = HUM[humor].corte;
            filtro.Q.value = 0.6;

            // eco curto = sensação de espaço
            const atraso = ctx.createDelay(1);
            const retorno = ctx.createGain();
            const envio = ctx.createGain();
            atraso.delayTime.value = 0.36;
            retorno.gain.value = 0.35;
            envio.gain.value = 0.3;
            filtro.connect(mestre);
            filtro.connect(envio);
            envio.connect(atraso);
            atraso.connect(retorno);
            retorno.connect(atraso);
            atraso.connect(mestre);
            mestre.connect(comp);
            comp.connect(ctx.destination);

            ruido = ctx.createBuffer(1, ctx.sampleRate, ctx.sampleRate);
            const d = ruido.getChannelData(0);
            for (let i = 0; i < d.length; i++) d[i] = Math.random() * 2 - 1;

            if (ctx.state === "suspended") ctx.resume();
            passo = 0;
            prox = ctx.currentTime + 0.1;
            mestre.gain.setTargetAtTime(ligado ? 0.7 : 0, ctx.currentTime, 0.6);
            ligarRelogio();
        } catch (e) {
            ctx = null;
        }
    }

    return {
        get ligado() { return ligado; },
        get ativo() { return !!ctx; },
        definir(v) { ligado = v; },
        iniciar,

        alternar() {
            ligado = !ligado;
            if (!ctx) return ligado;
            mestre.gain.cancelScheduledValues(ctx.currentTime);
            mestre.gain.setTargetAtTime(ligado ? 0.7 : 0, ctx.currentTime, 0.08);
            if (ligado) { if (ctx.state === "suspended") ctx.resume(); ligarRelogio(); }
            else clearInterval(timer);
            return ligado;
        },

        humor(h) {
            humor = h;
            passo = 0;
            if (!ctx) return;
            prox = Math.max(prox, ctx.currentTime + 0.05);
            filtro.frequency.setTargetAtTime(HUM[h].corte, ctx.currentTime, 0.5);
        },

        pausar() {
            clearInterval(timer);
            if (ctx && ctx.state === "running") ctx.suspend();
        },
        retomar() {
            if (!ctx || !ligado) return;
            ctx.resume();
            ligarRelogio();
        },

        // efeitos
        rachar() {
            if (!pronto()) return;
            const t = ctx.currentTime;
            for (let i = 0; i < 9; i++) ruidoFiltrado(t + i * (0.16 - i * 0.01), 0.05, 5200, 3000, 0.05 + i * 0.01, 4);
            tom(hz(96), t, 1.4, "sine", 0.05);
        },
        quebra() {
            if (!pronto()) return;
            const t = ctx.currentTime;
            ruidoFiltrado(t, 1.0, 7000, 380, 0.5, 0.8);
            const o = ctx.createOscillator();
            const g = ctx.createGain();
            o.type = "sine";
            o.frequency.setValueAtTime(140, t);
            o.frequency.exponentialRampToValueAtTime(34, t + 0.6);
            g.gain.setValueAtTime(0.5, t);
            g.gain.exponentialRampToValueAtTime(0.0001, t + 0.7);
            o.connect(g);
            g.connect(mestre);
            o.start(t);
            o.stop(t + 0.8);
            o.onended = () => { o.disconnect(); g.disconnect(); };
            for (let i = 0; i < 7; i++) tom(1800 + Math.random() * 3400, t + 0.03 + i * 0.045, 0.5, "triangle", 0.05, mestre);
        },
        escolha() {
            if (!pronto()) return;
            const t = ctx.currentTime;
            tom(hz(72), t, 0.16, "square", 0.05, mestre);
            tom(hz(79), t + 0.09, 0.3, "square", 0.05, mestre);
        },
        salto() {
            if (!pronto()) return;
            const t = ctx.currentTime;
            const o = ctx.createOscillator();
            const f = ctx.createBiquadFilter();
            const g = ctx.createGain();
            o.type = "sawtooth";
            o.frequency.setValueAtTime(70, t);
            o.frequency.exponentialRampToValueAtTime(1500, t + 2.1);
            f.type = "lowpass";
            f.frequency.setValueAtTime(260, t);
            f.frequency.exponentialRampToValueAtTime(7000, t + 2.1);
            g.gain.setValueAtTime(0.0001, t);
            g.gain.exponentialRampToValueAtTime(0.1, t + 1.6);
            g.gain.exponentialRampToValueAtTime(0.0001, t + 2.4);
            o.connect(f);
            f.connect(g);
            g.connect(mestre);
            o.start(t);
            o.stop(t + 2.5);
            o.onended = () => { o.disconnect(); f.disconnect(); g.disconnect(); };
            ruidoFiltrado(t + 0.2, 2.2, 300, 5200, 0.2, 1.2);
        },
        corte(i) {
            if (!pronto()) return;
            const t = ctx.currentTime;
            const f = hz(76 + i * 3);
            tom(f, t, 0.09, "square", 0.06, mestre);
            tom(f * 1.5, t + 0.05, 0.14, "square", 0.045, mestre);
            ruidoFiltrado(t, 0.18, 4000, 900, 0.09, 0.7);
        },
        revelacao() {
            if (!pronto()) return;
            const t = ctx.currentTime;
            [72, 76, 79, 84, 88].forEach((m, i) => {
                tom(hz(m), t + i * 0.13, 1.6, "triangle", 0.07, filtro);
                tom(hz(m + 12), t + i * 0.13, 1.1, "sine", 0.03, filtro);
            });
            pad([48, 60, 67, 76], t, 4.5, 0.05);
        },

        fechar() {
            clearInterval(timer);
            if (!ctx) return;
            const c = ctx;
            ctx = null;
            try {
                mestre.gain.cancelScheduledValues(c.currentTime);
                mestre.gain.setTargetAtTime(0, c.currentTime, 0.02);
                setTimeout(() => { c.close().catch(() => { }); }, 90);
            } catch (e) {
                c.close().catch(() => { });
            }
        }
    };
})();

/* ---------- 4) PALCO 3D (Three.js) ---------- */

function criarPalco3D(THREE) {
    const canvas = $("cena3d");
    const renderer = new THREE.WebGLRenderer({ canvas, antialias: !leve, alpha: false, powerPreference: "high-performance" });
    renderer.setPixelRatio(Math.min(window.devicePixelRatio || 1, leve ? 1.25 : 1.75));

    const cena = new THREE.Scene();
    cena.background = new THREE.Color(0x080c2a);
    cena.fog = new THREE.Fog(0x080c2a, 34, 85);
    const camera = new THREE.PerspectiveCamera(46, 1, 0.1, 300);
    cena.add(camera);

    const AD = THREE.AdditiveBlending;
    const tc = new THREE.Color();      // cor temporária reutilizada
    const v1 = new THREE.Vector3();    // vetores temporários reutilizados
    const dummy = new THREE.Object3D();

    /* --- luzes (reutilizadas em todas as cenas; só mudam de valor) --- */
    const luzAmb = new THREE.AmbientLight(0x9fb4ff, 0.8);
    const luzDir = new THREE.DirectionalLight(0xfff1d6, 1.9);
    luzDir.position.set(-10, 18, 12);
    const luzCri = new THREE.PointLight(0xa77bff, 60, 0, 2);
    luzCri.position.set(0, 4.6, 0);
    cena.add(luzAmb, luzDir, luzCri);

    const LUZ = {
        c1: { amb: [0x9fb4ff, 0.8], dir: [0xfff1d6, 1.9], cri: [0xa77bff, 60], fundo: 0x080c2a, anel: 0xa77bff, brilho: 1 },
        c2: { amb: [0x2a2f66, 0.15], dir: [0x3a4080, 0.2], cri: [0xa77bff, 0], fundo: 0x02030a, anel: 0x2a2060, brilho: 0.1 },
        c3: { amb: [0xffdf9a, 0.85], dir: [0xffc65a, 2.4], cri: [0xffd36b, 140], fundo: 0x1f1226, anel: 0xffd36b, brilho: 0.9 },
        c4: { amb: [0xc4a5ff, 0.95], dir: [0xe6dcff, 2.0], cri: [0x7855e8, 0], fundo: 0x04010c, anel: 0x7855e8, brilho: 1 },
        c5: { amb: [0xaab6ff, 0.65], dir: [0xffe8c2, 1.2], cri: [0xc4a5ff, 60], fundo: 0x0a0824, anel: 0xc4a5ff, brilho: 1 }
    };
    let luzAlvo = LUZ.c1;

    /* --- texturas procedurais (geradas uma vez) --- */
    function canvasTex(fn) {
        const c = document.createElement("canvas");
        c.width = c.height = 64;
        fn(c.getContext("2d"));
        const t = new THREE.CanvasTexture(c);
        t.colorSpace = THREE.SRGBColorSpace;
        return t;
    }
    const texBrilho = canvasTex((g) => {
        const gr = g.createRadialGradient(32, 32, 0, 32, 32, 32);
        gr.addColorStop(0, "rgba(255,255,255,1)");
        gr.addColorStop(0.25, "rgba(255,255,255,.5)");
        gr.addColorStop(1, "rgba(255,255,255,0)");
        g.fillStyle = gr;
        g.fillRect(0, 0, 64, 64);
    });
    const texAnel = canvasTex((g) => {
        g.strokeStyle = "#fff";
        g.lineWidth = 4;
        g.beginPath();
        g.arc(32, 32, 27, 0, Math.PI * 2);
        g.stroke();
    });

    /* --- geometria compartilhada --- */
    const geoCubo = new THREE.BoxGeometry(1, 1, 1);
    const geoCristal = new THREE.OctahedronGeometry(1, 0);

    const mundo = new THREE.Group();
    cena.add(mundo);

    /* --- continente de Asteria: as 4 regiões juntas num só mapa ---
       Relevo em blocos finos (1 InstancedMesh) + peças low-poly instanciadas
       (uma InstancedMesh por tipo de geometria, cores por instância).
       Peças "Lambert" recebem luz; peças "brilho" (cristais, janelas, baús, placas)
       brilham sozinhas e apagam junto com o reino na Grande Falha. */
    const CS = 0.5;                                  // tamanho da célula do relevo
    function mulberry32(a) {
        return () => {
            a |= 0; a = a + 0x6D2B79F5 | 0;
            let t = Math.imul(a ^ a >>> 15, 1 | a);
            t = t + Math.imul(t ^ t >>> 7, 61 | t) ^ t;
            return ((t ^ t >>> 14) >>> 0) / 4294967296;
        };
    }
    const rnd = mulberry32(11);
    const pick = (arr) => arr[(rnd() * arr.length) | 0];
    const entre = (a, b) => a + rnd() * (b - a);
    const ruido = (x, z) => Math.sin(x * 1.7 + z * 0.9) * 0.5 + Math.sin(x * 0.6 - z * 1.9) * 0.5;
    const suave = (a, b, v) => { const t = clamp((v - a) / (b - a), 0, 1); return t * t * (3 - 2 * t); };
    const dens = leve ? 0.55 : 1;

    // Pontos importantes do mapa
    const ALVOS = [[-6.5, 0, 2.9], [-1.6, -2.0, 3.4], [6.6, -1.0, 3.8], [7.2, 3.6, 5.9]];   // x, z, altura onde cada fragmento flutua
    const TORRE = [7.2, 3.6];
    const ROTA_A = { cx: 7.4, cz: 3.7, rx: 3.1, rz: 1.5 };
    const ROTA_B = { cx: 9.0, cz: 1.35, rx: 1.2, rz: 0.62 };
    const BIFURCA = [6.6, -1.0];
    const VILA = [9.8, -0.9];
    const PICOS = [[5.0, -4.6, 6.2, 2.0], [7.9, -4.9, 7.0, 2.3], [10.0, -3.9, 5.0, 1.7], [4.3, -3.0, 3.2, 1.2], [7.7, -3.6, 4.2, 1.5], [9.3, -5.1, 4.0, 1.5]];
    const rioZ = (x) => -3.2 + (3.6 - x) * 1.45 + 0.55 * Math.sin(x * 1.5);

    // 0 floresta | 1 vale | 2 montanhas | 3 cavernas
    const regiaoDe = (x, z) => {
        const r = ruido(x * 1.3, z * 1.3) * 0.7;
        if (x < -3.5 + r) return 0;
        if (x < 3.6 + r) return 1;
        return z < 0.3 + r * 0.8 ? 2 : 3;
    };

    const grade = new Map();
    const celulas = [];
    const chave = (x, z) => Math.floor(x / CS) + "," + Math.floor(z / CS);
    const topo = (x, z) => { const c = grade.get(chave(x, z)); return c ? c.h : 1; };
    // tipo: 4 praça | 5 água | 6 trilha | 7 margem do rio
    const livre = (x, z) => { const c = grade.get(chave(x, z)); return c && c.tipo < 4 ? c : null; };

    for (let ix = -22; ix <= 21; ix++) {
        for (let iz = -12; iz <= 11; iz++) {
            const x = (ix + 0.5) * CS, z = (iz + 0.5) * CS;
            const forma = Math.pow(Math.abs(x) / 11.1, 6) + Math.pow(Math.abs(z) / 6.2, 6) + ruido(x, z) * 0.1;
            if (forma > 1) continue;
            const reg = regiaoDe(x, z);
            const r = ruido(x * 2.1, z * 1.7);
            const dc = Math.hypot(x, z);
            let h, cor, tipo = reg;
            if (dc < 1.75) {                                   // praça dourada do cristal
                tipo = 4; h = 1.25;
                cor = dc > 1.3 ? 0xb48a3c : (((ix + iz) & 1) ? 0xd8b66a : 0xe9cf8a);
            } else if (reg === 0) {                            // FLORESTA: chão de musgo escuro
                h = 1.0 + 0.16 * r + 0.1 * ruido(x * 3, z * 3);
                cor = pick([0x1f5f33, 0x24703a, 0x2b7d3f, 0x1a5230, 0x2f8a45]);
            } else if (reg === 1) {                            // VALE: colinas amarelo-esverdeadas e rio
                const dz = Math.abs(z - rioZ(x));
                if (dz < 0.85) { h = 0.5; tipo = 5; cor = pick([0x38bdf8, 0x5fd0ff, 0x86e0ff]); }
                else if (dz < 1.15) { h = 0.72; tipo = 7; cor = pick([0x8a5a2b, 0x7a4d24]); }
                else {
                    const hh = 0.9 + 0.45 * Math.sin(x * 0.75 + 1) * Math.cos(z * 0.62) + 0.2 * r;
                    const norte = suave(-2.6, -5.2, z);
                    h = hh + norte * 2.1;
                    cor = norte > 0.45 ? pick([0x1b5e3a, 0x14472e, 0x0f3a3a])
                        : hh > 1.15 ? pick([0xd6dd45, 0xc4d83c, 0xe0e04a])
                            : hh > 0.85 ? pick([0xa5d63a, 0x8fcf3d, 0xb4d93a]) : pick([0x6fbf3a, 0x7fc83e]);
                }
            } else if (reg === 2) {                            // MONTANHAS: neve lilás
                let ph = 0;
                for (const p of PICOS) ph = Math.max(ph, p[2] * 0.5 - Math.hypot(x - p[0], z - p[1]) * 0.55);
                h = Math.max(1.35 + 0.12 * r, Math.min(ph, 3.4));
                if (Math.hypot(x - BIFURCA[0], z - BIFURCA[1]) < 1.9) h = 1.4;
                if (Math.hypot(x - VILA[0], z - VILA[1]) < 1.7) h = 1.15;
                cor = h > 2.6 ? pick([0xf4f0ff, 0xe9e2ff]) : h > 1.8 ? pick([0xd2c6f5, 0xc4b4f0, 0xe0d8fa]) : pick([0xe6e0fb, 0xdcd3f8, 0xcfc4f2]);
                if (h > 1.5 && rnd() < 0.12) cor = pick([0x6b5aa8, 0x7d6bbd]);
            } else {                                           // CAVERNAS: rocha azul-turquesa escura
                const borda = Math.max(suave(8.7, 10.3, x), suave(4.1, 5.4, z));
                h = 1.3 + 0.1 * r + borda * (0.7 + 0.5 * (r + 1) / 2);
                if (z < 1.1 && x > 4.8 && x < 6.6) h = 2.4;     // parede da entrada do túnel
                const eB = Math.hypot((x - ROTA_B.cx) / (ROTA_B.rx + 0.5), (z - ROTA_B.cz) / (ROTA_B.rz + 0.55));
                if (eB < 1) h = 2.1;                           // plataforma do trilho elevado
                if (Math.hypot(x - TORRE[0], z - TORRE[1]) < 1.35) h = 1.5;
                cor = h > 1.7 ? pick([0x0f4450, 0x125562]) : pick([0x14505c, 0x17606b, 0x1b6e78, 0x125059]);
                if (eB < 1) cor = 0x1c5f66;
            }
            const c = { x, z, h, cor, reg, tipo };
            celulas.push(c);
            grade.set(chave(x, z), c);
        }
    }

    // Trilhas: do centro até cada região, e a bifurcação até o vilarejo
    function trilha(ax, az, bx, bz, cor, largura) {
        const dx = bx - ax, dz = bz - az, len = Math.hypot(dx, dz) || 1;
        const nx = -dz / len, nz = dx / len;
        for (let s = 0; s <= 1.0001; s += 0.012) {
            for (let o = -largura; o <= largura; o += CS * 0.5) {
                const px = ax + dx * s + nx * o + 0.25 * Math.sin(s * 9 + ax), pz = az + dz * s + nz * o;
                const c = grade.get(chave(px, pz));
                if (c && c.tipo < 4) {
                    c.cor = cor === 0 ? (c.reg === 2 ? 0xb9a7ee : 0xc9a14a) : cor;
                    c.h = Math.min(c.h, c.reg === 2 ? 1.45 : 1.05);
                    c.tipo = 6;
                }
            }
        }
    }
    trilha(0, 0, ALVOS[0][0], ALVOS[0][1], 0, 0.28);
    trilha(0, 0, ALVOS[1][0], ALVOS[1][1], 0, 0.28);
    trilha(0, 0, BIFURCA[0], BIFURCA[1], 0, 0.28);
    trilha(BIFURCA[0], BIFURCA[1], VILA[0], VILA[1], 0xb9a7ee, 0.25);
    trilha(BIFURCA[0], BIFURCA[1], 4.8, -2.4, 0xb9a7ee, 0.25);
    trilha(-10.2, 4.3, -3.6, 4.3, 0xb88434, 0.5);          // trilha das 15 pedras da Floresta

    const terreno = new THREE.InstancedMesh(geoCubo, new THREE.MeshLambertMaterial({ color: 0xffffff }), celulas.length);
    terreno.frustumCulled = false;
    celulas.forEach((c, i) => {
        dummy.position.set(c.x, c.h / 2, c.z);
        dummy.scale.set(CS * 0.985, c.h, CS * 0.985);
        dummy.rotation.set(0, 0, 0);
        dummy.updateMatrix();
        terreno.setMatrixAt(i, dummy.matrix);
        terreno.setColorAt(i, tc.setHex(c.cor));
    });
    terreno.instanceMatrix.needsUpdate = true;
    terreno.instanceColor.needsUpdate = true;
    mundo.add(terreno);

    /* --- peças low-poly instanciadas --- */
    const geo = {
        cubo: geoCubo,
        cone: new THREE.ConeGeometry(0.5, 1, 6),
        cone4: new THREE.ConeGeometry(0.5, 1, 4),
        cil: new THREE.CylinderGeometry(0.5, 0.5, 1, 8),
        ico: new THREE.IcosahedronGeometry(0.5, 0),
        octa: new THREE.OctahedronGeometry(0.5, 0)
    };
    const L = {}, B = {};                               // listas: com luz / brilhantes
    Object.keys(geo).forEach((k) => { L[k] = []; B[k] = []; });
    const peca = (lst, tipo, x, y, z, sx, sy, sz, cor, ry = 0, rx = 0, rz = 0) => lst[tipo].push([x, y, z, sx, sy, sz, cor, ry, rx, rz]);
    const brilhos = [];                                 // halos aditivos: x, y, z, cor
    const luzPonto = (x, y, z, cor) => brilhos.push(x, y, z, cor);

    // árvores e objetos
    function pinheiro(x, z, s, cores, neve) {
        const y0 = topo(x, z);
        peca(L, "cil", x, y0 + 0.2 * s, z, 0.22 * s, 0.5 * s, 0.22 * s, 0x5a3a1c);
        for (let i = 0; i < 3; i++) {
            const d = (1.0 - i * 0.27) * s * 0.9, hh = 0.95 * s;
            peca(L, "cone", x, y0 + 0.35 * s + i * 0.55 * s + hh / 2, z, d, hh, d, neve && i === 2 ? 0xf3eeff : cores[i % cores.length]);
        }
    }
    function carvalho(x, z, s, cores) {
        const y0 = topo(x, z);
        peca(L, "cil", x, y0 + 0.55 * s, z, 0.3 * s, 1.1 * s, 0.3 * s, 0x6b4423);
        peca(L, "ico", x, y0 + 1.45 * s, z, 1.2 * s, 0.95 * s, 1.2 * s, pick(cores));
        peca(L, "ico", x + 0.32 * s, y0 + 1.22 * s, z + 0.16 * s, 0.8 * s, 0.72 * s, 0.8 * s, pick(cores));
        peca(L, "ico", x - 0.28 * s, y0 + 1.3 * s, z - 0.2 * s, 0.8 * s, 0.72 * s, 0.8 * s, pick(cores));
    }
    function pedra(x, z, s, cores) {
        peca(L, "ico", x, topo(x, z) + 0.12 * s, z, 0.8 * s, 0.5 * s, 0.7 * s, pick(cores), rnd() * 3);
    }
    function samambaia(x, z) {
        const y0 = topo(x, z) + 0.1;
        for (let i = 0; i < 3; i++) peca(L, "cone", x + (i - 1) * 0.12, y0, z + (i % 2) * 0.1, 0.28, 0.4, 0.28, pick([0x3f9a3f, 0x5fb84a, 0x2f7d3a]), 0, (i - 1) * 0.5, (i - 1) * 0.4);
    }
    function flor(x, z, cores) {
        const y0 = topo(x, z);
        peca(L, "cubo", x, y0 + 0.07, z, 0.03, 0.14, 0.03, 0x2f7d3a);
        peca(L, "cubo", x, y0 + 0.16, z, 0.09, 0.07, 0.09, pick(cores));
    }
    function junco(x, z) {
        const y0 = topo(x, z);
        peca(L, "cil", x, y0 + 0.35, z, 0.05, 0.7, 0.05, 0x4a7a2a);
        peca(L, "cil", x, y0 + 0.62, z, 0.1, 0.22, 0.1, 0x6b3f1d);
    }
    function caixa(x, z, y0, s, giro) {
        peca(L, "cubo", x, y0 + 0.25 * s, z, 0.5 * s, 0.5 * s, 0.5 * s, pick([0x8a5a2b, 0x9a6a33]), giro);
        peca(L, "cubo", x, y0 + 0.5 * s, z, 0.54 * s, 0.05 * s, 0.54 * s, 0x5a3a1c, giro);
        peca(L, "cubo", x, y0 + 0.02 * s, z, 0.54 * s, 0.05 * s, 0.54 * s, 0x5a3a1c, giro);
    }
    function barril(x, z, s) {
        const y0 = topo(x, z);
        peca(L, "cil", x, y0 + 0.28 * s, z, 0.42 * s, 0.56 * s, 0.42 * s, 0x7a4a22);
        peca(L, "cil", x, y0 + 0.14 * s, z, 0.46 * s, 0.05 * s, 0.46 * s, 0x6b7280);
        peca(L, "cil", x, y0 + 0.44 * s, z, 0.46 * s, 0.05 * s, 0.46 * s, 0x6b7280);
    }
    function bau(x, y0, z, s, giro) {
        peca(L, "cubo", x, y0 + 0.14 * s, z, 0.5 * s, 0.28 * s, 0.34 * s, 0x8a5a2b, giro);
        peca(L, "cubo", x, y0 + 0.33 * s, z, 0.5 * s, 0.14 * s, 0.34 * s, 0x9a6a33, giro);
        peca(B, "cubo", x, y0 + 0.24 * s, z, 0.1 * s, 0.36 * s, 0.37 * s, 0xffd36b, giro);       // cinta dourada brilhante
        peca(B, "cubo", x, y0 + 0.4 * s, z, 0.52 * s, 0.03 * s, 0.36 * s, 0xffe08a, giro);
        luzPonto(x, y0 + 0.5 * s, z, 0xffd36b);
    }
    function casa(x, z, s, parede, telhado) {
        const y0 = topo(x, z);
        peca(L, "cubo", x, y0 + 0.25 * s, z, 0.7 * s, 0.5 * s, 0.55 * s, parede);
        peca(L, "cone4", x, y0 + 0.68 * s, z, 1.0 * s, 0.44 * s, 0.82 * s, telhado, Math.PI / 4);
        peca(L, "cone4", x, y0 + 0.78 * s, z, 0.62 * s, 0.22 * s, 0.5 * s, 0xf3eeff, Math.PI / 4);   // neve no telhado
        peca(B, "cubo", x - 0.15 * s, y0 + 0.28 * s, z + 0.28 * s, 0.13 * s, 0.15 * s, 0.03, 0xffd36b);
        peca(B, "cubo", x + 0.17 * s, y0 + 0.28 * s, z + 0.28 * s, 0.13 * s, 0.15 * s, 0.03, 0xffd36b);
        luzPonto(x, y0 + 0.3 * s, z + 0.35 * s, 0xffc65a);
    }
    function placa(x, z, dir) {
        const y0 = topo(x, z);
        peca(L, "cil", x, y0 + 0.5, z, 0.09, 1.0, 0.09, 0x5a3a1c);
        peca(L, "cubo", x + dir * 0.1, y0 + 0.86, z - 0.02, 0.58, 0.24, 0.05, 0x5a3a1c);
        peca(B, "cubo", x + dir * 0.1, y0 + 0.86, z + 0.01, 0.5, 0.17, 0.05, 0xffe9a8);
        peca(B, "cubo", x + dir * 0.4, y0 + 0.86, z + 0.01, 0.16, 0.16, 0.05, 0xffe9a8, 0, 0, Math.PI / 4);
        luzPonto(x + dir * 0.15, y0 + 0.9, z + 0.1, 0xffe9a8);
        luzPonto(x, y0 + 0.9, z + 0.1, 0xffe9a8);
    }
    function cristais(x, z, n, esc) {
        const y0 = topo(x, z);
        for (let i = 0; i < n; i++) {
            const a = rnd() * Math.PI * 2, d = rnd() * 0.4 * esc, hh = (0.5 + rnd() * 1.0) * esc;
            peca(B, "octa", x + Math.cos(a) * d, y0 + hh * 0.55, z + Math.sin(a) * d, 0.26 * esc, hh * 1.3, 0.26 * esc, pick([0x2de2c9, 0x5ef2e0, 0x9cfff3, 0x1fb8b0]), rnd() * 3, (rnd() - 0.5) * 0.5, (rnd() - 0.5) * 0.5);
        }
        luzPonto(x, y0 + 0.6 * esc, z, 0x5ef2e0);
    }
    // amostragem com rejeição: posições aleatórias dentro de uma área
    function espalhar(xa, xb, za, zb, n, ok, fn) {
        let feitos = 0;
        for (let t = 0; t < n * 8 && feitos < n; t++) {
            const x = entre(xa, xb), z = entre(za, zb);
            if (!livre(x, z) || Math.hypot(x, z) < 2.0) continue;
            if (ALVOS.some((a) => Math.hypot(x - a[0], z - a[1]) < 1.2)) continue;
            if (ok && !ok(x, z)) continue;
            fn(x, z);
            feitos++;
        }
    }

    // ===== FLORESTA: pinheiros em camadas, carvalhos, samambaias, pedras com musgo e trilha numerada =====
    const verdesPinho = [0x12432b, 0x185c36, 0x0f3a2a, 0x1d6a3c];
    const verdesCopa = [0x3f9a3f, 0x5fb84a, 0x86cf4a, 0x2f8a45];
    espalhar(-10.4, -3.6, -5.5, 5.5, Math.round(120 * dens), (x, z) => z < 3.7 || z > 4.9, (x, z) => {
        const gigante = x < -8.6 && rnd() < 0.5;
        if (rnd() < 0.62) pinheiro(x, z, gigante ? entre(1.5, 1.9) : entre(0.8, 1.35), verdesPinho, false);
        else carvalho(x, z, gigante ? entre(1.5, 1.9) : entre(0.8, 1.25), verdesCopa);
    });
    espalhar(-10.4, -3.6, -5.5, 5.5, Math.round(70 * dens), null, samambaia);
    espalhar(-10.4, -3.6, -5.5, 5.5, Math.round(60 * dens), null, (x, z) => flor(x, z, [0xffd23f, 0xff9f1c, 0x5ec8ff, 0xe63946]));
    espalhar(-10.4, -3.6, -5.5, 5.5, 10, null, (x, z) => pedra(x, z, entre(0.8, 1.5), [0x6f7a63, 0x7d8a70, 0x8d8a80]));
    for (let i = 0; i < 15; i++) {                     // as 15 pedras da trilha
        const x = -10.0 + i * (6.2 / 14), z = 4.3 + 0.16 * Math.sin(i * 0.9);
        const y0 = topo(x, z);
        peca(L, "cubo", x, y0 + 0.07, z, 0.48, 0.14, 0.38, pick([0x8d8a80, 0x9a978c]), (rnd() - 0.5) * 0.3);
        peca(L, "cubo", x, y0 + 0.15, z, 0.4, 0.03, 0.3, 0xb5b2a6);
    }

    // ===== VALE: colinas, rio com juncos, caixas, barris, baús brilhantes e árvores marrons =====
    // pilha de caixas com baú dourado no topo (é onde o fragmento paira)
    {
        const [bx, bz] = ALVOS[1], y0 = topo(bx, bz);
        caixa(bx - 0.28, bz, y0, 1, 0.1); caixa(bx + 0.28, bz + 0.02, y0, 1, -0.08); caixa(bx, bz + 0.01, y0 + 0.5, 1, 0.2);
        bau(bx, y0 + 1.0, bz + 0.01, 1.1, 0.1);
        barril(bx - 0.9, bz + 0.5, 1); barril(bx - 1.2, bz + 0.15, 1);
        caixa(1.8, -3.3, topo(1.8, -3.3), 0.9, 0.3); caixa(2.25, -3.2, topo(2.25, -3.2), 0.9, -0.2);
        barril(2.0, -2.6, 0.9);
        bau(-3.0, topo(-3.0, -0.9), -0.9, 1.1, 0.4);
        bau(3.1, topo(3.1, -1.6), -1.6, 1.2, -0.5);
        caixa(-2.6, 1.7, topo(-2.6, 1.7), 0.9, 0.2);
    }
    espalhar(-3.5, 3.6, -5.4, 5.5, Math.round(14 * dens), (x, z) => z > -3.2 && Math.abs(z - rioZ(x)) > 1.4, (x, z) => carvalho(x, z, entre(0.8, 1.1), [0x4caf50, 0x6cc24a, 0x5fb84a]));
    espalhar(-3.5, 3.6, -5.4, 5.5, Math.round(12 * dens), (x, z) => Math.abs(z - rioZ(x)) > 1.4, (x, z) => pinheiro(x, z, entre(0.8, 1.2), verdesPinho, false));
    espalhar(1.8, 3.6, -3, 3, 6, (x, z) => Math.abs(z - rioZ(x)) > 1.4, (x, z) => carvalho(x, z, entre(0.7, 0.95), [0x7a4a22, 0x8b5a2b, 0x6b3f1d]));
    for (let i = 0; i < Math.round(36 * dens); i++) {      // juncos na beira do rio
        const x = entre(-2.8, 3.4), lado = rnd() < 0.5 ? -1 : 1;
        const z = rioZ(x) + lado * entre(0.95, 1.3);
        if (livre(x, z) || (grade.get(chave(x, z)) || {}).tipo === 7) junco(x, z);
    }
    espalhar(-3.5, 3.6, -5.4, 5.5, Math.round(90 * dens), null, (x, z) => flor(x, z, [0xffffff, 0xffe066, 0xffd23f]));
    espalhar(-3.5, 3.6, -5.4, 5.5, 6, null, (x, z) => pedra(x, z, entre(0.8, 1.4), [0x8d8a80, 0x7d7a70]));
    for (let i = 0; i < 9; i++) {                           // cordilheira escura ao norte do vale
        const x = -3.2 + i * 0.85 + entre(-0.2, 0.2), z = -5.2 + entre(-0.1, 0.3), hh = entre(2.2, 3.4);
        peca(L, "cone", x, topo(x, z) + hh / 2 - 0.2, z, entre(1.6, 2.2), hh, entre(1.4, 1.8), pick([0x0d2438, 0x143a3a, 0x1b5e3a]));
    }

    // ===== MONTANHAS: picos lilás com neve, pinheiros nevados, placas da bifurcação e vilarejo aceso =====
    PICOS.forEach(([x, z, hh0, r0]) => {
        let hh = hh0, r = r0;
        const y0 = topo(x, z);
        hh *= 0.5; r *= 0.8;
        peca(L, "cone", x, y0 + hh / 2 - 0.3, z, r * 2, hh, r * 1.8, pick([0x8e74cf, 0x7a62bf, 0x9a82da]));
        peca(L, "cone", x, y0 + hh * 0.78 - 0.3, z, r * 0.95, hh * 0.45, r * 0.85, 0xf6f2ff);
        peca(L, "cone", x - r * 0.8, y0 + hh * 0.3, z + r * 0.3, r * 1.2, hh * 0.55, r, 0x6b5aa8);
    });
    espalhar(3.8, 10.3, -5.4, 0.3, Math.round(46 * dens), (x, z) => Math.hypot(x - BIFURCA[0], z - BIFURCA[1]) > 1.5 && Math.hypot(x - VILA[0], z - VILA[1]) > 1.8 && topo(x, z) < 2.2, (x, z) => {
        pinheiro(x, z, entre(0.7, 1.2), [0x6b5aa8, 0x8a76c8, 0xc4b4f0], true);
    });
    espalhar(3.8, 10.3, -5.4, 0.3, 12, (x, z) => Math.hypot(x - BIFURCA[0], z - BIFURCA[1]) > 1.2, (x, z) => pedra(x, z, entre(0.7, 1.3), [0x5b4a92, 0x6b5aa8]));
    placa(BIFURCA[0] - 0.4, BIFURCA[1], -1);
    placa(BIFURCA[0] + 0.4, BIFURCA[1] + 0.05, 1);
    [[9.3, -1.5, 1.0, 0x4a3a7a], [9.8, -0.4, 1.1, 0x5b4a92], [10.2, -1.5, 0.9, 0x4a3a7a], [9.0, -0.6, 0.85, 0x5b4a92], [10.4, -0.3, 0.9, 0x6b5aa8], [9.6, -2.0, 0.8, 0x5b4a92], [8.7, -1.3, 0.8, 0x4a3a7a]]
        .forEach(([x, z, s, c]) => casa(x, z, s, c, 0x2f2060));

    // ===== CAVERNAS: rocha turquesa, cristais brilhantes, trilhos em loop, torre em espiral e túnel =====
    for (let i = 0; i < Math.round(26 * dens); i++) {      // estalagmites
        const x = entre(4.0, 10.3), z = entre(0.7, 5.3);
        if (!livre(x, z) || Math.hypot(x - TORRE[0], z - TORRE[1]) < 1.5) continue;
        const hh = entre(0.5, 1.2);
        peca(L, "cone", x, topo(x, z) + hh / 2, z, entre(0.25, 0.45), hh, entre(0.25, 0.45), pick([0x1b6e78, 0x17606b, 0x2a8a92]));
    }
    espalhar(4.0, 10.3, 0.6, 5.3, Math.round(15 * dens), (x, z) => Math.hypot(x - TORRE[0], z - TORRE[1]) > 1.6 && Math.hypot((x - ROTA_A.cx) / (ROTA_A.rx - 0.3), (z - ROTA_A.cz) / (ROTA_A.rz - 0.3)) > 1.05 || x > 9.2 || z > 4.8, (x, z) => cristais(x, z, 3 + ((rnd() * 3) | 0), entre(0.55, 0.9)));
    {   // torre em espiral no centro dos trilhos (é onde o fragmento paira)
        const [tx, tz] = TORRE, y0 = topo(tx, tz);
        for (let i = 0; i < 6; i++) peca(L, "cil", tx, y0 + 0.22 + i * 0.45, tz, 1.9 - i * 0.22, 0.45, 1.9 - i * 0.22, pick([0x1f6a70, 0x25777c, 0x1a5560]));
        for (let k = 0; k < 16; k++) {
            const a = k * 0.55, rad = 0.98 - k * 0.04;
            peca(L, "cubo", tx + Math.cos(a) * rad, y0 + 0.3 + k * 0.17, tz + Math.sin(a) * rad, 0.5, 0.12, 0.3, 0x3a9aa0, -a);
        }
        cristais(tx, tz, 6, 1.4);
        peca(B, "octa", tx, y0 + 3.25, tz, 0.5, 1.5, 0.5, 0x9cfff3);
        luzPonto(tx, y0 + 3.3, tz, 0x9cfff3);
    }
    {   // entrada do túnel (buraco negro)
        const x = 5.7, z = 1.12, y0 = 1.3;
        peca(L, "cubo", x, y0 + 0.55, z, 1.05, 1.1, 0.2, 0x02070a);
        peca(L, "cubo", x - 0.62, y0 + 0.6, z + 0.02, 0.2, 1.3, 0.3, 0x17606b);
        peca(L, "cubo", x + 0.62, y0 + 0.6, z + 0.02, 0.2, 1.3, 0.3, 0x17606b);
        peca(L, "cubo", x, y0 + 1.22, z + 0.02, 1.45, 0.22, 0.3, 0x124554);
        cristais(x - 1.0, z + 0.35, 4, 0.8); cristais(x + 1.0, z + 0.35, 4, 0.8);
    }
    function trilho(cfg, passo) {
        const perim = 2 * Math.PI * Math.sqrt((cfg.rx * cfg.rx + cfg.rz * cfg.rz) / 2);
        const n = Math.ceil(perim / passo);
        for (let i = 0; i < n; i++) {
            const a = (i / n) * Math.PI * 2;
            const x = cfg.cx + cfg.rx * Math.cos(a), z = cfg.cz + cfg.rz * Math.sin(a);
            const tx = -cfg.rx * Math.sin(a), tz = cfg.rz * Math.cos(a), len = Math.hypot(tx, tz);
            const fi = -Math.atan2(tz, tx), nx = -tz / len, nz = tx / len;
            const y0 = topo(x, z);
            peca(L, "cubo", x, y0 + 0.03, z, 0.07, 0.04, 0.5, 0x7a4a22, fi + Math.PI / 2);
            peca(L, "cubo", x + nx * 0.2, y0 + 0.08, z + nz * 0.2, passo * 1.15, 0.05, 0.05, 0xa9b4bd, fi);
            peca(L, "cubo", x - nx * 0.2, y0 + 0.08, z - nz * 0.2, passo * 1.15, 0.05, 0.05, 0xa9b4bd, fi);
        }
    }
    trilho(ROTA_A, leve ? 0.4 : 0.26);
    trilho(ROTA_B, leve ? 0.4 : 0.26);

    const matLamb = new THREE.MeshLambertMaterial({ color: 0xffffff, flatShading: true });
    const matBrilho = new THREE.MeshBasicMaterial({ color: 0xffffff });
    function construir(lst, mat) {
        for (const k in lst) {
            const a = lst[k];
            if (!a.length) continue;
            const im = new THREE.InstancedMesh(geo[k], mat, a.length);
            im.frustumCulled = false;
            a.forEach((d, i) => {
                dummy.position.set(d[0], d[1], d[2]);
                dummy.rotation.set(d[8], d[7], d[9]);
                dummy.scale.set(d[3], d[4], d[5]);
                dummy.updateMatrix();
                im.setMatrixAt(i, dummy.matrix);
                im.setColorAt(i, tc.setHex(d[6]));
            });
            im.instanceMatrix.needsUpdate = true;
            im.instanceColor.needsUpdate = true;
            mundo.add(im);
        }
        dummy.rotation.set(0, 0, 0);
    }
    construir(L, matLamb);
    construir(B, matBrilho);

    // halos de luz (cristais, baús, janelas, placas) em um único Points aditivo
    const hPos = new Float32Array((brilhos.length / 4) * 3), hCor = new Float32Array((brilhos.length / 4) * 3);
    for (let i = 0; i < brilhos.length / 4; i++) {
        hPos[i * 3] = brilhos[i * 4]; hPos[i * 3 + 1] = brilhos[i * 4 + 1]; hPos[i * 3 + 2] = brilhos[i * 4 + 2];
        tc.setHex(brilhos[i * 4 + 3]);
        hCor[i * 3] = tc.r; hCor[i * 3 + 1] = tc.g; hCor[i * 3 + 2] = tc.b;
    }
    const gHalos = new THREE.BufferGeometry();
    gHalos.setAttribute("position", new THREE.BufferAttribute(hPos, 3));
    gHalos.setAttribute("color", new THREE.BufferAttribute(hCor, 3));
    const halos = new THREE.Points(gHalos, new THREE.PointsMaterial({ map: texBrilho, size: 1.5, vertexColors: true, transparent: true, opacity: 0.8, depthWrite: false, blending: AD }));
    halos.frustumCulled = false;
    mundo.add(halos);

    // vaga-lumes da Floresta (únicos pontos animados do cenário)
    const NF = Math.round(70 * dens);
    const vPos = new Float32Array(NF * 3), vBase = new Float32Array(NF * 3), vFase = new Float32Array(NF);
    for (let i = 0; i < NF; i++) {
        vBase[i * 3] = entre(-10.2, -3.8); vBase[i * 3 + 1] = entre(1.3, 3.6); vBase[i * 3 + 2] = entre(-5.2, 5);
        vFase[i] = rnd() * 6.28;
    }
    const gVaga = new THREE.BufferGeometry();
    gVaga.setAttribute("position", new THREE.BufferAttribute(vPos, 3));
    const vagalumes = new THREE.Points(gVaga, new THREE.PointsMaterial({ map: texBrilho, size: 0.55, color: 0xfff3a0, transparent: true, opacity: 0.95, depthWrite: false, blending: AD }));
    vagalumes.frustumCulled = false;
    mundo.add(vagalumes);

    // vagonetes que percorrem os loops da Caverna da Repetição
    const matCarro = new THREE.MeshLambertMaterial({ color: 0x7b8794 });
    const carroA = new THREE.Mesh(geoCubo, matCarro);
    carroA.scale.set(0.42, 0.24, 0.3);
    const carroB = new THREE.Mesh(geoCubo, matCarro);
    carroB.scale.set(0.34, 0.2, 0.25);
    mundo.add(carroA, carroB);
    function moverCarro(c, cfg, a, y) {
        const x = cfg.cx + cfg.rx * Math.cos(a), z = cfg.cz + cfg.rz * Math.sin(a);
        c.position.set(x, topo(x, z) + y, z);
        c.rotation.y = -Math.atan2(cfg.rz * Math.cos(a), -cfg.rx * Math.sin(a));
    }

    // Oceano
    const oceano = new THREE.Mesh(new THREE.PlaneGeometry(300, 300), new THREE.MeshLambertMaterial({ color: 0x1578b8 }));
    oceano.rotation.x = -Math.PI / 2;
    oceano.position.y = 0.3;
    mundo.add(oceano);

    // Anéis rúnicos sob o cristal
    const matAnelChao = new THREE.MeshBasicMaterial({ color: 0xa77bff, transparent: true, opacity: 0.45, blending: AD, depthWrite: false, side: THREE.DoubleSide, fog: false });
    const anelChao = new THREE.Mesh(new THREE.RingGeometry(1.25, 1.5, 6), matAnelChao);
    const anelChao2 = new THREE.Mesh(new THREE.RingGeometry(0.7, 0.8, 6), matAnelChao);
    anelChao.rotation.x = anelChao2.rotation.x = -Math.PI / 2;
    anelChao.position.y = anelChao2.position.y = 1.32;
    mundo.add(anelChao, anelChao2);

    /* --- Cristal do Conhecimento --- */
    const CRISTAL_Y = 3.6;
    const cristal = new THREE.Group();
    cristal.position.set(0, CRISTAL_Y, 0);
    mundo.add(cristal);

    const matCristal = new THREE.MeshPhongMaterial({ color: 0xa77bff, emissive: 0x4a2bb8, emissiveIntensity: 1, shininess: 100, flatShading: true, transparent: true, opacity: 0.93 });
    const corpo = new THREE.Mesh(geoCristal, matCristal);
    corpo.scale.set(0.8, 1.5, 0.8);
    const nucleo = new THREE.Mesh(geoCristal, new THREE.MeshBasicMaterial({ color: 0xe9dcff, fog: false }));
    nucleo.scale.set(0.38, 0.72, 0.38);
    const orbita = new THREE.Mesh(new THREE.TorusGeometry(1.5, 0.025, 4, 36), new THREE.MeshBasicMaterial({ color: 0xc4a5ff, transparent: true, opacity: 0.7, blending: AD, depthWrite: false, fog: false }));
    orbita.rotation.x = Math.PI / 2.4;
    const halo = new THREE.Sprite(new THREE.SpriteMaterial({ map: texBrilho, color: 0xa77bff, blending: AD, transparent: true, opacity: 0.6, depthWrite: false, fog: false }));
    halo.scale.setScalar(6);
    const fantasma = new THREE.Mesh(geoCristal, new THREE.MeshBasicMaterial({ color: 0xc4a5ff, wireframe: true, transparent: true, opacity: 0.5, blending: AD, depthWrite: false, fog: false }));
    fantasma.scale.set(0.85, 1.55, 0.85);
    fantasma.visible = false;

    const rachaduras = new THREE.Group();
    const matRach = new THREE.MeshBasicMaterial({ color: 0xffffff, transparent: true, opacity: 0, blending: AD, depthWrite: false, fog: false });
    [[0.05, 0, 0.35, 0.03], [-0.25, 0.1, -0.5, 0.025], [0.2, -0.45, 0.9, 0.025]].forEach(([x, y, rz, w]) => {
        const r = new THREE.Mesh(geoCubo, matRach);
        r.scale.set(w, 1.5, w);
        r.position.set(x, y, 0.55);
        r.rotation.z = rz;
        rachaduras.add(r);
    });
    rachaduras.visible = false;
    cristal.add(corpo, nucleo, orbita, halo, fantasma, rachaduras);

    // Onda de choque da quebra (sprite que sempre encara a câmera)
    const onda = new THREE.Sprite(new THREE.SpriteMaterial({ map: texAnel, color: 0xe9dcff, blending: AD, transparent: true, opacity: 0, depthWrite: false, fog: false }));
    onda.position.set(0, CRISTAL_Y, 0);
    onda.visible = false;
    mundo.add(onda);

    /* --- 4 fragmentos, feixes de luz, anéis de pouso e conexões (todos criados uma vez) --- */
    const geoFeixe = new THREE.CylinderGeometry(0.1, 0.32, 9, 8, 1, true);
    geoFeixe.translate(0, 4.5, 0);
    const geoPouso = new THREE.RingGeometry(0.6, 0.8, 24);
    geoPouso.rotateX(-Math.PI / 2);

    const frags = REGIOES.map((reg, i) => {
        const mat = matCristal.clone();
        const g = new THREE.Group();
        const m = new THREE.Mesh(geoCristal, mat);
        m.scale.set(0.42, 0.85, 0.38);
        const spr = new THREE.Sprite(new THREE.SpriteMaterial({ map: texBrilho, color: 0xa77bff, blending: AD, transparent: true, opacity: 0.8, depthWrite: false, fog: false }));
        spr.scale.setScalar(2.6);
        g.add(m, spr);
        g.visible = false;
        mundo.add(g);

        const feixe = new THREE.Mesh(geoFeixe, new THREE.MeshBasicMaterial({ color: reg.cor, transparent: true, opacity: 0, blending: AD, depthWrite: false, side: THREE.DoubleSide, fog: false }));
        feixe.position.set(ALVOS[i][0], ALVOS[i][2] - 1.4, ALVOS[i][1]);
        feixe.scale.y = 0.001;
        feixe.visible = false;
        mundo.add(feixe);

        const pouso = new THREE.Mesh(geoPouso, new THREE.MeshBasicMaterial({ color: reg.cor, transparent: true, opacity: 0, blending: AD, depthWrite: false, fog: false }));
        pouso.position.set(ALVOS[i][0], 0, ALVOS[i][1]);
        pouso.position.y = topo(ALVOS[i][0], ALVOS[i][1]) + 0.05;
        pouso.visible = false;
        mundo.add(pouso);

        // curva (bezier quadrática) do fragmento até o cristal, pré-calculada
        const fim = new THREE.Vector3(ALVOS[i][0], ALVOS[i][2], ALVOS[i][1]);
        const cume = new THREE.Vector3(fim.x * 0.5, Math.max(fim.y, CRISTAL_Y) + 3.2, fim.z * 0.5);
        const centro = new THREE.Vector3(0, CRISTAL_Y, 0);
        const pts = [];
        for (let k = 0; k <= 16; k++) {
            const u = k / 16;
            pts.push(new THREE.Vector3(
                (1 - u) * (1 - u) * fim.x + 2 * (1 - u) * u * cume.x + u * u * centro.x,
                (1 - u) * (1 - u) * fim.y + 2 * (1 - u) * u * cume.y + u * u * centro.y,
                (1 - u) * (1 - u) * fim.z + 2 * (1 - u) * u * cume.z + u * u * centro.z
            ));
        }
        const linha = new THREE.Line(new THREE.BufferGeometry().setFromPoints(pts), new THREE.LineBasicMaterial({ color: reg.cor, transparent: true, opacity: 0, blending: AD, depthWrite: false, fog: false }));
        linha.visible = false;
        mundo.add(linha);
        const pulso = new THREE.Sprite(new THREE.SpriteMaterial({ map: texBrilho, color: 0xffffff, blending: AD, transparent: true, opacity: 0.95, depthWrite: false, fog: false }));
        pulso.scale.setScalar(0.9);
        pulso.visible = false;
        mundo.add(pulso);

        return {
            g, m, mat, spr, feixe, pouso, linha, pulso, pts, fim,
            cor: new THREE.Color(reg.cor),
            ini: new THREE.Vector3(0, CRISTAL_Y, 0),
            delay: 0.08 + i * 0.13,
            t: 0, pousou: false, onda: -1, ultimoCiclo: -1
        };
    });

    /* --- túnel espaço-tempo: tudo preso na câmera --- */
    const tunel = new THREE.Group();
    camera.add(tunel);
    tunel.visible = false;

    const NS = leve ? 48 : 110;
    const PALETA = [0xa77bff, 0xc4a5ff, 0x7855e8];
    const raios = new THREE.InstancedMesh(new THREE.BoxGeometry(0.035, 0.035, 1), new THREE.MeshBasicMaterial({ color: 0xffffff, transparent: true, opacity: 0.9, blending: AD, depthWrite: false, fog: false }), NS);
    raios.frustumCulled = false;
    const rAng = new Float32Array(NS), rRaio = new Float32Array(NS), rZ = new Float32Array(NS), rVel = new Float32Array(NS), rComp = new Float32Array(NS);
    function resetarRaio(i, z) {
        rAng[i] = Math.random() * Math.PI * 2;
        rRaio[i] = 1.1 + Math.pow(Math.random(), 0.7) * 7;
        rZ[i] = z;
        rVel[i] = 32 + Math.random() * 40;
        rComp[i] = 2 + Math.random() * 8;
    }
    for (let i = 0; i < NS; i++) {
        resetarRaio(i, -Math.random() * 80);
        raios.setColorAt(i, tc.setHex(PALETA[i % 3]));
    }
    raios.instanceColor.needsUpdate = true;
    tunel.add(raios);

    const NA = leve ? 5 : 8;
    const geoAnelT = new THREE.TorusGeometry(6.5, 0.05, 4, 40);
    const aneisT = [];
    for (let i = 0; i < NA; i++) {
        const a = new THREE.Mesh(geoAnelT, new THREE.MeshBasicMaterial({ color: PALETA[i % 3], transparent: true, opacity: 0.55, blending: AD, depthWrite: false, fog: false }));
        a.position.z = -i * (90 / NA);
        tunel.add(a);
        aneisT.push(a);
    }
    const fundoTunel = new THREE.Sprite(new THREE.SpriteMaterial({ map: texBrilho, color: 0x7855e8, blending: AD, transparent: true, opacity: 0.4, depthWrite: false, fog: false }));
    fundoTunel.scale.setScalar(80);
    fundoTunel.position.z = -95;
    tunel.add(fundoTunel);

    /* --- estrelas (também são o "céu" das cenas 1 a 3 e 5) --- */
    const NE = leve ? 500 : 1400;
    const estPos = new Float32Array(NE * 3);
    for (let i = 0; i < NE; i++) {
        estPos[i * 3] = (Math.random() - 0.5) * 130;
        estPos[i * 3 + 1] = (Math.random() - 0.5) * 130;
        estPos[i * 3 + 2] = -10 - Math.random() * 140;
    }
    const estGeo = new THREE.BufferGeometry();
    estGeo.setAttribute("position", new THREE.BufferAttribute(estPos, 3));
    const estrelas = new THREE.Points(estGeo, new THREE.PointsMaterial({ size: leve ? 0.55 : 0.42, color: 0xe3d9ff, transparent: true, opacity: 0.9, depthWrite: false, fog: false }));
    estrelas.frustumCulled = false;
    camera.add(estrelas);

    /* --- câmera: poses-alvo + interpolação suave --- */
    const POSES = {
        c1: { p: [0, 12.5, 20], l: [0, 1.2, 4.2], fov: 46, vel: 0.7, deriva: 3 },
        c2a: { p: [0, 7.5, 14], l: [0, 3.6, 0], fov: 44, vel: 1.2, deriva: 0.3 },
        c2b: { p: [0, 17, 27], l: [0, 1, 0], fov: 46, vel: 0.8, deriva: 2 },
        c3: { p: [0, 11, 20], l: [0, 1.5, 1.5], fov: 46, vel: 0.8, deriva: 2 },
        c4a: { p: [0, 5.5, 6], l: [0, 3.2, -10], fov: 62, vel: 3.2, deriva: 0 },
        c4t: { p: [0, 0, 0], l: [0, 0, -10], fov: 80, vel: 3, deriva: 0 },
        c5in: { p: [0, 3.2, 11], l: [0, 2, 0], fov: 50, vel: 0.9, deriva: 0 },
        c5: { p: [0, 12.5, 20], l: [0, 1.2, 4.2], fov: 46, vel: 0.8, deriva: 2.5 }
    };
    // cortes rápidos nas ilhas: [início, fim] de cada plano
    const ILHAS = [
        { a: { p: [-14, 9.5, 9], l: [-6.5, 1.5, 0.5] }, b: { p: [-11.5, 8, 6.8], l: [-6.5, 1.8, 0.5] } },
        { a: { p: [-5.5, 7.5, 10], l: [-0.5, 1, -1] }, b: { p: [-3, 6.2, 7.6], l: [-0.5, 1.3, -1.2] } },
        { a: { p: [12.5, 7.5, 5.5], l: [7.4, 2, -1.8] }, b: { p: [10.8, 6, 3.2], l: [7.2, 2.1, -1.8] } },
        { a: { p: [12.5, 7.5, 10.5], l: [7.3, 2, 3] }, b: { p: [10.5, 6.2, 8.5], l: [7.3, 2.3, 3] } }
    ];

    let pose = POSES.c1;
    const posAlvo = new THREE.Vector3(), olharAlvo = new THREE.Vector3(), olhar = new THREE.Vector3();
    let escalaTela = 1, mx = 0, my = 0, tremor = 0, roll = 0;

    function alvoCamera(t) {
        olharAlvo.set(pose.l[0], pose.l[1], pose.l[2]);
        posAlvo.set(pose.p[0], pose.p[1], pose.p[2]);
        if (pose.escala !== false) posAlvo.sub(olharAlvo).multiplyScalar(escalaTela).add(olharAlvo);
        posAlvo.x += Math.sin(t * 0.17) * pose.deriva + mx * 1.4;
        posAlvo.y += Math.sin(t * 0.11 + 1) * pose.deriva * 0.25 - my * 0.7;
    }
    function cortarCamera(t) {
        alvoCamera(t);
        camera.position.copy(posAlvo);
        olhar.copy(olharAlvo);
        camera.fov = pose.fov;
        camera.updateProjectionMatrix();
    }
    function irPara(nome) { pose = typeof nome === "string" ? POSES[nome] : nome; }

    /* --- estado da animação --- */
    let tempo = 0, fase = 0, faseT = 0;       // fase: 0 inteiro | 1 rachando | 2 quebrado
    let velTunel = 0, velAlvo = 0, ondaT = -1, pulsoOuro = 0, reacao = 0, feixeT = 0;
    let revelado = false, cenaAtual = 1, modoCor = 0, claridade = 1;
    cristal.visible = true;

    function aplicarLuz(snap, dt) {
        const k = snap ? 1 : 1 - Math.exp(-2.2 * dt);
        const L = luzAlvo;
        luzAmb.color.lerp(tc.setHex(L.amb[0]), k);
        luzAmb.intensity += (L.amb[1] - luzAmb.intensity) * k;
        luzDir.color.lerp(tc.setHex(L.dir[0]), k);
        luzDir.intensity += (L.dir[1] - luzDir.intensity) * k;
        luzCri.color.lerp(tc.setHex(L.cri[0]), k);
        luzCri.intensity += (L.cri[1] + pulsoOuro * 220 - luzCri.intensity) * k;
        cena.background.lerp(tc.setHex(L.fundo), k);
        cena.fog.color.copy(cena.background);
        matAnelChao.color.lerp(tc.setHex(L.anel), k);
        claridade += (L.brilho - claridade) * k;
        matBrilho.color.setScalar(claridade);
        halos.material.opacity = 0.8 * claridade;
        vagalumes.material.opacity = 0.95 * claridade;
    }

    /* --- eventos vindos do diretor --- */
    const api = {
        tipo: "3d",

        cena(n) {
            cenaAtual = n;
            if (n === 1) {
                luzAlvo = LUZ.c1;
                aplicarLuz(true, 0);
                pose = POSES.c1;
                camera.position.set(0, 34, 52);
                olhar.set(0, 2, 0);
                camera.fov = 46;
                camera.updateProjectionMatrix();
            } else if (n === 2) {
                irPara("c2a");
            } else if (n === 3) {
                luzAlvo = LUZ.c3;
                modoCor = 1;
                anelChao.visible = anelChao2.visible = true;
                irPara("c3");
            } else if (n === 4) {
                luzAlvo = LUZ.c4;
                irPara("c4a");
            } else if (n === 5) {
                velAlvo = 0.04;
            }
        },
        rachar() {
            fase = 1; faseT = 0;
            rachaduras.visible = true;
        },
        quebrar() {
            fase = 2; faseT = 0;
            corpo.visible = nucleo.visible = orbita.visible = rachaduras.visible = false;
            anelChao.visible = anelChao2.visible = false;
            frags.forEach((f) => { f.g.visible = true; f.g.position.copy(f.ini); f.t = 0; f.pousou = false; });
            onda.visible = true; ondaT = 0;
            tremor = 0.55;
            halo.material.opacity = 1;
            luzAlvo = LUZ.c2;
            irPara("c2b");
        },
        escolher() {
            pulsoOuro = 1;
        },
        tunel(v) {
            if (v > 0) {
                mundo.visible = false;
                irPara("c4t");
                cortarCamera(tempo);
                velTunel = Math.max(velTunel, 0.25);
            }
            velAlvo = v;
        },
        ilha(i) {
            if (i < 0) { mundo.visible = false; irPara("c4t"); cortarCamera(tempo); return; }
            mundo.visible = true;
            luzAlvo = LUZ.c4;
            aplicarLuz(true, 0);
            pose = { p: ILHAS[i].a.p, l: ILHAS[i].a.l, fov: 62, vel: 8, deriva: 0 };
            cortarCamera(tempo);
            pose = { p: ILHAS[i].b.p, l: ILHAS[i].b.l, fov: 62, vel: 1.5, deriva: 0 };
        },
        revelar() {
            revelado = true;
            velTunel = 0; velAlvo = 0;
            mundo.visible = true;
            frags.forEach((f) => { f.g.visible = true; });
            fantasma.visible = true;
            luzAlvo = LUZ.c5;
            aplicarLuz(true, 0);
            pose = POSES.c5in;
            cortarCamera(tempo);
            irPara("c5");
            anelChao.visible = anelChao2.visible = true;
            feixeT = 0;
        },

        resize() {
            const w = Math.max(1, window.innerWidth), h = Math.max(1, window.innerHeight);
            renderer.setSize(w, h, false);
            camera.aspect = w / h;
            escalaTela = Math.max(1, 1.6 / camera.aspect);
            camera.updateProjectionMatrix();
        },

        ponteiro(x, y) { mx = x; my = y; },

        atualizar(dt, t) {
            tempo = t;

            // --- câmera ---
            alvoCamera(t);
            const k = 1 - Math.exp(-pose.vel * dt);
            camera.position.lerp(posAlvo, k);
            olhar.lerp(olharAlvo, k);
            if (tremor > 0.001) {
                camera.position.x += (Math.sin(t * 61) + Math.sin(t * 37)) * tremor * 0.4;
                camera.position.y += Math.sin(t * 53) * tremor * 0.3;
                tremor *= Math.exp(-2.6 * dt);
            }
            camera.lookAt(olhar);
            roll = velTunel > 0.05 ? Math.sin(t * 0.9) * 0.08 * velTunel : 0;
            if (roll) camera.rotateZ(roll);
            const fovAlvo = pose.fov;
            if (Math.abs(camera.fov - fovAlvo) > 0.02) {
                camera.fov += (fovAlvo - camera.fov) * k;
                camera.updateProjectionMatrix();
            }

            // --- luzes ---
            pulsoOuro = Math.max(0, pulsoOuro - dt * 0.8);
            aplicarLuz(false, dt);

            // --- cristal ---
            if (mundo.visible) {
                if (claridade > 0.15) {
                    for (let i = 0; i < NF; i++) {
                        vPos[i * 3] = vBase[i * 3] + Math.sin(t * 0.5 + vFase[i]) * 0.35;
                        vPos[i * 3 + 1] = vBase[i * 3 + 1] + Math.sin(t * 0.9 + vFase[i] * 2) * 0.3;
                        vPos[i * 3 + 2] = vBase[i * 3 + 2] + Math.cos(t * 0.4 + vFase[i]) * 0.35;
                    }
                    gVaga.attributes.position.needsUpdate = true;
                }
                moverCarro(carroA, ROTA_A, t * 0.55, 0.2);
                moverCarro(carroB, ROTA_B, -t * 0.8, 0.18);
                cristal.position.y = CRISTAL_Y + Math.sin(t * 1.3) * 0.25;
                corpo.rotation.y += dt * 0.6;
                nucleo.rotation.y -= dt * 0.9;
                orbita.rotation.z += dt * 0.7;
                anelChao.rotation.z += dt * 0.3;
                anelChao2.rotation.z -= dt * 0.5;
                anelChao.scale.setScalar(1 + pulsoOuro * 0.5);

                if (fase === 0) {
                    matCristal.emissiveIntensity = 0.9 + 0.3 * Math.sin(t * 2);
                    halo.material.opacity = 0.55 + 0.15 * Math.sin(t * 2.1);
                } else if (fase === 1) {
                    faseT += dt;
                    const p = clamp(faseT / 1.4, 0, 1);
                    cristal.position.x = (Math.random() - 0.5) * 0.12 * p;
                    matCristal.emissiveIntensity = 0.9 + p * 2.2 * (0.5 + 0.5 * Math.sin(t * 70));
                    matRach.opacity = p;
                    luzCri.intensity = 60 + p * 80 * (0.5 + 0.5 * Math.sin(t * 50));
                    tremor = Math.max(tremor, p * 0.1);
                    halo.material.opacity = 0.6 + p * 0.4;
                } else {
                    faseT += dt;
                    cristal.position.x = 0;
                    if (!revelado) halo.material.opacity = Math.max(0, halo.material.opacity - dt * 0.7);
                }

                // onda de choque
                if (ondaT >= 0) {
                    ondaT += dt;
                    const s = 1 + ondaT * 17;
                    onda.scale.set(s, s, 1);
                    onda.material.opacity = clamp(1 - ondaT / 0.95, 0, 1);
                    if (ondaT > 0.95) { onda.visible = false; ondaT = -1; }
                }

                // fragmentos
                const alvoCor = revelado ? 2 : modoCor;
                frags.forEach((f, i) => {
                    if (!f.g.visible) return;
                    f.t += dt;
                    if (!f.pousou) {
                        const u = clamp((f.t - f.delay) / 2.1, 0, 1);
                        const e = 1 - Math.pow(1 - u, 3);
                        v1.lerpVectors(f.ini, f.fim, e);
                        v1.y += Math.sin(Math.PI * e) * 5.5;
                        f.g.position.copy(v1);
                        f.m.rotation.x += dt * (6 * (1 - u) + 0.4);
                        f.m.rotation.z += dt * (4 * (1 - u));
                        if (u >= 1) {
                            f.pousou = true;
                            f.pouso.visible = true;
                            f.onda = 0;
                        }
                    } else {
                        f.g.position.set(f.fim.x, f.fim.y + Math.sin(t * 1.6 + i) * 0.18, f.fim.z);
                        f.m.rotation.y += dt * 0.8;
                    }
                    // cores: violeta (quebrado) -> dourado (escolha) -> cor da região (final)
                    if (alvoCor === 2) tc.copy(f.cor);
                    else if (alvoCor === 1) tc.setHex(0xffc65a);
                    else tc.setHex(0xa77bff);
                    f.spr.material.color.lerp(tc, 1 - Math.exp(-3 * dt));
                    f.mat.emissive.lerp(tc.multiplyScalar(0.55), 1 - Math.exp(-3 * dt));
                    f.mat.emissiveIntensity = alvoCor === 2 ? 1.2 + 0.4 * Math.sin(t * 3 + i) : 1.1;
                    f.spr.scale.setScalar((alvoCor === 2 ? 3.6 : 2.6) + Math.sin(t * 2.4 + i) * 0.3);

                    // anel de impacto no chão
                    if (f.onda >= 0) {
                        f.onda += dt;
                        const s = 1 + f.onda * 6;
                        f.pouso.scale.set(s, 1, s);
                        f.pouso.material.opacity = clamp(1 - f.onda / 1.1, 0, 0.9);
                        if (f.onda > 1.1) { f.onda = -1; f.pouso.visible = false; }
                    }
                });

                // plot final: feixes, conexões, pulsos e cristal reagindo
                if (revelado) {
                    feixeT = Math.min(1, feixeT + dt / 1.4);
                    const e = 1 - Math.pow(1 - feixeT, 3);
                    reacao = Math.max(0, reacao - dt * 1.6);
                    frags.forEach((f, i) => {
                        f.feixe.visible = f.linha.visible = f.pulso.visible = true;
                        f.feixe.scale.y = Math.max(0.001, e);
                        f.feixe.material.opacity = 0.36 * e * (0.8 + 0.2 * Math.sin(t * 3 + i * 1.7));
                        f.linha.material.opacity = 0.75 * e;
                        const ciclo = t * 0.42 + i * 0.25;
                        const u = ciclo - Math.floor(ciclo);
                        const fl = Math.floor(ciclo);
                        if (fl !== f.ultimoCiclo) { if (f.ultimoCiclo >= 0 && e > 0.6) reacao = 1; f.ultimoCiclo = fl; }
                        const fp = u * (f.pts.length - 1);
                        const a = Math.floor(fp);
                        v1.lerpVectors(f.pts[a], f.pts[Math.min(a + 1, f.pts.length - 1)], fp - a);
                        f.pulso.position.copy(v1);
                        f.pulso.material.color.copy(f.cor).lerp(tc.setHex(0xffffff), 0.5);
                        f.pulso.material.opacity = e * (u < 0.1 ? u * 10 : 1);
                    });
                    fantasma.rotation.y += dt * 0.5;
                    fantasma.material.opacity = 0.3 + reacao * 0.5 + 0.08 * Math.sin(t * 2);
                    fantasma.scale.set(0.85, 1.55, 0.85).multiplyScalar(1 + reacao * 0.12);
                    halo.material.opacity = 0.22 + reacao * 0.5 + 0.06 * Math.sin(t * 2);
                    halo.scale.setScalar(5 + reacao * 3);
                    orbita.visible = true;
                    orbita.material.opacity = 0.35 + reacao * 0.4;
                }
            }

            // --- túnel ---
            velTunel += (velAlvo - velTunel) * (1 - Math.exp(-2.5 * dt));
            if (velTunel < 0.02 && velAlvo === 0) velTunel = 0;
            tunel.visible = velTunel > 0.02;
            const rapidez = velTunel * 1;
            if (tunel.visible) {
                for (let i = 0; i < NS; i++) {
                    rZ[i] += rVel[i] * rapidez * dt;
                    if (rZ[i] > 3) resetarRaio(i, -70 - Math.random() * 25);
                    dummy.position.set(Math.cos(rAng[i]) * rRaio[i], Math.sin(rAng[i]) * rRaio[i], rZ[i]);
                    dummy.scale.set(1, 1, rComp[i] * (0.3 + rapidez));
                    dummy.rotation.set(0, 0, 0);
                    dummy.updateMatrix();
                    raios.setMatrixAt(i, dummy.matrix);
                }
                raios.instanceMatrix.needsUpdate = true;
                for (let i = 0; i < NA; i++) {
                    const a = aneisT[i];
                    a.position.z += 38 * rapidez * dt;
                    if (a.position.z > 2) a.position.z -= 90;
                    const s = 0.5 + Math.min(1, (a.position.z + 90) / 90) * 0.5;
                    a.scale.setScalar(s);
                    a.material.opacity = 0.32 * rapidez;
                }
                fundoTunel.material.opacity = 0.4 * rapidez;
            }
            // estrelas: deriva lenta no mundo, correria no túnel
            const velEst = 1.2 + velTunel * 75;
            for (let i = 0; i < NE; i++) {
                const j = i * 3 + 2;
                estPos[j] += velEst * dt;
                if (estPos[j] > -10) {
                    estPos[j] -= 140;
                    estPos[j - 2] = (Math.random() - 0.5) * 130;
                    estPos[j - 1] = (Math.random() - 0.5) * 130;
                }
            }
            estGeo.attributes.position.needsUpdate = true;

            // anéis de pouso e onda encaram o chão; sprites já encaram a câmera
            renderer.render(cena, camera);
        },

        dispose() {
            cena.traverse((o) => {
                if (o.geometry) o.geometry.dispose();
                if (o.material) {
                    (Array.isArray(o.material) ? o.material : [o.material]).forEach((m) => {
                        if (m.map) m.map.dispose();
                        m.dispose();
                    });
                }
                if (o.isInstancedMesh) o.dispose();
            });
            texBrilho.dispose();
            texAnel.dispose();
            [...Object.values(geo), geoCristal, geoFeixe, geoPouso, geoAnelT].forEach((g) => g.dispose());
            renderer.dispose();
            if (renderer.forceContextLoss) renderer.forceContextLoss();
            canvas.style.display = "none";
        }
    };

    api.resize();
    return api;
}

/* ---------- 5) PALCO 2D ALTERNATIVO ---------- */

function criarPalco2D() {
    const raiz = $("fallback");
    const mapa = $("fbMapa");
    const ilha = $("fbIlha");
    const caCos = [...raiz.querySelectorAll(".h-fb-caco")];
    const cristalCv = $("fbCristal");
    let img = null;

    function desenhar(cv, linhas) {
        cv.width = linhas[0].length;
        cv.height = linhas.length;
        const g = cv.getContext("2d");
        g.clearRect(0, 0, cv.width, cv.height);
        linhas.forEach((linha, y) => [...linha].forEach((l, x) => {
            if (l === ".") return;
            g.fillStyle = PIXEL_CORES[l];
            g.fillRect(x, y, 1, 1);
        }));
    }
    desenhar(cristalCv, PIXEL_SPRITES.cristal);
    caCos.forEach((c) => desenhar(c, PIXEL_SPRITES.caco));

    raiz.hidden = false;
    document.body.classList.add("h-sem3d");
    raiz.dataset.cena = "1";
    // pré-carrega as 4 imagens das regiões para os flashes do túnel
    const pre = REGIOES.map((r) => { const i = new Image(); i.src = r.img; return i; });

    return {
        tipo: "2d",
        cena(n) {
            raiz.dataset.cena = String(n);
            if (n === 1) { raiz.dataset.fase = ""; desenhar(cristalCv, PIXEL_SPRITES.cristal); }
        },
        rachar() { mapa.classList.add("rachando"); },
        quebrar() {
            mapa.classList.remove("rachando");
            desenhar(cristalCv, PIXEL_SPRITES.cristalPartido);
            raiz.dataset.fase = "quebrado";
            mapa.classList.add("quebrou");
        },
        escolher() { raiz.dataset.ouro = "1"; },
        tunel(v) { raiz.dataset.tunel = v > 0 ? "1" : "0"; },
        ilha(i) {
            if (i < 0) { ilha.classList.remove("on"); return; }
            ilha.style.backgroundImage = "url('" + REGIOES[i].img + "')";
            ilha.style.setProperty("--cor", REGIOES[i].cor);
            ilha.classList.remove("on");
            void ilha.offsetWidth;
            ilha.classList.add("on");
        },
        revelar() {
            raiz.dataset.tunel = "0";
            raiz.dataset.fase = "final";
            ilha.classList.remove("on");
        },
        resize() { },
        ponteiro() { },
        atualizar() { },
        dispose() {
            raiz.hidden = true;
            pre.length = 0;
            document.body.classList.remove("h-sem3d");
        }
    };
}

/* ---------- 6) DIRETOR ---------- */

const el = {
    ui: $("ui"), narra: $("narra"), cap: $("narraCap"), tit: $("narraTit"), txt: $("narraTxt"),
    escolhas: $("escolhas"), cards: [...document.querySelectorAll(".h-card")], resposta: $("resposta"),
    conceito: $("conceito"), cReg: $("conceitoReg"), cPal: $("conceitoPal"), cSub: $("conceitoSub"),
    final: $("final"), flash: $("flash"), pular: $("pular"), som: $("som"), somTxt: $("somTxt"), carga: $("carga")
};

let palco = null;
let raf = 0, ultimo = 0, encerrado = false, redimensionar = false;
let cenaNum = 0;
let escolhaIdx = -1;
// o que já aconteceu no palco: permite reconstruir tudo se o 3D cair para o 2D
const memo = { cena: 0, rachou: false, quebrou: false, tunel: 0, ilha: -1, revelado: false, escolheu: false };

/* --- máquina de estados: só as transições listadas são aceitas --- */
let estado = "carregando";
const TRANSICOES = {
    carregando: ["cena1"],
    cena1: ["cena2"],
    cena2: ["cena3"],
    cena3: ["resposta"],     // espera o jogador
    resposta: ["cena4"],
    cena4: ["cena5"],
    cena5: []
};
function ir(novo) {
    if (encerrado || estado === "saindo") return false;
    if (!(TRANSICOES[estado] || []).includes(novo)) return false;
    estado = novo;
    limparFila();
    CENAS[novo]();
    return true;
}

/* --- ajudantes de palco (registram no memo) --- */
const PAL = {
    cena(n) { memo.cena = n; palco.cena(n); },
    rachar() { memo.rachou = true; palco.rachar(); },
    quebrar() { memo.quebrou = true; palco.quebrar(); },
    escolher() { memo.escolheu = true; palco.escolher(); },
    tunel(v) { memo.tunel = v; palco.tunel(v); },
    ilha(i) { memo.ilha = i; palco.ilha(i); },
    revelar() { memo.revelado = true; palco.revelar(); }
};
function reconstruir(novo) {
    novo.cena(memo.cena);
    if (memo.rachou) novo.rachar();
    if (memo.quebrou) novo.quebrar();
    if (memo.escolheu) novo.escolher();
    if (memo.tunel) novo.tunel(memo.tunel);
    if (memo.ilha >= 0) novo.ilha(memo.ilha);
    if (memo.revelado) novo.revelar();
}

/* --- UI --- */
function definirCena(n) {
    cenaNum = n;
    el.ui.dataset.cena = String(n);
}
function narrar(chave, atrasoTexto = 0.5) {
    const t = TEXTOS[chave];
    el.cap.textContent = t.cap;
    escrever(el.tit, t.tit, 0.05, 0.1);
    escrever(el.txt, t.txt, atrasoTexto, 0.075);
    el.narra.classList.add("on");
}
function esconderNarra() { el.narra.classList.remove("on"); }

function flash() {
    el.flash.classList.remove("on");
    void el.flash.offsetWidth;
    el.flash.classList.add("on");
}

function mostrarConceito(i) {
    const r = REGIOES[i];
    el.conceito.style.setProperty("--cor", r.cor);
    el.cReg.textContent = r.nome;
    el.cPal.textContent = r.palavra;
    el.cSub.textContent = r.sub;
    el.conceito.classList.remove("on");
    void el.conceito.offsetWidth;
    el.conceito.classList.add("on");
}
function esconderConceito() { el.conceito.classList.remove("on"); }

/* --- as 5 cenas (tempos em segundos de "tempo de jogo") --- */
const CENAS = {
    cena1() {
        definirCena(1);
        PAL.cena(1);
        Som.humor("c1");
        depois(1.6, () => narrar("c1"));
        depois(9.6, esconderNarra);
        depois(10.4, () => ir("cena2"));
    },

    cena2() {
        definirCena(2);
        PAL.cena(2);
        Som.humor("c1");
        depois(0.5, () => { PAL.rachar(); Som.rachar(); });
        depois(1.6, () => narrar("c2", 0.9));
        depois(2.0, () => { PAL.quebrar(); Som.quebra(); Som.humor("c2"); });
        depois(8.2, esconderNarra);
        depois(9.0, () => ir("cena3"));
    },

    cena3() {
        definirCena(3);
        PAL.cena(3);
        Som.humor("c3");
        depois(0.7, () => narrar("c3", 0.4));
        depois(2.6, () => {
            el.escolhas.classList.add("on");
            el.cards.forEach((c) => { c.disabled = false; });
        });
        // não há "depois(...ir)": a cena 3 espera o jogador (clique ou teclas 1 e 2)
    },

    resposta() {
        const card = el.cards[escolhaIdx];
        const caminho = card.dataset.caminho;
        try { sessionStorage.setItem("caminho", caminho); } catch (e) { /* modo privado: segue sem salvar */ }
        el.cards.forEach((c, i) => {
            c.disabled = true;
            c.setAttribute("aria-pressed", i === escolhaIdx ? "true" : "false");
            c.classList.toggle("escolhido", i === escolhaIdx);
            c.classList.toggle("recuado", i !== escolhaIdx);
        });
        PAL.escolher();
        Som.escolha();
        escrever(el.resposta, RESPOSTAS[caminho], 0.5, 0.07);
        el.resposta.classList.add("on");
        depois(4.2, () => ir("cena4"));
    },

    cena4() {
        definirCena(4);
        el.escolhas.classList.remove("on");
        el.resposta.classList.remove("on");
        el.narra.classList.remove("on");
        PAL.cena(4);
        Som.humor("c4");
        Som.salto();
        depois(0.2, () => narrar("c4", 0.2));
        depois(1.0, () => { PAL.tunel(1); flash(); });
        depois(1.8, esconderNarra);
        REGIOES.forEach((_, i) => {
            const t0 = 2.1 + i * 1.7;
            depois(t0, () => { PAL.ilha(i); mostrarConceito(i); flash(); Som.corte(i); });
            depois(t0 + 1.45, () => { PAL.ilha(-1); esconderConceito(); });
        });
        depois(2.1 + 4 * 1.7 + 0.3, () => ir("cena5"));
    },

    cena5() {
        definirCena(5);
        PAL.cena(5);
        Som.humor("c5");
        depois(1.4, () => { PAL.revelar(); flash(); Som.revelacao(); });
        depois(2.0, () => narrar("c5", 0.5));
        depois(5.6, () => {
            el.final.hidden = false;
            requestAnimationFrame(() => el.final.classList.add("on"));
            el.final.focus({ preventScroll: true });
        });
    }
};

/* --- entrada do jogador --- */
function escolher(i) {
    if (estado !== "cena3" || escolhaIdx >= 0) return;       // sem cliques repetidos
    if (!el.escolhas.classList.contains("on")) return;       // ainda não apareceu
    escolhaIdx = i;
    ir("resposta");
}

function atualizarBotaoSom() {
    const est = !Som.ativo ? "espera" : (Som.ligado ? "on" : "off");
    el.som.dataset.estado = est;
    el.som.setAttribute("aria-pressed", est === "on" ? "true" : "false");
    const txt = est === "espera" ? "ATIVAR SOM" : est === "on" ? "SOM" : "MUDO";
    el.somTxt.textContent = txt;
    el.som.setAttribute("aria-label", est === "on" ? "Silenciar som" : "Ativar som");
}

function ativarSomPorGesto(e) {
    if (e && e.target && el.som.contains(e.target)) return;   // o botão cuida de si mesmo
    if (!Som.ligado || Som.ativo) return;
    Som.iniciar();
    Som.humor(["c1", "c1", "c2", "c3", "c4", "c5"][clamp(memo.cena, 0, 5)] || "c1");
    atualizarBotaoSom();
}

/* --- saída e limpeza completa --- */
function encerrar() {
    if (encerrado) return;
    encerrado = true;
    cancelAnimationFrame(raf);
    raf = 0;
    limparFila();
    removerOuvintes();
    Som.fechar();
    if (palco) {
        try { palco.dispose(); } catch (e) { /* já liberado */ }
        palco = null;
    }
}

function sair(e) {
    if (e) e.preventDefault();
    if (estado === "saindo") return;
    estado = "saindo";
    document.body.classList.add("saindo");
    encerrar();
    setTimeout(() => { window.location.href = DESTINO; }, 380);
}

/* --- loop principal --- */
function frame(agora) {
    raf = requestAnimationFrame(frame);
    const dt = Math.min((agora - ultimo) / 1000, 0.05);
    ultimo = agora;
    relogio += dt;
    try {
        if (redimensionar) { redimensionar = false; palco.resize(); }
        rodarFila();
        if (palco) palco.atualizar(dt, relogio);
    } catch (err) {
        console.error("[historia]", err);
        if (palco && palco.tipo === "3d") trocarPara2D();
    }
}

function iniciarLoop() {
    cancelAnimationFrame(raf);
    ultimo = performance.now();
    raf = requestAnimationFrame(frame);
}

function trocarPara2D() {
    if (encerrado) return;
    try { palco.dispose(); } catch (e) { /* ignora */ }
    palco = criarPalco2D();
    reconstruir(palco);
}

function pausar() {
    cancelAnimationFrame(raf);
    raf = 0;
    Som.pausar();
    document.body.classList.add("h-pausado");
}
function retomar() {
    if (encerrado || raf) return;
    document.body.classList.remove("h-pausado");
    Som.retomar();
    iniciarLoop();
}

/* --- carregamento do Three.js (com tempo limite) --- */
function webglOk() {
    try {
        const c = document.createElement("canvas");
        const g = c.getContext("webgl2") || c.getContext("webgl");
        if (!g) return false;
        const x = g.getExtension("WEBGL_lose_context");
        if (x) x.loseContext();
        return true;
    } catch (e) {
        return false;
    }
}

async function carregarThree() {
    let id = 0;
    const limite = new Promise((_, rej) => { id = setTimeout(() => rej(new Error("Three.js demorou demais")), 9000); });
    try {
        return await Promise.race([import(THREE_URL), limite]);
    } finally {
        clearTimeout(id);
    }
}

async function escolherPalco() {
    if (reduzir || !webglOk()) return criarPalco2D();
    try {
        const THREE = await carregarThree();
        if (encerrado) return null;
        return criarPalco3D(THREE);
    } catch (e) {
        console.warn("[historia] 3D indisponível, usando versão 2D:", e);
        return criarPalco2D();
    }
}

/* --- início --- */
async function iniciar() {
    // links de saída: limpam tudo e navegam (sem JS, o href funciona sozinho)
    on(el.pular, "click", sair);
    on(el.final, "click", sair);

    try {
        // som: preferência da sessão + ativação só após interação
        try { if (sessionStorage.getItem("historia_som") === "off") Som.definir(false); } catch (e) { /* ignora */ }
        on(el.som, "click", () => {
            if (!Som.ativo) {
                Som.definir(true);
                Som.iniciar();
                Som.humor(["c1", "c1", "c2", "c3", "c4", "c5"][clamp(memo.cena, 0, 5)] || "c1");
            } else {
                Som.alternar();
            }
            try { sessionStorage.setItem("historia_som", Som.ligado ? "on" : "off"); } catch (e) { /* ignora */ }
            atualizarBotaoSom();
        });
        on(window, "pointerdown", ativarSomPorGesto, { passive: true });
        on(window, "keydown", ativarSomPorGesto, { passive: true });
        atualizarBotaoSom();

        palco = await escolherPalco();
        if (encerrado || !palco) return;

        // escolha por clique
        el.cards.forEach((c, i) => on(c, "click", () => escolher(i)));

        on(window, "keydown", (e) => {
            if (e.ctrlKey || e.metaKey || e.altKey) return;
            if (e.key === "1") escolher(0);
            else if (e.key === "2") escolher(1);
            else if (e.key === " " && estado === "cena5" && !el.final.hidden && document.activeElement === el.final) sair(e);
        });
        on(window, "pointermove", (e) => {
            if (e.pointerType === "touch") return;
            palco.ponteiro((e.clientX / window.innerWidth) * 2 - 1, (e.clientY / window.innerHeight) * 2 - 1);
        }, { passive: true });
        on(window, "resize", () => { redimensionar = true; });
        on(window, "orientationchange", () => { redimensionar = true; });
        on(document, "visibilitychange", () => { document.hidden ? pausar() : retomar(); });
        on(window, "pagehide", encerrar);
        on($("cena3d"), "webglcontextlost", (e) => { e.preventDefault(); trocarPara2D(); });

        document.body.classList.remove("h-carregando");
        el.carga.hidden = true;

        if (document.hidden) { document.body.classList.add("h-pausado"); }
        else iniciarLoop();
        ir("cena1");
    } catch (err) {
        // qualquer falha: a navegação nunca fica presa
        console.error("[historia]", err);
        document.body.classList.remove("h-carregando");
        el.carga.hidden = true;
        el.final.hidden = false;
        el.final.classList.add("on");
    }
}

// Voltar pelo histórico (bfcache) traz a página já encerrada: recarrega para recomeçar limpo.
// Este é o único ouvinte fora do registro, de propósito (precisa sobreviver ao encerrar()).
window.addEventListener("pageshow", (e) => { if (e.persisted) window.location.reload(); });

iniciar();
