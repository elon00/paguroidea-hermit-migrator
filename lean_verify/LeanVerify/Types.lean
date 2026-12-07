-- Grounded in paguroidea-hermit-migrator (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def paguroidea_hermit_migratorUnitCostWei : Nat := 100000
def paguroidea_hermit_migratorMaxCap : Nat := 10000
def paguroidea_hermit_migratorDecimals : Nat := 18
inductive PaguroideaHermitMigratorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
