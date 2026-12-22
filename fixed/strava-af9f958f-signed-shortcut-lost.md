---
id: strava-af9f958f-signed-shortcut-lost
format: 2
title: Staked Trava holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder that moves to real code; approve by a direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaf9f958f3e2d960e57e80497d1cd0dcb16682c4e'
  name: sTrava
  code: verified
  code_url: https://etherscan.io/address/0xaf9f958f3e2d960e57e80497d1cd0dcb16682c4e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x85748f7cdcacd93f7419859653b906e2dfb3702c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit has no ERC-1271 path for them.
evidence_level: source
checks:
- id: ecdsa
  source: '0xaf9f958f3e2d960e57e80497d1cd0dcb16682c4e'
  file: contracts/helper/ERC20Permit.sol
  lines:
  - 51
  - 52
  has: require(signer != address(0) && signer == owner
  says: permit recovers the signer with ecrecover and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xaf9f958f3e2d960e57e80497d1cd0dcb16682c4e'
  file: contracts/sTravaERC20.sol
  lines:
  - 183
  - 187
  has: _allowedValue[ msg.sender ][ spender ] = value;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xaf9f958f3e2d960e57e80497d1cd0dcb16682c4e'
  fn: name()(string)
  is: Staked Trava
  says: the token's name is Staked Trava
  for:
  - what
- id: circ
  call: '0xaf9f958f3e2d960e57e80497d1cd0dcb16682c4e'
  fn: circulatingSupply()(uint256)
  is: '108995707613802153724165'
  says: about 108,996 tokens are held outside the staking contract at the block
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
- who: r-af9f958f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree: ECDSA-only signed path beside a direct call, a migration notice, INFORMATIONAL
    (was LOW).'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "63edbea475b70cc64a695e5bbf79a88daf0bf45257011d8c1357e19fc7aaf915"
related: []
---

## What happens

Staked Trava's permit sets an allowance when the holder signs it with ECDSA. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call still works. Holders outside the staking contract hold about 108,996 tokens.

## Evidence

- [permit](https://etherscan.io/address/0xaf9f958f3e2d960e57e80497d1cd0dcb16682c4e#code) recovers the signer with ecrecover and requires it to equal the owner; it asks no ERC-1271 contract.
- [approve](https://etherscan.io/address/0xaf9f958f3e2d960e57e80497d1cd0dcb16682c4e#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 35-56) checks the deadline (line 44), builds the EIP-712 hash with the owner's nonce, recovers the signer with ecrecover (line 51) and requires it to be non-zero and equal to owner (line 52), then increments the nonce and calls _approve. The only guard besides the signature is the deadline; there is no pause or role check. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for such a holder. approve (sTravaERC20.sol, lines 183-187) and increaseAllowance set the caller's own allowance without a signature. The token is initialized (stakingContract set, initializer cleared) and has rebased: totalSupply is about 107.7 million, of which the staking contract holds all but about 108,996.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 35-56).
- Ruled out: an unused address: initialize was called (initializer is zero, stakingContract is set) and circulating supply is non-zero at the block.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity with all gas, so nothing breaks with nobody migrating.
- Ruled out: an upgrade path: the address is not a proxy; the owner can only call setIndex once, push or renounce management.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
