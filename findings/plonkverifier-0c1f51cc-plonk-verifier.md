---
id: plonkverifier-0c1f51cc-plonk-verifier
format: 2
title: Rarimo rollup PLONK verifier accepts BN254 proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: A recovered BN254 setup trapdoor forges proofs; Rarimo's admin can unregister this verifier, so MEDIUM.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0c1f51ccb366177d2c09a6f446a55c2c8c86f074'
  name: PlonkVerifier
  project: rarimo
  code: verified
  code_url: https://etherscan.io/address/0x0c1f51ccb366177d2c09a6f446a55c2c8c86f074#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3035
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Unregister this unused proof type and move to a hash-based verifier.
evidence_level: source
checks:
- id: c1
  source: '0x0c1f51ccb366177d2c09a6f446a55c2c8c86f074'
  file: src/verifiers/PlonkVerifier.sol
  line: 901
  has: let l_success := staticcall(gas(), 8, mPtr, 0x180, 0x00, 0x20)
  says: The pairing check calls BN254 precompile 0x08.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0x0c1f51ccb366177d2c09a6f446a55c2c8c86f074'
  file: src/verifiers/PlonkVerifier.sol
  line: 852
  has: let check_staticcall := staticcall(gas(), 7, folded_evals_commit, 0x60, folded_evals_commit, 0x40)
  says: The KZG folding uses BN254 scalar multiplication via precompile 0x07.
  for:
  - evidence-2
  - what
- id: code
  code: '0x0c1f51ccb366177d2c09a6f446a55c2c8c86f074'
  is: contract
  bytes: 10624
  says: The address holds contract code.
  for:
  - what
- id: active
  call: '0x2f3c205613d9451f88e19e011ed23775afe00c41'
  fn: verifiers(uint256)(address)
  args:
  - 0
  is: '0x0c1f51ccb366177d2c09a6f446a55c2c8c86f074'
  says: 'the Rarimo rollup''s verifier for proof type 0 is this address'
  for:
  - notes
- id: r0-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2f3c205613d9451f88e19e011ed23775afe00c41'
  is: '1681792556103443200'
  says: 'ETH held by the Rarimo rollup proxy, in wei'
  for:
  - notes
- id: r0-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f3c205613d9451f88e19e011ed23775afe00c41'
  is: '100000000000'
  says: 'WETH held by the Rarimo rollup proxy, in raw token units'
  for:
  - notes
- id: r0-pay
  source: '0x37139c71a739659a079576a97507d9c1a37b9eb4'
  file: src/messaging/l1/L1MessageService.sol
  line: 127
  has: '(bool callSuccess, bytes memory returnData) = _params.to.call{ value: _params.value }(_params.data);'
  says: 'a claim against a recorded L2 message root pays the message''s ETH from the rollup''s own balance'
  for:
  - notes
  - whose
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review16 (chain reads, Sourcify source, Rarimo docs)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: r0-pay: claims pay ETH from rollup 0x2f3c2056 under roots its proof types accept; this card's active check names this verifier; rollup 3,034.90 USD"
  claims: "e014bbf0ed89c8e7fa4c6e77a87409139847bed9d8e7785e24dbe986ad6679a6"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: a claim against a recorded L2 message root pays the message's ETH from the rollup's own balance, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "c07cc2eee8d16e6d7ab6c4c5a4c1c725594f627893888f59fbd99cabeaf4ff72"
related: []
---

## What happens

This gnark PLONK verifier is registered as proof type 0 on Rarimo's rollup and accepts a proof when a BN254 pairing check passes. A quantum attacker who recovers the setup trapdoor can make a proof for any public input pass this check.

## Evidence

- [check_pairing_kzg](https://etherscan.io/address/0x0c1f51ccb366177d2c09a6f446a55c2c8c86f074#code) calls the BN254 pairing precompile 0x08 to decide whether a proof is valid.
- [batch_verify_multi_points](https://etherscan.io/address/0x0c1f51ccb366177d2c09a6f446a55c2c8c86f074#code) folds the KZG openings with the G1 SRS point through precompile 0x07.

## Reviewer notes

### Mechanism

Verify ends in batch_verify_multi_points (lines 813-891). This function folds the KZG openings: it multiplies the G1 SRS point by the folded evaluations through precompile 7 (line 852) and uses point_acc_mul_calldata (line 1304). It then calls check_pairing_kzg (line 898). That function runs staticcall to precompile 8 (line 901) with the G2 SRS points and stores the result as STATE_SUCCESS. The soundness of this check rests on the discrete-log hardness of the BN254 SRS trapdoor, which a CRQC breaks. That lets an attacker build a proof for any public input. In kev's finding, LineaRollup.finalizeBlocks accepts proof type 0 (this verifier) as well. A forged finalization would set L2 message roots that release the rollup's bridged ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not upgradeable; the contract holds no funds itself.
- Escrow: the Rarimo rollup proxy (0x2f3c2056…)'s own ETH and WETH balance, released through `L1MessageService`'s message calls once `_addL2MerkleRoots` records roots this verifier's proof type accepted; no separate TokenBridge trusting this rollup's message service was found in the time this check had. Same value on every Rarimo rollup verifier card (proof types 0, 2 and 3), not additive.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued at the rollup's own escrow (was 0, held).
- 2026-12-13: whose: users (task #2283).
