-- EXECUTE NO SQL EDITOR DO PROJETO SUPABASE
-- 1) Registra o tempo total das novas partidas.
ALTER TABLE public.quiz_results
ADD COLUMN IF NOT EXISTS elapsed_seconds integer;

-- 2) Libera consulta apenas para a professora autenticada pelo e-mail autorizado.
GRANT SELECT ON TABLE public.quiz_results TO authenticated;

DROP POLICY IF EXISTS "Somente professora pode consultar resultados" ON public.quiz_results;

CREATE POLICY "Somente professora pode consultar resultados"
ON public.quiz_results
FOR SELECT
TO authenticated
USING ((auth.jwt() ->> 'email') = 'ana.paula.lobo.17@gmail.com');

-- Alunos continuam podendo inserir resultados pela política INSERT já existente.
-- Não crie política SELECT para anon/public.
