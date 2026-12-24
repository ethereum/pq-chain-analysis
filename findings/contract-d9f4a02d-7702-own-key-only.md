---
id: contract-d9f4a02d-7702-own-key-only
format: 2
title: Delegated account accepts only its own key; real code would lock its ETH
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9f4a02d1bb064c31dc89702d97b2a30c08139c5'
  code: verified
  code_url: https://etherscan.io/address/0x000066a00056cd44008768e2af00696e19a30084#code
  copies: 2226
  family: '0x7f87c17ca556c8c1787eabc5f4ce4f55ecaf023e53b94f5e651ce8bbc9828129'
value:
  usd: 212
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the ETH out, before giving this account real code.
evidence_level: source
checks:
- id: self
  source: '0x000066a00056cd44008768e2af00696e19a30084'
  file: src/TKGasStation/TKGasDelegate.sol
  line: 347
  has: return ECDSA.recoverCalldata(_hash, _signature) == address(this);
  says: a signature counts only if it recovers to the account itself
  for:
  - evidence-1
  - justification
  - what
- id: require
  source: '0x000066a00056cd44008768e2af00696e19a30084'
  file: src/TKGasStation/TKGasDelegate.sol
  lines:
  - 340
  - 343
  has: revert NotSelf();
  says: signed paths revert when the signature is not the account's own
  for:
  - evidence-1
  - what
- id: deleg
  code: '0xd9f4a02d1bb064c31dc89702d97b2a30c08139c5'
  is: delegation
  target: '0x000066a00056cd44008768e2af00696e19a30084'
  says: the account is an EIP-7702 delegation to TKGasDelegate
  for:
  - action
  - justification
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd9f4a02d1bb064c31dc89702d97b2a30c08139c5'
  is: '117631577073612000'
  says: the account holds about 0.118 ETH
  for:
  - action
  - what
  - whose
- id: nonce
  call: '0xd9f4a02d1bb064c31dc89702d97b2a30c08139c5'
  fn: nonce()(uint128)
  is: '2'
  says: two signed executions used at the block
  for:
  - what
- id: nonceold
  call: '0xd9f4a02d1bb064c31dc89702d97b2a30c08139c5'
  fn: nonce()(uint128)
  is: '2'
  at: 25000000
  says: the same count at block 25,000,000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d9f4a02d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EIP-7702 account delegating to Turnkey''s TKGasDelegate, whose signed paths accept a signature
    only when it recovers to the account itself (its isValidSignature uses the same check). Only if the account
    took this logic as real code would no signature count and its ETH stay stuck: a migration notice (PQ-20, impact
    funds-locked by the owner''s rule for this pattern), re-rated from the old LOW to INFORMATIONAL. The account
    is idle (signed nonce 2 at blocks 25,000,000 and 26,438,999, both checked). This account only, not the other
    2,228. The refuter agreed. Read by the reader against the sheet; no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every signed path (execute*, session*, burn*, fallback) reaches _validateSignature, recover == address(this) (TKGasDelegate.sol:347); node shows the 7702 delegation, 0.118 ETH, nonce 2"
  claims: "bd6bb8a0e7a684ebd1cfa09cc50669b890b5742cdf8d21816a766efb8311517c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every signed path goes through _requireSelf/_validateSignature, recover == address(this) (TKGasDelegate.sol:340-347); node shows the delegation, 0.118 ETH and signed nonce 2 at both blocks"
  claims: "59274239ee51b950e324ac5930689e871e1490eb97b9f8dd7c24ccd3294e09fd"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 36 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "b4a1df75e35b8dcf25e9c555db455b1be686a46b348c75fc21711fbab32ad7b5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 2,226, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "9a2785dbf625450cd8eefd4ac4e2e7e6c719a65deb01de1fd34579fcaf6490cb"
related: []
---

## What happens

This account delegates to Turnkey's gas delegate, which runs a signed call only when the signature recovers to the account itself. If the account took this logic as real code, no signature would count and its ETH would be stuck. Its signed nonce has been 2 since block 25,000,000.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x000066a00056cd44008768e2af00696e19a30084#code) accepts a signature only if it recovers to address(this).

## Reviewer notes

### Mechanism

The account (code 0xef0100 + 0x000066a0...0084) is an EIP-7702 delegation to TKGasDelegate. Every signed path (execute*, executeSession*, burnNonce/burnSessionCounter with a signature) goes through _requireSelf -> _validateSignature, which returns ECDSA.recoverCalldata(hash, sig) == address(this) (lines 340-348). isValidSignature uses the same test. Unsigned burnNonce/burnSessionCounter require msg.sender == address(this) == tx.origin, which an account with real code cannot satisfy (EIP-3607). Under EIP-8151 the delegation still recovers; with real code the recovery returns nothing and every signed path reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 2,229 addresses run this code.
- Ruled out: an ERC-1271 or second-key path: _validateSignature compares only with address(this) (line 347).
- Ruled out: a replay failing under EIP-8151 alone: the family's replay 0x3373461d… passes under eip8151 and fails only under eip8151_self_real_code.
- Ruled out: 2,225 other accounts delegate to the same code; each has its own state and holdings.
- Copies (#3670): 2,226 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 2,229 -> 36, in use (#3670).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 36 -> 2,226, every account on the delegate at the block (#4188).
