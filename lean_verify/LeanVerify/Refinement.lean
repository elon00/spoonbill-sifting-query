import LeanVerify.Correctness
namespace LeanVerify
def spoonbill_sifting_queryInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (spoonbill_sifting_queryMint spoonbill_sifting_queryInit 2 (2 * spoonbill_sifting_queryUnitCostWei)).isSome = true := by decide
example : spoonbill_sifting_queryMint { spoonbill_sifting_queryInit with locked := 2 } 1 spoonbill_sifting_queryUnitCostWei = none := by decide
example : spoonbill_sifting_queryAcceptOwner spoonbill_sifting_queryInit 0 = none := by decide
end LeanVerify
