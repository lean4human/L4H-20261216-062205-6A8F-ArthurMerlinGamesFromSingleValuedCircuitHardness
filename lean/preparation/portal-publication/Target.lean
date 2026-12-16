import Mathlib.Computability.TuringMachine.Computable
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Card

abbrev WordAM := List Bool
abbrev LanguageAM := Set WordAM
abbrev MessageAM (n : ℕ) := Fin n → Bool
abbrev InputAM := WordAM × WordAM × WordAM

def serialAM : InputAM → List (Option Bool)
  | (x, a, b) => (x.map some) ++ (none :: a.map some) ++ (none :: b.map some)

def polynomialTest (p : InputAM → Bool) : Prop :=
  Nonempty (Turing.TM2ComputableInPolyTime serialAM (fun bit => [bit]) p)

def budgetAM (d : ℕ) (x : WordAM) := (x.length + 2) ^ d

noncomputable def acceptingCoins (p : InputAM → Bool) (x : WordAM) (m : ℕ) : ℕ := by
  classical
  let accepts := fun r : MessageAM m =>
    ∃ a : MessageAM m, p (x, List.ofFn r, List.ofFn a) = true
  exact (Finset.filter accepts Finset.univ).card

def publicCoin (L : LanguageAM) : Prop :=
  ∃ p : InputAM → Bool, polynomialTest p ∧ ∃ d : ℕ, ∀ x : WordAM,
    let m := budgetAM d x
    let c := acceptingCoins p x m
    (x ∈ L → 3 * c ≥ 2 * 2 ^ m) ∧ (x ∉ L → 3 * c ≤ 2 ^ m)

def certificatesAM (time : ℕ → ℕ) (L : LanguageAM) : Prop :=
  ∃ p : InputAM → Bool, polynomialTest p ∧ ∀ x : WordAM,
    x ∈ L ↔ ∃ w : MessageAM (time x.length), p (x, List.ofFn w, []) = true

def nondetExp (L : LanguageAM) : Prop :=
  ∃ a : ℕ, certificatesAM (fun n => 2 ^ ((n+1)*a)) L

def nondetPoly (L : LanguageAM) : Prop :=
  ∃ a : ℕ, certificatesAM (fun n => (n+2)^a) L

abbrev GateAM := ℕ × ℕ × (Bool → Bool → Bool)

def runAM : List GateAM → WordAM → WordAM
  | [], w => w
  | (i,j,b) :: gs, w => runAM gs (w ++ [b (w.getD i false) (w.getD j false)])

def agreesAM (L : LanguageAM) (n : ℕ) (c : List GateAM) : Prop :=
  ∃ q valid out : ℕ, ∀ x : WordAM, x.length = n →
    let r := fun a : MessageAM q => runAM c (x ++ List.ofFn a)
    (∃ a, (r a).getD valid false = true) ∧
    (∀ a, (r a).getD valid false = true → (x ∈ L ↔ (r a).getD out false = true))

def svHard : Prop :=
  ∃ H : LanguageAM, nondetExp H ∧ nondetExp Hᶜ ∧
    ∃ d : ℕ, d > 0 ∧ ∃ N : ℕ, ∀ n ≥ N, ∀ c : List GateAM,
      agreesAM H n c → c.length ≥ 2 ^ (n / d)

def wishpool_target_prop : Prop :=
  svHard → ∀ L : LanguageAM, publicCoin L ↔ nondetPoly L