import LeanVerify.Correctness
namespace LeanVerify
def sliceInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sliceMint sliceInit 2 (2 * sliceUnitCostWei)).isSome = true := by decide
example : sliceMint { sliceInit with locked := 2 } 1 sliceUnitCostWei = none := by decide
example : sliceAcceptOwner sliceInit 0 = none := by decide
end LeanVerify
