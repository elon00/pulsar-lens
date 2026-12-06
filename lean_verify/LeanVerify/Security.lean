import LeanVerify.Invariants
namespace LeanVerify
theorem pulsar_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pulsar_lensMint st amt val = none := by
  simp [pulsar_lensMint, hLock]

theorem pulsar_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pulsar_lensUnitCostWei) : pulsar_lensMint st amt val = none := by
  unfold pulsar_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem pulsar_lens_zero_owner_rejected (st : ContractState) :
    pulsar_lensAcceptOwner st 0 = none := by
  simp [pulsar_lensAcceptOwner]
end LeanVerify
