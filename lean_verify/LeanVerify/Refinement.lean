import LeanVerify.Correctness
namespace LeanVerify
def kryptonInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kryptonMint kryptonInit 2 (2 * kryptonUnitCostWei)).isSome = true := by decide
example : kryptonMint { kryptonInit with locked := 2 } 1 kryptonUnitCostWei = none := by decide
example : kryptonAcceptOwner kryptonInit 0 = none := by decide
end LeanVerify
