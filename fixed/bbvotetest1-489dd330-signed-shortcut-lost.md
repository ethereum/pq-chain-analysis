---
id: bbvotetest1-489dd330-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed path; approve and delegate stay
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x489dd330e72dee318f9783dd3bf340185d368a17'
  name: BBVoteTest1
  code: verified
  code_url: https://etherscan.io/address/0x489dd330e72dee318f9783dd3bf340185d368a17#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve and delegate by direct call, not by signature, once a holder's account takes real code.
evidence_level: source
checks:
- id: permit
  source: '0x489dd330e72dee318f9783dd3bf340185d368a17'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 64
  - 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: dbs
  source: '0x489dd330e72dee318f9783dd3bf340185d368a17'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 176
  - 183
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates its votes
  for:
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x489dd330e72dee318f9783dd3bf340185d368a17'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve lets the caller set an allowance directly
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0x489dd330e72dee318f9783dd3bf340185d368a17'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 160
  - 161
  has: _delegate(_msgSender(), delegatee);
  says: delegate lets the caller delegate its votes directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x489dd330e72dee318f9783dd3bf340185d368a17'
  fn: totalSupply()(uint256)
  is: '21000000000000000000000000'
  says: the token has 21 million units (18 decimals) in supply
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-489dd330, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: BBVoteTest1: permit and delegateBySig are ECDSA-only, approve and delegate stay open. PQ-19, INFORMATIONAL.
    The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA only; approve and delegate do both acts by a direct call: PQ-19, INFORMATIONAL."
  claims: "35eb77b7f050a3c17b59e7defdda552499927d0d630945b0a76b2c40ff6fa04e"
related: []
---

## What happens

BB Vote Test is a voting token with 21 million units in supply. Holders can approve a spender with permit and delegate votes with delegateBySig, both checked with ECDSA only. A holder whose account takes real code loses both signed paths; approve and delegate by direct call keep working.

## Evidence

- [permit](https://etherscan.io/address/0x489dd330e72dee318f9783dd3bf340185d368a17#code) recovers the signer with ECDSA and requires it to equal the owner.
- [delegateBySig](https://etherscan.io/address/0x489dd330e72dee318f9783dd3bf340185d368a17#code) delegates the recovered signer's votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

BBVoteTest1 is a Bitbond Token Tool template on OpenZeppelin 4.x ERC20, ERC20Burnable, ERC20Permit and ERC20Votes, with no owner and no proxy. permit (ERC20Permit.sol, lines 49-68) recovers the signer with ECDSA.recover and requires it to equal owner before _approve. delegateBySig (ERC20Votes.sol, lines 167-184) recovers the signer and delegates its votes. ECDSA.recover reverts when the recovery returns zero (ECDSA.sol, lines 140-141 and 27), so under EIP-8151 both calls revert for a holder whose account has real code; an EIP-7702 delegation still recovers. approve (ERC20.sol, lines 136-140) and delegate (ERC20Votes.sol, lines 160-162) do the same acts for msg.sender. Under the amended text the holder's wallet can vouch for its signature in the transaction that uses it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither permit nor delegateBySig asks the account (no isValidSignature in the sources).
- Ruled out: a gas amount fixed in code: recovery goes through the Solidity ecrecover call with all gas, so nothing breaks with nobody migrating.
- Ruled out: a signature another party holds and later relies on: a permit or delegation is used at once, and the holder can do the same by direct call.
- Ruled out: a proxy or unused implementation: the address runs its own code with 21 million units in supply.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
