-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.QuadraticForms.HornOrbitLevels

theorem wishpool_solution : wishpool_target_prop := by
  intro n r hn _hr
  change
    D5.S3.QuadraticForms.ParriloHierarchy.K (L := Fin n) r ⊂
      D5.S3.QuadraticForms.ParriloHierarchy.K (L := Fin n) (r + 1)
  exact D5.S3.QuadraticForms.HornOrbitLevels.adjacent_strict n r hn
