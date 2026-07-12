import { corsHeaders } from "../_shared/cors.ts";

type Verdict = "safe" | "suspicious" | "likely_scam";

type AnalyzeRequest = {
  content?: string;
  image_base64?: string;
  link?: string;
  phone?: string;
  link_reputation?: Record<string, unknown>;
  phone_reputation?: Record<string, unknown>;
};

type AnalyzeResponse = {
  verdict: Verdict;
  confidence: number;
  scam_type: string | null;
  red_flags: string[];
  explanation: string;
  recommended_actions: string[];
};

const anthropicApiKey = Deno.env.get("ANTHROPIC_API_KEY");
const anthropicUrl = "https://api.anthropic.com/v1/messages";

Deno.serve(async (request) => {
  if (request.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  if (request.method !== "POST") {
    return json({ error: "method_not_allowed" }, 405);
  }

  try {
    const body = await request.json() as AnalyzeRequest;
    const content = (body.content ?? "").trim();
    if (!content && !body.image_base64) {
      return json(cautiousDefault("No content was supplied."), 200);
    }

    const result = anthropicApiKey
      ? await analyzeWithClaude(body)
      : cautiousHeuristic(body);
    return json(result, 200);
  } catch (_error) {
    return json(cautiousDefault("The analysis pipeline failed safely."), 200);
  }
});

async function analyzeWithClaude(body: AnalyzeRequest): Promise<AnalyzeResponse> {
  const prompt = buildPrompt(body);
  for (let attempt = 0; attempt < 2; attempt += 1) {
    const response = await fetch(anthropicUrl, {
      method: "POST",
      headers: {
        "content-type": "application/json",
        "x-api-key": anthropicApiKey ?? "",
        "anthropic-version": "2023-06-01",
      },
      body: JSON.stringify({
        model: "claude-sonnet-4-6",
        max_tokens: 900,
        temperature: 0.1,
        messages: [{ role: "user", content: prompt }],
      }),
    });

    if (!response.ok) continue;
    const payload = await response.json();
    const text = payload?.content?.[0]?.text;
    const parsed = parseClaudeJson(text);
    if (parsed) return parsed;
  }

  return cautiousDefault("The model response could not be validated.");
}

function buildPrompt(body: AnalyzeRequest): string {
  return `You help a worried, possibly non-technical person understand whether something they received might be a scam.

Identify manipulation patterns: urgency, threats, gift cards, wire, crypto, impersonation, credential requests, one-time-code requests, too-good-to-be-true offers, suspicious links, and suspicious phone numbers.

Be calibrated. If signals are mixed or insufficient, choose "suspicious" rather than confidently "safe". Never state certainty you do not have.

Return JSON only:
{
  "verdict": "safe"|"suspicious"|"likely_scam",
  "confidence": number,
  "scam_type": string|null,
  "red_flags": [string],
  "explanation": string,
  "recommended_actions": [string]
}

Content: ${body.content ?? ""}
Extracted link: ${body.link ?? ""}
Extracted phone number: ${body.phone ?? ""}
Link reputation data: ${JSON.stringify(body.link_reputation ?? null)}
Phone reputation data: ${JSON.stringify(body.phone_reputation ?? null)}`;
}

function parseClaudeJson(text: unknown): AnalyzeResponse | null {
  if (typeof text !== "string") return null;
  const cleaned = text.replace(/```json|```/g, "").trim();
  try {
    return validate(JSON.parse(cleaned));
  } catch (_error) {
    return null;
  }
}

function validate(value: unknown): AnalyzeResponse | null {
  if (!value || typeof value !== "object") return null;
  const candidate = value as Partial<AnalyzeResponse>;
  if (!["safe", "suspicious", "likely_scam"].includes(candidate.verdict ?? "")) {
    return null;
  }
  if (typeof candidate.confidence !== "number") return null;
  if (!Array.isArray(candidate.red_flags)) return null;
  if (!Array.isArray(candidate.recommended_actions)) return null;
  if (typeof candidate.explanation !== "string") return null;

  if (candidate.verdict === "safe" && candidate.confidence > 0.72) {
    candidate.confidence = 0.72;
    candidate.recommended_actions = [
      ...candidate.recommended_actions,
      "Still verify through an official channel if money, credentials, or urgency are involved.",
    ];
  }

  return {
    verdict: candidate.verdict,
    confidence: clamp(candidate.confidence),
    scam_type: candidate.scam_type ?? null,
    red_flags: candidate.red_flags.map(String).slice(0, 6),
    explanation: candidate.explanation,
    recommended_actions: candidate.recommended_actions.map(String).slice(0, 6),
  };
}

function cautiousHeuristic(body: AnalyzeRequest): AnalyzeResponse {
  const text = `${body.content ?? ""} ${body.link ?? ""} ${body.phone ?? ""}`
    .toLowerCase();
  const highRisk = [
    "urgent",
    "gift card",
    "prepaid",
    "wire",
    "crypto",
    "verify your account",
    "six digit code",
    "do not tell",
    "arrest",
    "guaranteed",
  ].some((needle) => text.includes(needle));

  if (highRisk) {
    return {
      verdict: "likely_scam",
      confidence: 0.88,
      scam_type: "High-risk scam pattern",
      red_flags: [
        "It contains pressure, payment, credential, secrecy, or impersonation signals.",
      ],
      explanation:
        "This matches a pattern scammers use to make people act before verifying.",
      recommended_actions: [
        "Do not reply, tap links, share codes, or send money.",
        "Verify independently through an official channel you find yourself.",
      ],
    };
  }

  return cautiousDefault("The available signals are limited.");
}

function cautiousDefault(reason: string): AnalyzeResponse {
  return {
    verdict: "suspicious",
    confidence: 0.51,
    scam_type: null,
    red_flags: [reason],
    explanation:
      "Scam Shield could not verify this confidently, so the safer guidance is to pause and check independently.",
    recommended_actions: [
      "Do not use links, numbers, or reply paths from the suspicious message.",
      "Verify through an official app, website, or phone number you find yourself.",
    ],
  };
}

function clamp(value: number): number {
  return Math.max(0, Math.min(1, value));
}

function json(body: unknown, status: number): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "content-type": "application/json" },
  });
}
