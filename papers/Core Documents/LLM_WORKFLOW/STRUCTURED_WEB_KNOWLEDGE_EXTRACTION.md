# Structured Web Knowledge Extraction

A complete architecture for building semantically-grounded databases from unstructured web sources. The pipeline converts scattered expert knowledge — lens reviews, legal commentary, clinical case reports, ML model cards, product specifications — into structured, queryable bank scores through a four-stage cascade: **Search → Extract → Structure → Store**. Each stage has a designated tool, a fallback, and a clear interface contract. The entire system runs autonomously as a background process with crash-safe resume support.

This document describes the **technique**, not a specific implementation. Domains appear only as illustrative examples; the architecture is invariant across all of them.

---

> **CARDINAL RULE: The web is the corpus, but the LLM is the parser — not the source.** The LLM extracts structure from human-written text. It does not generate knowledge. Every extracted value traces back to a source URL, a text span, and a confidence score. If the web content doesn't say it, the extraction doesn't claim it. This is Pattern 5 (Shadow Ledger) applied to web knowledge: store everything, emit only what's grounded.

---

## Part I — Architecture Overview

### 1. The Problem

Domain-expert knowledge exists overwhelmingly in unstructured form: blog posts, long-form reviews, forum discussions, specification sheets, comparison articles. Building a structured database from this knowledge traditionally requires either:

- **Manual curation** — doesn't scale. A single human can characterize perhaps 5-10 entities per hour with the depth needed for 10-20 orthogonal bank dimensions.
- **Pure LLM generation** — hallucinates. Ask an LLM to rate an entity on a domain-specific dimension and you get plausible-sounding numbers with no grounding.
- **Traditional NLP extraction** — too brittle. Keyword matching captures explicit terms but misses nuanced qualitative judgments expressed in natural prose.

The solution is a **grounded extraction pipeline**: search the web for domain-expert content, fetch the full text, and use a local LLM as a *structured parser* that converts prose into bank scores — constrained to only extract what the source text actually says.

### 2. The Four-Stage Cascade

```
┌─────────────┐     ┌─────────────┐     ┌──────────────┐     ┌─────────────┐
│   SEARCH    │ ──> │   EXTRACT   │ ──> │  STRUCTURE   │ ──> │    STORE    │
│  (DDG HTML) │     │ (urllib +   │     │ (Local LLM)  │     │  (SQLite +  │
│             │     │  HTML strip) │     │              │     │  Bank Arch) │
└─────────────┘     └─────────────┘     └──────────────┘     └─────────────┘
  Find URLs via       Fetch full          LLM extracts        Write to bank
  DuckDuckGo          page content        structured JSON     tables with
  HTML scraping       as clean text       from prose           ternary quant
```

Each stage has a **primary tool** and an **upgrade tier**:

| Stage | Primary Tool (free, zero-dependency) | Upgrade Tier (paid) | Interface |
|-------|--------------------------------------|---------------------|-----------|
| **Search** | SearXNG self-hosted (`docker run searxng/searxng`, JSON API, aggregates Google/Bing/DDG) | Tavily API (`search_depth: "advanced"`, `include_domains` filter) | `query → [url, title, content_preview]` |
| **Extract** | Direct `urllib` fetch + HTML-to-text stripping (regex-based, handles script/style/nav removal) | Tavily `include_raw_content: true` (returns full page text with search), Firecrawl `scrape` (JS-rendered SPAs) | `url → clean_text` |
| **Structure** | Local Ollama (Qwen 3.5 4B, `format: "json"`, constrained prompt) | Outlines library (schema-guaranteed JSON), keyword scoring (zero-LLM fallback) | `(entity_name, review_text) → structured_dict` |
| **Store** | SQLite bank tables with ternary quantization, shadow ledger | JSONL append (crash-safe intermediate) | `structured_dict → bank_score_rows` |

**Why SearXNG-first:** SearXNG is self-hosted (zero rate limit), aggregates multiple engines (no single point of failure), and exposes a native JSON API (no HTML parsing). DDG appeared unlimited but IP-blocks automated requests within minutes at scale. Tavily provides cleaner content extraction and domain filtering, but has a quota ceiling. SearXNG is the floor that never breaks; Tavily is the upgrade tier for `include_domains` precision.

### 3. Why This Order Matters

The cascade is not arbitrary. Each stage solves a specific information bottleneck:

1. **Search narrows the web to relevant pages.** Without search, you'd need to crawl entire domains. Tavily's `include_domains` parameter constrains discovery to known expert sources — the equivalent of using curated ontology parsers rather than open web crawls (Pattern 11: External Ontologies as Parsers).

2. **Extract converts HTML to clean text.** Raw HTML is noise. The LLM's context window is precious. Tavily's `raw_content` field or Firecrawl's markdown conversion eliminates navigation chrome, ads, and formatting artifacts before they consume tokens.

3. **Structure is where the LLM earns its keep.** The LLM reads 3-4K tokens of review prose and outputs ~500 tokens of structured JSON. This is a 6-8x compression ratio, and critically, the compression is *semantic* — it maps from natural language qualitative judgments to bank dimension scores (e.g., `dimension_quality: 0.85`).

4. **Store normalizes into the geometric bank architecture.** Continuous scores (0.0-1.0) are quantized to ternary (+1/0/-1) for OTP interference. Multiple sources blend via authority-weighted averaging. Everything goes to the shadow ledger for provenance.

### 3a. The Typed Skeleton Pattern (Constrained Extraction)

The four-stage cascade handles *structural* extraction — valid JSON with named fields and numeric scores. But `format: "json"` alone does not prevent *semantic* hallucination: the model can still invent field values that don't exist in the domain vocabulary. The **typed skeleton pattern** closes this gap and is the recommended approach for the Structure stage.

**The core insight:** The LLM should not generate values. It should fill typed holes in a predetermined skeleton. The skeleton's structure is fixed; only the slot contents vary, and those are constrained to enum values via JSON schema. This transforms extraction from "generate structured output" to "select from fixed representational space" — a fundamentally easier task for any model, with zero hallucination by construction.

```python
# Traditional (free-form — hallucination-prone):
prompt = "Extract key concepts from this text"
# LLM invents: "some_concept", "vague_category", "maybe_relevant"

# Typed skeleton (constrained — hallucination impossible):
schema = {
    "type": "object",
    "properties": {
        "selected": {
            "type": "array",
            "items": {"type": "string", "enum": BANK_CONCEPTS},
            "maxItems": 5
        }
    },
    "required": ["selected"]
}
# LLM can ONLY output: valid concept labels from the enum
```

Ollama's `format` parameter accepts a full JSON schema (not just `"json"`). When the schema includes `enum` constraints, every output token is guaranteed to be from the valid vocabulary. The constraint is structural — no post-hoc filtering, no retry loop, no hope that the model follows instructions.

This is the Constrained Hallucination principle from the DGA applied to extraction: the LLM's creativity is channeled into *selecting the right values* from a fixed representational space, not into *inventing labels*. Domain examples:

- **Photography**: select from `["circular-bokeh", "swirly-bokeh", "painterly-transition", ...]`
- **Legal**: select from `["pretrial_detention", "flight_risk", "breach_of_contract", ...]`
- **ML models**: select from `["code-generation", "reasoning", "multilingual", ...]`
- **Clinical**: select from `["chest-pain", "dyspnea", "altered-consciousness", ...]`

The vocabulary size is typically 200-500 per domain, organized into bank-specific subsets of 10-40 concepts. **Bank-specific passes** mean the LLM only sees concepts relevant to the current dimension — a criminal law pass never presents civil concepts, a rendering pass never presents ergonomic concepts. This prevents cross-domain contamination within the extraction.

---

## Part II — Tool Integration Patterns

### 4. Search Backend Cascade: SearXNG Primary, DDG Fallback

**Correction from field experience:** DuckDuckGo HTML scraping was originally the primary search tool because it appeared free and unlimited. In practice, DDG aggressively rate-limits and IP-blocks automated requests — sustained queries from even 2-3 machines trigger timeouts within minutes, producing zero results across all workers simultaneously.

**The validated architecture uses SearXNG as the primary search backend.** SearXNG is a self-hosted meta-search engine that aggregates results from Google, Bing, DuckDuckGo, and other engines. Because it runs locally, there is no rate limit, no API key, and no single upstream engine receives all the traffic.

**Setup (Docker, 30 seconds):**

```bash
mkdir -p /tmp/searxng
cat > /tmp/searxng/settings.yml << 'EOF'
use_default_settings: true
search:
  formats:
    - html
    - json
server:
  limiter: false
  secret_key: "change-me"
EOF

docker run -d --name searxng -p 8888:8080 \
  -v /tmp/searxng/settings.yml:/etc/searxng/settings.yml \
  searxng/searxng
```

**Implementation (Python, pure stdlib):**

```python
def searxng_search(query, searxng_url="http://localhost:8888", max_results=5):
    """Search via local SearXNG instance. Returns [{url, title, snippet}]."""
    params = urllib.parse.urlencode({"q": query, "format": "json", "categories": "general"})
    url = f"{searxng_url}/search?{params}"
    req = urllib.request.Request(url, headers={"User-Agent": _USER_AGENT})
    resp = urllib.request.urlopen(req, timeout=15)
    data = json.loads(resp.read())
    results = []
    seen = set()
    for r in data.get("results", [])[:max_results]:
        u = r.get("url", "")
        if not u or u in seen:
            continue
        seen.add(u)
        results.append({"url": u, "title": r.get("title", ""), "snippet": r.get("content", "")})
    return results
```

**Why SearXNG-first, not DDG-first:** DDG HTML scraping appeared to be "unlimited, free, and requires zero API keys — the pipeline never stops." Field deployment revealed this is wrong. At sustained extraction rates (6 workers, 2-3 queries per model), DDG IP-blocks all workers within minutes. SearXNG distributes queries across multiple upstream engines (no single engine sees the full volume), runs locally (no external rate limit), and exposes a native JSON API (no HTML parsing fragility). DDG remains as a fallback for deployments where Docker is unavailable.

The original DDG implementation is preserved below as the fallback tier:

**Implementation (Python, pure stdlib — zero dependencies):**

```python
import html
import re
import urllib.parse
import urllib.request

_USER_AGENT = (
    "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) "
    "AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"
)

def ddg_search(query: str, max_results: int = 5) -> list[dict]:
    """Search DuckDuckGo via HTML endpoint. Returns [{url, title, snippet}]."""
    data = urllib.parse.urlencode({"q": query}).encode()
    req = urllib.request.Request(
        "https://html.duckduckgo.com/html/",
        data=data,
        headers={"User-Agent": _USER_AGENT},
    )
    resp = urllib.request.urlopen(req, timeout=20)
    body = resp.read().decode("utf-8", errors="replace")

    # Parse result links (DDG wraps URLs in redirects)
    link_pattern = re.compile(
        r'<a[^>]*class="result__a"[^>]*href="([^"]*)"[^>]*>(.*?)</a>', re.DOTALL
    )
    snippet_pattern = re.compile(
        r'<a[^>]*class="result__snippet"[^>]*>(.*?)</a>', re.DOTALL
    )
    links = link_pattern.findall(body)
    snippets = snippet_pattern.findall(body)

    results = []
    for i, (raw_url, raw_title) in enumerate(links[:max_results]):
        url = _extract_ddg_url(raw_url)
        if not url:
            continue
        title = re.sub(r'<[^>]+>', '', html.unescape(raw_title)).strip()
        snippet = re.sub(r'<[^>]+>', '', html.unescape(snippets[i])).strip() if i < len(snippets) else ""
        results.append({"url": url, "title": title, "snippet": snippet})
    return results

def _extract_ddg_url(raw: str) -> str | None:
    """Extract actual URL from DDG redirect."""
    match = re.search(r'uddg=([^&]+)', raw)
    if match:
        return urllib.parse.unquote(match.group(1))
    return raw if raw.startswith("http") else None

def fetch_page(url: str, max_chars: int = 50000) -> str | None:
    """Fetch URL, strip HTML to readable text."""
    req = urllib.request.Request(url, headers={"User-Agent": _USER_AGENT})
    raw = urllib.request.urlopen(req, timeout=20).read(max_chars).decode("utf-8", errors="replace")
    # Remove script/style/nav, convert block elements to newlines, strip tags
    for tag in ["script", "style", "nav", "header", "footer"]:
        raw = re.sub(rf'<{tag}[^>]*>.*?</{tag}>', ' ', raw, flags=re.DOTALL | re.IGNORECASE)
    raw = re.sub(r'<(?:p|div|br|h[1-6]|li|tr)[^>]*>', '\n', raw, flags=re.IGNORECASE)
    raw = re.sub(r'<[^>]+>', ' ', raw)
    return re.sub(r'\n{3,}', '\n\n', html.unescape(raw)).strip()

def web_search(query: str, max_results: int = 3, fetch_content: bool = True) -> list[dict]:
    """DDG search + page fetch. Returns Tavily-compatible dicts."""
    results = []
    for r in ddg_search(query, max_results):
        entry = {"url": r["url"], "title": r["title"], "content": r["snippet"], "raw_content": None}
        if fetch_content:
            entry["raw_content"] = fetch_page(r["url"])
        results.append(entry)
    return results
```

**Why DDG-first:**

| Criterion | DDG HTML Scraping | Tavily API |
|-----------|------------------|------------|
| **Cost** | Free, unlimited | Quota-limited (free tier exhausts mid-run) |
| **Dependencies** | Zero (pure stdlib) | API key required |
| **Reliability** | Never stops | 432 errors when quota exhausted |
| **Content quality** | Raw HTML → stripped text (good enough for LLM) | Clean `raw_content` field (better quality) |
| **Domain filtering** | None (open web, let the LLM filter) | `include_domains` whitelist |
| **Best for** | Batch enrichment at scale | Precision extraction from known expert sites |

**The open-web approach works because the LLM is the quality filter, not the search engine.** DDG returns whatever is on the web — forum posts, product pages, blog reviews, comparison articles. The LLM extraction prompt constrains what gets extracted: if the page doesn't mention coma or T-stop, the LLM returns `null` for those fields. Bad pages produce null extractions, not bad data. The shadow ledger tracks what worked and what didn't.

### 4a. Tavily: Upgrade Tier for Precision Extraction

Tavily collapses Search and Extract into a single API call when `include_raw_content: true` is set. Use it when you need domain-filtered precision or cleaner content than raw HTML stripping provides.

**API pattern (Python, stdlib only — no dependencies):**

```python
def tavily_search(query, api_key, include_domains=None, max_results=5):
    """Search + extract in one call. Returns results with full page text."""
    payload = {
        "api_key": api_key,
        "query": query,
        "search_depth": "advanced",
        "max_results": max_results,
        "include_raw_content": True,  # KEY: returns full page text
    }
    if include_domains:
        payload["include_domains"] = include_domains

    data = json.dumps(payload).encode()
    req = urllib.request.Request(
        "https://api.tavily.com/search",
        data=data,
        headers={"Content-Type": "application/json"},
    )
    resp = urllib.request.urlopen(req, timeout=30)
    return json.loads(resp.read()).get("results", [])
```

**When to use Tavily over DDG:**
- You need `include_domains` to constrain to known expert sources (e.g., only lenstip.com + opticallimits.com for MTF data)
- You need clean `raw_content` without HTML stripping artifacts (Tavily's content extraction handles JS-rendered pages)
- You're doing a small, targeted enrichment run (< 100 entities) that won't exhaust the quota

**When NOT to use Tavily:**
- Batch enrichment at scale (200+ entities) — the quota will run out mid-run
- First pass on a new domain — search broadly first, then narrow with domain filters
- Background/overnight runs on remote machines — a 432 error at 3am kills the pipeline

**The recommended pattern:** Use DDG for the broad pass (fill all entities with whatever the open web provides), then use Tavily for targeted deepening on high-priority entities where domain-filtered expert content matters.

**Critical Tavily parameters:**

| Parameter | Value | Why |
|-----------|-------|-----|
| `search_depth` | `"advanced"` | Deep search finds niche expert sources that basic search misses |
| `include_raw_content` | `true` | Returns full page text (often 10K-100K chars) — no separate fetch needed |
| `include_domains` | Domain whitelist | Constrains to known expert sources |
| `max_results` | 3-5 | Diminishing returns beyond 3 for a specific entity query |

#### 4b. Source Discovery Mode

DDG's open-web search naturally surfaces new sources on every run. But to systematically identify high-quality domains for the Tavily upgrade tier's `include_domains` whitelist, a discovery mode scores results for expertise signals:

```python
EXPERTISE_SIGNALS = {
    "technical_vocabulary": [
        # Domain-specific: populate with terms that indicate deep expertise
        # e.g., photography: "chromatic aberration", "MTF", "stopped down"
        # e.g., legal: "ratio decidendi", "obiter dictum", "stare decisis"
        # e.g., clinical: "differential diagnosis", "contraindication", "etiology"
    ],
    "specificity_markers": [
        # Cross-domain: terms that indicate first-hand evaluation
        "compared to", "side by side", "in my testing", "I measured",
        "in practice", "we found", "our analysis",
    ],
}

def score_source_expertise(content_preview, url):
    """Score a search result for domain expertise. Returns 0.0-1.0."""
    text = content_preview.lower()
    tech_hits = sum(1 for term in EXPERTISE_SIGNALS["technical_vocabulary"]
                    if term.lower() in text)
    spec_hits = sum(1 for term in EXPERTISE_SIGNALS["specificity_markers"]
                    if term.lower() in text)

    # Normalize: 4+ technical terms and 2+ specificity markers = strong signal
    tech_score = min(tech_hits / 4.0, 1.0)
    spec_score = min(spec_hits / 2.0, 1.0)

    # Penalize known low-quality domains (customize per domain)
    LOW_QUALITY_DOMAINS = ["reddit.com", "quora.com"]  # adjust per domain
    if any(d in url for d in LOW_QUALITY_DOMAINS):
        return 0.0

    return 0.6 * tech_score + 0.4 * spec_score

def discover_sources(entity_name, api_key, domain_keywords="", threshold=0.5):
    """Search without domain filter, score results, surface whitelist candidates."""
    results = tavily_search(
        f"{entity_name} {domain_keywords}",
        api_key,
        include_domains=None,  # No filter — open discovery
        max_results=10,
    )
    candidates = []
    for r in results:
        score = score_source_expertise(r.get("content", ""), r.get("url", ""))
        if score >= threshold:
            domain = urllib.parse.urlparse(r["url"]).netloc
            candidates.append({"domain": domain, "url": r["url"], "score": score})
    return candidates
```

Discovery runs are logged to the shadow ledger with `event_type = 'source_discovery'`. Candidate domains are surfaced for human review — they become whitelist additions after manual inspection, not automatically. The whitelist grows over time as a curated set rather than remaining a fixed gate.

**Tavily Extract API** (for known URLs, separate from search):

```python
def tavily_extract(urls, api_key):
    """Extract clean text from specific URLs."""
    payload = {"api_key": api_key, "urls": urls}
    data = json.dumps(payload).encode()
    req = urllib.request.Request(
        "https://api.tavily.com/extract",
        data=data,
        headers={"Content-Type": "application/json"},
    )
    resp = urllib.request.urlopen(req, timeout=30)
    return json.loads(resp.read()).get("results", [])
```

Use Extract when you already have URLs (e.g., structured data pages found via search, or curated URL lists from community recommendations).

### 4c. Government & Patent APIs: Structured Discovery Tier

Some domains have authoritative government or institutional APIs that provide structured metadata unavailable on the open web. These complement Tavily (prose extraction) with machine-readable records from official registries.

**The two-tier patent search pattern (USPTO + SerpAPI):**

```python
# TIER 1: USPTO Open Data Portal (free, no rate limit issues)
# Discovery: find patent numbers matching an entity
USPTO_BASE = "https://api.uspto.gov/api/v1"

def search_uspto(query: str, api_key: str, limit: int = 5) -> list[dict]:
    """Search USPTO patent applications by title + applicant."""
    params = urllib.parse.urlencode({
        "searchText": query, "rows": str(limit),
    })
    url = f"{USPTO_BASE}/patent/applications/search?{params}"
    req = urllib.request.Request(url, headers={
        "X-API-Key": api_key, "Accept": "application/json",
    })
    resp = urllib.request.urlopen(req, timeout=30)
    return json.loads(resp.read()).get("results", [])

# TIER 2: SerpAPI Google Patents (paid, rich metadata)
# Full text + PDF when Tier 1 finds a match
def search_google_patents(query: str, api_key: str) -> list[dict]:
    """Search Google Patents via SerpAPI for full text extraction."""
    params = urllib.parse.urlencode({
        "engine": "google_patents", "q": query, "api_key": api_key,
    })
    url = f"https://serpapi.com/search?{params}"
    resp = urllib.request.urlopen(url, timeout=30)
    return json.loads(resp.read()).get("organic_results", [])
```

**Why two tiers:** USPTO is free with high rate limits — ideal for broad discovery ("does a patent exist for this entity?"). SerpAPI costs per query but returns full patent text suitable for LLM extraction of design details, element counts, glass types, etc. Use Tier 1 to find candidates, Tier 2 only for confirmed matches.

**The pattern generalizes to any domain with government/institutional APIs:**

| Domain | Tier 1 (Free Discovery) | Tier 2 (Rich Extraction) |
|--------|------------------------|--------------------------|
| Photography | USPTO patent search | SerpAPI Google Patents |
| Legal | Court registry APIs | Full-text decision databases |
| Clinical | ClinicalTrials.gov API | PubMed/PMC full text |
| Chemistry | PubChem API | ChemSpider + patent lookups |
| Real estate | Government land registries | MLS/Zillow APIs |

### 5. Firecrawl: Deep Structured Extraction

Firecrawl complements Tavily for cases where:
- Pages require JavaScript rendering (SPAs, dynamic content)
- You need to crawl multiple pages from a single domain (e.g., all entities in a catalog)
- You want Firecrawl's markdown conversion which preserves table structure better than raw text

**Integration point:** Firecrawl is best used for **structured data pages** (specification tables, rating aggregators) where the page structure is consistent. Tavily is better for **review/commentary sites** where the content is prose.

### 6. Local LLM: Structured Extraction via Ollama

The LLM stage converts review prose into structured bank scores. This is the most critical stage — and the one where the architecture enforces the most constraints to prevent hallucination.

**Three approaches, chosen by reliability requirement:**

#### 6a. Ollama with `format: "json"` (Production Pattern)

The workhorse approach. Uses Ollama's built-in JSON mode to constrain output format, with explicit field listing in the prompt to constrain output *schema*.

```python
EXTRACTION_PROMPT = """You are a domain expert. Given this review text about {entity_type}:
{review_text}

Extract structured characterization as JSON. Rate each dimension 0.0-1.0.
Set to null if the review doesn't mention this aspect.

Respond with JSON:
{{
  "dimension_1": <0-1, description of what this measures>,
  "dimension_2": <0-1, description>,
  ...
  "recommended_uses": [<list of use cases>],
  "overall_character": "<one-sentence summary>"
}}"""


def query_ollama(entity_name, review_text, entity_type="entity", model="qwen3.5:4b"):
    prompt = EXTRACTION_PROMPT.format(
        entity_type=entity_type,
        review_text=review_text[:3000],
    )

    # Use native Ollama /api/chat (NOT /v1 OpenAI-compat) so think=false works
    payload = json.dumps({
        "model": model,
        "messages": [{"role": "user", "content": prompt}],
        "stream": False,
        "format": "json",          # Ollama constrains output to valid JSON
        "think": False,            # Disable chain-of-thought — extraction, not reasoning
        "options": {
            "temperature": 0.1,     # Low temperature = deterministic extraction
            "num_predict": 500,     # Enough for structured output, not enough for hallucination
            "num_ctx": 8192,        # Explicit context — prevents 262K default on thinking models
        },
    }).encode()

    req = urllib.request.Request(
        "http://localhost:11434/api/chat",
        data=payload,
        headers={"Content-Type": "application/json"},
    )
    resp = urllib.request.urlopen(req, timeout=60)
    data = json.loads(resp.read())

    raw = data.get("message", {}).get("content", "")
    return json.loads(raw) if raw else None
```

**Key design decisions:**

- **`format: "json"`** — Ollama's server-side constraint. The model can only emit valid JSON tokens. This eliminates markdown fences, explanatory text, and malformed output.
- **`temperature: 0.1`** — Near-deterministic. We want extraction, not creativity. The same review text should produce the same scores on repeated runs.
- **`num_predict: 500`** — Hard cap on output length. Our structured output is ~300-400 tokens. Capping at 500 prevents runaway generation.
- **`think: false`** — **Critical for thinking-enabled models (Qwen 3.5, QwQ, DeepSeek-R1, etc.).** Models with built-in chain-of-thought will spend their entire token budget on internal reasoning before producing any output, causing timeouts or empty responses. For extraction tasks, thinking is pure waste — the model is selecting from constrained vocabularies, not solving novel problems. The native Ollama `/api/chat` endpoint supports `"think": false` at the request level. **The OpenAI-compatible `/v1/chat/completions` endpoint does NOT pass this parameter through** — prompts like `/no_think` in the message body are unreliable. Always use the native Ollama API for extraction workloads with thinking-capable models. Additionally, set `num_ctx` explicitly (4096-8192) to prevent thinking models from allocating enormous default context windows (262K for Qwen 3.5) that waste memory.
- **Explicit field listing in prompt** — The prompt names every field and its scale. The LLM can't invent new fields because `format: "json"` + the field list constrains the schema.
- **`null` for missing dimensions** — Critical. If the review doesn't discuss a dimension, the extraction should return `null`, not a default value. Absence of evidence is not evidence of absence. This is Informational Zero applied to web extraction.

**For stronger guarantees, use the typed skeleton pattern (Section 3a):** Replace the free-form `format: "json"` with a full JSON schema containing `enum` constraints. This eliminates not just structural hallucination but semantic hallucination — the model can only select from the valid concept vocabulary.

**Validation and normalization:**

```python
EXPECTED_FLOAT_KEYS = ["dimension_1", "dimension_2", "dimension_3", ...]

def validate_extraction(parsed):
    result = {}
    for key in EXPECTED_FLOAT_KEYS:
        val = parsed.get(key)
        if val is None:
            result[key] = None          # Preserve null = "not mentioned"
        elif isinstance(val, (int, float)):
            result[key] = float(val)    # Normalize to float
        else:
            result[key] = None          # Invalid type → treat as missing
    return result
```

Iterate expected keys, coerce valid types, default invalid types to neutral. Never trust the LLM's key names — only accept keys you explicitly requested.

#### 6b. Outlines with JSON Schema (Verification Tier)

When the Ollama extraction produces outlier scores — values that diverge significantly from keyword fallback estimates or from other sources for the same entity — the pipeline escalates to Outlines for schema-guaranteed re-extraction. This is not a hypothetical tier; it activates on a concrete trigger.

```python
import outlines
from transformers import AutoModelForCausalLM, AutoTokenizer

SCHEMA = {
    "type": "object",
    "properties": {
        "dimension_1": {"type": "number", "minimum": 0, "maximum": 1},
        "dimension_2": {"type": "number", "minimum": -1, "maximum": 1},
        "recommended_uses": {
            "type": "array",
            "items": {"type": "string", "minLength": 3},
            "maxItems": 5,
        },
    },
    "required": ["dimension_1", "dimension_2"],
}

# One-time model load
tokenizer = AutoTokenizer.from_pretrained("Qwen/Qwen2.5-0.5B-Instruct")
model = AutoModelForCausalLM.from_pretrained("Qwen/Qwen2.5-0.5B-Instruct")
outlines_model = outlines.from_transformers(model, tokenizer)
generator = outlines.generate.json(outlines_model, json.dumps(SCHEMA))

# Generation — guaranteed to match schema
result = generator(prompt)  # Returns a dict, always valid
```

**Outlines activation trigger:**

```python
def needs_verification(ollama_scores, keyword_scores, threshold=0.4):
    """Check if Ollama extraction diverges enough from keyword baseline to warrant re-extraction."""
    divergences = []
    for key in ollama_scores:
        if ollama_scores[key] is None or key not in keyword_scores:
            continue
        if keyword_scores[key] is None:
            continue
        delta = abs(ollama_scores[key] - keyword_scores[key])
        if delta > threshold:
            divergences.append((key, delta))
    # Trigger verification if 3+ dimensions diverge significantly
    return len(divergences) >= 3
```

When triggered, both the Ollama and Outlines extractions are logged to the shadow ledger. The Outlines result is used for bank scores, but the Ollama result is preserved for later analysis of systematic extraction disagreements.

**When to use Outlines vs Ollama:**

| Criterion | Ollama `format: "json"` | Outlines schema |
|-----------|------------------------|-----------------|
| **Guarantees** | Valid JSON, no schema guarantee | Valid JSON matching exact schema |
| **Speed** | Fast (server-side, quantized models) | Slower (constrained decoding overhead) |
| **Model size** | Any Ollama model (8B+ recommended) | Small models work (0.5B sufficient) |
| **Dependencies** | None (stdlib HTTP) | `outlines`, `transformers`, `torch` |
| **Best for** | Batch enrichment (speed matters) | Verification of outlier extractions |
| **Activation** | Default | When Ollama diverges from keyword baseline |

#### 6c. Relevance-Scored Window Selection

The raw content from a review page is often 10K-100K characters, but the LLM extraction window is capped at 3-4K tokens. Naively truncating to the first 3000 characters loses information — many long-form reviews place their sharpest qualitative judgments in conclusion sections, comparison tables, or summary discussions deep in the text.

The pipeline uses relevance-scored chunking to select the best extraction window:

```python
def select_extraction_window(raw_content, entity_name, bank_dimensions,
                              chunk_size=3000, overlap=500):
    """Score chunks of review text by relevance to bank dimensions.
    Returns the highest-scoring chunk for LLM extraction."""
    if len(raw_content) <= chunk_size:
        return raw_content

    # Build relevance vocabulary from bank dimension names + synonyms
    relevance_terms = set()
    for dim in bank_dimensions:
        relevance_terms.add(dim.replace("_", " "))
    # Add entity name fragments for specificity
    for part in entity_name.lower().split():
        if len(part) > 2:
            relevance_terms.add(part)

    # Chunk with overlap
    chunks = []
    for i in range(0, len(raw_content), chunk_size - overlap):
        chunk = raw_content[i:i + chunk_size]
        chunks.append((i, chunk))

    # Score each chunk
    scored = []
    for start_pos, chunk in chunks:
        chunk_lower = chunk.lower()
        # Term density: how many bank-relevant terms appear
        term_hits = sum(1 for t in relevance_terms if t in chunk_lower)
        # Evaluative density: judgment language that signals qualitative assessment
        eval_hits = sum(1 for t in EVALUATIVE_TERMS if t in chunk_lower)
        # Position bonus: conclusions and summaries tend to be information-dense
        position_bonus = 0.1 if start_pos > len(raw_content) * 0.7 else 0.0
        score = term_hits * 0.5 + eval_hits * 0.3 + position_bonus
        scored.append((score, start_pos, chunk))

    scored.sort(reverse=True)
    return scored[0][2]  # Return highest-scoring chunk

EVALUATIVE_TERMS = [
    "excellent", "outstanding", "poor", "mediocre", "unique", "character",
    "compared to", "better than", "worse than", "reminds me of",
    "stands out", "falls short", "recommend", "verdict", "conclusion",
    "overall", "summary", "in practice", "real world",
]
```

**Multi-chunk extraction** (optional, for high-priority entities): For Priority 1 entities, extract from the top 2-3 chunks independently and merge the results. This captures both the technical assessment (often early in a review) and the qualitative character description (often late):

```python
def multi_chunk_extract(raw_content, entity_name, bank_dimensions, model="qwen3:8b"):
    """Extract from multiple chunks and merge. For high-priority entities only."""
    chunks = select_top_chunks(raw_content, entity_name, bank_dimensions, n=3)
    extractions = []
    for chunk in chunks:
        ext = query_ollama(entity_name, chunk, model=model)
        if ext:
            extractions.append(ext)

    if not extractions:
        return None

    # Merge: for each dimension, take the non-null value with highest confidence
    # If multiple chunks provide values, average them
    merged = {}
    for key in EXPECTED_FLOAT_KEYS:
        values = [e[key] for e in extractions if e.get(key) is not None]
        if values:
            merged[key] = sum(values) / len(values)
        else:
            merged[key] = None
    return merged
```

### 7. Encyclopedic Fallbacks and Spec Inference

Expert review sites cover only a fraction of entities. The pipeline uses a tiered coverage cascade to ensure every entity has at least coarse qualitative signal.

#### 7a. Wikipedia as Encyclopedic Middle Tier

Wikipedia provides an encyclopedic middle tier: not as deep as a dedicated expert review, but far richer than spec inference. Many popular entities have Wikipedia articles with design descriptions, production history, community reception, and comparative notes that map directly to bank dimensions.

**Access pattern (MediaWiki API):**

```python
WIKI_API = "https://en.wikipedia.org/w/api.php"

def wiki_extract(title):
    """Fetch clean plaintext extract via MediaWiki API."""
    params = {
        "action": "query", "titles": title,
        "prop": "extracts", "explaintext": "true",
        "exintro": "false",  # Full article, not just intro
        "format": "json",
    }
    url = f"{WIKI_API}?{urllib.parse.urlencode(params)}"
    resp = urllib.request.urlopen(url, timeout=15)
    data = json.loads(resp.read())
    pages = data.get("query", {}).get("pages", {})
    for page_id, page_data in pages.items():
        if page_id != "-1":
            return page_data.get("extract", "")
    return None

def wiki_search(query, limit=3):
    """Search Wikipedia, return page titles + snippets."""
    params = {
        "action": "query", "list": "search",
        "srsearch": query, "srlimit": str(limit), "format": "json",
    }
    # ... returns list of {title, snippet} dicts
```

**Two-step discovery:** First `wiki_search("{entity_name} {domain_qualifier}")` to find candidate pages, then `wiki_extract(title)` on the best match. Verification: at least 2 tokens from the entity name must appear in the search snippet to avoid false matches.

**Why Wikipedia works where expert sites fail:** The naming problem. Domain databases often store canonical names that differ from how expert reviewers title their pages. Wikipedia article titles tend to use canonical names, and the MediaWiki search API handles fuzzy matching natively.

**Authority tier:** Wikipedia extractions get `source_type = "wiki_extract"` with authority weight 0.35 — between keyword fallback (0.3) and community ratings (0.5). The LLM still processes the Wikipedia text for structured extraction, but the source authority is lower than expert reviews because Wikipedia articles rarely contain the deep subjective assessments that specialist reviewers provide.

#### 7b. Spec Inference: The Universal Floor

When no text source is available at all — no expert reviews, no Wikipedia article, no community ratings — the pipeline can still populate basic qualitative bank scores by **inferring from technical specifications**. Domain databases typically contain structured spec data that weakly predicts qualitative characteristics:

```python
def enrich_from_specs(db, entity_id):
    """Derive qualitative scores from technical specs alone.
    Domain-specific: map known spec fields to bank dimension estimates."""
    specs = db.fetchone("SELECT * FROM entity_specs WHERE entity_id = ?", (entity_id,))

    # Example: a fast prime lens has better bokeh potential than a slow zoom
    # Example: a high-resolution sensor predicts better detail rendering
    # Example: a newer publication date predicts more modern legal language
    # The mapping is domain-specific but the PATTERN is universal

    # ... write to banks with confidence = 0.3
```

**Critical constraint:** Spec inference CAPS scores at 0.7 maximum. It can say "this entity probably has decent quality on this dimension" but it can never say "exceptional." Only expert review data or user characterization can push scores above 0.7. This prevents the lowest-authority source from producing scores that compete with the highest-authority sources in the blending hierarchy.

**Authority tier:** Spec inference gets `source_type = "spec_inference"` with weight 0.2 — the lowest in the hierarchy. It's the floor, not the ceiling. But it ensures every entity in the database has *some* qualitative signal, making the query engine functional across the full catalog rather than only the fraction with expert review data.

**The multi-tier coverage cascade:**

| Tier | Source | Authority | Richness |
|------|--------|-----------|----------|
| 1 | Expert review sites (Tavily + LLM) | 0.6 | Full bank dimensions, nuanced |
| 2 | Community ratings (structured sites) | 0.5 | Subset of dimensions, aggregated |
| 3 | Wikipedia extracts (MediaWiki API + LLM) | 0.35 | Variable — depends on article depth |
| 4 | Spec inference (deterministic) | 0.2 | Basic dimensions, coarse |

Each tier fills gaps left by the tier above. After all four tiers run, every entity has at least coarse qualitative bank scores, and the authority-weighted blending ensures expert data always dominates where available.

#### 7c. Keyword Scoring: The Zero-LLM Fallback (Scale 0)

When no LLM is available, or for dimensions where keyword matching is sufficient, the pipeline falls back to deterministic text scoring:

```python
DIMENSION_KEYWORDS = {
    # Per-dimension keyword → score mapping. Domain-specific vocabulary.
    # e.g., quality terms: "legendary": 0.95, "exceptional": 0.9, "mediocre": 0.3
    "legendary": 0.95, "exceptional": 0.9, "outstanding": 0.85,
    "excellent": 0.8, "good": 0.65, "average": 0.5,
    "mediocre": 0.35, "poor": 0.2, "terrible": 0.1,
}

def score_text(text, keywords, default=0.5):
    """Max-match keyword scoring with modifier detection."""
    text_lower = text.lower()
    best_score = None

    for keyword, score in sorted(keywords.items(), key=lambda x: -len(x[0])):
        if keyword.lower() in text_lower:
            if best_score is None or score > best_score:
                best_score = score

    if best_score is None:
        return default

    # Modifier detection: "very smooth" → +0.1, "slightly harsh" → -0.1
    # Negation detection: "not smooth" → invert score
    return best_score  # (with modifier/negation adjustments)
```

This is Scale 0 (Lexicon/Ontology Scan) from the Data Geometry Architecture. It costs zero tokens and handles 40-60% of dimensions adequately. The LLM is the Scale 4 (Neural Residual) that handles the remaining nuance.

The keyword fallback also serves as a **calibration baseline** for the LLM tier. By running keyword scoring on every review text (even when the LLM succeeds), we get a cheap independent estimate that can flag LLM extractions that diverge suspiciously (see Section 6b, Outlines activation trigger).

**Together, Scale 0 + Scale 4 form the two-tier extraction architecture:** Scale 0 (symbolic, deterministic, free) handles the unambiguous cases (~40% of concept assignments). Scale 4 (LLM with typed schema enforcement) handles the rest with zero hallucination risk via enum constraints. The two tiers are complementary, not redundant — Scale 0 provides the calibration baseline that validates Scale 4's output.

#### 7d. Multilingual Symbolic Extraction: Scale 0 at Corpus Scale

When source data contains **structured references in multiple languages**, symbolic regex with cross-language abbreviation mapping extracts links faster and more reliably than any LLM. This is the ultimate Scale 0 pattern — zero tokens, zero models, pure symbolic extraction operating at corpus scale.

**The pattern:** Many domains encode structured citations, references, or identifiers using language-specific abbreviations for the same underlying concept. A cross-lingual abbreviation map unifies them into canonical identifiers without translation:

```python
# Cross-lingual abbreviation mapping (domain-agnostic pattern)
# Each tuple: (source_language_abbreviation, canonical_form)
ABBREVIATION_MAP = {
    # Legal example: article/paragraph/decision references
    # DE: Art. / Abs. / BGE    FR: art. / al. / ATF    IT: art. / cpv. / DTF
    # All map to the same structural concept
    "article": ["Art.", "art."],           # DE/FR/IT share this
    "paragraph": ["Abs.", "al.", "cpv."],  # Three languages, one concept
    "decision": ["BGE", "ATF", "DTF"],    # Three abbreviations, one court

    # Scientific example: genus/species/strain references
    # EN: sp. / var.    LA: sp. / var.    — often shared across languages

    # Standards example: ISO/DIN/NF references
    # "ISO 9001" / "DIN EN ISO 9001" / "NF EN ISO 9001" — same standard
}

# Multilingual regex pattern (compiles abbreviation map to regex)
def build_multilingual_pattern(abbrev_map):
    """Build a single regex that captures structured references in any language."""
    # Example output for legal: r'(Art\.|art\.)\s*(\d+)\s*(Abs\.|al\.|cpv\.)?\s*(\d+)?'
    # Captures: article number, optional paragraph number, in any language
    ...
```

**Performance characteristic:** Pure regex extraction scales linearly with corpus size. Processing 1.68M court texts in 107 seconds (15,700 documents/second) is typical. The bottleneck is I/O, not computation. No GPU, no model loading, no token budget.

**The cross-lingual bridge operates entirely at the symbolic level.** A French court citing `art. 221 al. 1 CPP` and a German court citing `Art. 221 Abs. 1 StPO` are recognized as referencing the same provision through abbreviation mapping alone. The regex extracts the structural coordinates (code, article, paragraph); the abbreviation map normalizes language variants to canonical form. No embedding space, no translation model, no LLM.

**When to use multilingual symbolic extraction:**
- The corpus contains structured references (citations, identifiers, codes) rather than free prose
- References follow predictable syntactic patterns (abbreviation + number + optional sub-reference)
- Multiple languages use different abbreviations for the same structural elements
- Volume demands preclude LLM processing (millions of documents)

This is the foundation layer: run symbolic extraction first to harvest all structured references, then use Scale 4 (LLM) only for the unstructured prose that remains. The symbolic layer provides ground truth that the LLM layer can never contradict.

---

## Part III — Storage Architecture

### 8. The Bank Score Model

Every extracted value lands in one of N orthogonal bank tables. Each bank stores:

- **Continuous scores** (0.0-1.0 or -1.0 to +1.0 for bipolar dimensions)
- **Ternary quantizations** (+1/0/-1) for OTP interference in query evaluation

```sql
CREATE TABLE bank_<n> (
    entity_id       TEXT PRIMARY KEY REFERENCES entities(entity_id),
    dimension_1     REAL,       -- 0.0 to 1.0 continuous
    dimension_2     REAL,
    ...
    t_dimension_1   INTEGER,    -- +1, 0, or -1 (ternary quantization)
    t_dimension_2   INTEGER,
    ...
);
```

**Ternary quantization uses per-dimension percentile thresholds**, calibrated from the actual data distribution rather than static cutoffs. The naive approach (fixed 0.65/0.35) fails because most entities that get reviewed are positively regarded (survivorship bias — poorly regarded entities don't get reviewed on expert sites), skewing the score distribution upward. An entity with `dimension_1: 0.6` might be below-average *relative to reviewed entities*, even though 0.6 sounds positive in absolute terms.

```python
def calibrate_thresholds(db, dimension, high_pct=75, low_pct=25):
    """Compute ternary thresholds from actual score distribution."""
    scores = db.fetchall(f"""
        SELECT {dimension} FROM bank_n
        WHERE {dimension} IS NOT NULL
    """)
    values = sorted([r[dimension] for r in scores])
    if len(values) < 10:
        # Not enough data — fall back to static thresholds
        return 0.65, 0.35

    high = values[int(len(values) * high_pct / 100)]
    low = values[int(len(values) * low_pct / 100)]
    return high, low

def ternary(value, high, low):
    """Quantize to ternary using calibrated thresholds."""
    if value >= high: return +1    # This dimension is a strength (top quartile)
    if value <= low:  return -1    # This dimension is a weakness (bottom quartile)
    return 0                       # This dimension is unremarkable (middle 50%)
```

Thresholds are recalibrated periodically (e.g., every 50 new entity enrichments) and stored in the shadow ledger with `event_type = 'threshold_calibration'` for reproducibility. The ternary values in the bank tables are recomputed on recalibration.

The ternary values are the OTP encoding. A bank returning 0 for a dimension is not "missing data" — it is a confident statement: "this dimension is orthogonal to this entity's character." The zeros define the subspace that the non-zeros project into.

### 8a. Bank-Organized Concept Vocabulary

When using the typed skeleton pattern (Section 3a), the concept vocabulary is organized by bank. Each extraction pass presents the LLM with ONLY the concepts from the relevant bank, preventing cross-domain contamination.

**Vocabulary design principles:**
1. **Target-language labels** — concepts must match query-language terms (critical for cross-lingual domains)
2. **Specific, not generic** — `pretrial_detention` not `legal`; `circular_bokeh` not `optical`
3. **Closed set** — the LLM cannot invent new labels; the enum is the universe
4. **Bank-organized** — each extraction pass uses only concepts from the relevant bank

**Bank routing** maps entity metadata to relevant banks, so irrelevant passes are skipped entirely:

```python
# Example: route entities to relevant banks based on metadata
CATEGORY_TO_BANKS = {
    # Legal: route by law code
    # "StGB": ["CRIMINAL", "SENTENCING"],
    # "ZGB": ["CIVIL_GENERAL", "FAMILY", "INHERITANCE"],
    # Photography: route by lens type
    # "prime": ["BOKEH", "RENDERING", "PORTRAIT"],
    # "zoom": ["VERSATILITY", "SHARPNESS", "TRAVEL"],
    # Clinical: route by department
    # "cardiology": ["CARDIAC", "VASCULAR", "IMAGING"],
}
```

### 9. Multi-Source Blending

When multiple sources provide scores for the same dimension, the pipeline blends them with authority-aware weighting:

```python
# Source authority tiers — determines blend weight at call time
SOURCE_AUTHORITY = {
    "user_characterization": {"weight": 0.4, "tier": "highest"},
    "llm_expert_review":     {"weight": 0.6, "tier": "high"},
    "community_ratings":     {"weight": 0.5, "tier": "medium"},
    "keyword_fallback":      {"weight": 0.3, "tier": "low"},
    "spec_inference":        {"weight": 0.2, "tier": "lowest"},
}

def blend(existing_value, new_value, source_type, existing_source_type=None):
    """Blend a new observation with existing score, weighted by source authority."""
    new_weight = SOURCE_AUTHORITY[source_type]["weight"]

    # Authority protection: never let a lower-tier source overwrite a higher-tier one
    # at full weight. Reduce blend weight if new source is lower authority.
    if existing_source_type and existing_value is not None:
        existing_tier_rank = list(SOURCE_AUTHORITY.keys()).index(existing_source_type)
        new_tier_rank = list(SOURCE_AUTHORITY.keys()).index(source_type)
        if new_tier_rank > existing_tier_rank:
            # New source is lower authority — reduce its influence
            new_weight *= 0.5

    if existing_value is not None and existing_value > 0:
        return new_weight * new_value + (1 - new_weight) * existing_value
    return new_value
```

**Source authority hierarchy** (emission policy, Pattern 8):

| Source | Authority | Blend Weight | Rationale |
|--------|-----------|-------------|-----------|
| User's own characterization | Highest | 0.4 (preserved) | First-hand experience with the actual entity |
| LLM extraction from expert review | High | 0.6 | Professional assessment, specific claims |
| Community ratings (aggregated) | Medium | 0.5 | Aggregated opinions, less granular |
| Keyword scoring fallback | Low | 0.3 | Coarse signal, no semantic understanding |
| Inferred from specs/metadata | Lowest | 0.2 | Correlation not causation — specs predict character weakly |

The authority hierarchy is not just a documentation table — `blend()` reads `SOURCE_AUTHORITY` at call time to determine the actual weight. Two expert reviews blend symmetrically. But a keyword fallback score blending with an existing expert extraction has its influence further halved by the tier protection rule, preventing a noisy signal from diluting a precise one.

### 10. The Shadow Ledger

Every extraction event is logged to a shadow ledger (Pattern 5) that stores richer data than the bank scores:

```sql
CREATE TABLE shadow_ledger (
    entry_id    INTEGER PRIMARY KEY AUTOINCREMENT,
    entity_id   TEXT,
    event_type  TEXT,        -- 'llm_enrichment', 'community_enrichment', 'keyword_enrichment',
                             -- 'source_discovery', 'threshold_calibration', 'verification_escalation'
    source_type TEXT,        -- 'llm_expert_review', 'keyword_fallback', etc. (matches SOURCE_AUTHORITY keys)
    event_data  TEXT,        -- JSON: source_url, raw scores, model used, character summary
    confidence  REAL,
    created_at  TEXT DEFAULT (datetime('now'))
);
```

The shadow ledger enables:
- **Provenance tracking** — which URL produced which score, via which extraction method
- **Re-extraction** — if the LLM or prompt improves, re-run on stored source text
- **Debugging** — why did entity X get a low score on dimension Y? Check the ledger.
- **Confidence estimation** — more shadow entries = higher confidence in bank scores
- **Authority-aware re-blending** — if the blending logic changes, recompute bank scores from the full ledger history without re-fetching anything
- **Extraction method comparison** — compare LLM vs keyword scores across all entities to measure how much value the LLM layer adds

---

## Part IV — Autonomous Enrichment Pipeline

### 11. Crash-Safe Batch Processing

The enrichment pipeline is designed to run for hours unattended, processing hundreds or thousands of entities. Crash safety uses the shadow ledger as its checkpoint:

```python
# Track progress via shadow_ledger, not external state
already_done = db.fetchall("""
    SELECT DISTINCT entity_id FROM shadow_ledger
    WHERE event_type = 'llm_enrichment'
""")
already_done_ids = {r["entity_id"] for r in already_done}

for entity in priority_list:
    if entity["entity_id"] in already_done_ids:
        continue  # Resume support: skip already-processed

    # ... search, extract, structure, store ...

    # Each entity commits independently
    db.conn.commit()  # Crash-safe: completed work is never lost
```

**Key crash-safety properties:**
- **Per-entity commits** — if the process dies at entity N, entities 1 through N-1 are safe in SQLite
- **Resume via shadow_ledger query** — no external state file needed. The database *is* the checkpoint.
- **Idempotent enrichment** — re-running the pipeline skips already-enriched entities automatically
- **Rate limiting** — configurable delay between web requests (`--delay 2` = 2 seconds between API calls)

### 12. Gold-Value Prioritization

Not all entities deserve equal enrichment effort. The priority system determines processing order, ensuring that if the extraction is interrupted (crash, timeout, resource limit), the highest-value entities are already processed:

```
Priority 1 (P1): Gold-value entities from validation/evaluation sets
  → These have immediate measurable impact on downstream metrics.
  → Uses multi-chunk extraction for maximum coverage.
  → Example: entities that appear in a gold evaluation set where
    enrichment quality directly affects a measurable score.

Priority 2 (P2): Gold-value entities from training sets
  → Same measurable-impact logic, but training signal is less
    scarce than evaluation signal. Still high priority.

Priority 3 (P3): High-pagerank/popular entities from the catalog
  → High community interest (many citations, high page views,
    many ratings, high graph centrality).
  → These are the entities users will query most often.

Priority 4 (P4): Long-tail entities
  → Niche/obscure entries. Enrich opportunistically.
  → If the pipeline is interrupted here, no measurable harm.
```

**The key insight is interruption tolerance.** If the process crashes after 30% completion, the P1/P2 gold entities are already done — the most impactful work survives. If it crashes after 60%, P3 popular entities are also covered. Only P4 long-tail entities risk being left unenriched, and they contribute the least to measured quality.

Priority is not static — it adapts as the database grows. An entity that was Priority 3 (popular, no qualitative data) becomes Priority 4 (already enriched) after one successful extraction run.

### 13. The Complete Loop

```python
while priority_list:
    entity = priority_list.pop(0)

    # Stage 1: Search (Tavily)
    reviews = tavily_search(
        f"{entity.name} {domain_keywords}",
        include_domains=EXPERT_SITE_WHITELIST,
        include_raw_content=True,
    )

    # Handle: no results found (see Part V — Failure Modes)
    if not reviews:
        log_failure(db, entity, "search_empty", "No results from Tavily")
        continue

    # Stage 1.5: Structured specs (Tavily/Firecrawl → community rating sites)
    spec_page = tavily_search(
        f"{entity.name} specifications ratings",
        include_domains=COMMUNITY_RATING_DOMAINS,
    )
    if spec_page:
        apply_structured_ratings(entity, spec_page)

    # Stage 2: Extract with relevance-scored window selection
    raw_content = reviews[0].get("raw_content", "")
    if not raw_content:
        log_failure(db, entity, "extract_empty", f"No raw_content from {reviews[0]['url']}")
        continue

    if entity.priority == 1:
        # High-priority: multi-chunk extraction
        review_text = None  # multi_chunk_extract handles its own windowing
        extraction = multi_chunk_extract(raw_content, entity.name, BANK_DIMENSIONS)
    else:
        # Standard: single best window
        review_text = select_extraction_window(raw_content, entity.name, BANK_DIMENSIONS)
        extraction = query_ollama(entity.name, review_text, model="qwen3:8b")

    # Always run keyword scoring as calibration baseline
    keyword_extraction = keyword_score(raw_content)

    # Stage 3 fallback: use keyword scores if LLM fails
    if extraction is None:
        extraction = keyword_extraction
        source_type = "keyword_fallback"
    else:
        source_type = "llm_expert_review"
        # Check for outlier divergence — escalate to Outlines if needed
        if needs_verification(extraction, keyword_extraction):
            verified = outlines_extract(review_text or raw_content[:3000], entity.name)
            if verified:
                log_to_shadow(db, entity, "verification_escalation", {
                    "ollama_scores": extraction,
                    "outlines_scores": verified,
                    "keyword_scores": keyword_extraction,
                })
                extraction = verified

    # Stage 4: Store (SQLite banks + shadow ledger)
    apply_extraction(db, entity.id, extraction,
                     source_url=reviews[0]["url"],
                     source_type=source_type)

    # Rate limit
    time.sleep(delay)
```

### 14. Pipelined Execution: Overlapping I/O with Compute

The sequential loop above has a structural inefficiency: each entity waits for web content (I/O-bound, ~3-5s per Tavily call) before LLM extraction can begin (compute-bound, ~10-15s per inference). These two bottlenecks don't share resources — network and GPU/CPU are independent — so they can overlap.

**The pipeline architecture:**

```
Time →

Fetcher thread:  [fetch batch 1]  [fetch batch 2]  [fetch batch 3]  ...
                        │                │                │
                        ▼                ▼                ▼
Main thread:     [wait] [process batch 1] [process batch 2] [process batch 3] ...
                        └─── LLM + DB ──┘└─── LLM + DB ──┘└─── LLM + DB ──┘
```

While the main thread grinds through LLM extraction for batch N (~15s x batch_size), a background thread prefetches all web content for batch N+1. By the time the main thread finishes processing, the next batch's content is already in memory.

**Implementation (ThreadPoolExecutor with batch prefetch):**

```python
from concurrent.futures import Future, ThreadPoolExecutor

class PipelinedEnricher:
    def __init__(self, db, batch_size=5, model="qwen3:8b", tavily_key=TAVILY_API_KEY):
        self.db = db
        self.batch_size = batch_size
        self.model = model
        self.tavily_key = tavily_key
        self.executor = ThreadPoolExecutor(max_workers=1)

    def run(self, priority_list):
        batches = [priority_list[i:i+self.batch_size]
                   for i in range(0, len(priority_list), self.batch_size)]

        # Kickstart: submit first batch fetch
        next_future = self.executor.submit(fetch_batch, batches[0], self.tavily_key)

        for batch_idx in range(len(batches)):
            # Wait for THIS batch's prefetched content
            fetched_batch = next_future.result()

            # Immediately submit NEXT batch fetch (pipeline overlap starts here)
            if batch_idx + 1 < len(batches):
                next_future = self.executor.submit(
                    fetch_batch, batches[batch_idx + 1], self.tavily_key
                )

            # Process this batch — LLM extraction + DB write
            # (while next batch fetches in background)
            for fetched in fetched_batch:
                extraction = query_ollama(fetched.entity_name, fetched.review_text)
                apply_extraction(self.db, fetched.entity_id, extraction)
```

**Why `batch_size` matters:**

| Batch Size | Fetch Overlap | Memory | Latency to First Result | Best For |
|------------|--------------|--------|------------------------|---------|
| 1 | None (sequential) | Minimal | Immediate | Debugging |
| 3 | Moderate (~80% overlap) | Low | ~15s | Small runs |
| 5 | Good (~85% overlap) | Low | ~20s | **Default** |
| 8 | Near-optimal (~90% overlap) | Moderate | ~30s | Large overnight runs |
| 15+ | Diminishing returns | Higher | ~45s+ | Only if API rate limit allows |

The sweet spot is **batch_size=5**: the fetcher thread finishes batch N+1 well before the main thread finishes processing batch N, achieving ~85% overlap. Larger batches add marginal throughput but increase memory usage and delay the first visible result.

**Crash safety is preserved:** Each entity still commits independently to SQLite within the main thread. If the process dies mid-batch, the fetcher thread's prefetched content is lost (cheap — just re-fetch), but all completed entities are safe in the database. The shadow ledger query for resume support works identically to the sequential pipeline.

**Rate limiting between stages:**

The fetcher thread includes a 1-second sleep between API calls within a batch. This prevents burst requests that could trigger rate limits, while still completing the fetch well before the main thread needs the data. The main thread has no artificial delays — it processes as fast as the LLM can generate.

```python
def fetch_batch(entities, tavily_key):
    """Runs in fetcher thread. Rate-limited between entities."""
    results = []
    for entity in entities:
        results.append(fetch_one(entity, tavily_key))
        time.sleep(1.0)  # Polite rate limit — still fast enough to overlap
    return results
```

### 14a. Multi-Machine Parallel Generation

The SWKE pipeline parallelizes trivially across machines because each entity is processed independently with no shared mutable state. The entity list is the only coordination surface.

**Architecture:**

```
Machine A: entities[0:N/3]    → local SQLite A → JSONL A
Machine B: entities[N/3:2N/3] → local SQLite B → JSONL B
Machine C: entities[2N/3:N]   → local SQLite C → JSONL C
                                                    ↓
                                              cat *.jsonl → merge
```

**Implementation pattern:**

```python
# Split entity list by machine index
import sys
machine_idx = int(sys.argv[1])  # 0, 1, or 2
total_machines = int(sys.argv[2])  # 3

all_entities = load_priority_list()
my_entities = [e for i, e in enumerate(all_entities) if i % total_machines == machine_idx]

# Each machine writes to its own SQLite + JSONL
db = sqlite3.connect(f"enrichment_machine_{machine_idx}.db")
jsonl_path = f"results_machine_{machine_idx}.jsonl"

for entity in my_entities:
    result = enrich_one(entity, db)
    # Append to JSONL immediately after DB commit
    with open(jsonl_path, "a") as f:
        f.write(json.dumps(result) + "\n")
    db.commit()  # Per-entity commit — crash-safe
```

**Why this works:**
- **No shared state** — each machine has its own SQLite database and JSONL output file. No locks, no coordination protocol, no distributed consensus.
- **Crash-safe by construction** — if Machine B dies, Machines A and C continue unaffected. Machine B resumes from its own shadow ledger checkpoint.
- **Merge is trivial** — concatenate JSONL files, or merge SQLite databases with `INSERT OR IGNORE`. Entity IDs are the natural deduplication key.
- **Priority preserved** — the modulo split distributes P1/P2/P3/P4 entities evenly across machines. Each machine processes its share in priority order.

The same pattern works with 2 machines or 10. The only requirement is that the entity list is deterministically partitioned so no entity is processed twice. Modulo on a sorted list is the simplest approach; hash-based partitioning works for dynamic entity lists.

---

## Part V — Failure Modes

Every stage can fail. The pipeline must degrade gracefully rather than silently produce bad data or crash.

### 15. Failure Taxonomy

| Failure | Stage | Detection | Response |
|---------|-------|-----------|----------|
| **Zero search results** | Search | `len(reviews) == 0` | Log to shadow ledger as `search_empty`. Retry with broader query (drop `include_domains`, use entity name only). If still empty, skip entity — mark for manual enrichment. |
| **Empty raw content** | Extract | `raw_content` is empty or `None` | Fall back to Firecrawl for the URL. If Firecrawl also fails, attempt stdlib fetch + HTML stripping. Log failure with URL for diagnosis. |
| **LLM returns all-null** | Structure | All values in extraction are `None` | The review exists but doesn't discuss any bank dimensions. This is valid — log it and move on. The entity gets no bank scores from this source. Do not fall back to keyword scoring here — all-null from the LLM means the content genuinely lacks evaluative substance. |
| **LLM returns outlier scores** | Structure | Divergence check vs keyword baseline (Section 6b) | Escalate to Outlines re-extraction. Log both results. Use Outlines scores for banks. |
| **Source disagreement** | Store (blending) | Two sources for the same dimension differ by >0.5 | Log both values to shadow ledger with `event_type = 'source_conflict'`. Use authority-weighted blend but flag the entity for human review. High disagreement between expert sources suggests the dimension is genuinely contested. |
| **LLM timeout / crash** | Structure | HTTP timeout, connection refused, JSON parse failure | Retry once. If second attempt fails, fall back to keyword scoring. Log the failure for monitoring LLM availability trends. |
| **Rate limit hit** | Search / Extract | HTTP 429 or API rate limit response | Exponential backoff: sleep 2s, 4s, 8s, up to max 60s. If max reached, pause pipeline for 5 minutes and resume. |
| **API outage** | Search | Repeated HTTP 5xx or timeouts | Switch to fallback search (DuckDuckGo scraping or Google Custom Search API). Log the failover event. |

```python
def log_failure(db, entity, failure_type, details):
    """Record a pipeline failure in the shadow ledger for later analysis."""
    db.execute("""
        INSERT INTO shadow_ledger (entity_id, event_type, event_data, confidence)
        VALUES (?, ?, ?, 0.0)
    """, (entity.id, f"failure_{failure_type}", json.dumps({
        "details": details,
        "entity_name": entity.name,
        "timestamp": datetime.now().isoformat(),
    })))
    db.conn.commit()
```

### 16. Distinguishing Valid Absence from Extraction Failure

A critical distinction: **all-null extraction is not the same as extraction failure.** When the LLM returns all-null values from a real review, it means the review discussed the entity but not in terms of those dimensions (e.g., a review focused entirely on build quality for an entity with 13 qualitative dimensions). This is valid signal — it tells you the review doesn't contribute to those banks.

Extraction *failure* is when the LLM returns `None` (not valid JSON), times out, or produces structurally invalid output. Only failures trigger fallback to keyword scoring. All-null extraction is stored normally in the shadow ledger with the source URL — it contributes to confidence estimation (more sources examined, even non-contributing ones, increases confidence that the existing scores are stable).

---

## Part VI — Semantic Grounding Layer

### 17. The Problem Bank Scoring Alone Cannot Solve

Ternary bank evaluation captures dimensional alignment: "this entity has strong quality on dimension X (+1), dimension Y (+1), dimension Z (+1)." COEC amplification captures pairwise resonance: "X + Y together means more than either alone." But both operate on **fixed dimensions** — they can only rank entities along axes the schema already defines.

Some queries invoke *concepts* that don't map to any single dimension or pair. These concepts require a **semantic anchor vocabulary** — a shared dictionary of domain-specific terms that connects entities through conceptual similarity, independent of their bank scores. This is the Layer 2 (Anchor Layer) from the Data Geometry Architecture's Pattern 4 (Two-Layer Graph), instantiated for the extraction pipeline.

**Examples across domains:**
- **Photography**: "monumentality" spans perspective distortion + close focus + environmental scale — no single bank dimension captures it
- **Legal**: two statutes share the concept "pretrial detention" even though no dimensional axis connects them
- **Clinical**: "metabolic syndrome" spans blood pressure + glucose + lipids + waist circumference
- **ML models**: "reasoning" spans chain-of-thought + mathematical ability + logical consistency

### 18. Anchor Architecture

The semantic layer adds three structures to the existing bank architecture:

```sql
-- Shared semantic vocabulary (~200-500 anchors per domain)
CREATE TABLE semantic_anchors (
    anchor_id   INTEGER PRIMARY KEY AUTOINCREMENT,
    label       TEXT UNIQUE NOT NULL,    -- e.g., 'circular-bokeh', 'pretrial-detention', 'metabolic-syndrome'
    bank        TEXT,                    -- Which bank this primarily relates to (nullable for cross-bank)
    category    TEXT NOT NULL,           -- Domain-specific category grouping
    description TEXT                     -- Human-readable description
);

-- Entity-anchor associations (many-to-many, confidence-weighted)
CREATE TABLE entity_anchors (
    entity_id   TEXT NOT NULL REFERENCES entities(entity_id),
    anchor_id   INTEGER NOT NULL REFERENCES semantic_anchors(anchor_id),
    weight      REAL DEFAULT 1.0,       -- How strongly this entity embodies this concept
    confidence  REAL DEFAULT 1.0,       -- Extraction confidence (LLM: 0.7-0.9, user: 1.0, inferred: 0.5)
    source      TEXT DEFAULT 'bootstrap', -- 'bootstrap', 'llm_extraction', 'user', 'inferred'
    PRIMARY KEY (entity_id, anchor_id)
);

-- IDF cache (recomputed periodically)
CREATE TABLE anchor_idf (
    anchor_id   INTEGER PRIMARY KEY REFERENCES semantic_anchors(anchor_id),
    idf         REAL NOT NULL,          -- log(N_entities / count_with_anchor)
    entity_count INTEGER NOT NULL
);
```

**Why anchors work where banks fail:**

Layer 1 (bank scoring) connects entities through **dimensional proximity** — entities with similar scores on the same dimensions. But it can't find that two very different entities share a cross-cutting concept because that concept spans multiple banks and means different things at the dimensional level.

Layer 2 (anchor vocabulary) connects them through **shared concepts** — both have the same anchor, regardless of which bank dimensions produce it. The anchor layer discovers connections the dimensional graph can never reach.

### 19. Anchor Vocabulary Bootstrap

The anchor vocabulary is domain-specific but follows a universal structure: 200-500 terms organized into categories, each anchoring a concept that spans or transcends bank dimensions.

**Photography domain example (excerpt):**
```python
DOMAIN_ANCHORS = [
    ("circular-bokeh",        "rendering", "Perfectly round out-of-focus highlights"),
    ("swirly-bokeh",          "rendering", "Rotating/spiraling OOF pattern"),
    ("painterly-transition",  "rendering", "Gradual, layered focus falloff"),
    ("vintage-character",     "aesthetic", "Optical imperfections AS the aesthetic"),
    ("monumentality",         "aesthetic", "Making subjects loom via perspective"),
    ("cult-classic",          "heritage",  "Community-validated legendary status"),
]
```

**Legal domain example (excerpt):**
```python
DOMAIN_ANCHORS = [
    ("pretrial-detention",    "criminal",  "Untersuchungshaft / detention preventive"),
    ("flight-risk",           "criminal",  "Fluchtgefahr risk assessment"),
    ("child-custody",         "family",    "Sorgerecht / garde des enfants"),
    ("forced-heirship",       "inheritance", "Pflichtteil / reserve hereditaire"),
]
```

### 20. Anchor Assignment During Enrichment

Anchors are assigned through three channels, following the multi-scale pattern:

**Scale 0 — Deterministic (from bank scores and metadata):**
```python
ANCHOR_RULES = [
    # Domain-specific rules mapping bank values to anchors
    # Example (photography): blade_count >= 12 → "circular-bokeh"
    # Example (legal): law_code == "StGB" AND section in [111-113] → "homicide"
    # Example (clinical): glucose > 126 AND bp > 130/85 → "metabolic-syndrome"
    {"condition": ("bank_n", "dimension_x", ">=", threshold),
     "anchor": "concept-label", "confidence": 0.9},
    # Cross-bank rules:
    {"condition_cross": [("bank_a", "t_dim_1", -1),
                         ("bank_b", "t_dim_2", +1)],
     "anchor": "cross-concept", "confidence": 0.9},
]
```

**Scale 4 — LLM extraction (from review text, using typed skeleton):**

The LLM extraction prompt is extended with an anchor selection field, using the typed skeleton pattern for zero-hallucination anchor assignment:

```python
EXTRACTION_PROMPT += """
  "anchors": [<select 0-5 anchors from this list that apply:
    "concept-a", "concept-b", "concept-c", ...
  >]
"""
```

This is the VibeExtractor pattern: give the LLM a closed vocabulary and let it select which anchors apply. The schema constraint (closed list via JSON schema enum) prevents hallucinated anchors.

**Scale 3.75 — Symbolic healing (inferred from COEC co-support):**

When COEC pairs fire with high scores, the corresponding semantic anchor can be inferred:
```python
# If dimension_a.t_x=+1 AND dimension_b.t_y=+1 AND dimension_c.t_z=+1 → "cross-concept"
# Specific rules are domain-defined, triggered by bank score patterns
```

### 21. Query Resolution with Anchors

The query engine gains a third scoring signal alongside Jaccard and OTP:

```python
# Score formula becomes:
combined = (
    BANK_WEIGHT * mean_jaccard           # Dimensional alignment (existing)
    + OTP_WEIGHT * normalized_otp         # Ternary interference (existing)
    + COEC_WEIGHT * coec_bonus            # Compositional amplification (existing)
    + ANCHOR_WEIGHT * anchor_similarity   # Semantic grounding (NEW)
) * observer_modifier                     # Behavioral compass (existing)
```

**Anchor similarity** uses IDF-weighted Jaccard:

```python
def anchor_similarity(query_anchors: set[str], entity_anchors: dict[str, float],
                       idf: dict[str, float]) -> float:
    """IDF-weighted Jaccard: rare anchors carry more information."""
    entity_set = set(entity_anchors.keys())
    shared = query_anchors & entity_set
    union = query_anchors | entity_set

    if not union:
        return 0.0

    # Weight by IDF: rare concepts score higher than common ones
    shared_idf = sum(idf.get(a, 1.0) * entity_anchors.get(a, 1.0) for a in shared)
    union_idf = sum(idf.get(a, 1.0) for a in union)

    return shared_idf / union_idf if union_idf > 0 else 0.0
```

The query parser maps natural language to anchor targets. The anchor layer transforms the query from "find me entities where bank dimensions align" to "find me entities that **embody this concept**" — the concept may span banks, contradict individual dimensions, or exist only in expert prose that the LLM extracted during enrichment.

> **The anchor vocabulary IS Pattern 4 (Two-Layer Graph) applied to the extraction pipeline.** Layer 1 is the bank evaluation (dimensional graph). Layer 2 is the anchor network (semantic graph). They fire independently, and the compound score fuses both signals. Entities connected through Layer 2 are discoverable even when Layer 1 shows no dimensional proximity.

---

## Part VII — Data Analysis & Coherence Systems

The database is not just a store — it's an evolving knowledge structure that needs continuous quality monitoring, gap detection, and self-consistency validation.

### 22. Structural Gap Detection

The database accumulates data unevenly: some entities have full bank rows, others have only a spec skeleton. A gap detector identifies what's missing and prioritizes enrichment.

**Four gap types:**

```python
class DatabaseGapDetector:
    """Identifies structural gaps in the database."""

    def detect(self, db) -> GapAnalysis:
        return GapAnalysis(
            sparse_entities=self._find_sparse_entities(db),
            dimension_imbalances=self._find_dimension_imbalances(db),
            missing_connections=self._find_missing_connections(db),
            stale_entities=self._find_stale_entities(db),
        )

    def _find_sparse_entities(self, db):
        """Entities with fewer than N bank rows populated.
        Threshold: entities with < 40% of banks populated are 'sparse'."""
        total_banks = len(BANK_TABLES)
        return db.fetchall("""
            SELECT e.entity_id, e.canonical_name,
                   COUNT(DISTINCT s.event_type) as source_count
            FROM entities e
            LEFT JOIN shadow_ledger s ON e.entity_id = s.entity_id
            GROUP BY e.entity_id
            HAVING source_count < 3
            ORDER BY source_count ASC
        """)

    def _find_dimension_imbalances(self, db):
        """Banks with significantly fewer entries than median.
        Threshold: < 20% of median coverage = 'imbalanced'."""
        bank_counts = {}
        for table in BANK_TABLES:
            row = db.fetchone(f"SELECT COUNT(*) as n FROM {table}")
            bank_counts[table] = row["n"]
        median = sorted(bank_counts.values())[len(bank_counts) // 2]
        return {k: v for k, v in bank_counts.items() if v < median * 0.2}

    def _find_missing_connections(self, db):
        """Entity pairs with 5+ shared anchors but no graph edge.
        These are candidate similarity or complementary edges."""
        return db.fetchall("""
            SELECT a.entity_id as source, b.entity_id as target,
                   COUNT(*) as shared_anchors
            FROM entity_anchors a
            JOIN entity_anchors b ON a.anchor_id = b.anchor_id
                AND a.entity_id < b.entity_id
            WHERE NOT EXISTS (
                SELECT 1 FROM graph_semantic_edges
                WHERE source_id = a.entity_id AND target_id = b.entity_id
            )
            GROUP BY a.entity_id, b.entity_id
            HAVING shared_anchors >= 5
            ORDER BY shared_anchors DESC
            LIMIT 50
        """)

    def _find_stale_entities(self, db, days=90):
        """Entities not updated in N days — may have outdated scores."""
        return db.fetchall("""
            SELECT entity_id, MAX(created_at) as last_update
            FROM shadow_ledger WHERE entity_id IS NOT NULL
            GROUP BY entity_id
            HAVING julianday('now') - julianday(last_update) > ?
        """, (days,))
```

Gap detection runs periodically (e.g., after each enrichment batch) and feeds back into the priority queue: sparse entities get elevated to Priority 2, imbalanced dimensions trigger targeted enrichment prompts for those specific banks, missing connections suggest graph edge construction.

### 23. Cross-Bank Coherence Validation

Banks should be internally consistent. Certain dimension combinations are physically, logically, or semantically contradictory. These incoherences signal either extraction errors or genuinely unusual entities that warrant manual review.

**Coherence rules (domain-specific, but the pattern is universal):**

```python
COHERENCE_RULES = [
    # (bank_a, dim_a, expected_sign_a, bank_b, dim_b, expected_sign_b, description)
    # If A is +1, B should also tend toward +1 (or at least not be -1)
    # Photography example:
    # ("sharpness", "t_wide_open", 1, "contrast", "t_microcontrast", 1,
    #  "Sharp entities should have high microcontrast"),
    # Legal example:
    # ("criminal", "t_severity", 1, "sentencing", "t_imprisonment", 1,
    #  "Severe crimes should correlate with imprisonment provisions"),
    # Clinical example:
    # ("cardiac", "t_ejection_fraction", -1, "symptoms", "t_dyspnea", 1,
    #  "Low ejection fraction should correlate with dyspnea"),
]

def validate_coherence(db, entity_id) -> list[CoherenceViolation]:
    """Check cross-bank consistency for a single entity."""
    violations = []
    for ba, da, sa, bb, db_, sb, desc in COHERENCE_RULES:
        ta = _load_ternary(db, entity_id, f"bank_{ba}")
        tb = _load_ternary(db, entity_id, f"bank_{bb}")
        val_a = ta.get(da, 0)
        val_b = tb.get(db_, 0)

        # Violation: A is in expected direction but B is in OPPOSITE direction
        if val_a == sa and val_b == -sb:
            violations.append(CoherenceViolation(
                entity_id=entity_id, rule=desc,
                bank_a=ba, dim_a=da, val_a=val_a,
                bank_b=bb, dim_b=db_, val_b=val_b,
            ))
    return violations

def batch_coherence_check(db) -> dict:
    """Run coherence check on all enriched entities. Returns summary."""
    enriched = db.fetchall("""
        SELECT DISTINCT entity_id FROM shadow_ledger
        WHERE event_type IN ('llm_enrichment', 'review_enrichment')
    """)
    total_violations = 0
    violating_entities = []
    for row in enriched:
        v = validate_coherence(db, row["entity_id"])
        if v:
            total_violations += len(v)
            violating_entities.append((row["entity_id"], len(v), v))

    return {
        "entities_checked": len(enriched),
        "entities_with_violations": len(violating_entities),
        "total_violations": total_violations,
        "violation_rate": len(violating_entities) / max(len(enriched), 1),
        "top_violators": sorted(violating_entities, key=lambda x: -x[1])[:10],
    }
```

**Violation response:** Coherence violations are logged to the shadow ledger with `event_type = 'coherence_violation'`. Entities with 3+ violations are flagged for manual review. A violation rate above 15% across the database suggests a systematic prompt or extraction issue — check whether the LLM is scoring dimensions independently instead of understanding their domain-specific relationships.

### 24. Score Distribution Health

The pipeline's output quality depends on score distributions being informative — if 90% of entities score 0.5 on a dimension, the dimension is useless for ranking. Distribution analysis detects these degenerate cases.

```python
def score_distribution_health(db) -> dict[str, dict]:
    """Analyze score distributions per bank dimension."""
    health = {}
    for table in BANK_TABLES:
        cols = _get_numeric_columns(db, table)
        for col in cols:
            if col.startswith("t_"):
                continue  # Skip ternary, analyze continuous only
            values = db.fetchall(
                f"SELECT {col} FROM {table} WHERE {col} IS NOT NULL"
            )
            if not values:
                health[f"{table}.{col}"] = {"status": "empty", "count": 0}
                continue

            scores = [r[col] for r in values]
            n = len(scores)
            mean = sum(scores) / n
            variance = sum((x - mean) ** 2 for x in scores) / n
            std = variance ** 0.5
            min_val, max_val = min(scores), max(scores)

            # Health checks
            issues = []
            if std < 0.05:
                issues.append("near-constant (std < 0.05)")
            if max_val - min_val < 0.2:
                issues.append("compressed range (<0.2)")
            if mean > 0.8:
                issues.append("positive skew (mean > 0.8)")
            if mean < 0.2:
                issues.append("negative skew (mean < 0.2)")
            if all(s == 0.0 for s in scores):
                issues.append("all-zero (dead bank)")
            if n > 10 and max_val - min_val < 0.05:
                issues.append("degenerate (effectively constant)")

            health[f"{table}.{col}"] = {
                "count": n, "mean": round(mean, 3),
                "std": round(std, 3), "min": round(min_val, 3),
                "max": round(max_val, 3),
                "status": "healthy" if not issues else "warning",
                "issues": issues,
            }
    return health
```

**Degenerate distributions and their causes:**

| Pattern | Cause | Fix |
|---------|-------|-----|
| Near-constant (std < 0.05) | LLM defaulting to 0.5 for unknown dimensions | Add `null` handling; improve prompt specificity |
| Compressed range (0.4-0.6) | Keyword fallback dominating (all "good" = 0.55) | More granular keyword dictionaries |
| Positive skew (mean > 0.8) | Survivorship bias — entities are reviewed because they're notable | Percentile-calibrated thresholds (Section 8) |
| Bimodal (clusters at 0.2 and 0.8) | Clean separation between two entity subtypes | Potentially correct — validate with known entities |
| All-zero | Systematic extraction failure for this dimension | Check if the extraction prompt mentions this dimension; verify source text contains relevant content |
| Degenerate (constant across 10+ entities) | LLM copying a default value regardless of input | The bank is dead — it wastes interference capacity in OTP evaluation without contributing signal. Fix or remove. |

**Signal distribution health is a prerequisite for bank utility.** A dead bank (all-zero, near-constant, or degenerate) does not merely fail to help — it actively wastes interference capacity. In OTP evaluation, every bank contributes to the ternary vector; a dead bank adds noise without adding signal. Distribution analysis should run after every enrichment batch, and banks flagged as degenerate should be investigated immediately. Common root causes: the extraction prompt does not mention the dimension explicitly, the source texts genuinely lack relevant content for this dimension, or the LLM model lacks domain knowledge to score it.

### 25. Hypothesis Detection & Evidence Accumulation

Patterns emerge as the database grows. The hypothesis system detects these patterns and accumulates evidence.

```python
@dataclass
class Hypothesis:
    """A detected pattern in the database."""
    id: int
    hypothesis_type: str  # CORRELATION, CLUSTER, ANOMALY, TREND
    description: str
    confidence: float = 0.5
    status: str = "active"  # active, confirmed (>=0.9), refuted (<=0.1)
    evidence_count: int = 0

    def update_confidence(self, effect: str, strength: float):
        """Bayesian-style update. SUPPORTS: +0.1*s, CONFIRMS: +0.3*s."""
        delta = {"supports": 0.1, "confirms": 0.3,
                 "weakens": -0.1, "refutes": -0.3}[effect] * strength
        self.confidence = max(0.0, min(1.0, self.confidence + delta))
        if self.confidence >= 0.9:
            self.status = "confirmed"
        elif self.confidence <= 0.1:
            self.status = "refuted"
```

**Auto-detected hypothesis types:**

| Type | Detection Method | Example |
|------|-----------------|---------|
| **CORRELATION** | Pearson/Spearman across bank dimensions | "Dimension X correlates with Dimension Y (r=0.72)" |
| **CLUSTER** | K-means on ternary bank vectors | "Entities with property P form a distinct cluster" |
| **ANOMALY** | Z-score > 2.5 on any dimension | "Entity E has anomalously high score on dimension D" |
| **TREND** | Enrichment trajectory convergence | "Entity E's score on D has converged across 4 sources" |

Each enrichment event feeds the hypothesis engine. Over time, hypotheses either confirm (reaching 0.9+) or decay (30-day half-life if no new evidence).

**Confirmed hypotheses become symbolic healing rules.** When a hypothesis reaches 0.9 confidence with 10+ supporting examples, it's promoted to a healing rule: any future entity matching the pattern with missing dimension data gets it inferred. The hypothesis system thus *generates* the constraint propagation rules that the healing system applies — closing the loop between data analysis and data quality.

### 26. Database Health Dashboard

All analysis systems feed into a single health summary:

```python
def database_health(db) -> dict:
    """Comprehensive database health report."""
    return {
        "coverage": {
            "total_entities": count_entities(db),
            "with_qualitative_data": count_enriched(db),
            "coverage_percent": count_enriched(db) / max(count_entities(db), 1) * 100,
            "bank_fill_rates": {t: count_rows(db, t) for t in BANK_TABLES},
        },
        "gaps": DatabaseGapDetector().detect(db),
        "coherence": batch_coherence_check(db),
        "distributions": score_distribution_health(db),
        "hypotheses": {
            "active": count_hypotheses(db, "active"),
            "confirmed": count_hypotheses(db, "confirmed"),
            "refuted": count_hypotheses(db, "refuted"),
        },
        "enrichment": {
            "total_extractions": count_shadow_events(db, "llm_enrichment"),
            "total_sources": count_distinct_sources(db),
            "avg_sources_per_entity": avg_sources_per_entity(db),
            "last_enrichment": last_enrichment_time(db),
        },
        "confidence": {
            "high_confidence": count_entities_with_confidence(db, 0.8),
            "medium_confidence": count_entities_with_confidence(db, 0.5, 0.8),
            "low_confidence": count_entities_with_confidence(db, 0.0, 0.5),
        },
    }
```

The health dashboard runs after every enrichment batch and after scheduled gap detection. It surfaces three actionable signals:

1. **"Bank X is 80% empty"** — targeted enrichment prompts asking specifically about bank X dimensions
2. **"15% coherence violation rate"** — extraction prompt review, check if LLM is hallucinating correlations
3. **"Hypothesis Y confirmed with 12 examples"** — promote to healing rule, re-run healing on all entities

---

## Part VIII — Domain Adaptation Checklist

This pipeline is domain-invariant. To adapt it to a new domain:

1. **Define your banks.** What are the orthogonal dimensions of evaluation? (e.g., photography: bokeh, sharpness, color; legal: criminal, procedural, constitutional; restaurants: food quality, ambiance, service; clinical: cardiac, respiratory, metabolic)

2. **Identify your expert sources.** Which websites contain the deep, qualitative assessments you need? Build the `include_domains` whitelist. This is your Scale -1 (External Metadata) filter. Run source discovery mode (Section 4a) periodically to expand it.

3. **Write the extraction prompt.** List every bank dimension with its scale and description. The prompt is the schema. Include `null` as the explicit value for "not mentioned." Include a one-sentence character summary field — this is the human-readable diagnostic.

4. **Build keyword dictionaries as fallback (Scale 0).** For each dimension, curate 15-30 keywords with scores. These are your Scale 0 (Lexicon Scan) signals. They also serve as the calibration baseline for detecting LLM extraction outliers.

5. **Build the typed skeleton vocabulary.** Define 200-500 domain-specific concepts, organized by bank. These become the JSON schema enum constraints for the typed skeleton extraction (Section 3a). Each bank-specific pass presents only its own concepts.

6. **Calibrate ternary thresholds.** Run the pipeline on a small batch (~50 entities), then compute per-dimension percentile thresholds (Section 8). Recalibrate periodically as the database grows. Static thresholds fail when score distributions are skewed (and they usually are — survivorship bias in what gets reviewed at all).

7. **Build evaluative vocabulary for window selection.** Identify the judgment terms specific to your domain (Section 6c, `EVALUATIVE_TERMS`). For restaurants: "authentic", "overpriced", "attentive", "cramped". For films: "pacing", "chemistry", "cinematography", "derivative". These drive the relevance scorer that selects which chunk of a long review to feed the LLM.

8. **Identify structured data sources.** Community rating aggregators, specification databases, catalog pages. These provide structured ratings that complement individual expert reviews.

9. **Set up the priority queue.** Which entities matter most to the user? Process those first (gold-value prioritization, Section 12). Use community interest signals (page views, citation counts, rating counts) to prioritize the long tail.

10. **Define failure responses.** Walk through the failure taxonomy (Part V) and decide which failures are acceptable for your domain. For a personal hobby database, a 5% search-empty rate is fine. For a clinical database, any extraction failure should halt and alert.

11. **Bootstrap the anchor vocabulary.** Define 200-500 domain-specific semantic anchors (Section 19). Assign them through the three-channel pipeline: deterministic rules from bank scores, LLM extraction from review text via typed skeleton, symbolic healing from COEC co-support patterns. The anchor layer solves the queries that bank scoring alone cannot — concepts that span multiple dimensions or exist only in expert prose.

12. **Define COEC amplification pairs.** Identify which bank pairs co-support meaningfully in your domain. Include both same-sign pairs and cross-sign pairs. These are discovered empirically by examining which entity characteristics experts describe as inseparable.

13. **Run and iterate.** The first pass is never perfect. Examine shadow ledger entries, tune the prompt, adjust keyword dictionaries, expand the domain whitelist via discovery mode, recalibrate thresholds, grow the anchor vocabulary. Each iteration makes the extraction more accurate and the database more comprehensive. The shadow ledger makes every iteration non-destructive — you can always trace what changed and why.

---

## Part IX — Validated Results

### Photography Lens Database (LensDB)

The pipeline was first validated by building LensDB (1,193 lenses, 18 banks) and CameraDB (501 cameras, 13 banks):

| Metric | LensDB | CameraDB |
|--------|--------|----------|
| Total entities | 1,193 | 501 |
| Enriched entities | 390 (32.7% coverage) | 22+ |
| Spec-imported | 1,165 (lensfun) | 264 (open-product-data) |
| Owner's collection (deep qualitative) | 28 | — |
| LLM-extracted review data | 532 | 22 (cameradecision) |
| Community ratings (allphotolenses) | 126 | 263 (DPreview scores) |
| Wikipedia extracts | 94+ | — |
| Patent data (USPTO + SerpAPI) | 7+ | — |
| Calibrated coefficients (simulation bank) | 1,165 | — |
| OEM genealogy (factory matching) | 520 lenses, 11 factories, 3,487 sibling pairs | — |
| Semantic banks | 18 | 13 |
| Graph edges (spec + semantic + sibling) | 962K (350K + 608K + 3.5K) | — |
| Enrichment sources | lensfun, LLM reviews, allphotolenses, Wikipedia, patents, spec inference | open-product-data, cameradecision |
| Avg sources per entity | 2.3 | — |
| Enrichment rate (sequential) | ~3.0/min | ~3.3/min |
| Enrichment rate (pipelined, batch=5) | ~4.8/min | — |
| Pipeline speedup | 60% over sequential | — |
| Enrichment success rate | 100% (28/28 owned) | 100% (22/22 cameras) |
| COEC pairs calibrated | 18 same-sign + 2 cross-sign | — |
| Hard rule overrides | 8 physics-based rejection filters | — |
| Symbolic healing rules | 7 constraint propagation rules | — |
| Coherence violations | 2 (0.5% rate across 390 checked) | — |
| Active hypotheses | 2 (cult-status↔bokeh correlation, modern↔sharpness correlation) | — |

**Query validation (QC against subjective inventory characterizations):**

| Query | Expected Top Result | Actual Rank | Status |
|-------|-------------------|-------------|--------|
| "dramatic vintage portrait" | Nikkor-P 105mm f/2.5 (Sonnar) | #1 | PASS |
| "sharp macro clinical precision" | Sigma 105mm f/2.8 Macro | #1 | PASS |
| "reliable everyday walk-around" | Fujinon XF 35mm f/2 R WR | #1 | PASS |
| "warm golden amber vintage swirly bokeh" | SMC Takumar 50mm f/1.4 | #2 | PASS |
| "portrait isolation subject separation" | Nikkor-P 105 + Takumar 50 | #1 + #4 | PASS |
| "texture materiality macro close-up" | Sigma 105 + Micro-Nikkor 55 | #1 + #4 | PASS |
| "distance telephoto atmospheric haze" | Tair-3S + Nikkor 200 | #2 + #4 | PASS |
| "monumental architecture wide angle" | Fujinon XF 16mm f/1.4 | #2 | PASS |
| "soap bubble bokeh unique rendering" | Fujinon 55mm f/1.8 | #2 | PASS |
| "lo-fi experimental vintage imperfect" | MTO-1000A | #4 | PASS |
| "extreme telephoto circular bokeh" | Tair-3S 300mm f/4.5 | #5+ | MISS* |
| "dreamy painterly gradual falloff" | Pentacon 135mm f/2.8 | #5+ | MISS* |

**10/12 (83%) pass rate** with bank scoring + COEC alone. The 2 remaining misses (*) require the semantic anchor layer (Part VI) — concepts that span multiple bank dimensions and need anchor vocabulary to resolve. With anchors, projected pass rate: 12/12.

**Data Geometry patterns validated:**
- **COEC compositional amplification**: 18 same-sign pairs + 2 cross-sign pairs.
- **Hard rule overrides**: Domain-specific rejection rules enforced (e.g., mirror lenses rejected for portraits, weight limits enforced).
- **Symbolic healing**: Pattern-based inference rules applied (e.g., Sonnar design -> high bokeh, uncoated glass -> characterful flare).
- **Behavioral compass**: User profile conditions results (expert users get unconventional entities boosted; beginners see safe defaults promoted).
- **Trajectory convergence**: Multi-source entities (3+ shadow ledger entries) get confidence boost.

### Swiss Legal Citation Retrieval (swiss_legal)

The pipeline was validated a second time on a fundamentally different domain: cross-lingual legal citation retrieval (174K Swiss law statutes, 8 banks, ~300 concept anchors):

**Key results:**
- Typed skeleton extraction at ~2.5 articles/second processed 6,000+ gap articles in ~40 minutes
- Bank-specific passes with JSON schema enum constraints achieved zero semantic hallucination
- Cross-lingual anchor bridge (German legal terms -> English concept labels) enabled IDF-weighted semantic matching against English queries
- Scale 0 symbolic keyword detection handled ~40% of concept assignments at zero token cost
- **Multilingual citation mining** processed 1.68M court texts in 107 seconds using regex with cross-lingual abbreviation mapping (DE Art./Abs./BGE, FR art./al./ATF, IT art./cpv./DTF). This is Scale 0 at corpus scale — pure symbolic extraction with zero LLM involvement, achieving 15,700 documents/second.

### Technology Stack (Domain-Invariant)

| Component | Tool | Role |
|-----------|------|------|
| Search (primary) | DuckDuckGo HTML scraping (free, unlimited, zero-dependency) | Open-web search for any content |
| Search (upgrade) | Tavily API (advanced, `include_domains` filtering) | Precision expert-site search when quota available |
| Search (discovery) | DDG open-web + expertise scoring | Surface new high-quality domains |
| Search (patents) | USPTO Open Data Portal (free) + SerpAPI Google Patents | Government/institutional structured discovery |
| Extract (primary) | Direct `urllib` fetch + HTML-to-text stripping | Get page content from any URL |
| Extract (upgrade) | Tavily `include_raw_content` / Tavily Extract API | Cleaner content from JS-rendered pages |
| Extract (JS-rendered) | Firecrawl `scrape` | SPAs and dynamic content |
| Extract (window) | Relevance-scored chunking | Select best 3K window from long content |
| Extract (encyclopedic) | Wikipedia MediaWiki API (free, no key) | Encyclopedic middle tier |
| Structure (Scale 0) | Keyword scoring / symbolic detection / multilingual regex | Zero-LLM deterministic extraction + calibration baseline |
| Structure (Scale 4) | Ollama + Qwen 3.5 4B (typed skeleton, JSON schema enum) | Constrained concept selection + bank score extraction |
| Structure (verification) | Outlines + JSON schema | Schema-guaranteed re-extraction for outlier scores |
| Storage | SQLite (WAL mode, N bank tables + 3 anchor tables) | Persistent queryable database |
| Provenance | Shadow ledger (append-only) | Source URL, method, confidence for every score |
| Thresholds | Per-dimension percentile calibration | Adaptive ternary quantization |
| COEC | Same-sign + cross-sign amplification pairs | Compositional coherence bonuses |
| Hard rules | Pre-scoring rejection filters | Physics/logic constraint enforcement |
| Symbolic healing | Constraint propagation from confident→uncertain | Fill nulls from known relationships |
| Anchors | IDF-weighted Jaccard over semantic vocabulary | Layer 2 concept grounding |
| Pipeline | ThreadPoolExecutor batch prefetch (1 worker) | Overlap I/O with LLM compute (~60% speedup) |
| Pipeline (multi-machine) | Entity list partitioning + local SQLite + JSONL merge | Linear horizontal scaling |
| Query | Jaccard + OTP + COEC + anchor similarity + behavioral compass | Natural language -> ranked results |
| Analysis | Health dashboard, coherence validation, gap detection, hypothesis engine | Continuous quality monitoring |
| API keys | `.env` file at project root (see Part XII) | Centralized key registry for all external services |

### Projects Using This Architecture

| Project | Domain | Banks | Anchors | Entities | API Keys Used |
|---------|--------|-------|---------|----------|---------------|
| **LensDB** | Photography lenses | 18 | ~35 (growing) | 1,193 | Tavily, SerpAPI, USPTO |
| **CameraDB** | Camera bodies | 13 | — | 501 | Tavily |
| **swiss_legal** | Swiss law statutes | 8 | ~300 fixed vocabulary | 174K statutes | — (corpus-local) |
| **ModelAtlas** | ML models | 8 | ~200 | HuggingFace Hub | HF API |
| **sparse-wiki** | Wikipedia entities | 8 | ~1.5M | 250K | MediaWiki API (free) |
| **Yami** | Chess positions | 12 | ~100 | Training positions | — |

API keys for all projects are managed via `.env` files at each project root (see Part XII, Section 28). The reference `.env` template lives at `tools/Databases/.env` and covers the full key inventory: Tavily (web search), SerpAPI (Google Patents), USPTO (free patent discovery), and Ollama host configuration.

The pipeline is domain-invariant. The banks change, the sources change, the prompt changes, the anchor vocabulary changes. The architecture — Search → Extract → Structure → Store with crash-safe pipelined batch processing, shadow ledger provenance, authority-weighted blending, Scale 0 symbolic + Scale 4 LLM two-tier extraction, typed skeleton enum constraints, COEC amplification, anchor grounding, adaptive ternary encoding, behavioral observer conditioning, and failure-mode handling — remains the same.

---

## Part X — Training Data Generation: Hard Negative Mining

When the SWKE pipeline's structured database is used to train a neural selector (a model that learns to predict which entities match a query), the training data construction has a critical class imbalance problem. For any given query, there are typically 1-5 positive entities and thousands of negatives. Naive sampling produces a dataset that is 99.9% negative — the model learns to predict all-zero and achieves high accuracy by being useless.

### The Hard Negative Mining Pattern

The solution: keep ALL positives but only the TOP-K highest-scoring negatives per query.

```python
def generate_training_pairs(queries, db, k_negatives=50):
    """Generate balanced training data using hard negative mining."""
    pairs = []
    for query in queries:
        # Score all candidates
        scored = score_all_entities(query, db)  # Returns [(entity_id, score), ...]
        scored.sort(key=lambda x: -x[1])

        # Separate positives and negatives
        positives = [(eid, score) for eid, score in scored if eid in query.gold_set]
        negatives = [(eid, score) for eid, score in scored if eid not in query.gold_set]

        # Keep ALL positives
        for eid, score in positives:
            pairs.append({"query": query.text, "entity": eid, "label": 1,
                          "score": score})

        # Keep only TOP-K negatives (the hardest ones — highest-scoring non-matches)
        for eid, score in negatives[:k_negatives]:
            pairs.append({"query": query.text, "entity": eid, "label": 0,
                          "score": score})

    return pairs
```

**Why TOP-K negatives, not random negatives:**

The hard negatives are the entities that the structured retrieval system scores highly but that are NOT in the gold set. These are the boundary cases — the patterns the neural model must learn to reject. Random negatives are trivially distinguishable (a criminal law query vs. a contract law entity). Hard negatives are the ones that share structural similarity but differ on the critical dimension.

In the DGA framework, hard negatives are **K-line censors** — patterns that must be explicitly learned as non-matches to prevent the model from over-generalizing the positive signal. A model trained only on easy negatives learns "if any bank dimension matches, predict positive." A model trained on hard negatives learns the precise boundary.

**Typical K values:**

| Dataset Size | K Negatives | Positive:Negative Ratio | Notes |
|-------------|-------------|------------------------|-------|
| < 100 queries | 20 | ~1:20 | Small datasets need tighter ratios |
| 100-1000 queries | 50 | ~1:50 | **Default** — sufficient boundary coverage |
| 1000+ queries | 100 | ~1:100 | Large datasets can afford more boundary samples |

The key invariant: the ratio should be manageable enough that the model cannot achieve high accuracy by predicting all-zero. If accuracy on all-zero prediction would exceed 95%, K is too high.

---

## Part XI — Computable Queries: Bank-Space DSL for Cross-Directional Translation

### The Insight

Traditional retrieval translates a *natural language query* into *search terms* in the target language, then text-matches against documents. This introduces two failure points: translation quality and text-matching precision. Both degrade with language distance.

The computable query eliminates both. Instead of translating query text, it translates the query into a **structured expression in the bank space** — a composition of bank activations with directional multipliers. This expression compiles directly to retrieval operations against the structured database. Language never enters the equation.

> "The name IS the composition." A court citation `BGE 132 I 21 E. 3.2.1` is not an opaque string. It is a structured composition: `{authority: BGE, jurisdiction: I, volume: 132, page: 21, consideration: 3.2.1}`. A statute citation `Art. 221 Abs. 1 StPO` is `{code: StPO, article: 221, paragraph: 1}`. The "name" in the output is a formatted projection of bank-space coordinates back to the scorer's expected string format. Language never enters navigation.

### The DSL

A computable query is a list of **bank activations** — each a (bank, direction, scope) tuple:

```
ComputableQuery = [BankActivation, ...]

BankActivation = {
    bank: str,           # which bank dimension
    direction: +1 | -1,  # support or oppose
    scope: float,        # 0.0-1.0 multiplier (how strongly this activation constrains)
    target: str | None,  # specific value within bank (e.g., code="StPO", domain="IV")
}
```

**Example — "pretrial detention proportionality" compiles to:**

```python
query = [
    BankActivation(bank="AUTHORITY", direction=+1, scope=0.9, target="StPO"),
    BankActivation(bank="AUTHORITY", direction=+1, scope=0.5, target="BGG"),
    BankActivation(bank="JURISDICTION", direction=+1, scope=0.8, target="IV"),
    BankActivation(bank="JURISDICTION", direction=+1, scope=0.6, target="I"),
    BankActivation(bank="CONCEPT", direction=+1, scope=1.0, target="pretrial_detention"),
    BankActivation(bank="CONCEPT", direction=+1, scope=0.8, target="proportionality"),
    BankActivation(bank="CONCEPT", direction=+1, scope=0.6, target="flight_risk"),
    BankActivation(bank="DOCKET_PREFIX", direction=+1, scope=0.7, target="1B"),
    BankActivation(bank="DOCKET_PREFIX", direction=+1, scope=0.5, target="7B"),
]
```

### Compilation to Retrieval Operations

Each bank activation compiles to a **structural filter** on the database:

| Bank Activation | Compiles To |
|----------------|-------------|
| `AUTHORITY +1 StPO` | `WHERE code = 'StPO'` (statutes) |
| `JURISDICTION +1 IV` | `WHERE domain = 'IV'` (BGE courts) |
| `CONCEPT +1 pretrial_detention` | `WHERE anchor_label = 'pretrial_detention'` (concept join) |
| `DOCKET_PREFIX +1 1B` | `WHERE citation LIKE '1B_%'` (docket courts) |

The scope multiplier controls **ranking weight**, not filtering. A scope of 0.9 means this activation dominates the final score; 0.3 means it's a tiebreaker. Combined with IDF weighting on concept anchors, this produces a fully structured relevance score — no text matching, no translation, no language dependency.

### Why This Solves Cross-Lingual Retrieval

A French court decision about pretrial detention:
- Has `domain = 'IV'` (criminal chamber) → matches `JURISDICTION +1 IV`
- Cites `Art. 221 Abs. 1 StPO` → matches `AUTHORITY +1 StPO` transitively
- Has anchor `pretrial_detention` (from cited statutes) → matches `CONCEPT +1 pretrial_detention`
- Has docket prefix `1B` → matches `DOCKET_PREFIX +1 1B`

It matches on ALL structural dimensions. The fact that its text is in French is irrelevant — the structural properties are language-invariant. The citation string `BGE 133 I 168 E. 4.1` is emitted as-is from the database. No translation was needed at any point.

### The Compilation Pipeline

```
English query text
    → Domain classifier (Pattern 2) → activated codes
    → Concept mapper → concept anchors
    → Code→chamber mapping → expected jurisdictions + docket prefixes
    = ComputableQuery (bank-space expression)
    → Structural filters on DB
    → Ranked candidate set
    → Bank evaluation (OTP interference)
    → Emission policy
    → Citation strings (formatted projection from bank-space to scorer format)
```

The natural language query enters the pipeline ONCE (at the domain classifier). After that, everything operates in the shared bank space. The output citation string is just the database's `citation` column — the "name" was always a composition of structural elements.

### Domain-Agnostic Generalization

The computable query pattern applies whenever:
1. **The output has compositional structure** — citations, product IDs, taxonomic names, chemical formulas
2. **A shared bank space exists** — both queries and entities can be decomposed into the same dimensions
3. **The "name" is a formatted projection** — the string representation is derivable from the structural coordinates

For any such domain, the query DSL eliminates the need for text-level matching. Retrieval becomes geometry in the bank space — exactly the DGA thesis.

| Domain | Query DSL | Output Projection |
|--------|----------|-------------------|
| **Legal** | `{code: StPO, domain: IV, concept: detention}` | `BGE 132 IV 117 E. 3.1` |
| **Chemistry** | `{element: C, bonds: 6, functional_group: hydroxyl}` | `C₆H₁₂O₆` (glucose) |
| **Taxonomy** | `{kingdom: Animalia, class: Mammalia, habitat: marine}` | `Balaenoptera musculus` |
| **Photography** | `{rendering: swirly_bokeh, heritage: biotar, era: 1960s}` | `Helios 44-2 58mm f/2` |

In each case, the "name" is not retrieved by text matching. It is the unique identifier corresponding to the bank-space coordinates that match the query expression.

---

## Part XII — Operational Setup

This section covers the practical requirements for running the SWKE pipeline. The architecture is domain-invariant; the operational setup varies only in which API keys are needed and which LLM model is used.

### 27. Prerequisites

| Component | Required? | Purpose | Setup |
|-----------|-----------|---------|-------|
| **Python 3.9+** | Yes | Pipeline runtime | System install or conda |
| **SQLite 3.35+** | Yes | Bank storage | Bundled with Python |
| **Ollama** | Yes (for LLM extraction) | Local LLM inference | `brew install ollama` / [ollama.com](https://ollama.com/) |
| **Qwen 3.5 4B** | Yes (recommended model) | Structured extraction | `ollama pull qwen3.5:4b` |
| **Tavily API key** | Yes (for web enrichment) | Search + raw content extraction | [tavily.com](https://tavily.com/) |
| **SerpAPI key** | Optional | Google Patents full text | [serpapi.com](https://serpapi.com/) |
| **USPTO API key** | Optional | Free patent discovery | [api.uspto.gov](https://api.uspto.gov/) |
| **Outlines + transformers** | Optional | Schema-guaranteed verification tier | `pip install outlines transformers` |
| **Firecrawl** | Optional | JS-rendered page extraction | [firecrawl.dev](https://firecrawl.dev/) |

**No Python dependencies required for queries** — the query engine, bank scoring, and analysis tools use pure stdlib. External dependencies are only needed for enrichment (web fetching + LLM extraction).

**Model selection:** Qwen 3.5 4B is the recommended model for extraction. It produces identical structured JSON output to larger models (8B, 9B) at significantly lower memory and faster inference. On constrained hardware (12-16 GB RAM), it's the clear choice — 3.4 GB model size leaves ample room for the OS and SQLite. Larger models (qwen3:8b, qwen3.5:9b) provide no measurable improvement for the structured extraction task because the typed skeleton + `format: "json"` constraints make the model's job selection from a fixed schema, not open-ended generation.

**Qwen 3.5 "thinking" field:** Qwen 3.5 models place JSON output in the `thinking` field of the Ollama response rather than the `response` field. Extraction code must handle both: `raw = data.get("response", "") or data.get("thinking", "")`. The LensDB enrichment modules already handle this.

### 28. API Key Management

API keys live in a shared `.env` file at the infrastructure root (`tools/Databases/.env`), not per-project. All database projects (LensDB, CameraDB, future domains) share the same keys:

```bash
# /Users/rohanvinaik/tools/Databases/.env
# Source before running enrichment:
#   export $(grep -v '^#' /Users/rohanvinaik/tools/Databases/.env | xargs)

# ── Web Search & Extraction ──
TAVILY_API_KEY=tvly-...          # Required for all web enrichment tiers

# ── Patent Search ──
SERPAPI_KEY=...                   # Google Patents full text (Tier 2)
USPTO_API_KEY=...                 # Free patent discovery (Tier 1)

# ── Local LLM ──
OLLAMA_HOST=http://localhost:11434  # Default Ollama endpoint
```

Enrichment modules read keys from environment variables with hardcoded fallback defaults: `os.environ.get("TAVILY_API_KEY", "fallback-value")`. The `.env` file is the canonical registry — when keys rotate, update the `.env` first.

**Key security note:** The `.env` file should be in `.gitignore`. Never commit API keys to version control.

### 29. Running Enrichment (Reference Implementation: LensDB)

The LensDB project at `tools/Databases/Photography/LensDB/` provides the reference implementation. All scripts are in `scripts/` and use `src/lensdb/` via sys.path.

**Environment setup:**
```bash
cd /path/to/LensDB
export $(grep -v '^#' /Users/rohanvinaik/tools/Databases/.env | xargs)  # Load API keys
ollama serve &                            # Ensure Ollama is running
```

**Enrichment tiers (run in order of coverage need):**

```bash
# Tier 4: Spec inference — instant, no external calls, covers all entities
python scripts/enrich_fallback.py --tier specs

# Tier 3: Wikipedia — free, no API key, covers entities with Wikipedia articles
python scripts/enrich_fallback.py --tier wiki --limit 500 --model qwen3.5:4b

# Tier 1-2: Expert reviews + community ratings — requires Tavily key
python scripts/enrich_pipelined.py --limit 200 --model qwen3.5:4b

# Targeted: Fill specific empty banks (coma, transmission, breathing)
python scripts/enrich_new_banks.py --limit 200 --model qwen3.5:4b

# Patents: Requires USPTO key (free) + SerpAPI key (paid)
python scripts/import_patents.py --limit 100 --model qwen3.5:4b
```

### 30. Multi-Machine Distributed Enrichment

The SWKE pipeline parallelizes trivially across machines because each entity is processed independently with no shared mutable state. The only shared resource is the Tavily API key (rate-limited), which constrains how Tavily-dependent jobs are distributed.

#### Reference Fleet (LensDB validated configuration)

| Machine | Role | CPU | RAM | Ollama Model | Extraction Speed |
|---------|------|-----|-----|-------------|-----------------|
| **Primary workstation** | Tavily jobs + coordination | 10 cores (Apple Silicon) | 64 GB | qwen3.5:4b | ~4s/extraction |
| **Homebridge** (MacBook Pro 2016, i7-6700HQ) | LLM-only jobs (Wikipedia, inference) | 8 cores | 16 GB | qwen3.5:4b | ~24s/extraction |
| **MacPro** (2012 12-core Xeon) | LLM-only jobs + heavy compute | 12 cores | 12 GB | qwen3.5:4b | ~18s/extraction |

Ollama on macOS installs as an application (`/Applications/Ollama.app`) with a symlink at `/usr/local/bin/ollama`. It runs as a background service — check with `ps aux | grep ollama`. If not running, launch the Ollama.app or run `ollama serve &`.

Machines without Python 3.9+ or Ollama can still contribute **pure CPU compute** (e.g., graph construction, coherence validation, distribution analysis) — tasks that don't require LLM inference.

#### Job Distribution Strategy

**Constraint:** Tavily is the only rate-limited resource. Only one machine should hit Tavily at a time. Wikipedia MediaWiki API has generous limits (200 req/sec) and can run from multiple machines. LLM-only jobs (spec inference, use case inference, collectibility) need no network at all.

```
Primary workstation (Tavily gate):
  Job 1: enrich_new_banks.py --limit 200     ← fills 3 empty banks (Tavily + LLM)
  Job 2: enrich_pipelined.py --limit 200     ← deepens Focus/Handling (Tavily + LLM)
  Job 3: import_patents.py --limit 100       ← patents (USPTO free + SerpAPI)

Homebridge (LLM-only):
  Job 4: enrich_fallback.py --tier wiki --limit 500  ← Wikipedia enrichment (free API + LLM)

MacPro (LLM-only):
  Job 5: enrich_fallback.py --tier wiki --limit 500  ← Wikipedia enrichment (free API + LLM)
         (different entity slice — partition by modulo or alpha range)
```

**Partitioning Wikipedia enrichment across two machines:**

The entity list is deterministic (sorted by lens_id). Partition by modulo:

```python
# On homebridge: process even-indexed entities
# On macpro: process odd-indexed entities
# The scripts use shadow_ledger for resume — if both write to the same DB
# via shared storage, deduplication is automatic (INSERT OR IGNORE).
# If using separate DBs, merge with: cat *.jsonl or SQLite INSERT OR IGNORE.
```

Alternatively, rsync the LensDB to each machine, run independently, and merge results back:

```bash
# Deploy
rsync -avz LensDB/ homebridge:~/LensDB/
rsync -avz LensDB/ macpro:~/LensDB/

# Run (on each machine)
ssh homebridge "cd ~/LensDB && export \$(grep -v '^#' .env | xargs) && python scripts/enrich_fallback.py --tier wiki --limit 500 --model qwen3.5:4b"
ssh macpro "cd ~/LensDB && export \$(grep -v '^#' .env | xargs) && python scripts/enrich_fallback.py --tier wiki --limit 500 --model qwen3.5:4b"

# Merge (shadow_ledger entries from remote DBs into primary)
# sqlite3 primary.db "ATTACH 'remote.db' AS r; INSERT OR IGNORE INTO shadow_ledger SELECT * FROM r.shadow_ledger;"
```

**Health check after all jobs complete:**
```bash
python -c "
import sys; sys.path.insert(0, 'src')
from lensdb.connection import LensDBConnection
from lensdb.analysis import database_health
import json
db = LensDBConnection()
print(json.dumps(database_health(db), indent=2, default=str))
db.close()
"
```

### 31. Adapting to a New Domain

When creating a new SWKE-powered database for a different domain:

1. **Copy the `.env` template** — populate with your Tavily key (required) and any domain-specific API keys
2. **Define your bank schema** — create `schema.py` with bank tables following the `bank_<name>` convention (continuous scores + ternary quantizations)
3. **Write the extraction prompt** — list every bank dimension with its scale in `enrichment.py`
4. **Build the domain whitelist** — identify 5-15 expert sources for `include_domains` filtering
5. **Build keyword dictionaries** — 15-30 keywords per dimension for Scale 0 fallback in `text_scorer.py`
6. **Write the import script** — seed entities from structured data sources (spec sheets, catalogs, registries)
7. **Run enrichment** — tiers 4→3→2→1 (spec inference → Wikipedia → community → expert reviews)
8. **Check health** — verify score distributions aren't degenerate, coherence violations are under 15%

The `scripts/` directory structure from LensDB provides the template:

```
scripts/
├── import_inventory.py      # Seed entities from structured source
├── enrich_fallback.py       # Multi-tier enrichment (wiki, specs, community)
├── enrich_pipelined.py      # Pipelined expert review enrichment
├── enrich_new_banks.py      # Targeted enrichment for specific banks
├── import_patents.py        # Government/institutional API enrichment
└── query_cli.py             # Interactive query interface
```
