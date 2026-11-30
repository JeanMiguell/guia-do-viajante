-- Intencionalmente vazia.
--
-- Esta migration criava a conta admin com e-mail e senha fixos no código.
-- A criação do admin agora é feita na inicialização da aplicação por
-- project.linhadotempo.config.AdminUserInitializer, lendo as variáveis
-- ADMIN_NAME, ADMIN_EMAIL e ADMIN_PASSWORD do ambiente (.env).
--
-- Bancos onde a versão antiga já foi aplicada têm o checksum realinhado
-- automaticamente por project.linhadotempo.config.FlywayConfig.
SELECT 1;
