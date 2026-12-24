---
id: appliedprimateengineering-19445bb9-fixed-signer
format: 2
title: Keycard attribute updates stop if the signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, token holders lose the update and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19445bb9f1b704dd973f8f9a4dce5ea5e55444da'
  name: AppliedPrimateEngineering
  code: verified
  code_url: https://etherscan.io/address/0x19445bb9f1b704dd973f8f9a4dce5ea5e55444da#code
  copies: 1
  admin: '0xcc00d191f77f5d9685b651cd88b54ca9623ae974'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 205
impact: liveness
unfixed: third-party
action: Keep the signer key on a plain account (an EIP-7702 delegation keeps working) for as long as holders should
  apply attributes by signature.
evidence_level: source
checks:
- id: recover
  source: '0x19445bb9f1b704dd973f8f9a4dce5ea5e55444da'
  file: src/SignatureValidator.sol
  lines:
  - 19
  - 20
  has: if (signer != recovered) revert InvalidSignature();
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: nosetter
  source: '0x19445bb9f1b704dd973f8f9a4dce5ea5e55444da'
  file: src/SignatureValidator.sol
  line: 23
  has: function _setSigner(address signer_) internal {
  says: the only signer setter is internal
  for:
  - justification
  - what
- id: applymeta
  source: '0x19445bb9f1b704dd973f8f9a4dce5ea5e55444da'
  file: src/AppliedPrimateEngineering.sol
  lines:
  - 74
  - 77
  has: _validateAttributeSignature(signature, msg.sender, metadataKey, id, metadataNonce(id));
  says: applyMetadata needs the signer's signature
  for:
  - what
- id: applyimg
  source: '0x19445bb9f1b704dd973f8f9a4dce5ea5e55444da'
  file: src/AppliedPrimateEngineering.sol
  lines:
  - 80
  - 83
  has: _validateAttributeSignature(signature, msg.sender, imageKey_, id, imageKey(id));
  says: applyImage needs the signer's signature
  for:
  - what
- id: ownerapply
  source: '0x19445bb9f1b704dd973f8f9a4dce5ea5e55444da'
  file: src/AppliedPrimateEngineering.sol
  lines:
  - 102
  - 113
  has: function ownerApplyMetadata(uint256 id, bytes32 metadataKey, bytes32 nonce) public onlyOwner {
  says: the owner sets keys directly
  for:
  - what
- id: unlocked
  call: '0x19445bb9f1b704dd973f8f9a4dce5ea5e55444da'
  fn: ownerMetadataFunctionLocked()(bool)
  is: 'false'
  says: the owner functions are not locked
  for:
  - what
- id: owner
  call: '0x19445bb9f1b704dd973f8f9a4dce5ea5e55444da'
  fn: owner()(address)
  is: '0xcc00d191f77f5d9685b651cd88b54ca9623ae974'
  says: owner
  for:
  - what
- id: signer
  call: '0x19445bb9f1b704dd973f8f9a4dce5ea5e55444da'
  fn: signer()(address)
  is: '0xe60a93436e1de9fbecda516b5e10e842b5b7f4a1'
  says: stored signer
  for:
  - action
  - justification
- id: signercode
  code: '0xe60a93436e1de9fbecda516b5e10e842b5b7f4a1'
  is: empty
  says: signer has no code at the block
  for:
  - action
- id: "who-sends"
  source: "0x19445bb9f1b704dd973f8f9a4dce5ea5e55444da"
  file: "src/AppliedPrimateEngineering.sol"
  line: 75
  has: "if (msg.sender != ownerOf[id]) revert RequiresTokenOwner();"
  says: "applyMetadata acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-19445bb9, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Applied Primate Engineering: holders update token attributes only with the stored signer''s signature,
    which nothing replaces (no ERC-1271); the owner''s own ownerApply functions set attributes directly while unlocked;
    holds nothing: a migration notice. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: token holders hold the key's signature and lose the update; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "01f469aaf38f0b7bebbcae94d846ac173241ccb490280ba91d74c6a15938b650"
related: []
---

## What happens

Holders apply metadata or image keys to their Keycard only with a signature from one stored key. If its account takes real code, holders lose the update and cannot make it vouch; no function replaces the key. A 7702 delegation still works. The owner's own update functions still work while unlocked.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x19445bb9f1b704dd973f8f9a4dce5ea5e55444da#code) recovers the signature and reverts unless it equals the stored signer.

## Reviewer notes

### Mechanism

applyMetadata and applyImage (AppliedPrimateEngineering.sol lines 74-84) require the caller to own the token and call _validateAttributeSignature, which hashes (owner, key, tokenId, nonce) and calls SignatureValidator._validateSignature (lines 17-21): ECDSA recover, revert InvalidSignature unless equal to `signer`. The signer is set in the constructor; _setSigner (line 23) is internal and never called, so the signer cannot change. The owner (a plain account at the block) can still set image and metadata keys directly through ownerApplyImage/ownerApplyMetadata while ownerMetadataFunctionLocked is false. Amended text: token holders send the key's signature and lose the update when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _validateSignature has none (lines 17-21).
- Ruled out: a setter: _setSigner is internal and no function calls it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
