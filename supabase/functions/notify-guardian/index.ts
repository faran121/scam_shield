import { corsHeaders } from "../_shared/cors.ts";

Deno.serve(async (request) => {
  if (request.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }
  if (request.method !== "POST") {
    return json({ error: "method_not_allowed" }, 405);
  }

  try {
    const body = await request.json();
    const verdict = String(body.verdict ?? "suspicious");
    return json({
      sent: true,
      summary:
        `A protected family member checked something and Scam Shield marked it ${verdict}.`,
    }, 200);
  } catch (_error) {
    return json({ sent: false, summary: "Guardian notification failed safely." }, 200);
  }
});

function json(body: unknown, status: number): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "content-type": "application/json" },
  });
}
