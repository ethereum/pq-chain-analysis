---
id: l1verifierfflonk-d324a7c8-plonk-fflonk-verifier
format: 2
title: ZKsync fflonk verifier trusts BN254 proofs a quantum attacker can forge
status: confirmed
severity: MEDIUM
justification: A forged batch proof releases chain funds from the vault; ZKsync governance can repoint the verifier
  by upgrade.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd324a7c8556a059371b207fb96fd77be24e2042c'
  name: L1VerifierFflonk
  project: zksync
  code: verified
  code_url: https://etherscan.io/address/0xd324a7c8556a059371b207fb96fd77be24e2042c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Replace the BN254 wrapper with an on-chain STARK/FRI verifier and repoint chains to it through a protocol
  upgrade.
evidence_level: source
checks:
- id: c1
  source: '0xd324a7c8556a059371b207fb96fd77be24e2042c'
  file: contracts/state-transition/verifiers/L1VerifierFflonk.sol
  line: 1501
  has: let success := staticcall(gas(), 7, 0x80, 0x60, 0x80, 0x40)
  says: point_mul calls the BN254 ecMul precompile.
  for:
  - evidence-2
  - justification
  - what
- id: c2
  source: '0xd324a7c8556a059371b207fb96fd77be24e2042c'
  file: contracts/state-transition/verifiers/L1VerifierFflonk.sol
  line: 1520
  has: let success := staticcall(gas(), 6, 0x80, 0x80, 0x80, 0x40)
  says: point_add calls the BN254 ecAdd precompile.
  for:
  - evidence-2
  - what
- id: c4
  source: '0xd324a7c8556a059371b207fb96fd77be24e2042c'
  file: contracts/state-transition/verifiers/L1VerifierFflonk.sol
  line: 1576
  has: let success := staticcall(gas(), 8, 0x80, mul(12, 0x20), 0x80, 0x20)
  says: pairing_check calls the BN254 pairing precompile.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: escrow-dual
  call: '0xd231e2fd0dec5993fceae3e504930631876e8c63'
  fn: getVerifier()(address)
  is: '0x4d335c5c08fec91a39965351abb6e315ad2e9ff3'
  says: Chain 51888's diamond names the DualVerifier that routes proofs to this leg.
  for:
  - notes
- id: escrow-leg
  call: '0x4d335c5c08fec91a39965351abb6e315ad2e9ff3'
  fn: FFLONK_VERIFIER()(address)
  is: '0xd324a7c8556a059371b207fb96fd77be24e2042c'
  says: The DualVerifier routes proofs of this type to this address.
  for:
  - notes
- id: whose
  source: '0x5418e080b7c2cdc00b3bbbbed67fbd401a34ae68'
  file: contracts/bridge/ntv/L1NativeTokenVault.sol
  line: 329
  has: 'l1AssetTracker.handleChainBalanceDecreaseOnL1({_chainId: _chainId, _assetId: _assetId, _amount: _amount});'
  says: a withdrawal from a chain lowers that chain's balance in the shared vault, which holds the chains' bridged user funds
  for:
  - whose
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review06 (Claude), 2026-11-17 review
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: escrow-dual/escrow-leg: a live chain's getVerifier names the DualVerifier whose leg getter is this address; $0 held is right, its escrow counts once on that DualVerifier's card"
  claims: "45a2858a5c0d729aabd5222f67c8ab8f52b57de8048e16b3a03a48196ad67c1e"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: a withdrawal from a chain lowers that chain's balance in the shared vault, which holds the chains' bridged user funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "ddae3e2880aa1d0a6867e978b78f831971e000bba6755236908eb749403b3176"
related: []
---

## What happens

This contract checks fflonk batch proofs for a ZK Stack chain using BN254 curve operations and a pairing check. With the BN254 setup trapdoor, a quantum attacker can make a false batch pass this check, including withdrawals that never happened.

## Evidence

- [pairing_check](https://etherscan.io/address/0xd324a7c8556a059371b207fb96fd77be24e2042c#code) decides validity with the BN254 pairing precompile (address 8).
- [point_mul and point_add](https://etherscan.io/address/0xd324a7c8556a059371b207fb96fd77be24e2042c#code) combine the proof commitments with the BN254 ecMul and ecAdd precompiles.

## Reviewer notes

### Mechanism

L1VerifierFflonk is the fflonk leg (proof type 0) of DualVerifier 0x4d335c5c, which serves chain 51888 (Memento). The chain diamond's ExecutorFacet calls the DualVerifier, which routes to this leg. The leg checks the proof in Yul. It builds a keccak transcript with update_transcript and get_challenge. It combines points with point_mul (staticcall to precompile 7, line 1501) and point_add and point_sub (precompile 6, lines 1520 and 1541). It computes inverses with modexp (precompile 5). It ends with pairing_check (precompile 8, line 1576) against the hard-coded VK_G2 elements. Anyone who knows the setup trapdoor, which a quantum computer can derive from the public G2 elements, can produce commitments that pass this pairing check for false public inputs. A verified batch's L2-to-L1 logs authorise withdrawals from the shared L1NativeTokenVault, up to the chain's balance. The leg is not upgradeable. Governance can repoint chains to a new verifier through a protocol upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The contract is not upgradeable and has no admin.
- Ruled out: The contract itself holds no funds; the exposed funds sit in the shared vault.
- Value: proofs reach this leg through DualVerifier 0x4d335c5c, which chain 51888's diamond names; the escrow it guards ($274) is counted once, on that card, so this card keeps $0.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: value kept at $0: the escrow this leg guards is counted on its DualVerifier's card.
- 2026-12-13: whose: users (task #2283).
