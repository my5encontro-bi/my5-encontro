# MY5 Encontro

Aplicação nacional de conexões, relacionamentos, amizades e conversas, com identidade inclusiva.

## Supabase Edge Function: MY5 AI Assistant

Path: `supabase/functions/my5-ai-assistant/index.ts`

Endpoint:
`https://xknxssllixuzytblggyp.supabase.co/functions/v1/my5-ai-assistant`

The function:
- Requires a valid Supabase Auth JWT (`verify_jwt=true`).
- Reads `OPENAI_API_KEY` only from Supabase Edge Function secrets.
- Calls the OpenAI Responses API from the server; the key is never sent to the browser.
- Accepts POST JSON: `{"message":"..."}` (up to 4,000 characters).
- Returns JSON: `{"answer":"...","model":"gpt-6-luna"}`.
- Uses `store:false` for the OpenAI response request.
- Does not fetch or disclose private MY5 user/profile/conversation data.

The default model is `gpt-6-luna`. It can be changed by setting the optional Supabase Function secret `MY5_OPENAI_MODEL`.

## Invoke from the authenticated frontend

Use the logged-in Supabase client:

```ts
const { data, error } = await supabase.functions.invoke("my5-ai-assistant", {
  body: { message: "Como posso manter uma conversa respeitosa?" },
});
if (error) throw error;
console.log(data.answer);
```

Never put `OPENAI_API_KEY`, a Supabase secret key, or a service-role key in frontend code or Git.
