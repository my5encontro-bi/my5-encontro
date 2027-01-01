-- Seed 33 Afro Local candidates from the 2027-01-01 read-only review.
-- No phone/email/CNPJ or personal data is copied. All entries remain unpublished.
create unique index if not exists partner_directory_candidate_identity_uq
  on public.partner_directory (
    lower(display_name), category_slug,
    coalesce(municipality,''), coalesce(state_code,''), coalesce(cnae_code,'')
  );

insert into public.partner_categories (slug,name,description,sort_order) values
 ('moteis','Motéis','Estabelecimentos identificados por atividade de motel; validar operação e nome antes de publicar.',15)
on conflict (slug) do nothing;

insert into public.partner_directory
(display_name,category_slug,municipality,state_code,cnae_code,verification_status,is_published)
values
('AIKO FLORICULTURA SUDOESTE','floriculturas','Brasília','DF','4789002','pending_review',false),
('ALEX FLORES','floriculturas','Domingos Martins','ES','4789002','pending_review',false),
('CAFE E AMOR FLORICULTURA','floriculturas','Várzea Grande','MT','4789002','pending_review',false),
('ESPLENDOR FLORA E PAISAGISMO','floriculturas','Jaciara','MT','4789002','pending_review',false),
('FLORICULTURA ATELIE CASA & JARDIM','floriculturas','Chopinzinho','PR','4789002','pending_review',false),
('JARDIM DA MI','floriculturas','São Paulo','SP','4789002','pending_review',false),
('LOJAO DA AMAZONIA','floriculturas','Rio Branco','AC','4789002','pending_review',false),
('MARLENE ORQUIDEAS','floriculturas','Montes Claros','MG','4789002','pending_review',false),
('PWM FLORICULTURA','floriculturas','Esmeraldas','MG','4789002','pending_review',false),
('ALVORADA HOTEL','hospedagem','Nova Alvorada do Sul','MS','5510801','pending_review',false),
('CHALE DA ILHA','hospedagem','Arvoredo','SC','5510801','pending_review',false),
('CONDOMINIO VILLA TARUMA','hospedagem','Paraty','RJ','5510802','pending_review',false),
('ELLUS HOTEL','hospedagem','Natalândia','MG','5510801','pending_review',false),
('HOTEL BRASIL','hospedagem','Uruará','PA','5510801','pending_review',false),
('HOTEL FEITO A MAO TASSO FRAGOSO','hospedagem','Tasso Fragoso','MA','5510801','pending_review',false),
('HOTEL GABRIEL PASSOS','hospedagem','Itabaiana','SE','5510801','pending_review',false),
('LOCACAO DE SALAS E ACOMODACOES','hospedagem','São Paulo','SP','5510801','pending_review',false),
('NACIONAL VIAGENS','hospedagem','Indaiatuba','SP','5510801','pending_review',false),
('PINIMA','hospedagem','Manaus','AM','5510801','pending_review',false),
('PLANALTO HOTEL','hospedagem','Rubiataba','GO','5510801','pending_review',false),
('POUSADA DAS NUVENS','hospedagem','Nova Petrópolis','RS','5510801','pending_review',false),
('POUSADA DO CENTRO BUZIOS','hospedagem','Armação dos Búzios','RJ','5510801','pending_review',false),
('POUSADA GIRASSOL','hospedagem','Santo Amaro do Maranhão','MA','5510801','pending_review',false),
('POUSADA LUA','hospedagem','São Paulo','SP','5510801','pending_review',false),
('POUSADA OLIMPO','hospedagem','Ananindeua','PA','5510803','pending_review',false),
('POUSADA TINGUI','hospedagem','Alagoinha','PE','5510801','pending_review',false),
('POUSO DA CHICA','hospedagem','Diamantina','MG','5510801','pending_review',false),
('REAL HOTEL DO TATICO','hospedagem','Ipameri','GO','5510801','pending_review',false),
('TORUS COMMUNITY','hospedagem','Iramaia','BA','5510801','pending_review',false),
('YBYRA','hospedagem','Maxaranguape','RN','5510801','pending_review',false),
('MC PRESENTES','presentes','Otacílio Costa','SC','4789001','pending_review',false),
('MIMOS LOVE BOX','presentes','Manaus','AM','4789002','pending_review',false),
('UP BRINDES CORPORATIVOS','presentes','Foz do Iguaçu','PR','4789001','pending_review',false)
on conflict do nothing;
