-- Grounded in gatez (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gatezUnitCostWei : Nat := 1
def gatezMaxCap : Nat := 10000
def gatezDecimals : Nat := 9
inductive GatezErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
