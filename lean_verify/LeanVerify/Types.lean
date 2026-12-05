-- Grounded in hashkey-dex-ai (contracts/HKDEXProtocol.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hashkey_dex_aiUnitCostWei : Nat := 100000
def hashkey_dex_aiMaxCap : Nat := 10000
def hashkey_dex_aiDecimals : Nat := 9
inductive HashkeyDexAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
