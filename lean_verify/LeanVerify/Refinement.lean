import LeanVerify.Correctness
namespace LeanVerify
def replix_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (replix_kitMint replix_kitInit 2 (2 * replix_kitUnitCostWei)).isSome = true := by decide
example : replix_kitMint { replix_kitInit with locked := 2 } 1 replix_kitUnitCostWei = none := by decide
example : replix_kitAcceptOwner replix_kitInit 0 = none := by decide
end LeanVerify
