import LeanVerify.Invariants
namespace LeanVerify
theorem crane_balanced_leverage_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : crane_balanced_leverageMint st amt val = none := by
  simp [crane_balanced_leverageMint, hLock]

theorem crane_balanced_leverage_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * crane_balanced_leverageUnitCostWei) : crane_balanced_leverageMint st amt val = none := by
  unfold crane_balanced_leverageMint
  simp [Nat.not_le_of_lt hUnder]

theorem crane_balanced_leverage_zero_owner_rejected (st : ContractState) :
    crane_balanced_leverageAcceptOwner st 0 = none := by
  simp [crane_balanced_leverageAcceptOwner]
end LeanVerify
