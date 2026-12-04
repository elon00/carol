import LeanVerify.Correctness
namespace LeanVerify
def carolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (carolMint carolInit 2 (2 * carolUnitCostWei)).isSome = true := by decide
example : carolMint { carolInit with locked := 2 } 1 carolUnitCostWei = none := by decide
example : carolAcceptOwner carolInit 0 = none := by decide
end LeanVerify
