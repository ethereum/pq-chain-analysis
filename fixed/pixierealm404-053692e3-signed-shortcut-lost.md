---
id: pixierealm404-053692e3-signed-shortcut-lost
format: 2
title: PIXIE holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses signed approvals; approving directly still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x053692e3e32a6c10160a2960a1793613b530369c'
  name: PixieRealm404
  code: verified
  code_url: https://etherscan.io/address/0x053692e3e32a6c10160a2960a1793613b530369c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf9211b7e2285cfb2acae6693fc465fdcf77a8d86'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell PIXIE holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x053692e3e32a6c10160a2960a1793613b530369c'
  file: src/ERC404.sol
  line: 392
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer of the permit with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x053692e3e32a6c10160a2960a1793613b530369c'
  file: src/ERC404.sol
  line: 416
  has: if (recoveredAddress == address(0) || recoveredAddress != owner_) {
  says: the recovered address must equal the token owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x053692e3e32a6c10160a2960a1793613b530369c'
  file: src/ERC404.sol
  line: 208
  has: allowance[msg.sender][spender_] = value_;
  says: erc20Approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x053692e3e32a6c10160a2960a1793613b530369c'
  file: src/ERC404.sol
  lines:
  - 377
  - 378
  has: revert PermitDeadlineExpired();
  says: permit's time guard is the deadline in each signed permit
  for:
  - what
- id: no-1271
  bytecode: '0x053692e3e32a6c10160a2960a1793613b530369c'
  has: 1626ba7e
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: token-name
  call: '0x053692e3e32a6c10160a2960a1793613b530369c'
  fn: name()(string)
  is: Pixie Realm
  says: the token's name on chain is Pixie Realm
  for:
  - what
- id: token-symbol
  call: '0x053692e3e32a6c10160a2960a1793613b530369c'
  fn: symbol()(string)
  is: PIXIE
  says: the token's symbol on chain is PIXIE
  for:
  - action
- id: no-pause
  selector: '0x053692e3e32a6c10160a2960a1793613b530369c'
  fn: pause()
  absent: true
  says: the contract has no pause function
  for:
  - what
- id: no-paused
  selector: '0x053692e3e32a6c10160a2960a1793613b530369c'
  fn: paused()
  absent: true
  says: the contract has no paused flag
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-053692e3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pixie Realm (PIXIE) token: the EIP-2612 permit accepts only ECDSA, no ERC-1271; a holder whose account
    takes real code loses permit and keeps approve and erc20Approve. INFORMATIONAL PQ-19; live (no pause; only each
    signature''s deadline). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner_ (src/ERC404.sol:392,416), no 1271; erc20Approve sets allowance[msg.sender] (208); live, only signed deadline guards it"
  claims: "a15df0573d0faf787e4095404b0cfc1c105d3d04279eb99e5419caab39a93049"
related: []
---

## What happens

The Pixie Realm token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. Permit is live: it has no pause, only each signature's own deadline.

## Evidence

- [permit](https://etherscan.io/address/0x053692e3e32a6c10160a2960a1793613b530369c#code) recovers the signer with ecrecover and requires it to equal the owner; erc20Approve sets the caller's own allowance.

## Reviewer notes

### Mechanism

permit (src/ERC404.sol, lines 368-424) checks the deadline (377-379), refuses values in the ERC-721 id range and the zero spender, recovers the signer with ecrecover (392) and requires it to be non-zero and equal to owner_ (416), then sets allowance[owner_][spender_] (420). There is no ERC-1271 branch. erc20Approve (199-213), also reached through approve, sets allowance[msg.sender][spender_] from a direct call. The contract has no pause flag; the only per-call guard on permit is the signed deadline, which has no setter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a pause or switch that closes permit: no pause() or paused() selector; owner functions are setERC721TransferExempt and setBaseURI only.
- Ruled out: a fixed gas amount for the recovery: the Solidity ecrecover call forwards the available gas; no replay is listed for this code.
- Ruled out: a signature held by another party and checked later: a permit is used in the same call that sets the allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
