import LeanVerify.Correctness
namespace LeanVerify
def lumenInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lumenMint lumenInit 2 (2 * lumenUnitCostWei)).isSome = true := by decide
example : lumenMint { lumenInit with locked := 2 } 1 lumenUnitCostWei = none := by decide
example : lumenAcceptOwner lumenInit 0 = none := by decide
end LeanVerify
