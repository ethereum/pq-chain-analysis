---
id: token-922a6ac0-signed-shortcut-lost
format: 2
title: Dirty Robot Seasons holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Relayed calls stop for a holder whose account takes real code; the same calls stay open by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x922a6ac0f4438bf84b816987a6bbfee82aa02073'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x922a6ac0f4438bf84b816987a6bbfee82aa02073#code
  copies: 1
  upgradeable: 'no'
  admin: '0x329542c7df6a5a59f278c68bd6318bbc82d93192'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Send transfers and approvals from the holder's own account instead of a relayed signature before moving
  that account to real code.
evidence_level: source
checks:
- id: name
  call: '0x922a6ac0f4438bf84b816987a6bbfee82aa02073'
  fn: name()(string)
  is: Dirty Robot Seasons
  says: the contract is named Dirty Robot Seasons
  for:
  - what
- id: relay
  source: '0x922a6ac0f4438bf84b816987a6bbfee82aa02073'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 61
  has: address(this).call(
  says: a verified relayed call is run as a call to the contract itself
  for:
  - what
- id: cmp
  source: '0x922a6ac0f4438bf84b816987a6bbfee82aa02073'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 99
  has: signer ==
  says: the named user must equal the address ecrecover returns, with no ERC-1271 branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x922a6ac0f4438bf84b816987a6bbfee82aa02073'
  file: '@openzeppelin/contracts/token/ERC721/ERC721.sol'
  line: 152
  has: function transferFrom(
  says: transferFrom is a public function a holder can call directly
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-922a6ac0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Dirty Robot Seasons holders whose accounts take real code lose relayed calls. A signed shortcut
    (permit, signed relay or vote) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19
    INFORMATIONAL (a migration notice), was LOW. Filed as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction.sol:97-99) is ecrecover-only; relay is ungated, _msgSender override (ERC721Tradable.sol:188) honours it, direct transferFrom/approve remain; PQ-19 fits."
  claims: "fc7912efc5607bdd531824878c141824aa8deeac29a2daf78859c453a625aa44"
related: []
---

## What happens

The Dirty Robot Seasons NFT contract runs a call for a holder when that holder's ECDSA signature recovers to the holder's address. A holder whose account takes real code stops passing that check; an EIP-7702 delegation keeps working. Transfers and approvals stay open by a direct call.

## Evidence

- [verify](https://etherscan.io/address/0x922a6ac0f4438bf84b816987a6bbfee82aa02073#code) requires the signer to equal the address that ecrecover returns.
- [transferFrom](https://etherscan.io/address/0x922a6ac0f4438bf84b816987a6bbfee82aa02073#code) is a public function in the token code.

## Reviewer notes

### Mechanism

executeMetaTransaction (NativeMetaTransaction.sol 33-67) builds a MetaTransaction for userAddress and calls verify, which returns signer == ecrecover(typed hash, v, r, s) (97-104). On a match it calls address(this) with the function data plus userAddress appended (61-63); msgSender() in ContentMixin reads that appended address when msg.sender is the contract. No ERC-1271 branch exists. transferFrom and approve (ERC721.sol) are public and use the caller directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: verify (lines 89-105) calls only ecrecover, and no file under contracts/ mentions isValidSignature.
- Ruled out: Closed path: the relay has no switch, pause or time guard in NativeMetaTransaction.sol lines 33-67.
- Ruled out: Transfers are locked until the sale end timestamp 1631026800 (Token.sol line 44); the block time at 26,438,999 is later, so it does not limit transfers now.
- Ruled out: Held assets and owner sweeps were not assessed; the card makes no claim about them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
