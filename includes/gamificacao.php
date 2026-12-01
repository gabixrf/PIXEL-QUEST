<?php
/**
 * PIXEL QUEST — regras centralizadas de conquistas.
 * Usa exclusivamente as tabelas e relações já presentes no banco atual.
 */

if (!function_exists('conceder_conquistas')) {
    function conceder_conquistas(PDO $conexao, int $usuarioId): array
    {
        $criterios = [];

        // 1. Primeiro Pergaminho: concluiu ao menos um exercício de código.
        $st = $conexao->prepare(
            "SELECT COUNT(*) FROM progresso
             WHERE usuario_id = ? AND exercicio_id IS NOT NULL AND concluido = 1"
        );
        $st->execute([$usuarioId]);
        $criterios['primeiro_exercicio'] = (int) $st->fetchColumn() > 0;

        // 2. Mente Lógica: concluiu todas as atividades de pelo menos uma aula.
        $st = $conexao->prepare(
            "SELECT a.id,
                (SELECT COUNT(*) FROM exercicios e
                 WHERE e.aula_id = a.id AND e.ativo = 1) +
                (SELECT COUNT(*) FROM questoes q
                 WHERE q.aula_id = a.id AND q.ativa = 1) AS total,
                (SELECT COUNT(*) FROM progresso p
                 INNER JOIN exercicios e ON e.id = p.exercicio_id
                 WHERE e.aula_id = a.id AND e.ativo = 1
                   AND p.usuario_id = ? AND p.concluido = 1) +
                (SELECT COUNT(*) FROM progresso_questoes pq
                 INNER JOIN questoes q ON q.id = pq.questao_id
                 WHERE q.aula_id = a.id AND q.ativa = 1
                   AND pq.usuario_id = ?) AS feitos
             FROM aulas a WHERE a.publicada = 1"
        );
        $st->execute([$usuarioId, $usuarioId]);
        $aulas = $st->fetchAll(PDO::FETCH_ASSOC);
        $criterios['aula_completa'] = false;
        foreach ($aulas as $aula) {
            $total = (int) $aula['total'];
            if ($total > 0 && (int) $aula['feitos'] >= $total) {
                $criterios['aula_completa'] = true;
                break;
            }
        }

        // 3. Desbravador: concluiu ao menos uma missão.
        $st = $conexao->prepare(
            "SELECT COUNT(*) FROM progresso
             WHERE usuario_id = ? AND missao_id IS NOT NULL AND concluido = 1"
        );
        $st->execute([$usuarioId]);
        $criterios['primeira_missao'] = (int) $st->fetchColumn() > 0;

        // 4. Guardião da Lógica: concluiu as atividades das quatro regiões ativas.
        $st = $conexao->prepare(
            "SELECT r.id,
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
        $st->execute([$usuarioId, $usuarioId]);
        $regioes = $st->fetchAll(PDO::FETCH_ASSOC);
        $todasRegioes = count($regioes) === 4;
        foreach ($regioes as $regiao) {
            $total = (int) $regiao['total'];
            if ($total === 0 || (int) $regiao['feitos'] < $total) {
                $todasRegioes = false;
                break;
            }
        }
        $criterios['todas_regioes'] = $todasRegioes;

        $st = $conexao->prepare('SELECT id, nome, criterio FROM conquistas');
        $st->execute();
        $catalogo = $st->fetchAll(PDO::FETCH_ASSOC);
        $novas = [];

        $insert = $conexao->prepare(
            'INSERT IGNORE INTO usuario_conquistas (usuario_id, conquista_id) VALUES (?, ?)'
        );
        foreach ($catalogo as $conquista) {
            $criterio = $conquista['criterio'];
            if (!empty($criterios[$criterio])) {
                $insert->execute([$usuarioId, (int) $conquista['id']]);
                if ($insert->rowCount() === 1) {
                    $novas[] = $conquista['nome'];
                }
            }
        }

        return $novas;
    }
}

if (!function_exists('lista_conquistas')) {
    function lista_conquistas(PDO $conexao, int $usuarioId): array
    {
        $st = $conexao->prepare(
            "SELECT c.id, c.nome, c.descricao, c.icone, c.criterio,
                    uc.desbloqueada_em,
                    CASE WHEN uc.id IS NULL THEN 0 ELSE 1 END AS desbloqueada
             FROM conquistas c
             LEFT JOIN usuario_conquistas uc
               ON uc.conquista_id = c.id AND uc.usuario_id = ?
             ORDER BY c.id"
        );
        $st->execute([$usuarioId]);
        return $st->fetchAll(PDO::FETCH_ASSOC);
    }
}
