"""Bank profiling, Mathlib retrieval, and proof-strategy lookup."""

from __future__ import annotations

from dataclasses import dataclass, field
from pathlib import Path
from typing import Any

import numpy as np

from _wf_parse import SorryBlock

# ---------------------------------------------------------------------------
# Data structures
# ---------------------------------------------------------------------------


@dataclass
class RetrievalResult:
    """Top-k Mathlib entities for a sorry goal."""

    candidates: list[tuple[str, str, float]] = field(default_factory=list)
    # Each entry: (name, type_pp, cosine_score)


@dataclass
class BankProfile:
    """6-bank activation profile for a sorry."""

    structure: float = 0.0
    domain: str = "unknown"
    domain_score: float = 0.0
    depth: float = 0.0
    automation: float = 0.0
    context_richness: float = 0.0
    decomposition: float = 0.0
    tactic_families: dict[str, float] = field(default_factory=dict)


# ---------------------------------------------------------------------------
# Bank keyword tables
# ---------------------------------------------------------------------------

_STRUCTURE_KEYWORDS = [
    "∀", "∃", "→", "↔", "∧", "∨", "¬", "Finset", "induction",
    "cases", "rcases", "Fin ", "Nat.", "List.", "Multiset",
]

_DOMAIN_MAP: list[tuple[str, list[str]]] = [
    ("functional_analysis", [
        "NormedAddCommGroup", "InnerProductSpace", "NormedSpace", "BoundedLinearMap",
        "ContinuousLinearMap", "CompleteSpace", "Banach", "Hilbert",
        "fixed.point", "fixed_point", "Contraction", "nonexpansive",
    ]),
    ("topology", [
        "TopologicalSpace", "IsCompact", "IsClosed", "IsOpen", "MetricSpace",
        "ContinuousOn", "Continuous", "Filter", "nhds", "tendsto",
        "homeomorph", "fiber", "homotopy", "PersistenceDiagram", "bottleneck",
    ]),
    ("measure_theory", [
        "MeasureTheory", "Measure", "MeasurableSpace", "Integrable",
        "integral", "lintegral", "ProbabilityMeasure", "σ-finite", "ae_measurable",
    ]),
    ("information_theory", [
        "shannonEntropy", "conditionalEntropy", "klDivergence", "mutualInfo",
        "log ", "Real.log", "entropy", "information",
    ]),
    ("computability", [
        "TuringMachine", "halting", "busyBeaver", "Computable",
        "Decidable", "Fintype", "decidable", "computability",
    ]),
    ("optimization", [
        "gradient", "descent", "convergence", "lyapunov", "Lyapunov",
        "pl_condition", "strongConvex", "fStar", "ObjectiveFunction",
    ]),
    ("category_theory", [
        "Category", "Functor", "NatTrans", "Sheaf", "topos",
        "colimit", "limit", "adjoint", "monad",
    ]),
    ("algebra", [
        "ring", "Ring", "field", "Group", "Module", "Algebra",
        "LinearMap", "Matrix", "det ", "span", "Basis",
    ]),
    ("complexity", [
        "NP", "SAT", "polynomial", "reduction", "SPACE", "CSPACE",
        "catalytic", "space_complexity", "ExhaustiveSearch",
    ]),
    ("thermodynamics", [
        "landauer", "Landauer", "entropy_production", "work",
        "irreversible", "heat", "temperature", "kBoltzmann",
    ]),
    ("quantum", [
        "Grover", "quantum", "qubit", "amplitude", "oracle",
        "UnitaryOperator", "superposition",
    ]),
    ("hypervector", [
        "HDC", "hypervector", "HypervectorSpace", "hamming",
        "JohnsonLindenstrauss", "chernoff", "collision",
    ]),
]

_AUTOMATION_POSITIVE = [
    "Decidable", "Fintype", "decide", "omega", "norm_num",
    "ring", "linarith", "ℕ", "ℤ", "Bool", "Fin ",
]
_AUTOMATION_NEGATIVE = [
    "TuringMachine", "busyBeaver", "Measure", "Filter",
    "InnerProductSpace", "Category", "Sheaf",
]

_TACTIC_FAMILY_MAP: dict[str, list[str]] = {
    "exact_apply": ["∃", "IsCompact", "fixed_point", "iff", "↔", "exact",
                    "continuous", "contraction"],
    "rewrite":     ["=", "simp", "rw", "congr", "log ", "exp ", "norm"],
    "arithmetic":  ["ℝ", "ℤ", "ℕ", "≤", "≥", "<", ">", "linarith",
                    "norm_num", "omega", "ring"],
    "structural":  ["∀", "∃", "constructor", "Fin ", "List.", "Finset.",
                    "induction", "cases", "rcases"],
    "witness":     ["∃", "Nonempty", "hasSolution", "∃!", "use "],
    "cast_norm":   ["NNReal", "ENNReal", "coercion", "cast", "norm_cast",
                    "NNReal.coe", "Real.toNNReal"],
    "search":      ["TuringMachine", "busyBeaver", "Measure",
                    "InnerProductSpace", "Category"],
}

# ---------------------------------------------------------------------------
# Proof strategy table (domain × classification → hint)
# ---------------------------------------------------------------------------

_STRATEGIES: dict[str, dict[str, str]] = {
    "functional_analysis": {
        "PROOF": (
            "Use Mathlib's `IsCompact.exists_fixed_pt_of_continuousOn` for the "
            "finite-dimensional case (Brouwer). For infinite-dimensional BGK, add "
            "`[FiniteDimensional ℝ E]` to reduce to the compact case, or accept as a "
            "documented sorry citing Browder 1965."
        ),
        "AXIOM": "Formalize as `axiom` with reference citation.",
        "DEFINITION": "Provide a `Classical.choice`-based or iterative construction.",
        "FALSE": (
            "The missing hypothesis is typically a compactness or flow-semigroup "
            "condition. Inspect Aristotle's negation trace to identify it."
        ),
    },
    "optimization": {
        "PROOF": (
            "For Lyapunov convergence use LaSalle's invariance principle: show V is "
            "continuous, strictly decreasing outside Ω_sat, then apply "
            "`Filter.Tendsto` with `IsCompact.exists_convergent_subsequence`."
        ),
        "FALSE": (
            "Add `hflow_prop : FlowProperty flow` and `hΩ_sat_inv` (forward invariance) "
            "to the theorem statement before re-submitting."
        ),
    },
    "computability": {
        "AXIOM": (
            "Replace `sorry` with `axiom busyBeaver_not_computable : …` and "
            "`axiom tm_halting_undecidable : …`. Downstream theorems then follow by "
            "`exact busyBeaver_not_computable`."
        ),
        "PROOF": (
            "Use the already-proven `coec_turing_universal` + `tm_halting_undecidable` "
            "axiom to derive halting undecidability by reduction."
        ),
    },
    "complexity": {
        "FALSE": (
            "The toy SPACE/CSPACE definitions collapse to constant functions. "
            "Replace with a proper Turing-tape model or accept the sorry with a comment."
        ),
    },
    "topology": {
        "PROOF": (
            "For persistence diagrams, use a simplified bottleneck distance via "
            "`Finset.sup` over matchings on the finite point set. "
            "Check `Mathlib.Topology.Algebra.Module.WeakDual` for weak topology."
        ),
        "DEFINITION": (
            "Use `sInf (Set.range …)` pattern for metric-defined noncomputable values."
        ),
    },
    "measure_theory": {
        "PROOF": (
            "Prefer `MeasureTheory.integral_nonneg` + `Real.log_nonpos` pattern "
            "(the Proof 04 pattern that succeeded in Phase 1)."
        ),
    },
    "thermodynamics": {
        "PROOF": (
            "Shannon entropy non-negativity: `Finset.sum_nonneg` with "
            "`Real.neg_mul_log_nonneg`. Landauer bound: `linarith` after establishing "
            "information monotonicity from the information theory layer."
        ),
        "DEFINITION": "Implement as `-∑ p in probs, p * Real.log p`.",
    },
    "information_theory": {
        "PROOF": "Reuse the Proof 04 pattern: `Real.log_inv`, `Real.log_nonpos`, Jensen.",
    },
    "category_theory": {
        "PROOF": (
            "Use `CategoryTheory.Sheaf.restrict_comp` and composition axioms. "
            "Verify the gluing axiom via "
            "`CategoryTheory.Presheaf.isSheaf_iff_isSheaf_of_type`."
        ),
    },
    "quantum": {
        "PROOF": (
            "For Grover speedup use oracle query count as the key metric; "
            "the quadratic speedup follows from the amplitude_amplification pattern."
        ),
    },
    "hypervector": {
        "PROOF": (
            "Use Johnson-Lindenstrauss via `Mathlib.Analysis.InnerProductSpace.PiL2` "
            "for dimension-reduction bounds + Chernoff via `MeasureTheory.measure_lt_top`."
        ),
    },
    "algebra": {
        "PROOF": "Use `ring`, `linarith`, `field_simp` for most algebraic identities.",
    },
    "general": {
        "PROOF": "Try `exact?`, `apply?`, then `aesop` before requesting Aristotle help.",
    },
}

# ---------------------------------------------------------------------------
# Bank profiler
# ---------------------------------------------------------------------------


def _kw_score(text: str, keywords: list[str]) -> float:
    hits = sum(1 for kw in keywords if kw in text)
    return min(1.0, hits / max(1, len(keywords) * 0.15))


def profile_banks(block: SorryBlock) -> BankProfile:
    text = block.signature + "\n" + block.context_before

    structure = _kw_score(text, _STRUCTURE_KEYWORDS)

    best_domain, best_score = "general", 0.0
    for dom, kws in _DOMAIN_MAP:
        s = _kw_score(text, kws)
        if s > best_score:
            best_domain, best_score = dom, s

    hyp_count = (
        text.count("(h") + text.count("(h_")
        + text.count("(ha") + text.count("(hb")
    )
    context_richness = min(1.0, hyp_count / 8.0)

    depth_signals = [
        "MeasureTheory", "Filter", "Category", "Sheaf", "Grover",
        "PersistenceDiagram", "Browder", "LaSalle", "homotopy",
        "Atiyah", "Singer", "Dijkstra",
    ]
    depth = min(1.0, _kw_score(text, depth_signals) * 2 + len(block.signature) / 2000.0)

    auto_pos = _kw_score(text, _AUTOMATION_POSITIVE)
    auto_neg = _kw_score(text, _AUTOMATION_NEGATIVE)
    automation = max(0.0, min(1.0, auto_pos - auto_neg * 0.5))

    conj_count = text.count("∧") + text.count("∨") + text.count("↔")
    quant_count = text.count("∀") + text.count("∃")
    decomposition = min(1.0, (conj_count + quant_count) / 10.0)

    families = {fam: _kw_score(text, kws) for fam, kws in _TACTIC_FAMILY_MAP.items()}

    return BankProfile(
        structure=round(structure, 2),
        domain=best_domain,
        domain_score=round(best_score, 2),
        depth=round(depth, 2),
        automation=round(automation, 2),
        context_richness=round(context_richness, 2),
        decomposition=round(decomposition, 2),
        tactic_families={k: round(v, 2) for k, v in families.items()},
    )


def get_strategy(profile: BankProfile, classification: str) -> str:
    domain_strats = _STRATEGIES.get(profile.domain, _STRATEGIES["general"])
    return domain_strats.get(classification, domain_strats.get("PROOF", ""))


# ---------------------------------------------------------------------------
# Encoder + retrieval
# ---------------------------------------------------------------------------


def load_encoder() -> Any:
    from sentence_transformers import SentenceTransformer  # type: ignore[import]
    return SentenceTransformer("all-MiniLM-L6-v2")


def load_entity_corpus(
    db_path: Path,
    cache_path: Path,
) -> tuple[list[str], list[str], np.ndarray]:
    """Return ``(names, type_pps, embeddings)``, loading from cache when available."""
    import sqlite3

    if cache_path.exists():
        data = np.load(cache_path, allow_pickle=True)
        names = data["names"].tolist()
        type_pps = data["type_pps"].tolist()
        embs = data["embs"]
        print(f"  [cache] {len(names)} entities ← {cache_path.name}", flush=True)
        return names, type_pps, embs

    print(f"  [db] loading entity corpus from {db_path.name} …", flush=True)
    conn = sqlite3.connect(str(db_path))
    rows = conn.execute(
        "SELECT name, type_pp FROM entities "
        "WHERE entity_type IN ('theorem', 'lemma') "
        "AND type_pp IS NOT NULL AND type_pp != '' "
        "LIMIT 60000"
    ).fetchall()
    conn.close()

    names = [r[0] for r in rows]
    type_pps = [r[1] for r in rows]

    encoder = load_encoder()
    print(f"  [encode] encoding {len(type_pps)} entities …", flush=True)
    embs = encoder.encode(
        type_pps, normalize_embeddings=True, batch_size=256, show_progress_bar=True
    )
    np.savez_compressed(str(cache_path), names=names, type_pps=type_pps, embs=embs)
    print(f"  [cache] saved → {cache_path.name}", flush=True)
    return names, type_pps, embs


def retrieve_premises(
    goal_text: str,
    encoder: Any,
    names: list[str],
    type_pps: list[str],
    entity_embs: np.ndarray,
    top_k: int = 16,
) -> RetrievalResult:
    goal_emb = encoder.encode([goal_text], normalize_embeddings=True)[0]
    scores = entity_embs @ goal_emb
    top_idx = np.argsort(scores)[::-1][:top_k]
    candidates = [(names[i], type_pps[i], float(scores[i])) for i in top_idx]
    return RetrievalResult(candidates=candidates)
