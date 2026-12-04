import LeanVerify.Correctness
namespace LeanVerify
def gatezInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gatezMint gatezInit 2 (2 * gatezUnitCostWei)).isSome = true := by decide
example : gatezMint { gatezInit with locked := 2 } 1 gatezUnitCostWei = none := by decide
example : gatezAcceptOwner gatezInit 0 = none := by decide
end LeanVerify
