import LeanVerify.Invariants
namespace LeanVerify
theorem typhon_storm_injector_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : typhon_storm_injectorMint st amt val = none := by
  simp [typhon_storm_injectorMint, hLock]

theorem typhon_storm_injector_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * typhon_storm_injectorUnitCostWei) : typhon_storm_injectorMint st amt val = none := by
  unfold typhon_storm_injectorMint
  simp [Nat.not_le_of_lt hUnder]

theorem typhon_storm_injector_zero_owner_rejected (st : ContractState) :
    typhon_storm_injectorAcceptOwner st 0 = none := by
  simp [typhon_storm_injectorAcceptOwner]
end LeanVerify
