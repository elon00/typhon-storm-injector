import LeanVerify.Correctness
namespace LeanVerify
def typhon_storm_injectorInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (typhon_storm_injectorMint typhon_storm_injectorInit 2 (2 * typhon_storm_injectorUnitCostWei)).isSome = true := by decide
example : typhon_storm_injectorMint { typhon_storm_injectorInit with locked := 2 } 1 typhon_storm_injectorUnitCostWei = none := by decide
example : typhon_storm_injectorAcceptOwner typhon_storm_injectorInit 0 = none := by decide
end LeanVerify
