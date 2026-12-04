import LeanVerify.Invariants
namespace LeanVerify
theorem keyguard_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : keyguardMint st amt val = none := by
  simp [keyguardMint, hLock]

theorem keyguard_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * keyguardUnitCostWei) : keyguardMint st amt val = none := by
  unfold keyguardMint
  simp [Nat.not_le_of_lt hUnder]

theorem keyguard_zero_owner_rejected (st : ContractState) :
    keyguardAcceptOwner st 0 = none := by
  simp [keyguardAcceptOwner]
end LeanVerify
