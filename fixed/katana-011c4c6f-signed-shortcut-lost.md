---
id: katana-011c4c6f-signed-shortcut-lost
format: 2
title: Katana token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x011c4c6f3488db43fd40650bb3779c3c95c8ebe1'
  name: KATANA
  code: verified
  code_url: https://etherscan.io/address/0x011c4c6f3488db43fd40650bb3779c3c95c8ebe1#code
  copies: 2
  family: 154556b64521f72f85931ca71b1e4d36
  upgradeable: 'no'
  admin: '0x3e797c2ab86bc19255237edf3bda6e6d10d1a6ad'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve directly instead of signing a permit once their account takes real code.
evidence_level: source
checks:
- id: permitfn
  source: '0x011c4c6f3488db43fd40650bb3779c3c95c8ebe1'
  file: contracts/ERC404U16.sol
  line: 372
  has: function permit(
  says: the token has an EIP-2612 permit function
  for:
  - what
- id: recover
  source: '0x011c4c6f3488db43fd40650bb3779c3c95c8ebe1'
  file: contracts/ERC404U16.sol
  line: 394
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the Permit digest with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x011c4c6f3488db43fd40650bb3779c3c95c8ebe1'
  file: contracts/ERC404U16.sol
  line: 418
  has: if (recoveredAddress == address(0) || recoveredAddress != owner_) {
  says: permit reverts unless the recovered address is the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setallow
  source: '0x011c4c6f3488db43fd40650bb3779c3c95c8ebe1'
  file: contracts/ERC404U16.sol
  line: 422
  has: allowance[recoveredAddress][spender_] = value_;
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0x011c4c6f3488db43fd40650bb3779c3c95c8ebe1'
  file: contracts/ERC404U16.sol
  lines:
  - 204
  - 214
  has: allowance[msg.sender][spender_] = value_;
  says: erc20Approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x011c4c6f3488db43fd40650bb3779c3c95c8ebe1'
  fn: totalSupply()(uint256)
  args: []
  is: '3333000000000000000000'
  says: the total supply is 3,333 tokens at the block
  for:
  - what
- id: ownerbal
  call: '0x011c4c6f3488db43fd40650bb3779c3c95c8ebe1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3e797c2ab86bc19255237edf3bda6e6d10d1a6ad'
  is: '3333000000000000000000'
  says: the owner's account holds the whole supply at the block
  for:
  - what
- id: owner
  call: '0x011c4c6f3488db43fd40650bb3779c3c95c8ebe1'
  fn: owner()(address)
  args: []
  is: '0x3e797c2ab86bc19255237edf3bda6e6d10d1a6ad'
  says: the owner at the block is 0x3e79…a6ad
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
- who: r-011c4c6f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KATANA, an ERC-404 token: permit recovers with ecrecover and requires the holder (lines 394,
    418), no ERC-1271 path; a holder whose account takes real code loses permit but keeps approve and erc20Approve
    (lines 204-214). A migration notice, PQ-19 INFORMATIONAL (was LOW). The owner, a live account, holds all 3,333
    tokens. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires owner_ (ERC404U16.sol:394,418); erc20Approve (204-219) sets the caller's allowance directly; node: owner has no code, supply all held by owner"
  claims: "5d9b3df16b7ef0f6464272fa0a692db800806a4b9a1edacd093ca3d24b6b0fda"
related: []
---

## What happens

The Katana token lets a holder grant an allowance by a permit signature, recovered with ECDSA and matched to the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open. At the block, the owner holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0x011c4c6f3488db43fd40650bb3779c3c95c8ebe1#code) recovers the signer with ecrecover and reverts unless it equals the holder.
- [erc20Approve](https://etherscan.io/address/0x011c4c6f3488db43fd40650bb3779c3c95c8ebe1#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC404U16.sol, lines 372-425) checks the deadline, builds the EIP-712 Permit digest, recovers it with ecrecover (line 394), reverts unless the recovered address is nonzero and equals owner_ (line 418), and writes allowance[owner_][spender_] (line 422). Under EIP-8151 the recovery returns nothing for an owner_ whose account has real code, so the check fails. approve and erc20Approve (lines 204-219) set allowance[msg.sender][spender_] with no signature, so the holder keeps the same act by a direct call. At block 26,438,999 the total supply is 3,333 tokens and balanceOf(owner) equals it; the owner is an account with no code; erc721TotalSupply and minted are 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 394-420).
- Ruled out: a rated issue: no gas amount is fixed for the recovery (plain ecrecover), and no signature another party holds is checked later; a permit is used once, at its own transaction.
- Ruled out: an unused implementation: the address is not a proxy and holds the token's own state (total supply 3,333 tokens at the block).
- Ruled out: copies: the row reports one more address running this code; the dossier lists none, so it is not reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
