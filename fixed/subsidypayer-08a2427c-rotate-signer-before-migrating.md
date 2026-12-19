---
id: subsidypayer-08a2427c-rotate-signer-before-migrating
format: 2
title: Swap subsidies stop if the subsidy signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; a multisig role can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x08a2427c12cf9e90cb7ea57f8242a828c9dc4987'
  name: SubsidyPayer
  code: verified
  code_url: https://etherscan.io/address/0x08a2427c12cf9e90cb7ea57f8242a828c9dc4987#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 134
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the subsidy signer with setSigner before moving the signer key's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x08a2427c12cf9e90cb7ea57f8242a828c9dc4987'
  file: src/SubsidyPayer.sol
  lines:
  - 306
  - 308
  has: recovered == signer
  says: the subsidy signature is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: skip
  source: '0x08a2427c12cf9e90cb7ea57f8242a828c9dc4987'
  file: src/SubsidyPayer.sol
  lines:
  - 270
  - 272
  has: return SkipReason.InvalidSignature;
  says: a signature that fails is skipped rather than reverting the swap
  for:
  - what
- id: budget
  source: '0x08a2427c12cf9e90cb7ea57f8242a828c9dc4987'
  file: src/SubsidyPayer.sol
  line: 22
  has: Holds the subsidy budget and pays one signed subsidy per nonce.
  says: the contract holds the subsidy budget
  for:
  - what
  - whose
- id: withdraw
  source: '0x08a2427c12cf9e90cb7ea57f8242a828c9dc4987'
  file: src/SubsidyPayer.sol
  lines:
  - 200
  - 202
  has: onlyRole(BUDGET_ROLE)
  says: the operator's budget role withdraws the budget
  for:
  - whose
- id: setsigner
  source: '0x08a2427c12cf9e90cb7ea57f8242a828c9dc4987'
  file: src/SubsidyPayer.sol
  lines:
  - 175
  - 183
  has: signer = newSigner;
  says: setSigner replaces the signer, gated by SIGNER_SETTER_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: setterrole
  call: '0x08a2427c12cf9e90cb7ea57f8242a828c9dc4987'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x14d28372571b41a35916dec648e4534784630313f63056bcd0cca23cf08708ba'
  - '0x613112acd43d95d4be257dae562fb8ea4d7ed455'
  is: true
  says: the Safe 0x613112ac holds SIGNER_SETTER_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
- id: safe
  call: '0x613112acd43d95d4be257dae562fb8ea4d7ed455'
  fn: getThreshold()(uint256)
  is: 3
  says: the role holder is a multisig needing 3 signatures
  for:
  - evidence-2
  - justification
- id: signerkey
  call: '0x08a2427c12cf9e90cb7ea57f8242a828c9dc4987'
  fn: signer()(address)
  is: '0x6980462Cf6dF2acFe9426e0c88Be513A00F69c8B'
  says: the stored signer at the block
  for:
  - notes
- id: signercode
  code: '0x6980462cf6df2acfe9426e0c88be513a00f69c8b'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: paused
  call: '0x08a2427c12cf9e90cb7ea57f8242a828c9dc4987'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-08a2427c-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: pay (callable by the router only) calls _skipReason, which calls _isSignedBySigner (lines 298-309):
    ECDSA.tryRecoverCalldata over the EIP-712 Subsidy hash, accepted only if the recovered address equals the stored
    signer. A failed check returns InvalidSignature and pay emits SubsidySkipped and returns false, so the swap
    continues without the subsidy (lines 147-150, 270-272). setSigner (lines 175-184) replaces the signer, gated
    by SIGNER_SETTER_ROLE, which at the block is held by a Safe 1.4.1 with threshold 3. The signer at the block
    is an account with no code and nonce 0. INFORMATIONAL PQ-17 (was LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that pass on the node (ECDSA-only recovery against the stored signer, a failed signature skips the subsidy, setSigner is gated by a role a 3-of-n Safe holds); it breaks only if the signer moves its account to code, so INFORMATIONAL PQ-17 with liveness impact and a rotate action follows the rules."
  claims: "c1ca47c72bf5ec5c645b4d3d1da2387af10b67366d13fe4857d19b5f55ce312f"
related: []
---

## What happens

This contract holds a subsidy budget and pays a swap subsidy only when the stored signer key signed it. If that key's account takes real code, every subsidy is skipped and swaps fill without it; an EIP-7702 delegation keeps working.

## Evidence

- [_isSignedBySigner](https://etherscan.io/address/0x08a2427c12cf9e90cb7ea57f8242a828c9dc4987#code) recovers the signature with ECDSA and accepts it only if it equals the stored signer.
- [setSigner](https://etherscan.io/address/0x08a2427c12cf9e90cb7ea57f8242a828c9dc4987#code) replaces the signer; its role is held by a 3-signature multisig.

## Reviewer notes

### Mechanism

pay (callable by the router only) calls _skipReason, which calls _isSignedBySigner (lines 298-309): ECDSA.tryRecoverCalldata over the EIP-712 Subsidy hash, accepted only if the recovered address equals the stored signer. A failed check returns InvalidSignature and pay emits SubsidySkipped and returns false, so the swap continues without the subsidy (lines 147-150, 270-272). setSigner (lines 175-184) replaces the signer, gated by SIGNER_SETTER_ROLE, which at the block is held by a Safe 1.4.1 with threshold 3. The signer at the block is an account with no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _isSignedBySigner uses ECDSA.tryRecoverCalldata only (lines 306-308).
- Ruled out: a fixed gas amount for the recovery: the recovery is the OpenZeppelin ECDSA library, which forwards all gas.
- Ruled out: an unset key: the stored signer is a non-zero account without code at the block.
- Ruled out: a direct path: the subsidy is an operator's payment, so nobody but the signer can authorise it; there is no unsigned way to pay a subsidy.
- Ruled out: pause: paused() is false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
