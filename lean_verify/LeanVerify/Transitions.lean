import LeanVerify.State
namespace LeanVerify
def motacilla_wagtail_pacerMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * motacilla_wagtail_pacerUnitCostWei then none
  else if st.totalSupply + amount > motacilla_wagtail_pacerMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def motacilla_wagtail_pacerAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
