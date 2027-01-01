# Catálogo MY5 Encontro

Primeira interface web responsiva para o diretório de parceiros.

## Fonte de dados
A interface consulta somente:
- `public.partner_categories` — categorias ativas.
- `public.partner_directory` — estabelecimentos com `is_published = true` e `verification_status = 'verified'`.

A interface não consulta nem expõe candidatos pendentes, leads, dados privados de usuários, mensagens ou preferências.

## Configuração
1. Copie `config.example.js` para `config.js`.
2. Informe a URL do projeto MY5 Encontro e a chave pública (publishable/anon).
3. Sirva a pasta `web/catalogo` em um servidor HTTP estático.

Nunca use service_role, secret key ou chave OpenAI no navegador. O RLS do banco continua sendo a autoridade final.

## Estado
O repositório MY5 Encontro ainda não contém uma aplicação web principal. Esta pasta entrega uma primeira página independente de catálogo; não representa integração de navegação, autenticação, domínio ou deploy. O link “Entrar” e o link de início são pontos de integração para rotas futuras. A candidatura de parceiros ainda usa contato por e-mail, não um fluxo de adesão autenticado.
