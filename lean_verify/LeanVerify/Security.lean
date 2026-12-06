import LeanVerify.Invariants
namespace LeanVerify
theorem spoonbill_sifting_query_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spoonbill_sifting_queryMint st amt val = none := by
  simp [spoonbill_sifting_queryMint, hLock]

theorem spoonbill_sifting_query_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spoonbill_sifting_queryUnitCostWei) : spoonbill_sifting_queryMint st amt val = none := by
  unfold spoonbill_sifting_queryMint
  simp [Nat.not_le_of_lt hUnder]

theorem spoonbill_sifting_query_zero_owner_rejected (st : ContractState) :
    spoonbill_sifting_queryAcceptOwner st 0 = none := by
  simp [spoonbill_sifting_queryAcceptOwner]
end LeanVerify
