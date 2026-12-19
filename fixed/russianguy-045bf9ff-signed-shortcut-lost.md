---
id: russianguy-045bf9ff-signed-shortcut-lost
format: 2
title: RUGY holders whose accounts take real code lose permit and signed delegation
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
  address: '0x045bf9ff4601a4597c58be1c98f3e45d990522a6'
  name: RussianGuy
  code: verified
  code_url: https://etherscan.io/address/0x045bf9ff4601a4597c58be1c98f3e45d990522a6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve and delegate directly instead of signing.
evidence_level: source
checks:
- id: permit
  source: '0x045bf9ff4601a4597c58be1c98f3e45d990522a6'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.9.3/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 64
  - 67
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit approves only when the ECDSA-recovered signer is the owner
  for:
  - evidence-1
  - justification
  - what
- id: dbs
  source: '0x045bf9ff4601a4597c58be1c98f3e45d990522a6'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.9.3/contracts/token/ERC20/extensions/ERC20Votes.sol
  lines:
  - 176
  - 183
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the ECDSA-recovered signer
  for:
  - evidence-2
  - justification
  - what
- id: zero
  source: '0x045bf9ff4601a4597c58be1c98f3e45d990522a6'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.9.3/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty ecrecover result is an invalid signature, so recover reverts
  for:
  - what
- id: approve
  source: '0x045bf9ff4601a4597c58be1c98f3e45d990522a6'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.9.3/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0x045bf9ff4601a4597c58be1c98f3e45d990522a6'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.9.3/contracts/token/ERC20/extensions/ERC20Votes.sol
  lines:
  - 160
  - 161
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x045bf9ff4601a4597c58be1c98f3e45d990522a6'
  fn: owner()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address at the block
  for:
  - notes
- id: supply
  call: '0x045bf9ff4601a4597c58be1c98f3e45d990522a6'
  fn: totalSupply()(uint256)
  args: []
  is: '200000000000000000000'
  says: the token's supply at the block is 200,000,000,000 RUGY with 9 decimals
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-045bf9ff, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RussianGuy (RUGY): OpenZeppelin 4.9.3 permit and delegateBySig accept only ECDSA, beside direct approve
    and delegate: PQ-19, INFORMATIONAL. Ownership renounced at the block, so nothing can change the contract; the
    action is for holders. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit:64-67) and delegateBySig (ERC20Votes:176-183) accept only ECDSA.recover; approve and delegate act for msg.sender; owner() is zero; no ERC-1271 or pause in source"
  claims: "094e5dc8a0a6f2b9da4b803b1be1074438ead1077037e78cd81ebbbe68dcc70d"
related: []
---

## What happens

The RUGY token lets a holder approve a spender by a signed permit and delegate votes by an ECDSA signature. Once a holder's account takes real code, its signature no longer recovers and both reject it; an EIP-7702 delegation keeps working. The holder can still call approve and delegate directly.

## Evidence

- [permit](https://etherscan.io/address/0x045bf9ff4601a4597c58be1c98f3e45d990522a6#code) accepts only an ECDSA signature that recovers the owner; approve does the same by a direct call.
- [delegateBySig](https://etherscan.io/address/0x045bf9ff4601a4597c58be1c98f3e45d990522a6#code) delegates for the recovered signer; delegate does the same for the caller.

## Reviewer notes

### Mechanism

permit (ERC20Permit, OpenZeppelin 4.9.3) hashes the EIP-712 Permit struct, recovers it with ECDSA.recover and requires the result to equal owner before _approve. delegateBySig (ERC20Votes) recovers the Delegation struct and delegates for the recovered signer after checking its nonce. ECDSA.tryRecover turns an empty ecrecover result into InvalidSignature and recover reverts, so under EIP-8151 a holder whose account has real code cannot use either function. approve and delegate act for msg.sender and need no signature. The contract is not a proxy and has no ERC-1271 path. The owner is the zero address at the block (renounced), so nobody can change the contract; the supply is 200,000,000,000 RUGY (9 decimals).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit and delegateBySig call only ECDSA.recover (ERC20Permit lines 64-65, ERC20Votes lines 176-183).
- Ruled out: a break with nobody migrating: the recovery goes through Solidity's ecrecover, which forwards all remaining gas, so the higher price fixes no gas amount here.
- Ruled out: the signed path is the only way: approve (ERC20 lines 136-138) and delegate (ERC20Votes lines 160-161) do the same by a direct call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
