---
id: tethertoken-ba2a995b-signed-shortcut-lost
format: 2
title: TetherToken permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit and keeps approve; nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba2a995bd4ab9e605454ccef88169352cd5f75a6'
  name: TetherToken
  code: verified
  code_url: https://etherscan.io/address/0xba2a995bd4ab9e605454ccef88169352cd5f75a6#code
  copies: 3
  family: 9611444e159c7ffd3a793c9ce7ba341c
  upgradeable: 'no'
  admin: '0xc6cde7c39eb2f0f0095f41570af89efc2c1ea828'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by calling approve from the account before it moves to real code, because permit no longer
  works for it.
evidence_level: source
checks:
- id: permit
  source: '0xba2a995bd4ab9e605454ccef88169352cd5f75a6'
  file: TetherToken.sol
  line: 975
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered signer to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xba2a995bd4ab9e605454ccef88169352cd5f75a6'
  file: TetherToken.sol
  line: 395
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer is recovered with ecrecover and nothing asks the account itself
  for:
  - evidence-1
  - what
- id: approve
  source: '0xba2a995bd4ab9e605454ccef88169352cd5f75a6'
  file: TetherToken.sol
  line: 698
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xba2a995bd4ab9e605454ccef88169352cd5f75a6'
  fn: totalSupply()(uint256)
  is: '0'
  says: the total supply is zero at the block
  for:
  - what
- id: supply-20m
  call: '0xba2a995bd4ab9e605454ccef88169352cd5f75a6'
  fn: totalSupply()(uint256)
  is: '0'
  at: 20000000
  says: the total supply was zero at block 20,000,000
  for:
  - what
- id: supply-23m
  call: '0xba2a995bd4ab9e605454ccef88169352cd5f75a6'
  fn: totalSupply()(uint256)
  is: '0'
  at: 23000000
  says: the total supply was zero at block 23,000,000
  for:
  - what
- id: supply-26m
  call: '0xba2a995bd4ab9e605454ccef88169352cd5f75a6'
  fn: totalSupply()(uint256)
  is: '0'
  at: 26000000
  says: the total supply was zero at block 26,000,000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ba2a995b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TetherToken implementation (initialized on its own; owner set): permit counts only an ECDSA recovery
    of the holder, approve open; supply zero at four blocks (dormant, stated with checks); proxy 0x9702230a.. runs
    this code with its own state and is its own row; whose and project unestablished. INFORMATIONAL PQ-19; refuter
    agreed. Note for the lead: the refuter found the owner is a contract that can still mint, which the card does
    not say.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: permit requires ecrecover signer==owner (TetherToken.sol 395, 975), approve is direct (698), supply 0 at four blocks as the card states."
  claims: "62ab31ece6749b1ba7115eda800c590ef9a8f504d0ab80e3039cab4d68881f6f"
related: []
---

## What happens

Permit here counts only an ECDSA signature that recovers the holder's own address. A holder whose account takes real code can no longer permit but can still call approve; an EIP-7702 delegation keeps working. The supply is zero, as at three earlier blocks, so nobody holds tokens here now.

## Evidence

- [permit](https://etherscan.io/address/0xba2a995bd4ab9e605454ccef88169352cd5f75a6#code) requires the ECDSA-recovered signer to equal the holder.
- [approve](https://etherscan.io/address/0xba2a995bd4ab9e605454ccef88169352cd5f75a6#code) lets the holder's own account set an allowance with no signature.

## Reviewer notes

### Mechanism

permit (TetherToken.sol 959-978) hashes the typed data, recovers the signer with ECDSAUpgradeable.recover (ecrecover at line 395) and requires it to equal the owner argument; there is no ERC-1271 branch. approve (697-699) sets the caller's own allowance. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts for it while approve works. This address is initialized (owner set, name TetherToken, symbol v1) and is the implementation of the proxy 0x9702230a8ea53601f5cd2dc00fdbc13d4df4a8c7, which has its own state and is a row of its own. Total supply is 0 here. mint (line 1108) is onlyOwner; the owner is an account with code, and whether it can call mint is not established here, so the contract is described as idle, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: permit has none (lines 959-978).
- Ruled out: not-affected as an unused implementation: this address was initialized (owner set), so it is not a bare implementation; it is dormant, not closed.
- Ruled out: the proxy 0x9702230a8ea53601f5cd2dc00fdbc13d4df4a8c7 runs this code with its own state; it is a row of its own.
- Ruled out: a breaks-by-itself effect: nothing in the code gives ecrecover a fixed gas amount (ECDSAUpgradeable.recover calls ecrecover directly).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
