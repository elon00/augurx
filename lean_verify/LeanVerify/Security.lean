import LeanVerify.Invariants
namespace LeanVerify
theorem augurx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : augurxMint st amt val = none := by
  simp [augurxMint, hLock]

theorem augurx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * augurxUnitCostWei) : augurxMint st amt val = none := by
  unfold augurxMint
  simp [Nat.not_le_of_lt hUnder]

theorem augurx_zero_owner_rejected (st : ContractState) :
    augurxAcceptOwner st 0 = none := by
  simp [augurxAcceptOwner]
end LeanVerify
