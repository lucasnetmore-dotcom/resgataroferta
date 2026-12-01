# Poupa+ — captação e CRM

Next.js + Supabase + Vercel. Site de captação de pedidos de análise de poupança em eletricidade e gás, com CRM privado.

## Configuração da base de dados
1. Crie um projeto no Supabase.
2. Execute `supabase/schema.sql` no SQL Editor.
3. Em Authentication > Users, crie o utilizador interno que terá acesso ao CRM.
4. Em Project Settings > API, copie Project URL e anon/public key.
5. Adicione `NEXT_PUBLIC_SUPABASE_URL` e `NEXT_PUBLIC_SUPABASE_ANON_KEY` às Environment Variables do Vercel (Production, Preview e Development).
6. Faça redeploy.

## Rotas
- `/` — landing page e formulário.
- `/admin` — CRM autenticado.

O formulário não recolhe documentos nem dados bancários. O consentimento para contacto é obrigatório. A base de dados aplica RLS: o público só pode inserir leads com consentimento; utilizadores autenticados podem consultar e atualizar.

Antes de campanhas, substituir o nome comercial de demonstração e publicar a política de privacidade com a identidade e os dados legais do responsável pelo tratamento.
