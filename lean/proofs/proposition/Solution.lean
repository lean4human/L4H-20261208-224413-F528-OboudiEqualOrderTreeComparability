-- trureturing-ref: e1232e1d7d19b06c360ba2a2ced25cdf56be908e
import Target
import D5.S3.Combinatorics.Graph.Polynomials.OboudiStarlikeTotalityRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Combinatorics.Graph.Polynomials.OboudiStarlikeTotalityRefutation.result
  intro n k a b G H ha hb hamin hbmin hG hH hGdegree hHdegree hGarms hHarms
  exact h n G H hG hH
