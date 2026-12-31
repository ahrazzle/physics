module

public import Bridge.Laws

@[expose] public section

/-! The standalone statement of the common law follows from `Physics.commonLaw` through the
equivalence `Palomar.oneLaw_iff`. -/

namespace Physics
universe u v

/-- One law at all positive scales for all systems with a consistent inference, none for others. -/
theorem oneLaw : ∃! law : Palomar.Candidate, ∀ (L : Type u) (G : Type v)
    (S : Palomar.Consequence L G) (z : Palomar.Candidate),
    z ∈ Palomar.physicalModels S ↔
      (∃ context sentence, S.consistent context ∧ S.valid context sentence) ∧ z = law := by
  exact Palomar.oneLaw_iff.{u,v}.mpr Physics.commonLaw.{u,v}

end Physics
