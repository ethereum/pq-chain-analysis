---
id: xrunetoken-076377e2-signed-shortcut-lost
format: 2
title: xRuneToken holders whose accounts take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing is locked: a holder can still delegate by a direct call, and the token has no supply.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x076377e22e46f527efd0c180d78695f1a874c8f3'
  name: xRuneToken
  code: verified
  code_url: https://etherscan.io/address/0x076377e22e46f527efd0c180d78695f1a874c8f3#code
  copies: 2
  family: db02e20fcf36544559b2028b148c2ff0
  upgradeable: 'no'
  admin: '0xf49d88d575930f249b75fd37541dc71402dcdf71'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to delegate their votes by calling delegate directly.
evidence_level: source
checks:
- id: bysig
  source: '0x076377e22e46f527efd0c180d78695f1a874c8f3'
  file: browser/xRuneToken.sol
  lines:
  - 117
  - 121
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - action
  - evidence-1
  - what
- id: delegate
  source: '0x076377e22e46f527efd0c180d78695f1a874c8f3'
  file: browser/xRuneToken.sol
  lines:
  - 68
  - 70
  has: return _delegate(msg.sender, delegatee);
  says: delegate does the same act for the caller by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-only-owner
  source: '0x076377e22e46f527efd0c180d78695f1a874c8f3'
  file: browser/xRuneToken.sol
  line: 11
  has: function mint(address _to, uint256 _amount) public onlyOwner {
  says: only the token's owner can mint
  for:
  - evidence-2
- id: supply
  call: '0x076377e22e46f527efd0c180d78695f1a874c8f3'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: the token has no supply, so nobody holds votes
  for:
  - justification
  - what
- id: token-owner
  call: '0x076377e22e46f527efd0c180d78695f1a874c8f3'
  fn: owner()(address)
  args: []
  is: '0xf49d88d575930f249b75fd37541dc71402dcdf71'
  says: the token's owner, the only account that can mint, is the MasterChef
  for:
  - evidence-2
- id: minter
  call: '0xf49d88d575930f249b75fd37541dc71402dcdf71'
  fn: xrune()(address)
  args: []
  is: '0x076377e22e46f527efd0c180d78695f1a874c8f3'
  says: the token's owner is the MasterChef that mints this token
  for:
  - evidence-2
  - what
- id: pools
  call: '0xf49d88d575930f249b75fd37541dc71402dcdf71'
  fn: poolLength()(uint256)
  args: []
  is: 0
  says: the MasterChef has no reward pools, so nothing mints today
  for:
  - evidence-2
  - what
- id: mc-owner
  call: '0xf49d88d575930f249b75fd37541dc71402dcdf71'
  fn: owner()(address)
  args: []
  is: '0x73cebd05903bd1861860119675b33c01f67a733f'
  says: the MasterChef's owner, who can add a pool
  for:
  - evidence-2
- id: mc-owner-eoa
  code: '0x73cebd05903bd1861860119675b33c01f67a733f'
  is: empty
  says: the MasterChef's owner is an account without code, a live key
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-076377e2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-149, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: xRuneToken: delegateBySig accepts only ECDSA, beside a direct delegate: PQ-19, INFORMATIONAL. Zero
    supply at the block; the token''s owner is a MasterChef with no pools whose own owner is an account without
    code. Refuter agreed; after the card check the reader added a token owner() check and narrowed evidence-2.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (browser/xRuneToken.sol:117-121) is ECDSA-only beside delegate (68-70) doing _delegate for msg.sender; supply, owner, xrune, poolLength reads and owner nonce 889 hold"
  claims: "293da9d7f433b69d6e73001e7f6f703a2de0f5796f974f0145403d4e001a834e"
related: []
---

## What happens

xRuneToken lets a holder delegate its votes by a direct call or by an ECDSA-signed message. A holder whose account takes real code loses the signed way only; an EIP-7702 delegation keeps working. The token is dormant: it has no supply, and its minter has no reward pools.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x076377e22e46f527efd0c180d78695f1a874c8f3#code) recovers the signer with ecrecover and delegates for it; delegate does the same for the caller.
- The token's owner is the [MasterChef](https://etherscan.io/address/0xf49d88d575930f249b75fd37541dc71402dcdf71#code) that names it as its reward token; it has no reward pools, and its own owner is an account without code.

## Reviewer notes

### Mechanism

delegateBySig builds an EIP-712 digest of (delegatee, nonce, expiry), recovers the signatory with ecrecover, rejects the zero address, checks and bumps the signatory's nonce and the expiry, and calls _delegate(signatory, delegatee). delegate(delegatee) calls _delegate(msg.sender, delegatee), the same act by a direct call. Under EIP-8151 a holder whose account has real code recovers to nothing, so delegateBySig reverts for it; delegate still works. There is no ERC-1271 path. State at the block: totalSupply is 0. mint is onlyOwner; the owner is a MasterChef whose xrune() is this token, with poolLength 0. Its owner is an account without code that has sent transactions, and could add a pool; deposits would then mint the token. So the token is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch in delegateBySig: none (lines 81-122).
- Ruled out: a path closed for good: not shown; the token's owner is a MasterChef whose own owner is a live account without code.
- Ruled out: a rated issue: no fixed gas amount is given to the recovery (plain ecrecover), and no other party holds a signature checked later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
