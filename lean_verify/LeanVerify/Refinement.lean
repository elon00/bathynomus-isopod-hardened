import LeanVerify.Correctness
namespace LeanVerify
def bathynomus_isopod_hardenedInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bathynomus_isopod_hardenedMint bathynomus_isopod_hardenedInit 2 (2 * bathynomus_isopod_hardenedUnitCostWei)).isSome = true := by decide
example : bathynomus_isopod_hardenedMint { bathynomus_isopod_hardenedInit with locked := 2 } 1 bathynomus_isopod_hardenedUnitCostWei = none := by decide
example : bathynomus_isopod_hardenedAcceptOwner bathynomus_isopod_hardenedInit 0 = none := by decide
end LeanVerify
