---
id: pendleaurawethankrethsyv2-7f531a70-signed-shortcut-lost
format: 2
title: Holders of this token whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f531a70a240fba0e40169e56eede1c6b7ef8463'
  name: PendleAuraWethAnkrethSYV2
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x7f531a70a240fba0e40169e56eede1c6b7ef8463#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x7f531a70a240fba0e40169e56eede1c6b7ef8463'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x7f531a70a240fba0e40169e56eede1c6b7ef8463'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x7f531a70a240fba0e40169e56eede1c6b7ef8463'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7f531a70a240fba0e40169e56eede1c6b7ef8463'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x7f531a70a240fba0e40169e56eede1c6b7ef8463'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 36
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x7f531a70a240fba0e40169e56eede1c6b7ef8463'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 53
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7f531a70a240fba0e40169e56eede1c6b7ef8463'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x7f531a70a240fba0e40169e56eede1c6b7ef8463'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 135
  - 139
  has: _approve(owner, spender, amount);
  says: approve sets the allowance of the caller itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-hook
  source: '0x7f531a70a240fba0e40169e56eede1c6b7ef8463'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 196
  - 200
  has: whenNotPaused
  says: the pause guards token transfers through the transfer hook
  for:
  - notes
- id: supply
  call: '0x7f531a70a240fba0e40169e56eede1c6b7ef8463'
  fn: totalSupply()(uint256)
  is: 317271577636821141
  says: the token has a positive supply at this address
  for:
  - what
- id: paused
  call: '0x7f531a70a240fba0e40169e56eede1c6b7ef8463'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - notes
- id: owner
  call: '0x7f531a70a240fba0e40169e56eede1c6b7ef8463'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: the owner is the address Pendle lists as its governanceProxy
  for:
  - project
- id: team
  ref: https://github.com/pendle-finance/pendle-core-v2-public/blob/82e69f0b2279c85f250a87cb0fe16a2b432ebb72/deployments/1-core.json#L21
  says: Pendle's own deployment list names this owner its governanceProxy
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7f531a70, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY (Aura WETH/ankrETH): permit is ECDSA only, beside approve for the caller; supply at
    the block, not paused. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter
    agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the holder, no ERC-1271 (recover, match, no-1271); approve direct (approve-body); team from Pendle's own deployment list and owner() (team, owner)"
  claims: "85e69ba8b085fb6d711e7d111cbdf2fc06489fc2d2f85625d4fab5f732ec2d2a"
related: []
---

## What happens

This token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x7f531a70a240fba0e40169e56eede1c6b7ef8463#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x7f531a70a240fba0e40169e56eede1c6b7ef8463#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 36-57) checks the deadline, builds the EIP-712 digest with the holder's nonce, recovers the signer with ECDSA.recover on line 53 and requires it to equal the holder on line 54 before _approve sets the allowance. approve (PendleERC20.sol, line 135) sets the caller's own allowance. Neither isValidSignature selector is in the code, so a holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The pause in SYBase guards token transfers through _beforeTokenTransfer (SYBase.sol, lines 196-200), not _approve, so it does not close permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and permit's source has no such branch.
- Ruled out: another signed function: no function in the verified source recovers a signature except permit and the ECDSA library it calls; OpenZeppelin's draft-ERC20Permit is imported but not inherited.
- Ruled out: a second approve body: PendleERC20 derives from Context, IERC20 and IERC20Metadata only, so its approve (line 135) is the one that runs.
- Ruled out: an implementation used only by proxies: the address is not a proxy and its constructor runs the initializer; totalSupply() at the block is 317,271,577,636,821,141 base units, so the token is in use here.
- Ruled out: a pause closing permit: paused() at the block is false, and the owner can pause transfers; the pause guards transfers only (SYBase.sol, lines 196-200), not permit or approve.
- Ruled out: the owner is Pendle's governanceProxy by Pendle's own deployment list; it can pause transfers but has no function that replaces permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
