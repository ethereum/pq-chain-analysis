---
id: solidfactory-5011df01-signed-shortcut-lost
format: 2
title: Solid permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses only the signed permit; approving by a direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5011df01895b88f6c52811307e02021f9906c978'
  name: SolidFactory
  code: verified
  code_url: https://etherscan.io/address/0x5011df01895b88f6c52811307e02021f9906c978#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 33
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by a direct call to approve, approveEth or approveMulti for any holder whose account moves
  to real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x5011df01895b88f6c52811307e02021f9906c978'
  file: SolidFactory.sol
  lines:
  - 1059
  - 1060
  has: 'recoveredAddress == owner, ''Solid: INVALID_SIGNATURE'''
  says: permit recovers the signer with ecrecover and requires the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-eth-ecdsa
  source: '0x5011df01895b88f6c52811307e02021f9906c978'
  file: SolidFactory.sol
  lines:
  - 1073
  - 1074
  has: 'recoveredAddress == owner, ''SolidEth: INVALID_SIGNATURE'''
  says: permitEth recovers the signer with ecrecover and requires the owner named in the call
  for:
  - what
- id: permit-multi-ecdsa
  source: '0x5011df01895b88f6c52811307e02021f9906c978'
  file: SolidFactory.sol
  lines:
  - 1088
  - 1089
  has: 'recoveredAddress == owner, ''SolidMulti: INVALID_SIGNATURE'''
  says: permitMulti recovers the signer with ecrecover and requires the owner named in the call
  for:
  - what
- id: approve-direct
  source: '0x5011df01895b88f6c52811307e02021f9906c978'
  file: SolidFactory.sol
  lines:
  - 994
  - 995
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-eth-direct
  source: '0x5011df01895b88f6c52811307e02021f9906c978'
  file: SolidFactory.sol
  lines:
  - 999
  - 1000
  has: _approveEth(msg.sender, spender, amount);
  says: approveEth sets the caller's allowance with no signature
  for:
  - action
- id: approve-multi-direct
  source: '0x5011df01895b88f6c52811307e02021f9906c978'
  file: SolidFactory.sol
  lines:
  - 1004
  - 1005
  has: _approveMulti(tokenID,msg.sender, spender, amount);
  says: approveMulti sets the caller's allowance with no signature
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5011df01895b88f6c52811307e02021f9906c978'
  is: '18135889940029562'
  says: the contract holds 0.018 ETH
  for:
  - what
- id: pool
  call: '0x5011df01895b88f6c52811307e02021f9906c978'
  fn: reward_in_pool_eth()(uint256)
  is: '18135889940029562'
  says: all the ETH held is the stakers' reward pool
  for:
  - what
  - whose
- id: team1
  call: '0x5011df01895b88f6c52811307e02021f9906c978'
  fn: team_address()(address)
  is: '0x2b6c7f44dd5a627496a92fdb12080162e368ab1e'
  says: the first team address
  for:
  - what
  - whose
- id: team2
  call: '0x5011df01895b88f6c52811307e02021f9906c978'
  fn: team_address2()(address)
  is: '0x734241200496e2962b1e2553e5b4feb99347e1d0'
  says: the second team address
  for:
  - what
  - whose
- id: team1-stake
  call: '0x5011df01895b88f6c52811307e02021f9906c978'
  fn: stakedBalanceOf_eth(address)(uint256)
  args:
  - '0x2b6c7f44dd5a627496a92fdb12080162e368ab1e'
  is: '5000'
  says: the first team address stakes 5,000
  for:
  - what
  - whose
- id: team2-stake
  call: '0x5011df01895b88f6c52811307e02021f9906c978'
  fn: stakedBalanceOf_eth(address)(uint256)
  args:
  - '0x734241200496e2962b1e2553e5b4feb99347e1d0'
  is: '5000'
  says: the second team address stakes 5,000
  for:
  - what
  - whose
- id: stake-total
  call: '0x5011df01895b88f6c52811307e02021f9906c978'
  fn: stakedBalanceTotal_eth()(uint256)
  is: '10000'
  says: the total stake is 10,000, all held by the two team addresses
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5011df01, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SolidFactory permits: ecrecover only, direct approves stay; PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. SolidFactory permits: ecrecover only, direct approves stay; PQ-19 INFORMATIONAL. Refuter agreed."
  claims: "c7ba8bedc13f19e5fc4626ade4caa760de13150986991242076d15d885daabe0"
related: []
---

## What happens

SolidFactory lets a holder approve a spender by a direct call or by an ECDSA-signed permit. A holder whose account takes real code loses only the permit; an EIP-7702 delegation keeps working. Its 0.018 ETH is a reward pool owed to two team addresses, which hold every stake.

## Evidence

- [permit](https://etherscan.io/address/0x5011df01895b88f6c52811307e02021f9906c978#code) recovers the signer with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x5011df01895b88f6c52811307e02021f9906c978#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit, permitEth and permitMulti (lines 1050-1090) hash an EIP-712 Permit with the owner's nonce, call ecrecover and require the result to equal the owner argument, then set the allowance. No signature checker library is used and there is no ERC-1271 branch: a raw ecrecover only. approve, approveEth and approveMulti (lines 994-1007) set the same allowances for msg.sender with no signature. solidPermit (line 639) wraps the same permit functions. Under EIP-8151 an owner whose account has real code no longer recovers, so its permits fail; the direct approve stays. The permit paths have no guard besides the deadline: the lock flag guards only the team claims, so the signed path is live at the block. The ETH held equals reward_in_pool_eth, shared by staked Solid-ETH; the two team addresses hold 5,000 each of a staked total of 10,000.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-first check for owners with code: lines 1059-1060, 1073-1074 and 1088-1089 call ecrecover only.
- Ruled out: a fixed gas amount to the precompile: the source calls ecrecover through Solidity, which forwards the gas; the scan found no gas constant.
- Ruled out: a dormant or closed path: permit checks only the deadline and the signature (lines 1050-1062); lock guards only claimTeamSolid and the team fee claims.
- Ruled out: a signature that another party relies on later: each permit is checked in the same call that sets the allowance.
- Ruled out: copies: the dossier lists no other address running this code and no proxy pointing here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
