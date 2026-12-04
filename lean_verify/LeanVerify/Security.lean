import LeanVerify.Invariants
namespace LeanVerify
theorem krypton_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kryptonMint st amt val = none := by
  simp [kryptonMint, hLock]

theorem krypton_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kryptonUnitCostWei) : kryptonMint st amt val = none := by
  unfold kryptonMint
  simp [Nat.not_le_of_lt hUnder]

theorem krypton_zero_owner_rejected (st : ContractState) :
    kryptonAcceptOwner st 0 = none := by
  simp [kryptonAcceptOwner]
end LeanVerify
