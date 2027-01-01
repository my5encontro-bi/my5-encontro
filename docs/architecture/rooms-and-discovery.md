# MY5 Encontro — Salas dinâmicas, descoberta e crescimento nacional

Status: especificação funcional e técnica inicial. Este documento não representa implementação de banco, frontend ou publicação.

## Decisões oficiais
- Uma única conta e um único perfil MY5 Encontro.
- Três categorias obrigatórias no lobby: Diversidade, Relacionamentos e Localização.
- Não criar categoria, sala, tag ou landing page de religião/Comunidade Axé.
- Usuários escolhem voluntariamente quais salas frequentar.
- Preferências de identidade, orientação e objetivo são opcionais e tratadas como dados sensíveis.
- Descoberta de perfis e filtros de pessoas respeitam compatibilidade recíproca, bloqueios e estado de moderação.
- Salas e participação não alteram nem substituem a compatibilidade recíproca para descoberta de perfis ou mensagens privadas.

## Experiência
### Lobby
Três abas:
1. Diversidade — salas de heterossexuais, homens gays, mulheres lésbicas, bissexuais, pansexuais, pessoas trans e travestis, pessoas não binárias/queer, casais e diversidade geral.
2. Relacionamentos — namoro sério, relacionamento, amizade, bate-papo, encontros casuais e casais/conexões.
3. Localização — Brasil, estados, cidades e regiões. Estados e cidades devem vir de catálogo geográfico, não de uma lista manual limitada.

A mesma sala pode ser encontrada por mais de uma aba; isso é uma classificação de navegação, não salas duplicadas.

### Participação
- Entrar/sair de sala voluntariamente.
- Participação múltipla por usuário.
- Contagem online agregada, sem revelar presença individual a quem não tem permissão.
- Sala sem atividade recomenda outras salas, sem divulgar dados de participantes.
- Filtros cruzados combinam categoria, intenção e localização.
- Filtros de perfil só retornam pessoas que atendem aos critérios recíprocos de ambos os lados.

## Modelo de dados proposto
A confirmar contra o schema existente antes de qualquer migration:
- room_categories: slug, name, description, sort_order, active.
- rooms: category_id, slug, name, description, visibility, active, location_scope, state_code, city_code.
- room_memberships: room_id, user_id, joined_at, last_seen_at, status.
- room_messages: room_id, sender_id, body, created_at, moderation_status.
- room_reports: room_id, message_id opcional, reporter_id, reported_user_id, reason, details, status.
- room_moderation_actions: room_id, target_user_id, moderator_id, action, reason, created_at.
- room_filter metadata deve referenciar preferências já existentes quando possível, sem duplicar atributos sensíveis.

## Segurança obrigatória
- RLS habilitado em todas as tabelas expostas.
- Membros só leem/enviam mensagens de salas em que participam, respeitando bloqueios e suspensões.
- Não usar SECURITY DEFINER sem necessidade demonstrada, search_path fixo, validação auth.uid() e privilégios mínimos.
- Nunca expor service_role, chaves secretas ou dados privados em frontend, SEO, News ou projetos parceiros.
- Denúncia e bloqueio acessíveis no contexto da sala e da mensagem.
- Moderação por role confiável em app_metadata; nunca por user_metadata editável.
- Rate limits, anti-spam, retenção e trilha de auditoria definidos antes do lançamento.
- Não mostrar contagem online se não houver fonte confiável e política de privacidade aprovada.

## Integração SEO
- SEO indexa somente páginas públicas e não personalizadas, por exemplo páginas editoriais/landing pages de intenção e páginas institucionais por cidade.
- Nunca indexar perfis, nomes, fotos, salas privadas, membros, mensagens, pesquisas, preferências ou dados de localização individual.
- Evitar gerar milhares de páginas quase idênticas. Publicar apenas páginas com conteúdo útil, canonical correto e indexability aprovada.
- Sitemaps, robots.txt, metadados, canonical, dados estruturados e desempenho devem ser auditados antes de liberar indexação.
- O projeto SEO conectado foi localizado e está ACTIVE_HEALTHY; o projeto SEO contém o registro de projeto MY5, mas ainda não há domínio associado a esse projeto. Não há páginas registradas para o domínio.

## Integração News
- News pode apoiar conteúdo editorial e distribuição de notícias/campanhas públicas, com curadoria e revisão.
- Não enviar dados pessoais, perfis, mensagens, preferências ou eventos privados para News.
- O projeto Supabase associado a News foi encontrado, mas está INACTIVE; integração operacional depende de restauração/validação e auditoria do schema.

## Ordem de implementação
1. Auditar schema atual, migrations, RLS, funções e frontend.
2. Confirmar compatibilidade das tabelas propostas com o modelo atual.
3. Implementar migration mínima com RLS e testes negativos/positivos.
4. Implementar APIs/Realtime e presença agregada.
5. Implementar lobby de três abas, sala, filtros cruzados e moderação.
6. Testar com contas de teste: compatibilidade recíproca, bloqueios, isolamento entre salas, spam e permissões.
7. Integrar SEO/News apenas com conteúdo público aprovado.
8. Homologar, então preparar deploy.

## Estado observado nesta auditoria
- O projeto MY5 Encontro está ACTIVE_HEALTHY, mas as ferramentas de leitura do banco falharam por autenticação do usuário de leitura/SQL. Nenhuma alteração de banco foi aplicada nesta etapa.
- O repositório GitHub contém README e a Edge Function my5-ai-assistant; o frontend completo ainda não foi confirmado no repositório.
- A implementação das salas não foi executada nem testada.
