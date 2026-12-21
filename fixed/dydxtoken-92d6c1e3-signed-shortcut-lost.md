---
id: dydxtoken-92d6c1e3-signed-shortcut-lost
format: 2
title: DYDX permit and signed delegation stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses them; approve and delegate stay open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92d6c1e31e14520e676a687f0a93788b716beff5'
  name: DydxToken
  project: dydx
  code: verified
  code_url: https://etherscan.io/address/0x92d6c1e31e14520e676a687f0a93788b716beff5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x64c7d40c07efabec2aafdc243bf59eaf2195c6dc'
value:
  usd: 2214
  basis: held
activity:
  txs_90d: 6242
impact: liveness
action: Tell DYDX holders whose accounts take real code to call approve and delegate directly; an EIP-7702 delegation
  keeps the signed paths.
evidence_level: source
checks:
- id: name
  call: '0x92d6c1e31e14520e676a687f0a93788b716beff5'
  fn: name()(string)
  is: dYdX
  says: the token is dYdX
  for:
  - what
- id: symbol
  call: '0x92d6c1e31e14520e676a687f0a93788b716beff5'
  fn: symbol()(string)
  is: DYDX
  says: its symbol is DYDX
  for:
  - notes
- id: supply
  call: '0x92d6c1e31e14520e676a687f0a93788b716beff5'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: 1,000,000,000 DYDX are outstanding
  for:
  - notes
- id: restrict
  call: '0x92d6c1e31e14520e676a687f0a93788b716beff5'
  fn: _transfersRestrictedBefore()(uint256)
  is: '1631113200'
  says: transfers have been unrestricted since timestamp 1631113200 (September 2021)
  for:
  - notes
- id: permit-recover
  source: '0x92d6c1e31e14520e676a687f0a93788b716beff5'
  file: DydxToken.sol
  lines:
  - 1493
  - 1496
  has: owner == ecrecover(digest, v, r, s),
  says: permit requires the ECDSA-recovered address to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-nonzero
  source: '0x92d6c1e31e14520e676a687f0a93788b716beff5'
  file: DydxToken.sol
  lines:
  - 1476
  - 1479
  has: owner != address(0),
  says: the owner cannot be zero, so an empty recovery never matches
  for:
  - what
- id: permit-approve
  source: '0x92d6c1e31e14520e676a687f0a93788b716beff5'
  file: DydxToken.sol
  line: 1498
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: deleg-recover
  source: '0x92d6c1e31e14520e676a687f0a93788b716beff5'
  file: DydxToken.sol
  line: 1719
  has: address signer = ecrecover(digest, v, r, s);
  says: delegateBySig acts for the address ecrecover returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deleg-nonzero
  source: '0x92d6c1e31e14520e676a687f0a93788b716beff5'
  file: DydxToken.sol
  lines:
  - 1720
  - 1723
  has: signer != address(0),
  says: an empty recovery reverts
  for:
  - what
- id: deleg-act
  source: '0x92d6c1e31e14520e676a687f0a93788b716beff5'
  file: DydxToken.sol
  lines:
  - 1732
  - 1733
  has: _delegateByType(signer, delegatee, DelegationType.VOTING_POWER);
  says: a valid signature delegates the signer's voting and proposition power
  for:
  - evidence-1
  - what
- id: delegtype-recover
  source: '0x92d6c1e31e14520e676a687f0a93788b716beff5'
  file: DydxToken.sol
  lines:
  - 1681
  - 1685
  has: address signer = ecrecover(digest, v, r, s);
  says: delegateByTypeBySig recovers the signer the same way and rejects an empty recovery
  for:
  - notes
- id: approve-direct
  source: '0x92d6c1e31e14520e676a687f0a93788b716beff5'
  file: DydxToken.sol
  lines:
  - 471
  - 473
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-direct
  source: '0x92d6c1e31e14520e676a687f0a93788b716beff5'
  file: DydxToken.sol
  lines:
  - 875
  - 876
  has: _delegateByType(msg.sender, delegatee, DelegationType.VOTING_POWER);
  says: delegate moves the caller's own voting and proposition power with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegatetype-direct
  source: '0x92d6c1e31e14520e676a687f0a93788b716beff5'
  file: DydxToken.sol
  line: 861
  has: _delegateByType(msg.sender, delegatee, delegationType);
  says: delegateByType delegates one kind of the caller's power with no signature
  for:
  - what
- id: no-1271
  bytecode: '0x92d6c1e31e14520e676a687f0a93788b716beff5'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x92d6c1e31e14520e676a687f0a93788b716beff5'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: team
  source: '0x92d6c1e31e14520e676a687f0a93788b716beff5'
  file: DydxToken.sol
  line: 1195
  has: '@author dYdX'
  says: 'the verified source names the team: @author dYdX'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-92d6c1e3, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: dYdX token (not upgradeable): permit, delegateBySig and delegateByTypeBySig ECDSA only (no ERC-1271)
    beside approve, delegate and delegateByType; 6,242 calls in 90 days; real permits leave tens of thousands of
    gas spare; the $2,214 is USDC stuck at the token address (whose unset). LOW -> INFORMATIONAL PQ-19, liveness.
    Refuter agreed with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team dydx rests on `team`: DydxToken.sol lines 1195-1195: * @author dYdX"
  claims: "acdda09788ae84d7ace894d083352716e25f5811cf82c17708b7d58e5f79383b"
related: []
---

## What happens

The dYdX token lets a holder approve a spender by an ECDSA-signed permit, and delegate its votes by signature, or do both by a direct call. A holder whose account takes real code loses the signed paths; approve and delegate still work, and an EIP-7702 delegation keeps them.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x92d6c1e31e14520e676a687f0a93788b716beff5#code) act only for the address ecrecover returns; approve and delegate act for the caller with no signature.

## Reviewer notes

### Mechanism

permit (DydxToken, lines 1465-1499) requires a non-zero owner and an unexpired deadline, hashes the EIP-712 Permit struct with the owner's nonce, requires ecrecover(digest, v, r, s) to equal the owner named in the call, then calls _approve(owner, spender, value). delegateByTypeBySig (lines 1666-1695) and delegateBySig (lines 1707-1734) recover the signer with ecrecover, require it to be non-zero and its nonce to match, and move that signer's voting and proposition power to the delegatee. Under EIP-8151 the recovery returns nothing for an account with real code: permit fails its equality check and the delegation functions fail the non-zero check, so those holders lose the signed paths; an EIP-7702 delegation still recovers. approve (ERC20 lines 471-474, not overridden) sets the caller's own allowance, and delegate and delegateByType (lines 854-877) delegate the caller's own power, with no signature, so every signed act stays open by a direct call. The token has no proxy; the owner 0x64c7d40c can only mint after the mint window and adjust the transfer allowlist, not change these functions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with code: permit and the delegation functions call only ecrecover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a transfer restriction closing the paths: the restriction ended at timestamp 1631113200 (September 2021), and permit and delegation never check it.
- Ruled out: an unused address: the token has a supply of 1,000,000,000 DYDX and 6,242 transactions called it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
