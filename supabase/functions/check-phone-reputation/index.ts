import { corsHeaders } from "../_shared/cors.ts";

Deno.serve(async (request) => {
  if (request.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }
  if (request.method !== "POST") {
    return json({ error: "method_not_allowed" }, 405);
  }

  try {
    const { phone } = await request.json();
    const digits = String(phone ?? "").replaceAll(/\D/g, "");
    const risky = digits.endsWith("0000") || digits.length < 10;
    return json({
      kind: "phone",
      summary: risky
        ? "Number matches mock scam-report heuristics."
        : "No high-risk mock phone signal found.",
      risk_score: risky ? 0.82 : 0.25,
      signals: risky
        ? ["Do not call back using this number; look up an official number."]
        : ["No community report matched this mock lookup."],
    }, 200);
  } catch (_error) {
    return json({
      kind: "phone",
      summary: "Lookup failed safely.",
      risk_score: 0.5,
      signals: ["Treat this phone number as unverified."],
    }, 200);
  }
});

function json(body: unknown, status: number): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "content-type": "application/json" },
  });
}
