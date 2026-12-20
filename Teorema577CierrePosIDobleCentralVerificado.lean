import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Data.Int.Basic
import Mathlib.RingTheory.Coprime.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.NormNum.Prime
import Mathlib.Tactic.Ring
import Lean.Elab.Tactic.Omega
import Teorema577CierrePosIDobleCentral

/-!
# Teorema #577 de MILO (`cierre_posI_doble_central_eps_pos_c1`) — Motores estructurales

Objetivo Lake autocontenido para el Teorema #577 (`cierre_posI_doble_central_eps_pos_c1`,
Sección 8.8):
- Reexporta el extracto puro `cierre_posI_doble_central_eps_pos_c1`.
- Certifica cuatro motores estructurales independientes:
  1. `cota_estricta_desde_norma_y_divisor_577`: si `X^2 + Y^2 = M^2`, `X ≠ 0`, `Y ≠ 0`,
     `0 < M` y `D ∣ Y`, entonces `|Y| < M` y `D < M`.
  2. `cierre_diofantino_completo_posI_eps_pos_577`: puente diofántico completo desde las
     dos normas gaussianas `S^2 + J^2 = Q^2` (`F ∣ J`) y `R0^2 + I0^2 = F^2` (`Q ∣ I0`)
     hacia `F < Q ∧ Q < F` y cierre mediante el Teorema #577.
  3. `cota_producto_FQ_lt_W_577`: si `T^2 + K^2 = W^2` (`T ≠ 0, K ≠ 0, 0 < W`),
     `F ∣ K`, `Q ∣ K` e `IsCoprime F Q`, entonces `F * Q ∣ K` y `F * Q < W`.
  4. `testigos_rama_superviviente_y_necesidad_577`: testigo primo `(F, Q, W) = (5, 13, 97)`
     que realiza simultáneamente la norma en `Q` (`12^2 + 5^2 = 13^2`) y la norma en `W`
     (`72^2 + 65^2 = 97^2`, `F * Q = 65 < 97`), más contraejemplo degenerado `0^2 + 5^2 = 5^2`.
  5. `teorema_577_maestro`: conjunción certificada del Teorema #577 y sus motores.
-/

namespace CuadradosMagicos3x3.Nivel3

/-- **Motor 1:** Extracción de desigualdad estricta `D < M` desde una norma pitagórica
no degenerada `X^2 + Y^2 = M^2` (`X ≠ 0`, `Y ≠ 0`, `0 < M`) y un divisor `D ∣ Y`. -/
theorem cota_estricta_desde_norma_y_divisor_577
    (X Y M D : ℤ) (hX : X ≠ 0) (hY : Y ≠ 0) (hM : 0 < M)
    (hnorm : X ^ 2 + Y ^ 2 = M ^ 2) (hd : D ∣ Y) :
    |Y| < M ∧ D < M := by
  have hX2 : 0 < X ^ 2 := sq_pos_of_ne_zero hX
  have hY2_lt : Y ^ 2 < M ^ 2 := by linarith
  have habs_lt : |Y| < M := by
    by_contra hge
    have hle : M ≤ |Y| := by omega
    have hsq : M ^ 2 ≤ |Y| ^ 2 := pow_le_pow_left₀ (by omega) hle 2
    rw [sq_abs] at hsq
    linarith
  have hD_le : D ≤ |Y| := by
    have hd_abs : D ∣ |Y| := by
      rcases le_or_gt 0 Y with h0 | h0
      · rw [abs_of_nonneg h0]; exact hd
      · rw [abs_of_neg h0]; exact dvd_neg.mpr hd
    have habs_pos : 0 < |Y| := abs_pos.mpr hY
    exact Int.le_of_dvd habs_pos hd_abs
  exact ⟨habs_lt, lt_of_le_of_lt hD_le habs_lt⟩

/-- **Motor 2:** Puente diofántico completo de cierre en Posición I doblemente central
con `(ω_q, ω_r) = (-1, +1)` y `ε_p = +1`: las dos normas `S^2 + J^2 = Q^2` (`F ∣ J`) y
`R0^2 + I0^2 = F^2` (`Q ∣ I0`) son incondicionalmente incompatibles. -/
theorem cierre_diofantino_completo_posI_eps_pos_577
    (F Q S J R0 I0 : ℤ)
    (hF_pos : 0 < F) (hQ_pos : 0 < Q)
    (hS : S ≠ 0) (hJ : J ≠ 0) (hR0 : R0 ≠ 0) (hI0 : I0 ≠ 0)
    (hnormQ : S ^ 2 + J ^ 2 = Q ^ 2) (hFJ : F ∣ J)
    (hnormF : R0 ^ 2 + I0 ^ 2 = F ^ 2) (hQI0 : Q ∣ I0) : False := by
  have h1 : F < Q := (cota_estricta_desde_norma_y_divisor_577 S J Q F hS hJ hQ_pos hnormQ hFJ).2
  have h2 : Q < F := (cota_estricta_desde_norma_y_divisor_577 R0 I0 F Q hR0 hI0 hF_pos hnormF hQI0).2
  exact cierre_posI_doble_central_eps_pos_c1 F Q h1 h2

/-- **Motor 3:** Divisibilidad combinada y cota estricta `F * Q < W` del Teorema 2 de la
Sección 8.8 cuando `ω_r = +1` (`T^2 + K^2 = W^2`, `F ∣ K`, `Q ∣ K`, `IsCoprime F Q`). -/
theorem cota_producto_FQ_lt_W_577
    (F Q W T K : ℤ)
    (hW_pos : 0 < W) (hT : T ≠ 0) (hK : K ≠ 0)
    (hnormW : T ^ 2 + K ^ 2 = W ^ 2)
    (hFK : F ∣ K) (hQK : Q ∣ K) (hcop : IsCoprime F Q) :
    F * Q ∣ K ∧ F * Q < W := by
  have hFQK : F * Q ∣ K := hcop.mul_dvd hFK hQK
  have hlt : F * Q < W :=
    (cota_estricta_desde_norma_y_divisor_577 T K W (F * Q) hT hK hW_pos hnormW hFQK).2
  exact ⟨hFQK, hlt⟩

/-- **Motor 4:** Testigo primo `(F, Q, W) = (5, 13, 97)` de la rama superviviente (`ε_p = -1`),
que realiza simultáneamente `12^2 + 5^2 = 13^2` (`5 ∣ 5`, `5 < 13`) y `72^2 + 65^2 = 97^2`
(`65 ∣ 65`, `5 * 13 < 97`), más testigo degenerado `0^2 + 5^2 = 5^2` de necesidad de `X ≠ 0`. -/
theorem testigos_rama_superviviente_y_necesidad_577 :
    (Nat.Prime 5 ∧ Nat.Prime 13 ∧ Nat.Prime 97) ∧
    ((12 : ℤ) ^ 2 + 5 ^ 2 = 13 ^ 2 ∧ (5 : ℤ) ∣ 5 ∧ (5 : ℤ) < 13) ∧
    ((72 : ℤ) ^ 2 + 65 ^ 2 = 97 ^ 2 ∧ (5 : ℤ) * 13 ∣ 65 ∧ (5 : ℤ) * 13 < 97) ∧
    ((0 : ℤ) ^ 2 + 5 ^ 2 = 5 ^ 2 ∧ (5 : ℤ) ∣ 5 ∧ ¬ ((5 : ℤ) < 5)) := by
  refine ⟨⟨by norm_num, by norm_num, by norm_num⟩,
    ⟨by norm_num, by norm_num, by norm_num⟩,
    ⟨by norm_num, by norm_num, by norm_num⟩,
    ⟨by norm_num, by norm_num, by norm_num⟩⟩

/-- **Teorema Maestro #577:** conjunción certificada de `cierre_posI_doble_central_eps_pos_c1`,
el cierre diofántico completo desde las dos normas, la cota `F * Q < W` y el testigo primo
`(5, 13, 97)`. -/
theorem teorema_577_maestro :
    (∀ F Q : ℤ, F < Q → Q < F → False) ∧
    (∀ F Q S J R0 I0 : ℤ,
      0 < F → 0 < Q → S ≠ 0 → J ≠ 0 → R0 ≠ 0 → I0 ≠ 0 →
      S ^ 2 + J ^ 2 = Q ^ 2 → F ∣ J →
      R0 ^ 2 + I0 ^ 2 = F ^ 2 → Q ∣ I0 → False) ∧
    (∀ F Q W T K : ℤ,
      0 < W → T ≠ 0 → K ≠ 0 → T ^ 2 + K ^ 2 = W ^ 2 →
      F ∣ K → Q ∣ K → IsCoprime F Q → F * Q ∣ K ∧ F * Q < W) := by
  exact ⟨cierre_posI_doble_central_eps_pos_c1,
    cierre_diofantino_completo_posI_eps_pos_577,
    cota_producto_FQ_lt_W_577⟩

#print axioms cierre_posI_doble_central_eps_pos_c1
#print axioms cota_estricta_desde_norma_y_divisor_577
#print axioms cierre_diofantino_completo_posI_eps_pos_577
#print axioms cota_producto_FQ_lt_W_577
#print axioms testigos_rama_superviviente_y_necesidad_577
#print axioms teorema_577_maestro

end CuadradosMagicos3x3.Nivel3
