---
id: tdhtoken-c586a938-signed-shortcut-lost
format: 2
title: TDH Token permits and signed delegations stop for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses the signed path; approve and delegate still
  work directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc586a938fd592fd6c3eba5c4370915848a66a0e0'
  name: TDHToken
  code: verified
  code_url: https://etherscan.io/address/0xc586a938fd592fd6c3eba5c4370915848a66a0e0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve and delegate directly, not signatures, once their accounts take real code.
evidence_level: source
checks:
- id: inherit
  source: '0xc586a938fd592fd6c3eba5c4370915848a66a0e0'
  file: contracts/TDHToken.sol
  line: 18
  has: ERC20Permit, ERC20Votes, AccessControl
  says: the token inherits ERC20Permit and ERC20Votes
  for:
  - what
- id: permit
  source: '0xc586a938fd592fd6c3eba5c4370915848a66a0e0'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then approves
  for:
  - evidence-1
  - justification
  - what
- id: dsig
  source: '0xc586a938fd592fd6c3eba5c4370915848a66a0e0'
  file: node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  lines:
  - 155
  - 162
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates its votes
  for:
  - evidence-2
  - justification
  - what
- id: approve
  source: '0xc586a938fd592fd6c3eba5c4370915848a66a0e0'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 123
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0xc586a938fd592fd6c3eba5c4370915848a66a0e0'
  file: node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  lines:
  - 136
  - 138
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xc586a938fd592fd6c3eba5c4370915848a66a0e0'
  fn: totalSupply()(uint256)
  is: '5000000000000000000000000'
  says: 5,000,000 tokens exist at the block
  for:
  - what
- id: bal1
  call: '0xc586a938fd592fd6c3eba5c4370915848a66a0e0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x143c07c45ee966077007f08a6b61431fd7230ba3'
  is: '4500000000000000000000000'
  says: 0x143c07c4 holds 4,500,000 tokens
  for:
  - what
- id: bal2
  call: '0xc586a938fd592fd6c3eba5c4370915848a66a0e0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb478c9b82df72049fc15a64f721df559b1d00210'
  is: '500000000000000000000000'
  says: 0xb478c9b8 holds 500,000 tokens
  for:
  - what
- id: code1
  code: '0x143c07c45ee966077007f08a6b61431fd7230ba3'
  is: contract
  says: the larger holder is a contract
  for:
  - what
- id: code2
  code: '0xb478c9b82df72049fc15a64f721df559b1d00210'
  is: contract
  says: the smaller holder is a contract
  for:
  - what
- id: paused
  call: '0xc586a938fd592fd6c3eba5c4370915848a66a0e0'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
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
- who: r-c586a938, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TDH Token, ECDSA-only permit and delegateBySig. PQ-19, INFORMATIONAL. Two timelock contracts hold
    the supply; direct calls remain. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig are ECDSA-only, approve and delegate stay direct; the two contracts holding the supply are read: PQ-19."
  claims: "84fa257773154a036fc1b6c9433847410b197ef0d58f89a90972d7d739395519"
related: []
---

## What happens

TDH Token lets holders approve a spender or delegate votes with an ECDSA signature, or by a direct call. Holders whose accounts take real code lose only the signed path; an EIP-7702 delegation keeps working. Its whole supply of 5 million tokens sits in two contracts.

## Evidence

- [permit](https://etherscan.io/address/0xc586a938fd592fd6c3eba5c4370915848a66a0e0#code) recovers the signer with ECDSA and reverts unless it is the owner; approve needs no signature.
- [delegateBySig](https://etherscan.io/address/0xc586a938fd592fd6c3eba5c4370915848a66a0e0#code) delegates the votes of the recovered signer; delegate(address) does the same for the caller.

## Reviewer notes

### Mechanism

TDHToken (contracts/TDHToken.sol, line 18) inherits OpenZeppelin 5 ERC20Permit and ERC20Votes. permit (ERC20Permit.sol, lines 42-65) recovers the signer with ECDSA.recover and reverts unless it equals owner, then approves. delegateBySig (Votes.sol, lines 144-163) recovers the signer with ECDSA.recover, consumes its nonce and delegates its votes. Under EIP-8151 a holder whose account has real code no longer recovers, so both signed paths refuse it unless its wallet vouches in the same transaction. approve (ERC20.sol, lines 120-124) and delegate (Votes.sol, lines 136-139) do the same acts for msg.sender with no signature. At the block totalSupply is 5,000,000 tokens (cap 100,000,000), all held by 0x143c07c4... (4,500,000) and 0xb478c9b8... (500,000), two contracts with the same code, which cannot produce an ECDSA signature for themselves today. The default admin and pauser role is held by 0x2a27fb7a..., a contract; the minter role by 0xe72ed9c8..., a contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit and delegateBySig call only ECDSA.recover (ERC20Permit.sol line 59, Votes.sol lines 155-160).
- Ruled out: a closed path: paused() is false at the block, and pausing blocks only transfers (_update), not permit or delegation.
- Ruled out: a break with nobody migrating: ECDSA.recover uses the ecrecover builtin with all remaining gas, no fixed amount; the direct paths approve and delegate check no signature.
- Ruled out: today's holders: both holding addresses are contracts, so neither can use permit or delegateBySig for itself now; the notice applies to holders that receive tokens later and then take real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
