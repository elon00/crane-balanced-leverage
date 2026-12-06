import LeanVerify.Security
namespace LeanVerify
theorem crane_balanced_leverage_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : crane_balanced_leverageMint st amt val = some st') :
    st'.totalSupply <= crane_balanced_leverageMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold crane_balanced_leverageMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem crane_balanced_leverage_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : crane_balanced_leverageMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold crane_balanced_leverageMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
