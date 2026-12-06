import LeanVerify.Correctness
namespace LeanVerify
def crane_balanced_leverageInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (crane_balanced_leverageMint crane_balanced_leverageInit 2 (2 * crane_balanced_leverageUnitCostWei)).isSome = true := by decide
example : crane_balanced_leverageMint { crane_balanced_leverageInit with locked := 2 } 1 crane_balanced_leverageUnitCostWei = none := by decide
example : crane_balanced_leverageAcceptOwner crane_balanced_leverageInit 0 = none := by decide
end LeanVerify
