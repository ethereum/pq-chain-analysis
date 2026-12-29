---
id: mintergateway-f7f9638c-rotate-signer-before-migrating
format: 2
title: M^0 validators need ERC-1271 code before moving accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a validator moves to real code that does not answer ERC-1271; it can prepare first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e'
  name: MinterGateway
  project: m0
  label: 'deployed by M0: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9198
impact: liveness
action: Give each validator's new account code an ERC-1271 check for collateral-update signatures before it moves
  to real code.
evidence_level: executed
checks:
- id: approved
  source: '0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e'
  file: lib/protocol/src/MinterGateway.sol
  line: 1163
  has: if (!isValidatorApproved(validator_)) return false;
  says: a signature counts only from a validator approved in the registrar
  for:
  - evidence-1
  - what
- id: call1271
  source: '0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e'
  file: lib/protocol/src/MinterGateway.sol
  lines:
  - 1165
  - 1171
  has: SignatureChecker.isValidSignature(
  says: the validator's signature is checked with ECDSA or ERC-1271
  for:
  - action
  - evidence-1
  - what
- id: threshold
  source: '0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e'
  file: lib/protocol/src/MinterGateway.sol
  lines:
  - 1123
  - 1125
  has: if (validCount_ < requiredThreshold_) revert NotEnoughValidSignatures(validCount_, requiredThreshold_);
  says: the update reverts when fewer valid signatures than the threshold are given
  for:
  - what
- id: thr-val
  call: '0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e'
  fn: updateCollateralValidatorThreshold()(uint256)
  is: '1'
  says: one valid validator signature is needed at the block
  for:
  - what
- id: val1
  call: '0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e'
  fn: isValidatorApproved(address)(bool)
  args:
  - '0xee4d4938296e3bd4cd166b9b35ee1b8fed2f93c1'
  is: 'true'
  says: the validator recovered in recent updates is approved
  for:
  - what
- id: val2
  call: '0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e'
  fn: isValidatorApproved(address)(bool)
  args:
  - '0xef1d05e206af8103619df7cb576068e11fd07270'
  is: 'true'
  says: a second validator seen in earlier updates is approved
  for:
  - what
- id: ecdsa-first
  source: '0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e'
  file: lib/protocol/lib/common/src/libs/SignatureChecker.sol
  line: 45
  has: return isValidECDSASignature(signer, digest, signature) || isValidERC1271Signature(signer, digest, signature);
  says: ECDSA is tried first, ERC-1271 only when it fails
  for:
  - justification
  - what
- id: fallback
  source: '0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e'
  file: lib/protocol/lib/common/src/libs/SignatureChecker.sol
  lines:
  - 60
  - 67
  has: abi.decode(result, (bytes32)) == bytes32(IERC1271.isValidSignature.selector);
  says: the fallback asks the signer's own isValidSignature and needs the ERC-1271 magic value
  for:
  - action
  - justification
  - what
- id: replay-code
  replay: '0x59fc4b147727f1be7ab93e02c611966132231e3edde78d5e30ce8b02d1d3d544'
  run: eip8151_signer_code
  ok: false
  says: the real update reverts with code at its validator
  for:
  - evidence-2
  - justification
  - what
- id: replay-8151
  replay: '0x59fc4b147727f1be7ab93e02c611966132231e3edde78d5e30ce8b02d1d3d544'
  run: eip8151
  ok: true
  says: the same update succeeds under EIP-8151 with nobody migrating
  for:
  - evidence-2
  - justification
- id: replay-deleg
  replay: '0x59fc4b147727f1be7ab93e02c611966132231e3edde78d5e30ce8b02d1d3d544'
  run: eip8151_signer_delegated
  ok: true
  says: it succeeds with an EIP-7702 delegation at the validator
  for:
  - what
- id: team
  source: '0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e'
  file: lib/protocol/src/MinterGateway.sol
  line: 35
  has: '@author M^0 Labs'
  says: the verified source names M^0 Labs as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f7f9638c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: M^0 MinterGateway (verified): collateral updates need an approved validator''s signature, tried
    with ECDSA first and then the validator''s ERC-1271, so a validator that moves to code without ERC-1271 stops
    counting; the replay reverts with code at the validator and passes under EIP-8151 alone and with a 7702 delegation.
    A PQ-17 migration notice, INFORMATIONAL (was LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Validator signatures pass only via ECDSA || ERC-1271 (SignatureChecker.sol:45, 60-67) after the TTG approval check (MinterGateway.sol:1163); threshold 1 and both validators approved at the block."
  claims: "4656a7b60efbb0b1664fbfd74ec42276e473fe15564f071132d410421cec71a7"
related: []
---

## What happens

Minters update collateral on M^0's MinterGateway with signatures of approved validators; one valid signature is needed at the block. ECDSA is tried first, then the validator's ERC-1271. A validator whose account takes real code without ERC-1271 stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyValidatorSignature](https://etherscan.io/address/0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e#code) needs an approved validator and a valid ECDSA or ERC-1271 signature.
- A [real update](https://etherscan.io/tx/0x59fc4b147727f1be7ab93e02c611966132231e3edde78d5e30ce8b02d1d3d544) reverts when code is put at its validator, and succeeds under the change alone.

## Reviewer notes

### Mechanism

updateCollateral (MinterGateway.sol 177-) is called by an active minter and passes each validator's signature to _verifyValidatorSignature (1139-1178). That skips validators not in the TTG registrar's validators list (1163) and calls SignatureChecker.isValidSignature (1167-1171), which returns isValidECDSASignature || isValidERC1271Signature (SignatureChecker.sol 44-45). Under EIP-8151 the recovery returns nothing for a validator with real code, so only the staticcall to the validator's isValidSignature (60-67) can make it count. _verifyValidatorSignatures reverts with NotEnoughValidSignatures when fewer than update_collateral_threshold signatures are valid (1123-1125). At the block the threshold is 1 and both validators seen recovering in real transactions (0xee4d... and 0xef1d...) are approved; 0xee4d... has no code. Replays: the update in tx 0x59fc... succeeds under EIP-8151 alone and with a delegation at the validator, and reverts with real code at the validator.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not affected through the ERC-1271 fallback: the library tries ECDSA first, so the fallback helps only if the validator's new code answers ERC-1271 (SignatureChecker.sol 44-45, 60-67).
- Ruled out: a break with nobody migrating: the replay under EIP-8151 alone succeeds, and the code passes no fixed gas to the recovery.
- Ruled out: a signature another party acted on earlier: the signature is checked in the same call that uses it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: re-read for issue #6132. Holds.
