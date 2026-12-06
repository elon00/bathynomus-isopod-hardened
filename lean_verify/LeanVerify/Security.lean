import LeanVerify.Invariants
namespace LeanVerify
theorem bathynomus_isopod_hardened_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bathynomus_isopod_hardenedMint st amt val = none := by
  simp [bathynomus_isopod_hardenedMint, hLock]

theorem bathynomus_isopod_hardened_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bathynomus_isopod_hardenedUnitCostWei) : bathynomus_isopod_hardenedMint st amt val = none := by
  unfold bathynomus_isopod_hardenedMint
  simp [Nat.not_le_of_lt hUnder]

theorem bathynomus_isopod_hardened_zero_owner_rejected (st : ContractState) :
    bathynomus_isopod_hardenedAcceptOwner st 0 = none := by
  simp [bathynomus_isopod_hardenedAcceptOwner]
end LeanVerify
