import LeanVerify.Correctness
namespace LeanVerify
def phantomInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (phantomMint phantomInit 2 (2 * phantomUnitCostWei)).isSome = true := by decide
example : phantomMint { phantomInit with locked := 2 } 1 phantomUnitCostWei = none := by decide
example : phantomAcceptOwner phantomInit 0 = none := by decide
end LeanVerify
