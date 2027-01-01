# MY5 Encontro — Rede de Parceiros

## Objetivo
Catálogo nacional de estabelecimentos e fornecedores que podem apoiar experiências ligadas ao MY5 Encontro: hotéis/pousadas, motéis, floriculturas, presentes, gastronomia, bares, eventos, lazer e tecnologia.

## Limites de dados e privacidade
- O diretório contém somente dados cadastrais/comerciais de estabelecimentos.
- Nunca importar perfis, preferências, identidade, curtidas, matches, participação em salas, conversas, mensagens, denúncias ou localização privada de usuários do MY5.
- Registros Afro Local são candidatos, não parceiros confirmados.
- Situação cadastral ativa não comprova operação atual, qualidade, disponibilidade, aceitação de parceria ou autorização para contato de marketing.
- Não realizar contato externo automático. Telefone/e-mail público não equivale a consentimento para marketing.

## Implementação de banco
- `public.partner_categories`: categorias do diretório.
- `public.partner_directory`: candidatos e estabelecimentos aprovados.
- RLS habilitado nas duas tabelas.
- Leitura anônima: somente categorias ativas e parceiros com `is_published=true` e `verification_status='verified'`.
- Gestão: contas autenticadas com `app_metadata.role` confiável `admin` ou `moderator`; `user_metadata` não é usado para autorização.
- Importações entram como `pending_review` e `is_published=false`.
- Constraint impede publicação sem status verificado.
- Índice único evita duplicatas por nome/categoria/município/UF/CNAE.

## Categorias do diretório
1. Hospedagem (hotéis e pousadas; motéis devem ser individualmente classificados)
2. Motéis
3. Floriculturas e flores
4. Presentes e experiências
5. Restaurantes e gastronomia
6. Bares e botecos
7. Eventos e entretenimento
8. Lazer e atividades
9. Tecnologia e serviços digitais

## Fonte Afro Local — fotografia de 2027-01-01
Contagens por CNAEs selecionados, situação cadastral ativa e nome fantasia preenchido:
- Gastronomia (5611201, 5611203, 5620101, 5620102, 5620104): 1.262 estabelecimentos ativos; 224 com nome fantasia.
- Bares (5611204, 5611205): 175 ativos; 30 com nome fantasia.
- Eventos/produção (8230001, 8230002, 9001902, 9001903): 378 ativos; 42 com nome fantasia.
- Tecnologia (6201501, 6202300, 6203100, 6204000, 6209100, 6311900, 6319400): 269 ativos; 170 com nome fantasia.

Esses números são filtros cadastrais de CNAE e não equivalem a empresas validadas ou interessadas em parceria. Algumas atividades são amplas ou classificadas de forma imperfeita; revisar nome, CNAE, atividade efetiva e localização antes de qualquer promoção.

## Importação MY5 Encontro — 2027-01-01
Total no banco: 110 candidatos, todos não publicados e em revisão:
- Hospedagem: 21
- Floriculturas: 9
- Presentes: 3
- Gastronomia: 18
- Bares: 18
- Eventos: 18
- Tecnologia: 23
- Motéis: 0 candidatos confirmados
- Lazer: 0 candidatos importados nesta etapa

Verificação de duplicatas: 0 duplicatas no catálogo após índice de identidade.
Teste como role `anon`: 9 categorias visíveis e 0 parceiros visíveis. Portanto, nenhum candidato pendente é exposto ao público.

## Próximas etapas para lançamento
1. Revisar cada candidato: nome fantasia, CNAE, atividade efetiva, situação atual, município e canais comerciais públicos.
2. Confirmar individualmente hotéis, pousadas e motéis; não classificar por suposição.
3. Obter consentimento expresso antes de qualquer prospecção/campanha.
4. Publicar somente estabelecimentos verificados e autorizados.
5. Construir a interface frontend: categorias, busca por estado/município, página de parceiro e ofertas.
6. Criar fluxo de reivindicação/cadastro de parceiro, moderação e auditoria.
7. Testar RLS com contas reais anon/authenticated/admin e revisar alertas de segurança já existentes no projeto.
8. Configurar domínio, políticas legais, privacidade e retenção antes da publicação.

## Estado
Base de dados e catálogo de candidatos ampliado para 110 entradas. RLS e teste anônimo verificados. Ainda não há integração frontend, verificação comercial individual, contato com empresas, ofertas ativas ou publicação pública do catálogo.