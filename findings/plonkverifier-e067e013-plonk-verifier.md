---
id: plonkverifier-e067e013-plonk-verifier
format: 2
title: Rarimo rollup PLONK verifier accepts BN254 proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Forged proofs can finalize false rollup state and release bridged ETH; Rarimo's admin can register
  a new verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe067e0132137a517c86625e09dba914625e2f557'
  name: PlonkVerifier
  project: rarimo
  code: verified
  code_url: https://etherscan.io/address/0xe067e0132137a517c86625e09dba914625e2f557#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3035
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Register a hash-based verifier for the same circuit with setVerifierAddress and unset the unused PLONK proof
  types.
evidence_level: source
checks:
- id: c1
  source: '0xe067e0132137a517c86625e09dba914625e2f557'
  file: src/verifiers/PlonkVerifier.sol
  line: 901
  has: let l_success := staticcall(gas(), 8, mPtr, 0x180, 0x00, 0x20)
  says: Final proof check is a BN254 pairing precompile call.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: g2
  source: '0xe067e0132137a517c86625e09dba914625e2f557'
  file: src/verifiers/PlonkVerifier.sol
  has: mstore(add(mPtr, 0x100), G2_SRS_1_X_0)
  line: 887
  says: The pairing input uses the verifying key's G2 setup point.
  for:
  - evidence-2
  - justification
  - what
- id: active
  call: '0x2f3c205613d9451f88e19e011ed23775afe00c41'
  fn: verifiers(uint256)(address)
  args:
  - 3
  is: '0xe067e0132137a517c86625e09dba914625e2f557'
  says: 'the Rarimo rollup''s verifier for proof type 3 is this address'
  for:
  - notes
- id: r3-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2f3c205613d9451f88e19e011ed23775afe00c41'
  is: '1681792556103443200'
  says: 'ETH held by the Rarimo rollup proxy, in wei'
  for:
  - notes
- id: r3-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2f3c205613d9451f88e19e011ed23775afe00c41'
  is: '100000000000'
  says: 'WETH held by the Rarimo rollup proxy, in raw token units'
  for:
  - notes
- id: r3-pay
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
  claims: "2addeee987874f380f157f9986958892f830f793cf108bf226d43da5887b1d27"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: a claim against a recorded L2 message root pays the message's ETH from the rollup's own balance, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "dd3b14fbca6b50ceab31a8135ae5aa1faaed340ec66029cc15aae77ce061cfbd"
related: []
---

## What happens

This contract verifies gnark PLONK proofs for the Rarimo rollup and accepts a proof when a BN254 pairing check against fixed setup points succeeds. A quantum attacker who recovers the setup trapdoor can make a proof for any public input pass, letting the rollup finalize a false L2 state.

## Evidence

- [check_pairing_kzg](https://etherscan.io/address/0xe067e0132137a517c86625e09dba914625e2f557#code) decides the proof with a staticcall to the BN254 pairing precompile.
- [batch_verify_multi_points](https://etherscan.io/address/0xe067e0132137a517c86625e09dba914625e2f557#code) pairs the folded proof with the verifying key's G2 setup points.

## Reviewer notes

### Mechanism

LineaRollup.finalizeBlocks on the Rarimo rollup proxy calls verifiers[3] (this contract) via Verify(proof, publicInput). In PlonkVerifier.sol, batch_verify_multi_points (lines ~813-891) folds the KZG openings using EC_MUL/EC_ADD precompile calls (lines 852, 1286, 1304), loads G2_SRS_0 and G2_SRS_1 (lines 881-890) and calls check_pairing_kzg, whose staticcall to precompile 8 at line 901 sets STATE_SUCCESS. Knowing the SRS trapdoor (recoverable by a CRQC from the BN254 setup points) lets one produce openings that satisfy this pairing for arbitrary public input, so false L2 message roots get stored and claimMessageWithProof releases the rollup's ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The contract is not upgradeable and holds no funds itself; exposure is the rollup's escrow.
- Escrow: the Rarimo rollup proxy (0x2f3c2056…)'s own ETH and WETH balance, released through `L1MessageService`'s message calls once `_addL2MerkleRoots` records roots this verifier's proof type accepted; no separate TokenBridge trusting this rollup's message service was found in the time this check had. Same value on every Rarimo rollup verifier card (proof types 0, 2 and 3), not additive.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued at the rollup's own escrow (was 0, held).
- 2026-12-13: whose: users (task #2283).
