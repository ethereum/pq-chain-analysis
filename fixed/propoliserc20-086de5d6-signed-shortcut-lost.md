---
id: propoliserc20-086de5d6-signed-shortcut-lost
format: 2
title: Signed permits and transfers stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves its account to real code, and that holder keeps the direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  name: PropolisERC20
  code: verified
  code_url: https://etherscan.io/address/0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permits and signed transfers stop once their accounts take real code; approve, transfer
  and delegate still work.
evidence_level: source
checks:
- id: ecrecover
  source: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  file: contracts/lib/ECDSA.sol
  line: 93
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover-zero
  source: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  file: contracts/lib/ECDSA.sol
  line: 94
  has: require(signer != address(0), "invalid signature");
  says: an empty recovery reverts the call
  for:
  - what
- id: derive
  source: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  file: contracts/token/WhitelabelERC20.sol
  line: 1595
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: every signed function derives its signer through ECDSA.recover
  for:
  - evidence-1
- id: permit-eq
  source: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  file: contracts/token/WhitelabelERC20.sol
  line: 1429
  has: require(signer == _owner, "invalid signature");
  says: permit requires the recovered address to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: twa-eq
  source: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  file: contracts/token/WhitelabelERC20.sol
  line: 1492
  has: require(signer == _from, "invalid signature");
  says: transferWithAuthorization requires the recovered address to be the payer
  for:
  - action
  - evidence-1
  - what
- id: rwa-eq
  source: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  file: contracts/token/WhitelabelERC20.sol
  line: 1539
  has: require(signer == _from, "invalid signature");
  says: receiveWithAuthorization requires the recovered address to be the payer
  for:
  - evidence-1
- id: deleg-sig
  source: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  file: contracts/token/WhitelabelERC20.sol
  line: 1816
  has: __delegate(signer, _to);
  says: delegateWithAuthorization delegates the recovered signer's votes
  for:
  - what
- id: approve
  source: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  file: contracts/token/WhitelabelERC20.sol
  lines:
  - 1100
  - 1102
  has: __approve(msg.sender, _spender, _value);
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unsafe
  source: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  file: contracts/token/WhitelabelERC20.sol
  lines:
  - 983
  - 985
  has: __transferFrom(msg.sender, _from, _to, _value);
  says: unsafeTransferFrom moves the caller's tokens through the same internal transfer as the signed paths
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  file: contracts/token/WhitelabelERC20.sol
  line: 1752
  has: function delegate(address _to) public {
  says: delegate lets the caller delegate its votes directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: f-permit
  source: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  file: contracts/token/WhitelabelERC20.sol
  line: 357
  has: uint32 public constant FEATURE_EIP2612_PERMITS = 0x0000_0200;
  says: permits are feature bit 0x200
  for:
  - evidence-3
- id: f-twa
  source: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  file: contracts/token/WhitelabelERC20.sol
  line: 365
  has: uint32 public constant FEATURE_EIP3009_TRANSFERS = 0x0000_0400;
  says: signed transfers are feature bit 0x400
  for:
  - evidence-3
- id: f-rwa
  source: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  file: contracts/token/WhitelabelERC20.sol
  line: 373
  has: uint32 public constant FEATURE_EIP3009_RECEPTIONS = 0x0000_0800;
  says: signed receptions are feature bit 0x800
  for:
  - evidence-3
- id: f-deleg
  source: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  file: contracts/token/WhitelabelERC20.sol
  line: 335
  has: uint32 public constant FEATURE_DELEGATIONS_ON_BEHALF = 0x0000_0040;
  says: signed delegations are feature bit 0x40
  for:
  - evidence-3
- id: update-features
  source: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  file: contracts/utils/AccessControl.sol
  lines:
  - 142
  - 144
  has: updateRole(address(this), _mask);
  says: updateFeatures rewrites the features mask through updateRole
  for:
  - evidence-3
- id: acm-guard
  source: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  file: contracts/utils/AccessControl.sol
  line: 181
  has: require(isSenderInRole(ROLE_ACCESS_MANAGER), "access denied");
  says: only an account with ROLE_ACCESS_MANAGER can change roles or features
  for:
  - evidence-3
- id: features
  call: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  fn: features()(uint256)
  is: '65535'
  says: every feature bit up to 0x8000 is set at the block, including all four signed paths and transfers
  for:
  - evidence-3
  - what
- id: role-deployer
  call: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  fn: getRole(address)(uint256)
  args:
  - '0x03bfceba2a7a2e2c195cc55515457990565f24ba'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the deployer address holds every permission at the block, ROLE_ACCESS_MANAGER included
  for:
  - evidence-3
- id: no1271
  bytecode: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe'
  has: 2c4d74fc
  absent: true
  says: nor its one-bit-shifted form
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-086de5d6, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PropolisERC20: permit, signed transfers and signed delegation recover with ecrecover only, each
    with a direct twin; the features mask is 65535 (all on) and the deployer holds the role that changes it. PQ-19
    migration notice, INFORMATIONAL (was LOW), impact liveness. Refuter agreed; no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed paths go through __deriveSigner (ECDSA.recover) and must equal the holder, each with a direct twin; features mask read as all on"
  claims: "987d78721102b16ad18b2bd6ce5b2139a0d4f0c16c9951c8ccf9ef49b58ec274"
related: []
---

## What happens

This token lets a holder approve, transfer and delegate votes either by an ECDSA signature or by a direct call, and every signed path is switched on at the block. A holder whose account takes real code loses the signed paths and keeps the direct calls; an EIP-7702 delegation keeps signing.

## Evidence

- [Permit and the signed transfers](https://etherscan.io/address/0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe#code) use plain ecrecover and require the holder's address; no ERC-1271 check.
- [approve, unsafeTransferFrom and delegate](https://etherscan.io/address/0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe#code) do the same acts by a direct call from the holder.
- The [features mask](https://etherscan.io/address/0x086de5d611cd3ab409dc32bf0f6e1a7e175810fe#readContract) is 65535, all signed paths on; the deployer still holds every permission and can change it.

## Reviewer notes

### Mechanism

permit (WhitelabelERC20.sol 1420-1434), transferWithAuthorization (1474-1501), receiveWithAuthorization (1521-1549), cancelAuthorization (1562-1577) and delegateWithAuthorization (1802-1817) all go through __deriveSigner (1587-1602), which calls ECDSA.recover (ECDSA.sol 71-97): plain ecrecover, reverting on a zero result. The first four require the recovered address to equal the holder named in the call; delegateWithAuthorization delegates the signer's own votes. Each is gated by a bit of the features mask (permits 0x200, transfers 0x400, receptions 0x800, delegations on behalf 0x40), and the signed transfers also need FEATURE_TRANSFERS (0x1) in __transferFrom, because the signer is the sender. The mask lives in userRoles[this] and changes through updateFeatures, which needs ROLE_ACCESS_MANAGER; the constructor gives the deployer every permission and mints the whole supply to it. Direct twins: approve (no feature bit), unsafeTransferFrom or transfer (FEATURE_TRANSFERS), delegate (FEATURE_DELEGATIONS).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the source has no isValidSignature, and the runtime code has neither 0x1626ba7e nor its one-bit-shifted form 0x2c4d74fc.
- Ruled out: a lost act with no twin: cancelAuthorization has no direct twin, but once the holder's account takes real code its outstanding authorizations no longer recover either, so nothing is left to cancel.
- Ruled out: a proxy or an unused implementation: the address is not a proxy, and its constructor set the features and minted the supply at this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
