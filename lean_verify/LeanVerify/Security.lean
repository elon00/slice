import LeanVerify.Invariants
namespace LeanVerify
theorem slice_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sliceMint st amt val = none := by
  simp [sliceMint, hLock]

theorem slice_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sliceUnitCostWei) : sliceMint st amt val = none := by
  unfold sliceMint
  simp [Nat.not_le_of_lt hUnder]

theorem slice_zero_owner_rejected (st : ContractState) :
    sliceAcceptOwner st 0 = none := by
  simp [sliceAcceptOwner]
end LeanVerify
