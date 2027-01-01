import { createClient } from "https://esm.sh/@supabase/supabase-js@2.49.1";

const config = window.MY5_CATALOG_CONFIG || {};
const configured = config.supabaseUrl && config.supabaseAnonKey &&
  !config.supabaseUrl.includes("SEU-PROJETO") && !config.supabaseAnonKey.includes("SUA_CHAVE");
const supabase = configured ? createClient(config.supabaseUrl, config.supabaseAnonKey) : null;

const categoriesEl = document.querySelector("#categories");
const resultsEl = document.querySelector("#results");
const emptyEl = document.querySelector("#empty");
const countEl = document.querySelector("#result-count");
const searchEl = document.querySelector("#search");
const cityEl = document.querySelector("#city");
const stateEl = document.querySelector("#state");
const sortEl = document.querySelector("#sort");
let categories = [];
let partners = [];
let selectedCategory = "";

const stateNames = ["AC","AL","AP","AM","BA","CE","DF","ES","GO","MA","MT","MS","MG","PA","PB","PR","PE","PI","RJ","RN","RS","RO","RR","SC","SP","SE","TO"];
stateNames.forEach(code => { const option=document.createElement("option"); option.value=code; option.textContent=code; stateEl.append(option); });

const icons = {hospedagem:"⌂",moteis:"♡",floriculturas:"✿",presentes:"✧",gastronomia:"♨",bares:"◒",eventos:"✦",lazer:"☼",tecnologia:"⌘"};
function safeUrl(value) { try { const url=new URL(value); return ["https:","http:"].includes(url.protocol) ? url.href : null; } catch { return null; } }
function renderCategories() {
  categoriesEl.replaceChildren();
  const all = document.createElement("button"); all.className="category"+(!selectedCategory?" active":""); all.textContent="Todos"; all.dataset.category=""; categoriesEl.append(all);
  categories.forEach(item => { const button=document.createElement("button"); button.className="category"+(selectedCategory===item.slug?" active":""); button.dataset.category=item.slug; button.innerHTML='<span aria-hidden="true">'+(icons[item.slug]||"✧")+'</span> '+item.name; categoriesEl.append(button); });
}
function renderPartners() {
  const term=searchEl.value.trim().toLocaleLowerCase("pt-BR");
  const city=cityEl.value.trim().toLocaleLowerCase("pt-BR");
  const state=stateEl.value;
  let rows=partners.filter(p=>(!selectedCategory||p.category_slug===selectedCategory)&&(!term||p.display_name.toLocaleLowerCase("pt-BR").includes(term)||p.category_slug.includes(term))&&(!city||(p.municipality||"").toLocaleLowerCase("pt-BR").includes(city))&&(!state||p.state_code===state));
  rows.sort((a,b)=>sortEl.value==="city"?(a.municipality||"").localeCompare(b.municipality||""):a.display_name.localeCompare(b.display_name));
  resultsEl.replaceChildren(); countEl.textContent=rows.length+" parceiro(s) encontrado(s)"; emptyEl.hidden=rows.length!==0;
  rows.forEach(p=>{
    const card=document.createElement("article"); card.className="partner-card";
    const visual=document.createElement("div"); visual.className="partner-visual"; visual.innerHTML='<span aria-hidden="true">'+(icons[p.category_slug]||"✧")+'</span><small>PARCEIRO VERIFICADO</small>';
    const body=document.createElement("div"); body.className="partner-body";
    const cat=categories.find(c=>c.slug===p.category_slug);
    const title=document.createElement("h3"); title.textContent=p.display_name;
    const category=document.createElement("p"); category.className="partner-category"; category.textContent=cat?.name||p.category_slug;
    const place=document.createElement("p"); place.className="partner-place"; place.textContent=[p.municipality,p.state_code].filter(Boolean).join(" · ")||"Brasil";
    body.append(title,category,place);
    const actions=document.createElement("div"); actions.className="partner-actions";
    const site=safeUrl(p.public_website);
    if(site){const link=document.createElement("a");link.href=site;link.target="_blank";link.rel="noopener noreferrer";link.textContent="Conhecer site ↗";actions.append(link);}
    if(p.public_phone){const phone=document.createElement("a");phone.href="tel:"+p.public_phone.replace(/[^+\d]/g,"");phone.textContent="Ligar";actions.append(phone);}
    card.append(visual,body,actions);resultsEl.append(card);
  });
}
async function loadCatalog() {
  if(!supabase){resultsEl.innerHTML='<div class="setup-note"><strong>Catálogo criado.</strong><p>Para carregar os parceiros publicados, configure a URL e a chave pública do Supabase em <code>config.js</code>. Nenhuma chave secreta deve ser usada no navegador.</p></div>';countEl.textContent="Aguardando configuração segura do Supabase";return;}
  const [catResult,partnerResult]=await Promise.all([
    supabase.from("partner_categories").select("slug,name,sort_order").eq("is_active",true).order("sort_order"),
    supabase.from("partner_directory").select("display_name,category_slug,municipality,state_code,public_website,public_phone").eq("is_published",true).eq("verification_status","verified").order("display_name")
  ]);
  if(catResult.error||partnerResult.error){resultsEl.innerHTML='<div class="setup-note">Não foi possível carregar o catálogo. Verifique a exposição da Data API, as permissões e as políticas RLS.</div>';countEl.textContent="Falha ao consultar catálogo";return;}
  categories=catResult.data||[]; partners=partnerResult.data||[]; renderCategories();renderPartners();
}
categoriesEl.addEventListener("click",event=>{const button=event.target.closest("button[data-category]");if(!button)return;selectedCategory=button.dataset.category;renderCategories();renderPartners();});
[searchEl,cityEl,stateEl,sortEl].forEach(el=>el.addEventListener("input",renderPartners));
document.querySelector("#clear").addEventListener("click",()=>{searchEl.value="";cityEl.value="";stateEl.value="";selectedCategory="";renderCategories();renderPartners();});
loadCatalog();