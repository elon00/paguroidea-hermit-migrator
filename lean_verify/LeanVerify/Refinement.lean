import LeanVerify.Correctness
namespace LeanVerify
def paguroidea_hermit_migratorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (paguroidea_hermit_migratorMint paguroidea_hermit_migratorInit 2 (2 * paguroidea_hermit_migratorUnitCostWei)).isSome = true := by decide
example : paguroidea_hermit_migratorMint { paguroidea_hermit_migratorInit with locked := 2 } 1 paguroidea_hermit_migratorUnitCostWei = none := by decide
example : paguroidea_hermit_migratorAcceptOwner paguroidea_hermit_migratorInit 0 = none := by decide
end LeanVerify
