import Mathlib
theorem sigma_sem_paraphrase_invariant {G T R : Type*} [Group G] [MulAction G T] [MulAction G R]
    [DecidableEq R]
    (N : T → Finset R)
    (hequiv : ∀ (g : G) (t : T), N (g • t) = (N t).image (fun r => g • r)) :
    ∀ (g : G) (t : T), (N (g • t)).card = (N t).card := by
  intro g t
  rw [hequiv g t, Finset.card_image_of_injective _ (MulAction.injective g)]
