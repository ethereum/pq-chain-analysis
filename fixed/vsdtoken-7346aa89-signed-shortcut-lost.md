---
id: vsdtoken-7346aa89-signed-shortcut-lost
format: 2
title: vsdCRV permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7346aa8959fb138787bf9a579b4d86098a3834fc'
  name: vsdToken
  code: verified
  code_url: https://etherscan.io/address/0x7346aa8959fb138787bf9a579b4d86098a3834fc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code, and to call approve directly instead.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x7346aa8959fb138787bf9a579b4d86098a3834fc'
  file: vsdToken.sol
  lines:
  - 377
  - 385
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit calls the ecrecover precompile and reverts unless the recovered address equals owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x7346aa8959fb138787bf9a579b4d86098a3834fc'
  file: vsdToken.sol
  lines:
  - 343
  - 347
  has: if gt(timestamp(), deadline) {
  says: permit reverts when the block timestamp is past the deadline
  for:
  - what
- id: approve
  source: '0x7346aa8959fb138787bf9a579b4d86098a3834fc'
  file: vsdToken.sol
  lines:
  - 198
  - 210
  has: mstore(0x00, caller())
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: author
  source: '0x7346aa8959fb138787bf9a579b4d86098a3834fc'
  file: vsdToken.sol
  lines:
  - 946
  - 950
  has: /// @author StakeDAO
  says: the verified source names StakeDAO as the author of vsdToken
  for:
  - what
- id: name
  call: '0x7346aa8959fb138787bf9a579b4d86098a3834fc'
  fn: name()(string)
  is: Vote Boosted sdCRV
  says: name returns Vote Boosted sdCRV
  for:
  - what
- id: supply
  call: '0x7346aa8959fb138787bf9a579b4d86098a3834fc'
  fn: totalSupply()(uint256)
  is: '0'
  says: totalSupply returns 0
  for:
  - what
- id: no-pause
  selector: '0x7346aa8959fb138787bf9a579b4d86098a3834fc'
  fn: pause()
  absent: true
  says: the runtime code has no pause() selector
  for:
  - what
- id: no-paused
  selector: '0x7346aa8959fb138787bf9a579b4d86098a3834fc'
  fn: paused()
  absent: true
  says: the runtime code has no paused() selector
  for:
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
- who: r-7346aa89, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: StakeDAO vsdToken permit ECDSA-only, approve open; supply 0. LOW -> INFORMATIONAL.
    Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vsdtoken-7346aa89-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "e9d07ad3a01c9b180fd7aa182fac7898593f4e9a9b086fc809ebd8c33b7eacef"
related: []
---

## What happens

This StakeDAO vsdCRV token lets a holder set an allowance by an ECDSA-signed permit or by calling approve. Nothing pauses permit; it checks only deadline and signature. Total supply is zero. A holder whose account takes real code loses permit and keeps approve; EIP-7702 delegations still work.

## Evidence

- [permit](https://etherscan.io/address/0x7346aa8959fb138787bf9a579b4d86098a3834fc#code) accepts only an ECDSA signature that recovers to the owner; approve needs none.

## Reviewer notes

### Mechanism

permit (vsdToken.sol, lines 329-397) reverts with PermitExpired when the block timestamp is past the deadline (line 344), builds the EIP-712 digest with the owner's nonce, calls the ecrecover precompile with all remaining gas (line 377) and reverts with InvalidPermit unless the returned address equals owner (line 383); then it sets the allowance. There is no ERC-1271 branch and no pause or role check on the path. approve (lines 198-210) sets the caller's own allowance with no signature, so the same act stays open by a direct call. vsdToken (lines 950-1119) mints on deposit, depositGauge and depositSdToken and burns on withdraw; its governance functions set the depositor and gauge only and touch neither permit nor approve. At the block name() is Vote Boosted sdCRV and totalSupply() is 0, so no holder has a balance to approve today; deposits stay open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: permit has none (lines 329-397).
- Ruled out: a fixed gas amount: the precompile call forwards gas() (line 377).
- Ruled out: a pause or role on permit: the code has no pause() or paused() selector, and onlyGovernance guards only setDepositor, setGauge and transferGovernance.
- Ruled out: a signature held and relied on later by another party: permit uses the signature in the same call.
- Ruled out: a proxy or upgrade path: the tool read no proxy slots and no delegatecall; the code is not upgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
