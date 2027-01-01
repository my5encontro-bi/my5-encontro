# MY5 Encontro — Rede de Parceiros

## Purpose
A national directory of businesses that may support real-world experiences connected to MY5 Encontro: hotels and pousadas, motels, florists, gifts, restaurants, bars, events, leisure, and technology providers.

## Data boundary
- The directory contains business catalogue data only.
- It must never contain MY5 user profiles, preferences, identity attributes, likes, matches, room memberships, conversations, messages, reports, or private location data.
- Afro Local records are leads/candidates, not confirmed partners.
- An active CNPJ registry status does not prove current operation, quality, availability, willingness to partner, or permission for marketing contact.
- Do not contact businesses automatically. Publicly listed phone/email is not marketing consent.

## Database implementation
- `public.partner_categories`: directory categories.
- `public.partner_directory`: candidate and approved directory entries.
- RLS is enabled on both tables.
- Anonymous users can read only active categories and entries with `is_published=true` AND `verification_status='verified'`.
- Trusted authenticated staff with `app_metadata.role` of `admin` or `moderator` can manage the catalogue. User-editable metadata is not trusted.
- Candidate imports default to `pending_review` and `is_published=false`.
- A database check prevents publishing unless the record is verified.
- No user relationship data or private user information is replicated from MY5 Encontro to Afro Local.

## Initial source review (Afro Local snapshot, 2027-01-01)
CNAE-based active registry candidates observed:
- Hotels/pousadas, CNAE 5510801: 21 active registry records, 19 with trade names.
- Apart-hotels, CNAE 5510802: 1 active registry record.
- Motel CNAE 5510803: 1 active registry record.
- Flower/plant retail, CNAE 4789002: 22 active registry records, 10 with trade names.
- Gift/souvenir-related CNAE 4789001: 66 active records overall, but the classification is broad and noisy; names need manual review.

## MY5 database import snapshot
33 records are loaded as unpublished candidates:
- 21 in hospitality (19 from hotel/pousada CNAE and 2 with lodging-related CNAEs requiring manual classification).
- 9 flower/plant candidates.
- 3 gift/experience candidates.
- 0 public/published partners.
- The dedicated `moteis` category exists but currently has no confirmed motel candidate.

CNAE 5510802/5510803 names may not actually be motels; they must not be presented as motel partners until individually validated. Some trade names and category assignments may be inaccurate.

## Remaining delivery work
1. Review each candidate's name, activity, current operation, public channels, municipality, and source freshness.
2. Obtain explicit opt-in before any outbound partnership or marketing contact.
3. Add only independently verified records to public directory.
4. Build the MY5 frontend partner directory, category filters, city/state filters, and partner detail pages.
5. Add a controlled partner submission/claim workflow and moderation audit.
6. Run RLS tests with real anon/authenticated/admin accounts before launch.
7. Configure the production domain, legal notices, privacy policy, and data retention.

## Launch status
Database foundation, RLS policies, and candidate import are in place. Candidate records remain unpublished. No frontend integration, live partner verification, outreach, production publication, or end-to-end user-account test is claimed by this document.
