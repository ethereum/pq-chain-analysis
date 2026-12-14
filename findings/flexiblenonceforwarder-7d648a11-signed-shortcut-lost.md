---
id: flexiblenonceforwarder-7d648a11-signed-shortcut-lost
format: 2
title: Accounts that take real code lose gasless relaying through this forwarder
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; nothing is locked by this forwarder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7d648a11ae84487526b7474b6a2bc0be3a299bbb'
  name: FlexibleNonceForwarder
  code: verified
  code_url: https://etherscan.io/address/0x7d648a11ae84487526b7474b6a2bc0be3a299bbb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a user's account takes real code, relay its calls through a forwarder that asks ERC-1271; this one
  cannot be changed.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7d648a11ae84487526b7474b6a2bc0be3a299bbb'
  file: contracts/FlexibleNonceForwarder.sol
  lines:
  - 79
  - 85
  has: if (signer != req.from) {
  says: the request is recovered with ECDSA and must be signed by req.from
  for:
  - evidence-1
  - justification
  - what
- id: forward
  source: '0x7d648a11ae84487526b7474b6a2bc0be3a299bbb'
  file: contracts/FlexibleNonceForwarder.sol
  lines:
  - 53
  - 55
  has: abi.encodePacked(req.data, req.from)
  says: the forwarded call carries req.from appended to its data
  for:
  - evidence-1
  - what
- id: nonce
  source: '0x7d648a11ae84487526b7474b6a2bc0be3a299bbb'
  file: contracts/FlexibleNonceForwarder.sol
  lines:
  - 87
  - 100
  has: if (_nonces[req.from].block + _blockAgeTolerance < block.number) {
  says: the only other guards are the user's nonce and an age limit for out-of-order nonces
  for:
  - what
- id: no1271
  selector: '0x7d648a11ae84487526b7474b6a2bc0be3a299bbb'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the forwarder never asks a signer through ERC-1271
  for:
  - action
  - justification
  - what
- id: noowner
  selector: '0x7d648a11ae84487526b7474b6a2bc0be3a299bbb'
  fn: owner()(address)
  absent: true
  says: the forwarder has no owner
  for:
  - action
  - what
- id: nopause
  selector: '0x7d648a11ae84487526b7474b6a2bc0be3a299bbb'
  fn: paused()(bool)
  absent: true
  says: the forwarder has no pause flag
  for:
  - what
- id: noupgrade
  selector: '0x7d648a11ae84487526b7474b6a2bc0be3a299bbb'
  fn: upgradeTo(address)
  absent: true
  says: the forwarder has no upgrade function
  for:
  - action
  - what
- id: trusted
  call: '0xf65b6396df6b7e2d8a6270e3ab6c7bb08baef22e'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0x7d648a11ae84487526b7474b6a2bc0be3a299bbb'
  is: true
  says: the target of the cited relayed call trusts this forwarder at the block
  for:
  - evidence-2
- id: tx
  tx: '0xacf3eafef0e775ca05b8a76b401d6ea397bfa39fb2aad5135e5707e5aba04f96'
  to: '0x7d648a11ae84487526b7474b6a2bc0be3a299bbb'
  ok: true
  says: a relayer sent a signed request through this forwarder and it succeeded
  for:
  - evidence-3
- id: signer-code
  code: '0x964617b2d933c6e5c6c1b30681dcaee23baa9836'
  is: empty
  says: the signer of the cited request has no code at the block
  for:
  - notes
- id: signer-nonce
  call: '0x7d648a11ae84487526b7474b6a2bc0be3a299bbb'
  fn: getNonce(address)(uint256)
  args:
  - '0x964617b2d933c6e5c6c1b30681dcaee23baa9836'
  is: 1210
  says: that signer's forwarder nonce is 1210
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7d648a11, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FlexibleNonceForwarder: relays only on a 65-byte ECDSA signature matched to req.from, no ERC-1271;
    no owner, pause or upgrade, so the relayed path is live. A signer whose account takes real code loses the relayed
    path. INFORMATIONAL PQ-19 candidate (the target''s direct path is unverified). Refuter agreed; no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute recovers the EIP-712 signer and requires req.from (FlexibleNonceForwarder.sol:79-85); no owner, pause, upgrade or 1271; path live, guarded only by nonce and age (87-100)"
  claims: "e00bc2aa242077d7cb7e7f7e1312d231027ccca7f238dec988f0c6a17bc48abd"
related: []
---

## What happens

This forwarder relays a call for a user who signs it with ECDSA, adding that user's address to the call. The path is live: it has no owner, pause or upgrade, and only a nonce and an age limit guard it. A signer whose account takes real code can no longer use it; an EIP-7702 delegation keeps working.

## Evidence

- [execute](https://etherscan.io/address/0x7d648a11ae84487526b7474b6a2bc0be3a299bbb#code) relays a call only when the ECDSA signer equals the request's from address.
- [A proxy contract](https://etherscan.io/address/0xf65b6396df6b7e2d8a6270e3ab6c7bb08baef22e) reports this forwarder as trusted.
- [A relayed call](https://etherscan.io/tx/0xacf3eafef0e775ca05b8a76b401d6ea397bfa39fb2aad5135e5707e5aba04f96) went through this forwarder.

## Reviewer notes

### Mechanism

execute (lines 46-72) calls _verifyFlexibleNonce, which hashes the request with EIP-712, recovers the signer with ECDSA (lines 79-81) and reverts unless it equals req.from (lines 83-85). It then calls req.to with req.data and req.from appended (lines 53-55). The next nonce always passes; another nonce passes once per signature while the user's last in-order use is within the age limit (lines 87-100). The code has no owner, pause or upgrade function, and no ERC-1271 call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: the isValidSignature selector is absent from the code.
- Ruled out: an owner, pause or upgrade that could close or change the path: owner(), paused() and upgradeTo(address) are absent from the code.
- Ruled out: a recovered signer that already has real code: the signer of the cited transaction has none at the block, and its forwarder nonce is 1210.

### Questions

- Does the proxy at 0xf65b6396df6b7e2d8a6270e3ab6c7bb08baef22e accept the same calls directly from a user (msg.sender when the caller is not the forwarder)? Its implementation 0x6cbd6bbfd6d7ebb8ebd18e18f0f85cf9e9245ced has no verified source, so the direct path the notice assumes is not shown.
- Which team runs this forwarder and the relayer that calls it? No verified source or chain read names it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
