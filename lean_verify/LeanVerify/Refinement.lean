import LeanVerify.Correctness
namespace LeanVerify
def augurxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (augurxMint augurxInit 2 (2 * augurxUnitCostWei)).isSome = true := by decide
example : augurxMint { augurxInit with locked := 2 } 1 augurxUnitCostWei = none := by decide
example : augurxAcceptOwner augurxInit 0 = none := by decide
end LeanVerify
