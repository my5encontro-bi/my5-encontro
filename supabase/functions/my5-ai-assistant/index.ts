import "jsr:@supabase/functions-js/edge-runtime.d.ts";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, apikey, content-type, x-client-info",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
  "Content-Type": "application/json; charset=utf-8",
};

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), { status, headers: corsHeaders });

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders });
  if (req.method !== "POST") return json({ error: "Método não permitido." }, 405);
  if (!req.headers.get("Authorization")?.startsWith("Bearer ")) {
    return json({ error: "Autenticação necessária." }, 401);
  }

  const apiKey = Deno.env.get("OPENAI_API_KEY");
  if (!apiKey) return json({ error: "Serviço de IA não configurado." }, 503);

  let body: unknown;
  try { body = await req.json(); }
  catch { return json({ error: "Corpo JSON inválido." }, 400); }

  const message = (body as { message?: unknown })?.message;
  if (typeof message !== "string" || !message.trim()) {
    return json({ error: "Informe uma mensagem." }, 400);
  }
  if (message.length > 4000) {
    return json({ error: "A mensagem excede o limite de 4.000 caracteres." }, 413);
  }

  const model = Deno.env.get("MY5_OPENAI_MODEL") || "gpt-6-luna";
  try {
    const upstream = await fetch("https://api.openai.com/v1/responses", {
      method: "POST",
      headers: { Authorization: `Bearer ${apiKey}`, "Content-Type": "application/json" },
      body: JSON.stringify({
        model,
        instructions: [
          "Você é o assistente virtual do MY5 Encontro, uma plataforma brasileira nacional e inclusiva.",
          "Ajude com respeito em temas de namoro, relacionamentos, amizades, conversas e conexões.",
          "Não invente perfis, usuários, matches, mensagens, dados ou funcionalidades.",
          "Não peça senhas, códigos de autenticação, documentos ou dados financeiros.",
          "Não revele nem solicite dados pessoais de outros usuários. Incentive consentimento, respeito, segurança e denúncias quando apropriado.",
          "Responda em português brasileiro, de forma clara, acolhedora e objetiva."
        ].join(" "),
        input: message.trim(),
        max_output_tokens: 500,
        store: false
      }),
    });

    if (!upstream.ok) {
      return json({ error: upstream.status === 429
        ? "Serviço temporariamente ocupado. Tente novamente."
        : "Não foi possível concluir a resposta agora." }, upstream.status === 429 ? 429 : 502);
    }

    const result = await upstream.json();
    const answer = (result.output ?? [])
      .filter((item: { type?: string }) => item.type === "message")
      .flatMap((item: { content?: Array<{ type?: string; text?: string }> }) => item.content ?? [])
      .filter((part: { type?: string }) => part.type === "output_text")
      .map((part: { text?: string }) => part.text ?? "")
      .join("\n").trim();

    if (!answer) return json({ error: "A IA não retornou uma resposta utilizável." }, 502);
    return json({ answer, model });
  } catch {
    return json({ error: "Falha de comunicação com o serviço de IA." }, 502);
  }
});
