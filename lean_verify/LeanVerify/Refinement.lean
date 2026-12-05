import LeanVerify.Correctness
namespace LeanVerify
def hashkey_dex_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hashkey_dex_aiMint hashkey_dex_aiInit 2 (2 * hashkey_dex_aiUnitCostWei)).isSome = true := by decide
example : hashkey_dex_aiMint { hashkey_dex_aiInit with locked := 2 } 1 hashkey_dex_aiUnitCostWei = none := by decide
example : hashkey_dex_aiAcceptOwner hashkey_dex_aiInit 0 = none := by decide
end LeanVerify
