-- Grounded in spoonbill-sifting-query (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spoonbill_sifting_queryUnitCostWei : Nat := 100000
def spoonbill_sifting_queryMaxCap : Nat := 10000
def spoonbill_sifting_queryDecimals : Nat := 18
inductive SpoonbillSiftingQueryErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
