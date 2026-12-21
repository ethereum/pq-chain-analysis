---
id: zktrueup-09e01425-signed-shortcut-lost
format: 2
title: 'ZkTrueUp: accounts with real code lose permit shortcuts, not the direct calls'
status: candidate
severity: INFORMATIONAL
justification: Only the signed shortcut stops; the account can still call withdraw itself, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  name: ZkTrueUp
  code: verified
  code_url: https://etherscan.io/address/0x09e01425780094a9754b2bd8a3298f73ce837cf9#code
  copies: 1
  admin: '0xa00d50a40b1635d293c87ba36503bd2504b5d818'
value:
  usd: 1743
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users whose accounts take real code to call the direct functions instead of the seven WithPermit ones.
evidence_level: source
checks:
- id: route1
  call: '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  fn: facetAddress(bytes4)(address)
  is: '0x8d0fc76595e42f38c771ecee627da5654ca2e75a'
  says: withdrawWithPermit runs in AccountFacet
  args:
  - '0xa7d7a8e4'
  for:
  - what
- id: route2
  call: '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  fn: facetAddress(bytes4)(address)
  is: '0x8d0fc76595e42f38c771ecee627da5654ca2e75a'
  says: withdraw runs in AccountFacet
  args:
  - '0xd9caed12'
  for:
  - what
- id: permit
  source: '0x8d0fc76595e42f38c771ecee627da5654ca2e75a'
  file: contracts/zkTrueUp/account/AccountFacet.sol
  has: asl.validatePermitAndIncreaseNonce(accountAddr, structHash, deadline, v, r, s);
  says: the permit path checks the account's signature
  lines:
  - 84
  - 99
  for:
  - evidence-1
  - what
- id: rec
  source: '0x8d0fc76595e42f38c771ecee627da5654ca2e75a'
  file: contracts/zkTrueUp/libraries/Signature.sol
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: the permit is recovered with ECDSA
  line: 32
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x8d0fc76595e42f38c771ecee627da5654ca2e75a'
  file: contracts/zkTrueUp/libraries/Signature.sol
  has: if (signer != expectedSigner) revert InvalidSignature(signer, expectedSigner);
  says: the signer must be the account
  line: 33
  for:
  - what
- id: direct
  source: '0x8d0fc76595e42f38c771ecee627da5654ca2e75a'
  file: contracts/zkTrueUp/account/AccountFacet.sol
  has: asl.requireValidCaller(msg.sender, accountAddr, DELEGATE_WITHDRAW_MASK);
  says: withdraw by a direct call
  lines:
  - 73
  - 78
  for:
  - action
  - evidence-1
  - justification
  - what
- id: caller
  source: '0x8d0fc76595e42f38c771ecee627da5654ca2e75a'
  file: contracts/zkTrueUp/account/AccountLib.sol
  has: if (caller == accountAddr) return;
  says: the account itself may call
  line: 286
  for:
  - action
  - evidence-1
  - justification
  - what
- id: accounts
  call: '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  fn: getAccountNum()(uint32)
  is: 114
  says: 114 registered accounts
  for:
  - whose
- id: r1
  call: '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  fn: facetAddress(bytes4)(address)
  is: '0xf1e357a2645dad05fbfbc34ddf6c2d24b9f332b9'
  says: the diamond routes removeCollateralWithPermit
  args:
  - '0x0c0b588e'
  for:
  - action
  - what
- id: r2
  call: '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  fn: facetAddress(bytes4)(address)
  is: '0xf1e357a2645dad05fbfbc34ddf6c2d24b9f332b9'
  says: the diamond routes repayWithPermit
  args:
  - '0x7050a4eb'
  for:
  - action
  - what
- id: r3
  call: '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  fn: facetAddress(bytes4)(address)
  is: '0xf1e357a2645dad05fbfbc34ddf6c2d24b9f332b9'
  says: the diamond routes rollBorrowWithPermit
  args:
  - '0xa9b1f052'
  for:
  - action
  - what
- id: r4
  call: '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  fn: facetAddress(bytes4)(address)
  is: '0xf1e357a2645dad05fbfbc34ddf6c2d24b9f332b9'
  says: the diamond routes rollToAaveWithPermit
  args:
  - '0xafcc5a8a'
  for:
  - action
  - what
- id: r5
  call: '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  fn: facetAddress(bytes4)(address)
  is: '0xf1e357a2645dad05fbfbc34ddf6c2d24b9f332b9'
  says: the diamond routes forceCancelRollBorrowWithPermit
  args:
  - '0x5597bf6f'
  for:
  - action
  - what
- id: r6
  call: '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  fn: facetAddress(bytes4)(address)
  is: '0x10a73b16f6cd03931484b4ae69fedc55e868d295'
  says: the diamond routes redeemWithPermit
  args:
  - '0xda1e3fa8'
  for:
  - action
  - what
- id: r7
  call: '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  fn: facetAddress(bytes4)(address)
  is: '0xf1e357a2645dad05fbfbc34ddf6c2d24b9f332b9'
  says: the diamond routes removeCollateral
  args:
  - '0x753d84e5'
  for:
  - action
  - what
- id: r8
  call: '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  fn: facetAddress(bytes4)(address)
  is: '0xf1e357a2645dad05fbfbc34ddf6c2d24b9f332b9'
  says: the diamond routes repay
  args:
  - '0xa586e12a'
  for:
  - action
  - what
- id: r9
  call: '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  fn: facetAddress(bytes4)(address)
  is: '0xf1e357a2645dad05fbfbc34ddf6c2d24b9f332b9'
  says: the diamond routes rollBorrow
  args:
  - '0xaa0e9f71'
  for:
  - action
  - what
- id: r10
  call: '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  fn: facetAddress(bytes4)(address)
  is: '0xf1e357a2645dad05fbfbc34ddf6c2d24b9f332b9'
  says: the diamond routes rollToAave
  args:
  - '0x1138757d'
  for:
  - action
  - what
- id: r11
  call: '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  fn: facetAddress(bytes4)(address)
  is: '0xf1e357a2645dad05fbfbc34ddf6c2d24b9f332b9'
  says: the diamond routes forceCancelRollBorrow
  args:
  - '0x756d39b4'
  for:
  - action
  - what
- id: r12
  call: '0x09e01425780094a9754b2bd8a3298f73ce837cf9'
  fn: facetAddress(bytes4)(address)
  is: '0x10a73b16f6cd03931484b4ae69fedc55e868d295'
  says: the diamond routes redeem
  args:
  - '0x1d665c16'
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
- who: r-09e01425-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ''ZkTrueUp: accounts with real code lose permit shortcuts, not the direct calls''. ZkTrueUp has
    seven WithPermit shortcuts (withdraw, removeCollateral, repay, rollBorrow, rollToAave, forceCancelRollBorrow,
    redeem), each beside a direct function. The verified withdrawal permit is ECDSA only: an account with real code
    keeps withdraw; an EIP-7702 delegation keeps working. Tell users whose accounts take real code to call the direct
    functions instead of the seven WithPermit ones. INFORMATIONAL PQ-19 (candidate), moved from the old INFORMATIONAL
    entry. Refuter agreed.'
related: []
---

## What happens

ZkTrueUp has seven WithPermit shortcuts (withdraw, removeCollateral, repay, rollBorrow, rollToAave, forceCancelRollBorrow, redeem), each beside a direct function. The verified withdrawal permit is ECDSA only: an account with real code keeps withdraw; an EIP-7702 delegation keeps working.

## Evidence

- [withdrawWithPermit](https://etherscan.io/address/0x8d0fc76595e42f38c771ecee627da5654ca2e75a#code) checks the permit with ECDSA.recover; withdraw accepts the account itself as caller.

## Reviewer notes

### Mechanism

The diamond routes withdrawWithPermit and withdraw to AccountFacet. withdrawWithPermit (lines 84-100) calls validatePermitAndIncreaseNonce, which calls Signature.verifySignature: ECDSA.recover over the EIP-712 digest must equal accountAddr. withdraw (73-79) needs the caller to be accountAddr or a delegatee (AccountLib 280-288).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in the permit: verifySignature has none (Signature.sol 30-34).

### Questions

- The six other WithPermit functions run in unverified facets (0xf1e357a2645dad05fbfbc34ddf6c2d24b9f332b9, 0x10a73b16f6cd03931484b4ae69fedc55e868d295): do they recover the account's signature with ECDSA only, and does each direct twin accept the account itself as caller?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
