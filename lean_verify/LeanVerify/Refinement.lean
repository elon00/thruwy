import LeanVerify.Correctness
namespace LeanVerify
def thruwyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (thruwyMint thruwyInit 2 (2 * thruwyUnitCostWei)).isSome = true := by decide
example : thruwyMint { thruwyInit with locked := 2 } 1 thruwyUnitCostWei = none := by decide
example : thruwyAcceptOwner thruwyInit 0 = none := by decide
end LeanVerify
