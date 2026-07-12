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
    const target = String(body.target ?? "authority");
    const check = body.check ?? {};
    const summary = String(check.input_summary ?? check.inputSummary ?? "No summary supplied.");
    return json({
      content:
        `I am reporting a suspected scam.\n\nTarget: ${target}\nSummary: ${summary}\n\nI will not include passwords, full card numbers, or one-time codes. Please advise on the appropriate next step.`,
    }, 200);
  } catch (_error) {
    return json({
      content:
        "I am reporting a suspected scam. I am preserving evidence and will verify through official channels only.",
    }, 200);
  }
});

function json(body: unknown, status: number): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "content-type": "application/json" },
  });
}
