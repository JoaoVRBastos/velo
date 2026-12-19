-- Projetos Supabase criados recentemente não concedem mais privilégios
-- automáticos às roles da Data API em tabelas novas do schema public.
-- O projeto de produção (mais antigo) recebeu esses GRANTs por padrão;
-- o de preview não, e o front recebia "permission denied for table orders".
-- Explicitar aqui mantém os dois ambientes idênticos a partir das migrações.
-- O acesso efetivo continua controlado pelas policies de RLS da tabela.
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.orders TO anon, authenticated, service_role;
