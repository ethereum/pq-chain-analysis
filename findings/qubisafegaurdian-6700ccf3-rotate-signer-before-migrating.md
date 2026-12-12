---
id: qubisafegaurdian-6700ccf3-rotate-signer-before-migrating
format: 2
title: QubiSafeGaurdian signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner, the same account, can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6700ccf3cb8bd0b59664467244279777e775cb5c'
  name: QubiSafeGaurdian
  code: verified
  code_url: https://etherscan.io/address/0x68c8b2ebf80929fb56e60f9598fa59e529b6c41a#code
  proxy_of: '0x68c8b2ebf80929fb56e60f9598fa59e529b6c41a'
  copies: 2
  family: 473abac7ae1bcbece8868793c3b6b958
  upgradeable: 'yes'
  admin: '0xabb4e04385573f9ac7b11e1d6d60b97d5a037f84'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setAdminSigner before moving the signer and owner account 0xabb4…7f84 to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x68c8b2ebf80929fb56e60f9598fa59e529b6c41a'
  file: contracts/QubiSafeGaurdian.sol
  line: 412
  has: address recovered = digest.recover(signature);
  says: the payload signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x68c8b2ebf80929fb56e60f9598fa59e529b6c41a'
  file: contracts/QubiSafeGaurdian.sol
  lines:
  - 413
  - 415
  has: if (recovered != adminSigner) {
  says: the call reverts unless the recovered address equals the stored adminSigner
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x68c8b2ebf80929fb56e60f9598fa59e529b6c41a'
  file: contracts/QubiSafeGaurdian.sol
  lines:
  - 230
  - 238
  has: _enforceCapsAndTransfer(payload.recipient, payload.token, payload.amount, true);
  says: after the signature check, the amount is paid at once or queued
  for:
  - what
- id: rotate
  source: '0x68c8b2ebf80929fb56e60f9598fa59e529b6c41a'
  file: contracts/QubiSafeGaurdian.sol
  lines:
  - 308
  - 313
  has: adminSigner = newAdminSigner;
  says: setAdminSigner, owner only, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0x68c8b2ebf80929fb56e60f9598fa59e529b6c41a'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 56
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: the owner check compares the caller only, so an owner account with code can still call
  for:
  - what
- id: zero
  source: '0x68c8b2ebf80929fb56e60f9598fa59e529b6c41a'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: a zero recovery is turned into the InvalidSignature error
  for:
  - what
- id: zero-revert
  source: '0x68c8b2ebf80929fb56e60f9598fa59e529b6c41a'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'that error reverts with ''ECDSA: invalid signature'''
  for:
  - what
- id: signer
  call: '0x6700ccf3cb8bd0b59664467244279777e775cb5c'
  fn: adminSigner()(address)
  is: '0xabb4e04385573f9ac7b11e1d6d60b97d5a037f84'
  says: the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x6700ccf3cb8bd0b59664467244279777e775cb5c'
  fn: owner()(address)
  is: '0xabb4e04385573f9ac7b11e1d6d60b97d5a037f84'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: moderator
  call: '0x6700ccf3cb8bd0b59664467244279777e775cb5c'
  fn: moderator()(address)
  is: '0xabb4e04385573f9ac7b11e1d6d60b97d5a037f84'
  says: the moderator is the same account
  for:
  - evidence-2
- id: eoa
  code: '0xabb4e04385573f9ac7b11e1d6d60b97d5a037f84'
  is: empty
  says: the signer and owner account has no code
  for:
  - action
  - evidence-2
- id: paused
  call: '0x6700ccf3cb8bd0b59664467244279777e775cb5c'
  fn: paused()(bool)
  is: false
  says: withdrawals are not paused
  for:
  - evidence-3
- id: allow
  call: '0x6700ccf3cb8bd0b59664467244279777e775cb5c'
  fn: tokenAllowlist(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: true
  says: USDT is allowlisted for payouts
  for:
  - evidence-3
- id: allow-tx
  tx: '0x989f15a20dbe9a520fb8b8a52a785eaa29c690e694c57915202de3ad0df787cd'
  to: '0x6700ccf3cb8bd0b59664467244279777e775cb5c'
  ok: true
  says: the owner's setTokenAllowlist call that allowlisted USDT
  for:
  - notes
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6700ccf3cb8bd0b59664467244279777e775cb5c'
  is: 0
  says: the contract holds no USDT
  for:
  - evidence-3
  - what
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6700ccf3cb8bd0b59664467244279777e775cb5c'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: never-paid
  storage: '0x6700ccf3cb8bd0b59664467244279777e775cb5c'
  slot: 309
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: '_globalDaily.lastReset, set on every payout, is zero: nothing was ever paid out'
  for:
  - evidence-3
  - what
- id: never-queued
  storage: '0x6700ccf3cb8bd0b59664467244279777e775cb5c'
  slot: 311
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: '_nextRequestId is still 1: no withdrawal was ever queued'
  for:
  - evidence-3
- id: init
  storage: '0x6700ccf3cb8bd0b59664467244279777e775cb5c'
  slot: 0
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized
  for:
  - notes
- id: owner-n0
  nonce: '0xabb4e04385573f9ac7b11e1d6d60b97d5a037f84'
  at: 23869825
  is: 3
  says: the owner account's nonce before block 23,869,826
  for:
  - notes
- id: owner-n1
  nonce: '0xabb4e04385573f9ac7b11e1d6d60b97d5a037f84'
  at: 23869826
  is: 4
  says: its last transaction is in block 23,869,826
  for:
  - notes
- id: owner-n2
  nonce: '0xabb4e04385573f9ac7b11e1d6d60b97d5a037f84'
  is: 4
  says: it has sent nothing since
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6700ccf3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: QubiSafeGaurdian UUPS proxy 0x6700: payouts only when an ECDSA signature recovers to the one
    stored adminSigner (''ECDSA: invalid signature'' on a zero recovery); no ERC-1271 and no unsigned payout, rescue
    or fallback (PQ-17, not PQ-19). The owner, signer and moderator is one account without code, which can setAdminSigner.
    Dormant: not paused and USDT allowlisted, but it holds 0 USDT and 0 ETH and has never paid out; no later copy
    found. whose empty. LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm the unpaused withdrawal path requires adminSigner ECDSA, owner rotation survives migration, and no withdrawals were paid or queued; no duplicate is listed."
  claims: "a6e05a46d50f54d0401838b250b3fbd295f046fe71855542b49147558dc16131"
related: []
---

## What happens

This payout contract pays users an allowlisted token on an ECDSA signature of its one stored signer, which is also its owner. If that account takes real code, payouts stop until it sets a new signer. It holds no USDT or ETH and has never paid out.

## Evidence

- [requestWithdrawal](https://etherscan.io/address/0x68c8b2ebf80929fb56e60f9598fa59e529b6c41a#code) recovers the payload signature with ECDSA and reverts unless it equals the stored adminSigner.
- The [owner](https://etherscan.io/address/0xabb4e04385573f9ac7b11e1d6d60b97d5a037f84), an account without code, is also signer and moderator; setAdminSigner lets it replace the signer.
- [This proxy](https://etherscan.io/address/0x6700ccf3cb8bd0b59664467244279777e775cb5c) is not paused, allowlists USDT, holds none, and has never paid out or queued a withdrawal.

## Reviewer notes

### Mechanism

The proxy runs QubiSafeGaurdian (UUPS). requestWithdrawal requires the caller to be the payload's recipient, an allowlisted token, an unexpired payload and an unused nonce, then _verifySignature hashes the payload, recovers it with OpenZeppelin ECDSA 4.9 and reverts InvalidSignature unless the result equals adminSigner (one stored address). Amounts up to perTxCap are paid at once; larger ones are queued for the moderator, and processApprovedRequests pays approved ones. Under EIP-8151 a signer account with real code recovers to zero, and ECDSA.recover reverts 'ECDSA: invalid signature', so no payload can be accepted; an EIP-7702 delegation keeps recovering. setAdminSigner (onlyOwner, a msg.sender check) replaces the signer, so the owner can rotate even after its own account takes code. At block 26,438,999 owner, adminSigner and moderator are the same account without code; the contract is not paused; USDT is allowlisted; it holds 0 USDT and 0 ETH. Storage slot 309 (_globalDaily.lastReset, set on every payout) is zero and slot 311 (_nextRequestId) is 1, so it has never paid out or queued a withdrawal. The owner account's nonce went from 3 to 4 at block 23,869,826 and is 4 at the block: it has sent nothing since.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature only compares the ECDSA recovery with adminSigner (lines 400-416).
- Ruled out: a direct call by the signer for the same payout: no function pays a user without a signed payload; the owner could only upgrade the implementation (_authorizeUpgrade, line 397).
- Ruled out: a rated rechecked-signature finding: the signer can void outstanding payloads without migrating by setting a new signer or pausing, and payloads carry an expiry (lines 223-225, 297-299, 308-313).
- Ruled out: an implementation that only proxies run: this row is the proxy itself, initialized (slot 0 is 1) and configured by its owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
