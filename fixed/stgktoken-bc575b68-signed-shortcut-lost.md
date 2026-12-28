---
id: stgktoken-bc575b68-signed-shortcut-lost
format: 2
title: StGK token holders whose accounts take real code lose gasless permit
status: confirmed
severity: INFORMATIONAL
justification: Only permit breaks, and only for a holder that moves to real code; approve keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc575b6804c33e68e0611eb32356462d11f7e145'
  name: StGKToken
  code: verified
  code_url: https://etherscan.io/address/0xbc575b6804c33e68e0611eb32356462d11f7e145#code
  copies: 2
  family: 46d2bb1b16aa5163427512cdfd6f6531
  upgradeable: 'no'
  admin: '0xe61972a9a3728d72b0bb22fe4cb8ecbd37407968'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xbc575b6804c33e68e0611eb32356462d11f7e145'
  file: StGKToken.sol
  lines:
  - 4289
  - 4294
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xbc575b6804c33e68e0611eb32356462d11f7e145'
  file: StGKToken.sol
  lines:
  - 426
  - 430
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xbc575b6804c33e68e0611eb32356462d11f7e145'
  file: StGKToken.sol
  lines:
  - 4448
  - 4451
  has: function mint(address to, uint256 amount) public onlyOwner
  says: the owner can mint tokens
  for:
  - what
- id: supply
  call: '0xbc575b6804c33e68e0611eb32356462d11f7e145'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: owner
  call: '0xbc575b6804c33e68e0611eb32356462d11f7e145'
  fn: owner()(address)
  is: '0xe61972a9a3728d72b0bb22fe4cb8ecbd37407968'
  says: the owner at the block
  for:
  - what
- id: owner-eoa
  nonce: '0xe61972a9a3728d72b0bb22fe4cb8ecbd37407968'
  min: 1
  says: the owner is a live account that has sent transactions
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
- who: r-bc575b68, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: permit is ECDSA-only and approve stays open; no supply yet, the live owner can
    mint'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only and approve stays open; no supply, but the live owner can mint: PQ-19, INFORMATIONAL."
  claims: "7f01fb99207efe3bb0cc96ab2bd58afd0bf6aabae042cbc5fd0f9bab4ce10dc1"
related: []
---

## What happens

StGKToken lets a holder set an allowance by a signed permit, which it checks with ECDSA, or by calling approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. No tokens exist yet; the owner can mint.

## Evidence

- [permit](https://etherscan.io/address/0xbc575b6804c33e68e0611eb32356462d11f7e145#code) recovers the signer with ECDSA and requires it to be the owner; approve needs no signature.

## Reviewer notes

### Mechanism

StGKToken is OpenZeppelin v5 ERC20 with Burnable, Pausable, Ownable and ERC20Permit. permit (lines 4272-4295) builds the EIP-712 hash, calls ECDSA.recover (line 4289, which calls ecrecover at line 1045) and reverts unless the recovered address equals owner, then sets the allowance. There is no ERC-1271 branch. approve (lines 426-430) sets the same allowance for msg.sender with no signature. At the block totalSupply is 0, the token is not paused, and owner() is an account without code that has sent a transaction; mint (lines 4448-4451) is onlyOwner, so the owner can still create tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 4272-4295).
- Ruled out: a rated issue: ecrecover is called with all remaining gas through OpenZeppelin ECDSA, so nothing breaks with nobody migrating.
- Ruled out: path closed for good: supply is 0, but the owner is a live account and can mint, so the permit path can still be used.
- Ruled out: the earlier record's second address running this code: the dossier lists no copies and none could be named without logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
