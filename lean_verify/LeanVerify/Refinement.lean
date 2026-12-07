import LeanVerify.Correctness
namespace LeanVerify
def motacilla_wagtail_pacerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (motacilla_wagtail_pacerMint motacilla_wagtail_pacerInit 2 (2 * motacilla_wagtail_pacerUnitCostWei)).isSome = true := by decide
example : motacilla_wagtail_pacerMint { motacilla_wagtail_pacerInit with locked := 2 } 1 motacilla_wagtail_pacerUnitCostWei = none := by decide
example : motacilla_wagtail_pacerAcceptOwner motacilla_wagtail_pacerInit 0 = none := by decide
end LeanVerify
