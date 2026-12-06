import LeanVerify.Invariants
namespace LeanVerify
theorem paguroidea_hermit_migrator_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : paguroidea_hermit_migratorMint st amt val = none := by
  simp [paguroidea_hermit_migratorMint, hLock]

theorem paguroidea_hermit_migrator_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * paguroidea_hermit_migratorUnitCostWei) : paguroidea_hermit_migratorMint st amt val = none := by
  unfold paguroidea_hermit_migratorMint
  simp [Nat.not_le_of_lt hUnder]

theorem paguroidea_hermit_migrator_zero_owner_rejected (st : ContractState) :
    paguroidea_hermit_migratorAcceptOwner st 0 = none := by
  simp [paguroidea_hermit_migratorAcceptOwner]
end LeanVerify
