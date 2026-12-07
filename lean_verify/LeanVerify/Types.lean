-- Grounded in motacilla-wagtail-pacer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def motacilla_wagtail_pacerUnitCostWei : Nat := 100000
def motacilla_wagtail_pacerMaxCap : Nat := 10000
def motacilla_wagtail_pacerDecimals : Nat := 18
inductive MotacillaWagtailPacerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
