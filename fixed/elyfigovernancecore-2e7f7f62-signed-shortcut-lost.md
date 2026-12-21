---
id: elyfigovernancecore-2e7f7f62-signed-shortcut-lost
format: 2
title: 'Dormant Elyfi governor: signed votes stop for voters with real code'
status: confirmed
severity: INFORMATIONAL
justification: Only signed votes of voters who move to real code stop; castVote still works, and no SELFI votes
  exist today.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e7f7f6238fa68c966eeeccb75301a375f43fee6'
  name: ElyfiGovernanceCore
  code: verified
  code_url: https://etherscan.io/address/0x2e7f7f6238fa68c966eeeccb75301a375f43fee6#code
  copies: 2
  family: 7916c7f4d979481cb4dad23ba690862d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: If voting reopens, tell voters to call castVote, not sign votes, once their accounts take real code.
evidence_level: source
checks:
- id: name
  call: '0x2e7f7f6238fa68c966eeeccb75301a375f43fee6'
  fn: name()(string)
  is: ElyfiGovernanceCore
  says: the governor's name is ElyfiGovernanceCore
  for:
  - what
- id: sig-src
  source: '0x2e7f7f6238fa68c966eeeccb75301a375f43fee6'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 291
  - 305
  has: address voter = ECDSA.recover(
  says: castVoteBySig recovers the voter with ECDSA from the Ballot digest and casts that address's vote
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-src
  source: '0x2e7f7f6238fa68c966eeeccb75301a375f43fee6'
  file: '@openzeppelin/contracts/governance/Governor.sol'
  lines:
  - 271
  - 274
  has: address voter = _msgSender();
  says: castVote casts the caller's vote with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-src
  source: '0x2e7f7f6238fa68c966eeeccb75301a375f43fee6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 170
  - 172
  has: if (signer == address(0)) {
  says: a zero ecrecover result is an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: throw-src
  source: '0x2e7f7f6238fa68c966eeeccb75301a375f43fee6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 23
  - 24
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: sig-zero
  call: '0x2e7f7f6238fa68c966eeeccb75301a375f43fee6'
  data: '0x3bccf4fd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ECDSA: invalid signature'
  says: a signed vote whose signature recovers zero reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct-call
  call: '0x2e7f7f6238fa68c966eeeccb75301a375f43fee6'
  fn: castVote(uint256,uint8)(uint256)
  args:
  - '1'
  - '1'
  reverts_with: 'Governor: unknown proposal id'
  says: castVote takes no signature and reaches the proposal check
  for:
  - action
- id: count-src
  source: '0x2e7f7f6238fa68c966eeeccb75301a375f43fee6'
  file: contracts/core/ElyfiGovernanceCore.sol
  lines:
  - 82
  - 85
  has: _policy.validateVoter(account, proposalSnapshot(proposalId)),
  says: a vote counts only if the policy accepts the voter
  for:
  - what
- id: votes-src
  source: '0x2e7f7f6238fa68c966eeeccb75301a375f43fee6'
  file: contracts/core/ElyfiGovernanceCore.sol
  line: 13
  has: _policy = IPolicy(address(timelock));
  says: the timelock is also the voting policy
  for:
  - what
- id: no1271
  bytecode: '0x2e7f7f6238fa68c966eeeccb75301a375f43fee6'
  has: 1626ba7e
  absent: true
  says: the governor's code holds no ERC-1271 selector
  for:
  - what
- id: no1271-legacy
  bytecode: '0x2e7f7f6238fa68c966eeeccb75301a375f43fee6'
  has: 20c13b0b
  absent: true
  says: the governor's code holds no legacy ERC-1271 selector
  for:
  - what
- id: timelock
  call: '0x2e7f7f6238fa68c966eeeccb75301a375f43fee6'
  fn: timelock()(address)
  is: '0x1e08D452eEfc6489448a33FB1e1B35B04f8df3D4'
  says: the governor's timelock is 0x1e08...f3d4
  for:
  - evidence-3
- id: proposer
  call: '0x1e08d452eefc6489448a33fb1e1b35b04f8df3d4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x2e7f7f6238fa68c966eeeccb75301a375f43fee6'
  is: true
  says: the governor holds the timelock's PROPOSER_ROLE
  for:
  - evidence-3
- id: token
  call: '0x1e08d452eefc6489448a33fb1e1b35b04f8df3d4'
  fn: token()(address)
  is: '0x1d1ffdf717a9A0d53523C56DbE58614ca4510b21'
  says: the policy counts votes of the token at 0x1d1f...0b21
  for:
  - what
- id: voter-src
  source: '0x1e08d452eefc6489448a33fb1e1b35b04f8df3d4'
  file: contracts/auxiliaries/Policy.sol
  line: 68
  has: return token.getPastVotes(account, blockNumber) >= minVotingPower();
  says: a voter needs at least minVotingPower past votes of the token
  for:
  - what
- id: minpower
  call: '0x1e08d452eefc6489448a33fb1e1b35b04f8df3d4'
  fn: minVotingPower()(uint256)
  is: '10000000000000000000000'
  says: the minimum is 10,000 tokens of votes
  for:
  - what
- id: supply
  call: '0x1d1ffdf717a9a0d53523c56dbe58614ca4510b21'
  fn: totalSupply()(uint256)
  is: '0'
  says: no SELFI exists at the block
  for:
  - evidence-2
  - justification
  - what
- id: round
  call: '0x1d1ffdf717a9a0d53523c56dbe58614ca4510b21'
  fn: currentRound()(uint8)
  is: '1'
  says: the staking pool is in round 1
  for:
  - evidence-2
  - what
- id: pool
  call: '0x1d1ffdf717a9a0d53523c56dbe58614ca4510b21'
  fn: getPoolData(uint8)(uint256,uint256,uint256,uint256,uint256,uint256)
  args:
  - '1'
  is:
  - '1000000000000000000'
  - '1000000000000000000'
  - '1632564000'
  - '1636020000'
  - '0'
  - '1632564000'
  says: round 1 ended at timestamp 1,636,020,000 with no principal staked
  for:
  - evidence-2
  - what
- id: stake-src
  source: '0x1d1ffdf717a9a0d53523c56dbe58614ca4510b21'
  file: contracts/StakingPoolV2.sol
  lines:
  - 120
  - 121
  has: revert NotInRound();
  says: stake reverts outside the current round
  for:
  - what
- id: stake-closed
  call: '0x1d1ffdf717a9a0d53523c56dbe58614ca4510b21'
  fn: stake(uint256)
  args:
  - '1'
  from: '0x715b006d4723977ccdb1581a62948f6354752e62'
  reverts_with: '0x6a67d549'
  says: stake reverts with NotInRound() at the block
  for:
  - evidence-2
  - what
- id: admin-slot
  storage: '0x1d1ffdf717a9a0d53523c56dbe58614ca4510b21'
  slot: '9'
  is: '0x0000000000000000000000715b006d4723977ccdb1581a62948f6354752e6201'
  says: the pool's admin is 0x715b...2e62, packed beside currentRound 1
  for:
  - action
  - evidence-2
  - what
- id: round-admin
  call: '0x1d1ffdf717a9a0d53523c56dbe58614ca4510b21'
  data: '0x17337bab0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000006afd11900000000000000000000000000000000000000000000000000000000000093a80'
  from: '0x715b006d4723977ccdb1581a62948f6354752e62'
  is: 0x
  says: the admin can open a new staking round at the block
  for:
  - action
  - evidence-2
  - what
- id: round-other
  call: '0x1d1ffdf717a9a0d53523c56dbe58614ca4510b21'
  data: '0x17337bab0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000006afd11900000000000000000000000000000000000000000000000000000000000093a80'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x47556579'
  says: another account cannot (OnlyAdmin)
  for:
  - evidence-2
  - what
- id: deployer-code
  code: '0x715b006d4723977ccdb1581a62948f6354752e62'
  is: empty
  says: 0x715b...2e62 is an account with no code
  for:
  - evidence-3
- id: propose-src
  source: '0x2e7f7f6238fa68c966eeeccb75301a375f43fee6'
  file: contracts/core/ElyfiGovernanceCore.sol
  line: 158
  has: require(_policy.validateProposer(_msgSender(), block.number), 'Invaild Proposer');
  says: propose asks the policy whether the caller may propose
  for:
  - evidence-3
- id: lc-src
  source: '0x1e08d452eefc6489448a33fb1e1b35b04f8df3d4'
  file: contracts/auxiliaries/Policy.sol
  line: 143
  has: return hasRole(LENDING_COMPANY_ROLE, account);
  says: only holders of LENDING_COMPANY_ROLE may propose
  for:
  - evidence-3
- id: lc-admin-src
  source: '0x1e08d452eefc6489448a33fb1e1b35b04f8df3d4'
  file: contracts/auxiliaries/Policy.sol
  line: 27
  has: _setRoleAdmin(LENDING_COMPANY_ROLE, POLICY_ADMIN_ROLE);
  says: POLICY_ADMIN_ROLE grants LENDING_COMPANY_ROLE
  for:
  - evidence-3
- id: pa-deployer
  call: '0x1e08d452eefc6489448a33fb1e1b35b04f8df3d4'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xace7350211ab645c1937904136ede4855ac3aa1eabb4970e1a51a335d2e19920'
  - '0x715b006d4723977ccdb1581a62948f6354752e62'
  is: true
  says: 0x715b...2e62 holds POLICY_ADMIN_ROLE on the timelock
  for:
  - evidence-3
- id: lc-grant
  call: '0x1e08d452eefc6489448a33fb1e1b35b04f8df3d4'
  data: '0x2f2ff15da3e2c49fb410c51181698b9141f4d01ef283332011dad1851a8876104c08a9f7000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x715b006d4723977ccdb1581a62948f6354752e62'
  is: 0x
  says: 0x715b...2e62 can grant LENDING_COMPANY_ROLE at the block
  for:
  - action
  - evidence-3
- id: lc-other
  call: '0x1e08d452eefc6489448a33fb1e1b35b04f8df3d4'
  data: '0x2f2ff15da3e2c49fb410c51181698b9141f4d01ef283332011dad1851a8876104c08a9f7000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000bEEF'
  reverts: true
  says: another account cannot
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-2e7f7f62, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ElyfiGovernanceCore 0x2e7f7f62: OZ Governor castVoteBySig recovers the voter with OZ 4.x ECDSA.recover,
    which reverts ''ECDSA: invalid signature'' on a zero recovery; castVote counts the caller with no signature;
    no ERC-1271 selector in code. Under EIP-8151 a voter whose account takes real code loses only the signed vote.
    Dormant at block 26,438,999: voting token SELFI 0x1d1f supply 0, its only staking round ended (ts 1,636,020,000),
    stake reverts NotInRound; votes need 1e22 past votes. Admin EOA 0x715b...2e62 can open a new round (eth_call)
    and holds POLICY_ADMIN_ROLE on timelock/policy 0x1e08, so it can grant LENDING_COMPANY_ROLE needed to propose
    (eth_call). Governor holds the timelock''s PROPOSER_ROLE. Rated INFORMATIONAL, liveness, PQ-19 signed-shortcut-lost,
    whose null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Governor source confirms ECDSA-only signed votes beside castVote; pinned checks establish dormant but reopenable voting, and no duplicate is listed."
  claims: "c4e044f7bb50982feb8fee49398daf625f7ec6d1e4326dedbcfcebfe70267a9c"
related: []
---

## What happens

ElyfiGovernanceCore lets a holder of SELFI votes vote by ECDSA signature or by calling castVote. A voter whose account takes real code loses the signed vote and keeps castVote; an EIP-7702 delegation keeps working. It is dormant: no SELFI exists and staking is closed; the deployer can reopen both.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x2e7f7f6238fa68c966eeeccb75301a375f43fee6#code) counts the vote of the address ECDSA recovers; a zero recovery reverts. castVote counts the caller's vote.
- [SELFI](https://etherscan.io/address/0x1d1ffdf717a9a0d53523c56dbe58614ca4510b21#code) has a supply of 0 and its only staking round has ended; its admin 0x715b...2e62 can open a new one.
- [Its timelock](https://etherscan.io/address/0x1e08d452eefc6489448a33fb1e1b35b04f8df3d4#code) takes proposals from this governor, whose proposers need a role 0x715b...2e62 can grant.

## Reviewer notes

### Mechanism

castVoteBySig (Governor lines 291-305) recovers the voter from an EIP-712 Ballot digest with OpenZeppelin ECDSA.recover, which calls ecrecover with all gas and reverts with 'ECDSA: invalid signature' on a zero result (ECDSA lines 170-172, 182-191, 23-24). Under EIP-8151 ecrecover returns zero for a voter whose account has real code, so that voter's signed vote reverts; castVote (lines 271-274) counts the caller's vote with no signature. There is no ERC-1271 branch. _countVote (core lines 82-85) requires the voter to hold at least minVotingPower past votes of the timelock's token, SELFI at 0x1d1f...0b21 (Policy line 68); minVotingPower is 1e22. At block 26,438,999 SELFI's totalSupply is 0, its current round 1 ended at timestamp 1,636,020,000 with no principal, and stake reverts NotInRound; its admin, the account 0x715b...2e62 with no code, can open a new round. propose (core line 158) needs LENDING_COMPANY_ROLE on the timelock, whose admin role POLICY_ADMIN_ROLE that account holds; a grant from it succeeds in an eth_call. The governor holds the timelock's PROPOSER_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for voters with code: neither ERC-1271 selector is in the governor's code, and castVoteBySig has no such branch (Governor lines 291-305).
- Ruled out: a closed path for good: the staking admin can open a new round and the policy admin can grant the proposer role, both shown by eth_calls at the block.
- Ruled out: a failure with nobody migrating: the recovery forwards all gas and no party holds a signature that the governor checks later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
