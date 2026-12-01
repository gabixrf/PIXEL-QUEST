<?php
/**
 * Renderiza o campo "conteudo" das aulas em HTML seguro.
 *
 * Regras (tudo é escapado antes de virar HTML):
 *  - Linha só com letras MAIÚSCULAS (ex.: "OBJETIVO DA AULA")  -> subtítulo
 *  - "# Texto"  -> título       |  "## Texto" -> subtítulo
 *  - Linha começando com 4 espaços ou TAB                       -> bloco de código
 *  - Linhas começando com "- "                                  -> lista
 *  - **texto**                                                  -> negrito
 *  - Linha em branco separa parágrafos; quebra simples vira <br>
 */

function pq_eh_subtitulo(string $linha): bool
{
    if ($linha === "" || $linha[0] === " " || $linha[0] === "\t") {
        return false;
    }
    $t = trim($linha);
    $tam = mb_strlen($t, "UTF-8");
    if ($tam < 4 || $tam > 80) {
        return false;
    }
    // Frases terminam em ponto; títulos não (podem terminar em "?").
    if (preg_match('/[.!;:,]$/u', $t)) {
        return false;
    }
    // Ignora chamadas como input() e textos entre parênteses.
    $sem = preg_replace('/\b[a-z_]+\(\)/u', '', $t);
    $sem = preg_replace('/\([^)]*\)/u', '', $sem);
    if (!preg_match('/\p{Lu}{3,}/u', $sem)) {
        return false;
    }
    return !preg_match('/\p{Ll}/u', $sem);
}

function pq_inline(string $texto): string
{
    $seguro = htmlspecialchars($texto, ENT_QUOTES, "UTF-8");
    return preg_replace('/\*\*(.+?)\*\*/u', '<strong>$1</strong>', $seguro);
}

function pq_renderizar_conteudo(string $texto): string
{
    $linhas = explode("\n", str_replace(["\r\n", "\r"], "\n", $texto));
    $html = "";
    $paragrafo = [];
    $codigo = [];
    $lista = [];

    $fechar = function () use (&$html, &$paragrafo, &$codigo, &$lista) {
        if ($paragrafo) {
            $html .= '<p>' . implode('<br>', array_map('pq_inline', $paragrafo)) . '</p>';
            $paragrafo = [];
        }
        if ($codigo) {
            while ($codigo && trim(end($codigo)) === "") {
                array_pop($codigo);
            }
            if ($codigo) {
                $html .= '<pre class="pq-codigo"><code>' . htmlspecialchars(implode("\n", $codigo), ENT_QUOTES, "UTF-8") . '</code></pre>';
            }
            $codigo = [];
        }
        if ($lista) {
            $html .= '<ul>' . implode('', array_map(fn($i) => '<li>' . pq_inline($i) . '</li>', $lista)) . '</ul>';
            $lista = [];
        }
    };

    foreach ($linhas as $linha) {
        $linha = rtrim($linha);
        $eCodigo = $linha !== "" && preg_match('/^( {4}|\t)/', $linha) === 1;

        if ($eCodigo) {
            if (!$codigo) {
                $fechar();
            }
            $codigo[] = preg_replace('/^( {4}|\t)/', '', $linha);
            continue;
        }

        if ($linha === "") {
            if ($codigo) {
                $codigo[] = "";   // linha em branco dentro de um bloco de código
            } else {
                $fechar();
            }
            continue;
        }

        if ($codigo) {
            $fechar();
        }

        if (strncmp($linha, "## ", 3) === 0) {
            $fechar();
            $html .= '<h4 class="pq-conteudo-subtitulo">' . pq_inline(substr($linha, 3)) . '</h4>';
        } elseif (strncmp($linha, "# ", 2) === 0) {
            $fechar();
            $html .= '<h3 class="pq-conteudo-titulo">' . pq_inline(substr($linha, 2)) . '</h3>';
        } elseif (pq_eh_subtitulo($linha)) {
            $fechar();
            $html .= '<h4 class="pq-conteudo-subtitulo">' . pq_inline($linha) . '</h4>';
        } elseif (strncmp($linha, "- ", 2) === 0) {
            if ($paragrafo) {
                $fechar();
            }
            $lista[] = substr($linha, 2);
        } else {
            if ($lista) {
                $fechar();
            }
            $paragrafo[] = trim($linha);
        }
    }
    $fechar();
    return $html;
}
