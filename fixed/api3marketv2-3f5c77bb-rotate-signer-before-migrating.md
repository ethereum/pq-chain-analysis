---
id: api3marketv2-3f5c77bb-rotate-signer-before-migrating
format: 2
title: API3 Market V2 signers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer's account takes real code; the owner can then replace that signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f5c77bb36a16118ccc9ca83ddee8a01b6c01811'
  name: Api3MarketV2
  label: 'Api3: Market V2'
  code: verified
  code_url: https://etherscan.io/address/0x3f5c77bb36a16118ccc9ca83ddee8a01b6c01811#code
  copies: 1
  admin: '0x81bc85f329cdb28936fbb239f734ae495121f9a6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 39
impact: liveness
action: Ask the owner to replace a signer with setSigners before it takes real code; setHash stays open to the owner.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3f5c77bb36a16118ccc9ca83ddee8a01b6c01811'
  file: contracts/access/HashRegistry.sol
  line: 153
  has: signers[ind] = ECDSA.recover(
  says: each signature is recovered with plain ECDSA, with no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3f5c77bb36a16118ccc9ca83ddee8a01b6c01811'
  file: contracts/access/HashRegistry.sol
  lines:
  - 186
  - 189
  has: signersHash == keccak256(abi.encodePacked(signers))
  says: the recovered list must equal the stored signer list
  for:
  - evidence-1
  - what
- id: setsigners
  source: '0x3f5c77bb36a16118ccc9ca83ddee8a01b6c01811'
  file: contracts/access/HashRegistry.sol
  lines:
  - 87
  - 90
  has: function setSigners(
  says: setSigners replaces the list and is limited to the owner
  for:
  - action
  - justification
  - what
- id: oz
  source: '0x3f5c77bb36a16118ccc9ca83ddee8a01b6c01811'
  file: contracts/access/HashRegistry.sol
  line: 7
  has: '@openzeppelin/contracts@5.0.2/utils/cryptography/ECDSA.sol'
  says: the ECDSA library is OpenZeppelin 5.0.2
  for:
  - evidence-1
- id: owner
  call: '0x3f5c77bb36a16118ccc9ca83ddee8a01b6c01811'
  fn: owner()(address)
  is: '0x81bc85f329cdb28936fbb239f734ae495121f9a6'
  says: the registry has a live owner
  for:
  - action
  - justification
  - what
- id: set-mgmt
  call: '0x3f5c77bb36a16118ccc9ca83ddee8a01b6c01811'
  fn: hashTypeToSignersHash(bytes32)(bytes32)
  args:
  - '0xcd676a905964d883a29e415be05e315d1a704749c79ecc7f0f7001ab741c6aaa'
  is: '0x30109b9e6f243421ac83b0dc4cbcf7d9fdf776f54e22720c65eb96bd55a89f35'
  says: a signer list is set for the dAPI management hash type
  for:
  - what
- id: owner-sethash
  source: '0x3f5c77bb36a16118ccc9ca83ddee8a01b6c01811'
  file: contracts/access/HashRegistry.sol
  lines:
  - 109
  - 113
  has: function setHash(
  says: owner-only setHash writes the hash without signatures
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3f5c77bb, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: owner can set the hash directly with setHash (lines 109-113), so patterns.md rule 3
    makes this PQ-19, not PQ-17; what-2 and action should mention setHash (the card was edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter said PQ-19 (the owner can also call setHash directly). Kept PQ-17: the key holders here
    are the signers, who have no direct path; the owner''s setHash is named in what-2 and the action, with its check.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registerHash (HashRegistry.sol:131-192) recovers signers with plain ECDSA, no ERC-1271; setSigners is onlyOwner (live owner), so rotation before migrating fixes it; path is live (39 calls)."
  claims: "b58cb6dac022b182873cb74ef8a94945728484cbb86b088a4f66db6e92f0eb91"
related: []
---

## What happens

Api3MarketV2 registers a hash only when ECDSA signatures recover exactly the owner's signer list. A signer whose account takes real code stops recovering, so signed registration stops until the owner replaces it; the owner can also call setHash directly.

## Evidence

- [registerHash](https://etherscan.io/address/0x3f5c77bb36a16118ccc9ca83ddee8a01b6c01811#code) recovers each signature with plain ECDSA (OpenZeppelin 5.0.2) and compares the result with the stored signer list.

## Reviewer notes

### Mechanism

registerHash (HashRegistry.sol, lines 131-192) recovers every signature, or the delegate's delegation, with ECDSA.recover from OpenZeppelin 5.0.2 and requires keccak256 of the recovered list to equal hashTypeToSignersHash. There is no ERC-1271 path. setSigners (lines 87-103) is onlyOwner and replaces the list. The owner is a contract at the block. Signers are in use: recoveries in a real transaction at block 26434597, 39 calls in 90 days.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: registerHash has none (lines 150-185).
- Ruled out: the owner can also call setHash (lines 109-115) to set a hash without signatures; that does not change that the signed path stops for a migrated signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
