import Mathlib
open MeasureTheory Function
theorem target_is_null {Θ : Type*} [MeasurableSpace Θ] (μ : Measure Θ) [NoAtoms μ] (θ : Θ) :
    μ {θ} = 0 := by
  exact measure_singleton θ
