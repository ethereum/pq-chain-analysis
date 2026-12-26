---
id: commitmentverifierv2eth-0170a747-privacy-pool-groth16
format: 2
title: CommitmentVerifierV2ETH accepts quantum-forgeable Groth16 ragequit proofs
status: confirmed
severity: CRITICAL
justification: A forged proof empties the pool; the pool itself says it cannot pause ragequits or be upgraded.
category: classical-exposure
pattern: PQ-7
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0170a74750475bf45ded1b1873d63ca583ee42ea"
  name: "CommitmentVerifierV2ETH"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0170a74750475bf45ded1b1873d63ca583ee42ea#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a new pool with a hash-based (STARK/FRI or WHIR) ragequit verifier; users must move their notes
  to it.
evidence_level: source
checks:
- id: c1
  source: '0x0170a74750475bf45ded1b1873d63ca583ee42ea'
  file: src/verifiers/CommitmentVerifierV2ETH.sol
  line: 68
  has: function verifyProof(uint[2] calldata _pA, uint[2][2] calldata _pB, uint[2] calldata _pC, uint[4] calldata _pubSignals) public view returns (bool) {
  says: verifyProof takes a Groth16 proof and 4 public signals.
  for:
  - evidence-1
  - what
- id: c2
  source: '0x0170a74750475bf45ded1b1873d63ca583ee42ea'
  file: src/verifiers/CommitmentVerifierV2ETH.sol
  line: 163
  has: 'let success := staticcall(sub(gas(), 2000), 8, _pPairing, 768, _pPairing, 0x20)'
  says: the proof check ends in a BN254 pairing staticcall to precompile 8.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: const
  source: '0x0170a74750475bf45ded1b1873d63ca583ee42ea'
  file: src/verifiers/CommitmentVerifierV2ETH.sol
  line: 25
  has: uint256 constant
  says: the verifying key is held in compile-time constants.
  for:
  - action
  - justification
- id: pool-withdraw
  call: '0x02845158aef237047b741af64178494fe2757ffa'
  fn: WITHDRAW_VERIFIER()(address)
  is: '0x3482c211042894457b48f1870fc83731cd085b13'
  says: the pool's immutable withdraw verifier is this address.
  for:
  - what
- id: pool-commitment
  call: '0x02845158aef237047b741af64178494fe2757ffa'
  fn: COMMITMENT_VERIFIER()(address)
  is: '0x0170a74750475bf45ded1b1873d63ca583ee42ea'
  says: the pool's immutable ragequit (commitment) verifier is this address.
  for:
  - evidence-2
  - notes
- id: pool-asset
  call: '0x02845158aef237047b741af64178494fe2757ffa'
  fn: ASSET()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the pool pays out USDC.
  for:
  - evidence-2
- id: pool-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x02845158aef237047b741af64178494fe2757ffa'
  is: '1000000'
  says: USDC held by the pool, in raw token units.
  for:
  - evidence-2
- id: pool-ragequit-proof
  source: '0x02845158aef237047b741af64178494fe2757ffa'
  file: src/v2/PrivacyPoolV2ERC20.sol
  lines: [279, 279]
  has: COMMITMENT_VERIFIER.verifyProof(proof.pA, proof.pB, proof.pC, pubSignals)) revert InvalidProof
  says: ragequit reverts unless a proof passes this verifier.
  for:
  - what
- id: pool-ragequit-pays
  source: '0x02845158aef237047b741af64178494fe2757ffa'
  file: src/v2/PrivacyPoolV2ERC20.sol
  lines: [276, 282]
  has: _send(msg.sender, value)
  says: ragequit pays the caller, who must be the label's depositor, the proof-claimed value; a forged inflated value drains the pool.
  for:
  - what
- id: pool-not-proxy
  storage: '0x02845158aef237047b741af64178494fe2757ffa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the pool has no EIP-1967 implementation slot set, so it is not a proxy.
  for:
  - notes
- id: pool-nopause
  source: '0x02845158aef237047b741af64178494fe2757ffa'
  file: src/v2/PrivacyPoolV2ERC20.sol
  lines: [19, 25]
  has: cannot pause
  says: the pool's own NatSpec says the owner cannot pause withdrawals or ragequits and cannot upgrade the contract.
  for:
  - justification
  - notes
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b38-79e8, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: c1, c2 and const show the immutable BN254 Groth16 check; pool-ragequit-proof and pool-ragequit-pays show the pool pays out on it; no other finding covers this address."
  claims: "2bff9ae543dd15e25554b226befa8fb7bfd5a2cff8d5e92e9e575b9dc705c0e2"
- who: "skylenet:T-01a2af0a-3cab-714c-83e1-be8b29d84128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyProof is a constant-key BN254 Groth16 check, the pool's immutable ragequit verifier is this address, and the pool holds 1,000,000 raw USDC units."
  claims: "2bff9ae543dd15e25554b226befa8fb7bfd5a2cff8d5e92e9e575b9dc705c0e2"
related: []
---

## What happens

This contract checks Groth16 ragequit proofs for a token-bound privacy pool against a hard-coded BN254 verifying key. A quantum attacker who recovers the setup trapdoor forges a proof this check accepts and the pool pays out on it.

## Evidence

- [verifyProof](https://etherscan.io/address/0x0170a74750475bf45ded1b1873d63ca583ee42ea#code) takes a Groth16 proof and public signals and ends in a BN254 pairing staticcall to precompile 8.
- The [pool](https://etherscan.io/address/0x02845158aef237047b741af64178494fe2757ffa#code) names this address as its immutable ragequit check and pays out its held USDC on a passing proof.

## Reviewer notes

### Mechanism

A standard snarkjs-generated Groth16 verifier: `verifyProof` range-checks the public signals, folds the
verifying key's `IC` points via BN254 scalar multiplication (precompiles 6/7), and runs the pairing equation
over precompile 8. Every key element is a compile-time constant, so no admin path changes it. The pool
(`PrivacyPoolV2ERC20`, 0x02845158) is explicitly documented as non-upgradeable, with no proxy, and its owner
"cannot pause withdrawals or ragequits" (its own NatSpec). The pool's `ragequit` accepts only a caller who is
the depositor of the named label and pays that caller `msg.sender` the value the proof's public signals claim
(`_send(msg.sender, value)`); it does not send to an address chosen in the proof. A CRQC that recovers the
trapdoor from the public verifying key forges a proof claiming an inflated value, so the pool's funds drain
with nobody able to fix the check.

### Checks

- Header facts: this address alone, at block 26,590,000; verified, no proxy, no admin.
- Ruled out: the pool pausing it -- `windDown()` (owner-only) stops only new deposits, per the pool's own
  documented powers; withdrawals and ragequits cannot be paused.
- Ruled out: an owner swap of the verifier -- `WITHDRAW_VERIFIER`/`COMMITMENT_VERIFIER` are immutable, set once in
  the pool's constructor.
- Ruled out: the pool being a proxy -- its EIP-1967 implementation slot is zero.
- Escrow: the pool holds 1,000,000 raw USDC units ($1.00) at this block; the sibling verifier card for the same
  pool cites the same balance, not additive.

### History

- 2026-12-09: created at block 26465228 (task #465: deployed after the study's snapshot). Judgment
  written: immutable Groth16 ragequit check for a non-upgradeable, non-pausable privacy pool; CRITICAL as no fix
  is available short of a new pool.
- 2026-12-09: the ragequit payout was corrected while confirming: it pays the caller (the label's depositor) the
  proof-claimed value, not an address named in the proof. Added source and storage checks for the call site, the
  payout line, the pool's pause ban, and the pool's empty EIP-1967 slot. Severity unchanged.
- 2026-12-09: confirmed for #670 by a reader other than the finder (parithosh:01a25b38-79e8, Zhipu (GLM)).
