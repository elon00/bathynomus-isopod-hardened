import LeanVerify.State
namespace LeanVerify
def bathynomus_isopod_hardenedMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * bathynomus_isopod_hardenedUnitCostWei then none
  else if st.totalSupply + amount > bathynomus_isopod_hardenedMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def bathynomus_isopod_hardenedAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
