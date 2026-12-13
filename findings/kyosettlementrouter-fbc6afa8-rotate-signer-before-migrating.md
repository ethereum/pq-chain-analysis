---
id: kyosettlementrouter-fbc6afa8-rotate-signer-before-migrating
format: 2
title: 'Paused Kyo router: a listed signer stops counting once it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a listed signer takes real code; none is listed, and the live owner can replace one.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfbc6afa816e46be2c41000522785f873573b4422'
  name: KyoSettlementRouter
  code: verified
  code_url: https://etherscan.io/address/0xfbc6afa816e46be2c41000522785f873573b4422#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Remove or replace any identity signer with setIdentitySigner before that signer's account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0xfbc6afa816e46be2c41000522785f873573b4422'
  file: KyoSettlementRouter.sol
  line: 1266
  has: return ecrecover(digest, v, r, s);
  says: the signature is recovered with ecrecover, which returns zero under EIP-8151 for a signer with real code
  for:
  - what
- id: signer
  source: '0xfbc6afa816e46be2c41000522785f873573b4422'
  file: KyoSettlementRouter.sol
  line: 358
  has: address signer = _recoverEOASigner(hash, signature);
  says: isValidSignature recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xfbc6afa816e46be2c41000522785f873573b4422'
  file: KyoSettlementRouter.sol
  line: 359
  has: if (signer != address(0) && (signer == owner || identitySigners[signer])) {
  says: a nonzero recovered address counts only if it is the owner or a listed identity signer
  for:
  - evidence-1
  - what
- id: fallback
  source: '0xfbc6afa816e46be2c41000522785f873573b4422'
  file: KyoSettlementRouter.sol
  lines:
  - 363
  - 370
  has: if (owner.code.length > 0) {
  says: if the owner has code, the hash and full signature are passed to the owner's own isValidSignature
  for:
  - what
- id: reject
  source: '0xfbc6afa816e46be2c41000522785f873573b4422'
  file: KyoSettlementRouter.sol
  line: 372
  has: return 0xffffffff;
  says: otherwise the call returns 0xffffffff instead of reverting
  for:
  - what
- id: junk
  call: '0xfbc6afa816e46be2c41000522785f873573b4422'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 0x
  is: '0xffffffff'
  says: a signature that recovers nothing gets 0xffffffff, not a revert
  for:
  - what
- id: setter
  source: '0xfbc6afa816e46be2c41000522785f873573b4422'
  file: KyoSettlementRouter.sol
  lines:
  - 347
  - 351
  has: identitySigners[signer] = allowed;
  says: setIdentitySigner, behind onlyOwner, adds or removes an identity signer
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: onlyowner
  source: '0xfbc6afa816e46be2c41000522785f873573b4422'
  file: KyoSettlementRouter.sol
  lines:
  - 295
  - 298
  has: if (msg.sender != owner) revert Unauthorized();
  says: onlyOwner functions accept only the owner as caller
  for:
  - action
  - evidence-1
  - whose
- id: owner
  call: '0xfbc6afa816e46be2c41000522785f873573b4422'
  fn: owner()(address)
  is: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  says: the owner is 0x7b99...d3a3
  for:
  - action
  - justification
  - what
  - whose
- id: ownercode
  code: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: empty
  says: the owner is an account without code
  for:
  - justification
  - what
- id: ownernonce
  nonce: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: 42
  says: the owner has sent 42 transactions, so its key is live
  for:
  - action
  - justification
  - what
- id: nonce0
  nonce: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: 24
  at: 25183423
  says: the owner had sent 24 transactions the block before the router existed
  for:
  - justification
  - what
- id: precode
  code: '0xfbc6afa816e46be2c41000522785f873573b4422'
  is: empty
  at: 25183423
  says: the router had no code at block 25,183,423
  for:
  - what
- id: nonce1
  nonce: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: 38
  at: 25184124
  says: the owner had sent 38 transactions by block 25,184,124
  for:
  - justification
  - what
- id: nonce2
  nonce: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: 38
  at: 25246073
  says: 'still 38 at block 25,246,073: no owner transaction in between'
  for:
  - justification
  - what
- id: nonce3
  nonce: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: 42
  at: 25246177
  says: 42 by block 25,246,177
  for:
  - justification
  - what
- id: nonce4
  nonce: '0x7b99bed47a9faba58a431d5456d5edfde012d3a3'
  is: 42
  says: 'still 42 at the block: no owner transaction since block 25,246,177'
  for:
  - justification
  - what
- id: nolog1
  logs: '0xfbc6afa816e46be2c41000522785f873573b4422'
  topic: '0x3018f7a5849364f55c855c025f901eb26934eb4e1971f0517a25cbbe85a1b306'
  from: 25183424
  to: 25184124
  count: 0
  says: no IdentitySignerSet log from the router in blocks 25,183,424-25,184,124
  for:
  - justification
  - what
- id: nolog2
  logs: '0xfbc6afa816e46be2c41000522785f873573b4422'
  topic: '0x3018f7a5849364f55c855c025f901eb26934eb4e1971f0517a25cbbe85a1b306'
  from: 25246074
  to: 25246177
  count: 0
  says: no IdentitySignerSet log from the router in blocks 25,246,074-25,246,177
  for:
  - justification
  - what
- id: notransfer1
  logs: '0xfbc6afa816e46be2c41000522785f873573b4422'
  topic: '0x38d16b8cac22d99fc7c124b9cd0de2d3fa1faef420bfe791d8c362d765e22700'
  from: 25183424
  to: 25184124
  count: 0
  says: no OwnershipTransferStarted log from the router in blocks 25,183,424-25,184,124
  for:
  - what
- id: notransfer2
  logs: '0xfbc6afa816e46be2c41000522785f873573b4422'
  topic: '0x38d16b8cac22d99fc7c124b9cd0de2d3fa1faef420bfe791d8c362d765e22700'
  from: 25246074
  to: 25246177
  count: 0
  says: no OwnershipTransferStarted log from the router in blocks 25,246,074-25,246,177
  for:
  - what
- id: paused
  call: '0xfbc6afa816e46be2c41000522785f873573b4422'
  fn: paused()(bool)
  is: 'true'
  says: the router is paused at the block
  for:
  - evidence-2
  - what
- id: pausedbefore
  call: '0xfbc6afa816e46be2c41000522785f873573b4422'
  fn: paused()(bool)
  is: 'false'
  at: 25246176
  says: it was not paused at block 25,246,176
  for:
  - evidence-2
  - what
- id: pausetx
  tx: '0x4927e139098fa58a544fff898fc845043afef9932c07c5825a9a3bbc65321426'
  to: '0xfbc6afa816e46be2c41000522785f873573b4422'
  ok: true
  says: the owner's setPaused(true) at block 25,246,177 (2026-06-04) paused the router
  for:
  - evidence-2
  - what
- id: guard
  source: '0xfbc6afa816e46be2c41000522785f873573b4422'
  file: KyoSettlementRouter.sol
  lines:
  - 300
  - 303
  has: if (paused) revert Paused();
  says: whenNotPaused functions revert while paused
  for:
  - what
- id: depositreverts
  call: '0xfbc6afa816e46be2c41000522785f873573b4422'
  data: '0x42ef5fbb0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x9e87fac8'
  says: a deposit reverts with Paused() at the block
  for:
  - what
- id: depnow
  call: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  fn: settlementRouter()(address)
  is: '0xdd17d9216bd1683c8076b13b045bd1331aadccd7'
  says: the depository's router at the block is 0xdd17...ccd7
  for:
  - evidence-2
  - what
- id: depbefore
  call: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  fn: settlementRouter()(address)
  is: '0xfbc6afa816e46be2c41000522785f873573b4422'
  at: 25246167
  says: the depository's router was this contract at block 25,246,167
  for:
  - evidence-2
  - what
- id: depafter
  call: '0x7548fcd0191a3372c00943e2f8ba21a3218ddeb5'
  fn: settlementRouter()(address)
  is: '0xdd17d9216bd1683c8076b13b045bd1331aadccd7'
  at: 25246168
  says: the depository's router was 0xdd17...ccd7 at block 25,246,168, so it switched in that block
  for:
  - evidence-2
- id: newcode
  code: '0xdd17d9216bd1683c8076b13b045bd1331aadccd7'
  is: contract
  bytes: 16960
  says: the new router has 16,960 bytes of code, other code than the 15,929 bytes here
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-fbc6afa8, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: shows a calendar date (''since June 2026'') other than the as-of date (AGENTS.md, as_of:
    no other date is shown); it should read e.g. ''It is paused, and its depository now uses a newer router.'' Everything
    else holds: a card, not a removal, because the live owner can list a signer and the router''s isValidSignature
    still answers while paused. (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KyoSettlementRouter: isValidSignature (ERC-1271) accepts an ECDSA signature from the owner or
    a listed identity signer; a listed signer with code stops counting (0xffffffff), while the owner falls back
    to its own ERC-1271. Dormant: paused, the depository switched to a newer router (0xdd17d921, different code)
    at block 25,246,168, and no identity signer has ever been listed, but the live owner (EOA, nonce 42) can still
    list one. LOW -> INFORMATIONAL PQ-17, liveness. The refuter objected to a calendar month on the card; I replaced
    it (''It is paused; its depository uses a newer router.'') and resubmitted. Lead: new router 0xdd17d9216bd1683c8076b13b045bd1331aadccd7
    may need a row.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms ECDSA-only identity signers and owner rotation; pinned reads establish no listed signers, a live owner, and paused routing; no duplicate exists."
  claims: "623177010f8f6187c9bb287ad265e124dc709322608eb87e6747eb2551b434c3"
related: []
---

## What happens

This router vouches for a signature in its own name (ERC-1271) when its owner or a listed identity signer signs with ECDSA. No identity signer is listed; one the owner adds stops counting once its account takes real code, until the owner replaces it. It is paused; its depository uses a newer router.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xfbc6afa816e46be2c41000522785f873573b4422#code) counts an ECDSA signer only if it is the owner or a listed identity signer, set by the owner.
- The owner [paused the router](https://etherscan.io/tx/0x4927e139098fa58a544fff898fc845043afef9932c07c5825a9a3bbc65321426) right after the depository moved to a new router.

## Reviewer notes

### Mechanism

isValidSignature (lines 353-373) recovers the signature with _recoverEOASigner, which returns address(0) for a signature not 65 bytes long, a high s or a v other than 27 or 28, and otherwise returns ecrecover (lines 1242-1267). A nonzero result equal to owner or set in identitySigners returns 0x1626ba7e. Otherwise, if owner has code, the hash and full signature go to the owner's isValidSignature and its magic value is passed on; else the call returns 0xffffffff. Nothing reverts: under EIP-8151 a signer with real code recovers zero, the nonzero test fails, and the call returns 0xffffffff unless the owner's code accepts. setIdentitySigner (lines 347-351) is onlyOwner; the owner is 0x7b99...d3a3, an account without code that has sent 42 transactions. No identity signer was ever listed: the owner's nonce is 24, 38, 38, 42 and 42 at blocks 25,183,423, 25,184,124, 25,246,073, 25,246,177 and 26,438,999, so it sent transactions only in blocks 25,183,424-25,184,124 and 25,246,074-25,246,177, and neither window holds an IdentitySignerSet or OwnershipTransferStarted log from the router. Deposits and withdrawals carry whenNotPaused, and paused has been true since block 25,246,177; isValidSignature has no such guard. The depository's settlementRouter moved from this router to 0xdd17...ccd7 at block 25,246,168.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The owner moving to real code: the router then asks the owner's code through ERC-1271 with the full signature (lines 363-370), so the owner's signatures still count if that code accepts them.
- Ruled out: A revert on a failed recovery: a signature that recovers nothing gets 0xffffffff at the block (line 372), so callers see a refusal, not a revert.
- Ruled out: A gas amount fixed in the code: the recovery is Solidity's ecrecover built-in (line 1266), with no gas constant.
- Ruled out: Use at the block: deposits revert with Paused(); the new router 0xdd17...ccd7, the depository's router now, runs other code (16,960 bytes) and is not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
