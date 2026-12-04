# Goldbug — design & thesis

*A melt-value gold finder for ShopGoodwill. Sniffs genuine gold out of the mass
of mid-century plated/filled jewelry cruft, validates it, and ranks by realistic
net return. Implemented in `src/pocketwatchdb/analysis/goldbug.py`; thesis-test
harness in `goldbug_experiment.py`; operator guide in the `pwdb-goldbug` skill.*

---

## 1. The thesis — a near-literal auction for money

Gold has a continuously-quoted spot price. A solid-gold item therefore has a
**hard floor**: a refiner/dealer will pay ~80–90% of its melt value regardless
of taste, brand, or condition. When such an item sells at auction **below that
floor**, the buyer has, in effect, *bought money for less money* — with the
object (a watch, a chain) thrown in free.

This shouldn't happen on a liquid online marketplace in 2026. It happens anyway,
and the goldbug is built to find where. The inefficiency has two sources:

1. **The verification tax.** Confirming "is this *really* solid gold, and how
   much?" is annoying: you must reject plated/filled lookalikes, exclude stone
   and component weight, and price at live spot. Most bidders don't, and most
   automated "gold finders" stop at `karat × total weight`.
2. **The watch gap specifically.** Gold-panners optimize for *jewelry* (weigh,
   multiply, done). A **watch** needs a component-discount model — subtract the
   movement, crystal, crown, strap — that almost nobody tools for. And buyers
   *fear the filled-case trap* (rightly: most "14k" watch cases are filled), so
   they underbid out of caution. The goldbug resolves both, turning that fear
   into captured edge.

The downside is bounded by construction: worst case you scrap the item for more
than you paid; best case you keep a genuine object worth more whole. **The gold
is the floor; everything above it is upside.**

---

## 2. Why generic melt calculators fail — the four traps

`fair_value = karat × total_weight × spot` is wrong four ways, each of which the
goldbug handles explicitly:

| Trap | Naive result | Goldbug handling |
|---|---|---|
| **Plated / gold-tone** reads as gold | phantom value | rejected (negligible gold) |
| **Gold-filled** reads "14k" on XRF | phantom solid value | valued at real ~5% gold floor (+ object premium for pocket cases) |
| **Stones** inflate the gram weight | over-valued | stone-mass subtracted (carat → dimensions×density → count) |
| **Watch components** aren't gold | over-valued | movement/crystal/crown/strap/caseback subtracted |

Plus the cost side: live spot (not a stale table), MA sales tax, real shipping —
and **no SGW buyer's premium** (it's free to use; a phantom 13% premium was an
early bug, since removed).

---

## 3. Architecture — the funnel

```
GOLD_QUERIES ──► sweep (Search/ItemListing)
                   │  parse gold content (karat OR fineness, in a gold/marking context)
                   │  classify metal: solid | filled | plated(reject)
                   ▼
            per-hit detail fetch (description, case size, hallmark, ship/handling)
                   │  solid → component/stone subtraction → gold_g
                   │  filled → 5% gold floor (+ pocket-watch object premium)
                   ▼
            confidence ladder (XRF > hallmark > title-only)
                   │  net = dealer_payout(melt × 0.85) − all-in(bid+ship+handling+MA tax)
                   ▼
            rank by net; ceiling = if-solid melt (upside)
                   │
                   ▼
     --refine <ids>: pull photos + accurate stone cascade  ──►  human hallmark/stone validation
```

---

## 4. The confidence ladder

Gold content is **credited by how well it's verified**, because a karat mark
alone does not prove solid:

| Tier | Trigger | Credit | Meaning |
|---|---|---|---|
| **HIGH** | transcribed XRF element breakdown (Au% + Cu/Ag/…) | ×1.0 | the only thing that confirms solid |
| **MED** | recorded hallmark/Markings-field karat or fineness | ×0.6 | legal claim of solid; **validate via photo** |
| **LOW** | karat in title only, no marking context | ×0.15 | heavily discounted; ceiling shows upside |
| **FILLED** | gold-filled / rolled / RGP / 1-20 / Warranted | ~5% gold + $40 pocket premium | gold floor + documented object value |
| **PLATED** | gold-tone / plated / vermeil | rejected | negligible gold |

The **ceiling** (full if-solid melt) is always reported alongside the discounted
net, so a LOW item with a big ceiling is correctly read as "cheap option on real
gold — pull the photo to confirm," not "worthless."

---

## 5. Solid vs. filled — the load-bearing distinction

**XRF cannot tell solid from gold-filled.** XRF reads only the surface microns
(~1–5 µm in dense gold); a gold-filled case has a thick karat-gold cladding, so
the gun reports "14k" identically to solid. It *can* catch thin **plating** (the
beam reaches the base metal). So a Niton "14k tested" stamp confirms the surface,
not the bulk. (Sources: XRF penetration-depth literature; pocketwatchdatabase
solid-vs-filled guidance.)

What *does* discriminate:
- **The marking.** Watch cases were marked currency-grade. A clean karat mark
  ("14K GOLD") with no filled tell is trusted solid; "Gold Filled / 1-20 / RGP /
  Warranted N-Years" routes to the filled path. **For watches the marking is
  authoritative** — the goldbug trusts it.
- **Weight-vs-size** (a density proxy). A solid 16s gold pocket hunter runs
  ~100g; one at 57g is suspiciously light. Used as a **soft flag** ("confirm
  caseback isn't Gold Filled"), never an auto-reject — a clean mark wins, the
  weight just prompts a look.
- **Specific gravity** (the definitive non-destructive test, ρ≈12.9–14.6 for
  solid 14k vs far lower for filled/hollow) — not computable from a listing, but
  the right physical confirmation once the item is in hand.

---

## 6. Component & stone subtraction

**Watches** (solid case assumed once marking clears): subtract movement (pocket
~18g / men's ~8g / ladies-quartz ~3g), crystal (~1.5g, 0 if "no crystal"),
crown (~0.5g), pocket dial/hands (~3g), and the **band — always, for wrist
watches** (~4g leather buckle default; ~18g steel bracelet), *except* when the
strap is missing ("head only") or the band is stated gold. Integrated gold
mesh/wheat bands are an **upside flag** (the "Longines edge": valued case-only by
default, +band weight if a hallmark confirms the band solid).

**Jewelry** (`--refine` accurate cascade): stone mass by best-available evidence —
stated **carat** (×0.2 g) → stated **dimensions** × stone density (cabochon ≈
half-ellipsoid, faceted ≈ 0.6× bounding box) → **count × type** rough → generic.
Density table covers diamond 3.52 … opal 2.1 … glass 2.5. Stone/bead/pearl
**strands** where the karat is clasp-only are pinned to a ~clasp estimate (the
gram weight is mostly non-gold).

---

## 7. The cost model — realistic net

```
net = dealer_payout − all_in
    where dealer_payout = melt × 0.85          (refiner pays ~85% of melt)
          all_in        = (bid + shipping + handling) × (1 + MA 6.25% tax)
          shipping       = actual, or $6 estimate when SGW shows $0 (calc-at-checkout)
```

No SGW buyer's premium (confirmed: free to use). No outbound shipping for a local
dealer sale. Tunable: `--payout`, `--unverified-discount`, `--marked-credit`,
`--gf-pocket-premium`.

---

## 8. The `--refine` deep-dive

For promising items: fetch the full description, run the accurate stone/component
cascade, compute true-gold + melt, and **pull the photos to `/tmp/sgw_photos/`**.
The script does the automated half; the human (or Claude) reads the photos to
confirm the hallmark stamp, count/size stones, and read the caseback — the
validation step the MED tier explicitly flags for. This hybrid (parse + photo)
is where a LOW/MED item gets upgraded to a confident buy.

---

## 9. Thesis experiment (`goldbug_experiment.py`)

To test whether the watch-below-melt edge **generalizes** (vs. being a lucky
one-off), the harness pulls **closed** auctions (final hammer prices), computes
`discount_to_melt = (dealer_payout_floor − realized_all_in) / floor` per sold
item, and splits **watch vs. jewelry/scrap** — jewelry being the control (the
panners' optimized target, expected to sail at/above melt). If watches show a
systematically deeper below-melt tail, the thesis holds.

- **Data:** `client.search_page(q, search_closed=True, closed_days_back=N)`;
  `currentPrice` = final hammer, `numBids` > 0 = sold. Title-only melt (a
  population study, not a per-item deep-dive).
- **Persistence:** `data/goldbug_experiment/*.jsonl` — longitudinal research
  data, deliberately persisted (distinct from the no-persist rule for ephemeral
  shopping state).
- **First-run gate (`--verify-shape`):** confirm closed `currentPrice` is the
  *final* (not starting) bid by spot-checking against ItemDetail `bidHistory`.
- **Confounders tracked honestly:** historically high gold spot widens the gap
  (may be transient); "below melt" may be a *trust* discount, not ignorance
  (same captured profit, different mechanism); n ≥ ~20 per group before any
  pattern is meaningful.

---

## 10. Thesis validation — the evidence so far

**Calibration triage (n≈150 → 2).** A full SGW gold sweep surfaced ~150 gold-
marked listings; the verification layers reduced them to **2 XRF-composition-
confirmed** items and a discounted long tail — i.e. the tool turned 150 raw
hits into a 2-item confident shortlist *without opening a browser*, exactly the
"most listings aren't verifiable gold" reality.

**Case study — Tavannes (item 264962184).** Listed "Antique 14k Gold Case
Tavannes Watch — 26.3g," current $556. Pipeline + photo validation:
- Caseback **"14K GOLD / S&W / 622509"** — clean solid mark, no filled tell.
- Component discount (movement 7g, strap 4g, crystal+crown 2.3g) → **~13g solid
  gold case**.
- At spot, ~13g × 14k ≈ **$1,100 melt → ~$935 dealer payout**.
- All-in ≈ **$600** (bid + ship + handling + MA tax).
- **Net ≈ +$300 (~50%) on the gold floor alone** — and it's a wearable mid-
  century Swiss watch worth more whole. Independently re-derived by hand to the
  same number.

This is the thesis in miniature: a mid-tier brand (no brand-rec tax bidding it
up) + a watch (no jewelry-panner tooling) + high spot (melt mis-anchored) →
sold ~30–40% below melt. **n=1 proves nothing**; the experiment exists to test
whether it generalizes.

---

## 11. Calibration lessons (failure modes already closed)

- **Gold-tone ≠ gold.** A "gold-TONE Bulova, 34.2g" once produced a phantom
  $1,984 melt floor. Plated/tone/vermeil now rejected.
- **XRF "14k tested" ≠ solid.** Surface read; filled fools it. Marking +
  weight-vs-size are the discriminators.
- **Decimal weights.** ".57g" was parsed as 57g (100× error) — fixed.
- **Stones inflate weight.** "31.14g including stone weight," pearl/rhinestone
  strands where only the clasp is gold — flagged and pinned.
- **Filled ≠ plated.** Lumping them and rejecting both zeroed legitimate ~5%-gold
  pocket-watch cases — split, with a documented pocket object premium.
- **Watch ≠ jewelry for the band.** A gold case on a steel band was wrongly
  rejected (conflating case with band); the strap discount now always applies to
  wrist watches, case trusted on its own marking.

---

## 12. Parameters & entry points

```bash
pwdb-goldbug                                # full sweep, ranked by net
pwdb-goldbug --ending-within 48h            # actionable gems ending soon
pwdb-goldbug --refine <ids>                 # deep-dive + pull photos
pwdb-goldbug --unverified-discount 0        # only XRF/hallmark-verified surface positive
pwdb-goldbug-experiment --retrospective --days-back 7 --verify-shape
```

| Flag | Default | Meaning |
|---|---|---|
| `--unverified-discount` | 0.15 | gold credited for title-only (no XRF/hallmark) |
| `--marked-credit` | 0.6 | gold credited for recorded hallmark/fineness |
| `--gf-pocket-premium` | 40 | object premium on gold-filled pocket cases |
| `--payout` | 0.85 | dealer fraction of melt |
| `--spot` | live | override gold spot (USD/troy oz) |

Cost constants: MA sales tax 6.25%, $6 shipping estimate when SGW shows $0.
