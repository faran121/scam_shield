import { corsHeaders } from "../_shared/cors.ts";

Deno.serve(async (request) => {
  if (request.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }
  if (request.method !== "POST") {
    return json({ error: "method_not_allowed" }, 405);
  }

  try {
    const { url } = await request.json();
    const text = String(url ?? "").toLowerCase();
    const lookalike = ["secure", "login", "parcel", "verify"].some((part) =>
      text.includes(part)
    );
    return json({
      kind: "link",
      summary: lookalike
        ? "Domain has lookalike or action-pressure wording."
        : "No high-risk mock signal found.",
      risk_score: lookalike ? 0.86 : 0.25,
      signals: lookalike
        ? ["Verify the organization from an official website you type yourself."]
        : ["No community report matched this mock lookup."],
    }, 200);
  } catch (_error) {
    return json({
      kind: "link",
      summary: "Lookup failed safely.",
      risk_score: 0.5,
      signals: ["Treat this as unverified until checked independently."],
    }, 200);
  }
});

function json(body: unknown, status: number): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "content-type": "application/json" },
  });
}
