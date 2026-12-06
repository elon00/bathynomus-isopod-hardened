-- Grounded in bathynomus-isopod-hardened (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bathynomus_isopod_hardenedUnitCostWei : Nat := 100000
def bathynomus_isopod_hardenedMaxCap : Nat := 10000
def bathynomus_isopod_hardenedDecimals : Nat := 18
inductive BathynomusIsopodHardenedErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
