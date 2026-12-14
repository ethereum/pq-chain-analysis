---
id: fantastic12-0000b4e5-rotate-signer-before-migrating
format: 2
title: Squad members must replace their keys before moving accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a member's account takes real code; that member can leave and the others can add a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000b4e58d1796e4572063870042b7c74eb0e7f1'
  name: Fantastic12
  code: verified
  code_url: https://etherscan.io/address/0x867904b0582b3a423bfb9d042042562ab47ae028#code
  proxy_of: '0x867904b0582b3a423bfb9d042042562ab47ae028'
  copies: 88
  family: 780762da9fd6e33e14570e0cd9c5b2d3
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Leave with rageQuit before moving a member account to real code, and have the other members add the new
  address with addMembers.
evidence_level: source
checks:
- id: ecdsa
  source: '0x867904b0582b3a423bfb9d042042562ab47ae028'
  file: contracts/5/Fantastic12.sol
  line: 762
  has: address recoveredAddress = ECDSA.recover(msgHash, _signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x867904b0582b3a423bfb9d042042562ab47ae028'
  file: contracts/5/Fantastic12.sol
  lines:
  - 756
  - 765
  has: if (recoveredAddress != member) {
  says: the recovered address must be the listed member, which must be a member with an unused salt
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x867904b0582b3a423bfb9d042042562ab47ae028'
  file: contracts/5/Fantastic12.sol
  line: 749
  has: if (_members.length != _signatures.length || _members.length < _threshold) {
  says: fewer signatures than the threshold are refused
  for:
  - evidence-1
  - what
- id: unanimity
  source: '0x867904b0582b3a423bfb9d042042562ab47ae028'
  file: contracts/5/Fantastic12.sol
  lines:
  - 62
  - 77
  has: memberCount,
  says: withUnanimity needs as many signatures as there are members
  for:
  - notes
- id: threshold
  call: '0x0000b4e58d1796e4572063870042b7c74eb0e7f1'
  fn: consensusThreshold()(uint256)
  is: '2'
  says: two member signatures are needed for a group action
  for:
  - evidence-2
  - what
- id: membercount
  call: '0x0000b4e58d1796e4572063870042b7c74eb0e7f1'
  fn: memberCount()(uint256)
  is: '3'
  says: the squad has three members
  for:
  - evidence-2
  - what
- id: init
  call: '0x0000b4e58d1796e4572063870042b7c74eb0e7f1'
  fn: initialized()(bool)
  is: 'true'
  says: this clone is initialized
  for:
  - what
- id: m1
  call: '0x0000b4e58d1796e4572063870042b7c74eb0e7f1'
  fn: isMember(address)(bool)
  args:
  - '0xd26a3f686d43f2a62ba9eae2ff77e9f516d945b9'
  is: 'true'
  says: 0xd26a…45b9 is a member
  for:
  - what
- id: m2
  call: '0x0000b4e58d1796e4572063870042b7c74eb0e7f1'
  fn: isMember(address)(bool)
  args:
  - '0x1dac51886d5b461fccc784ad3813a5969dd42e6f'
  is: 'true'
  says: 0x1dac…2e6f is a member
  for:
  - what
- id: m3
  call: '0x0000b4e58d1796e4572063870042b7c74eb0e7f1'
  fn: isMember(address)(bool)
  args:
  - '0x956d5740b3477f0b46dae26753b07ecbd8055908'
  is: 'true'
  says: 0x956d…5908 is a member
  for:
  - what
- id: c1
  code: '0xd26a3f686d43f2a62ba9eae2ff77e9f516d945b9'
  is: empty
  says: member 0xd26a…45b9 has no code
  for:
  - what
- id: c2
  code: '0x1dac51886d5b461fccc784ad3813a5969dd42e6f'
  is: empty
  says: member 0x1dac…2e6f has no code
  for:
  - what
- id: c3
  code: '0x956d5740b3477f0b46dae26753b07ecbd8055908'
  is: empty
  says: member 0x956d…5908 has no code
  for:
  - what
- id: ragequit
  source: '0x867904b0582b3a423bfb9d042042562ab47ae028'
  file: contracts/5/Fantastic12.sol
  lines:
  - 224
  - 241
  has: isMember[msg.sender] = false;
  says: a member leaves by calling rageQuit itself, without a signature
  for:
  - action
  - justification
  - what
- id: addmember
  source: '0x867904b0582b3a423bfb9d042042562ab47ae028'
  file: contracts/5/Fantastic12.sol
  lines:
  - 200
  - 222
  has: isMember[_newMember] = true;
  says: _addMember makes a new address a member
  for:
  - action
  - justification
- id: addfn
  source: '0x867904b0582b3a423bfb9d042042562ab47ae028'
  file: contracts/5/Fantastic12.sol
  lines:
  - 155
  - 175
  has: _addMember(_newMembers[i], _tributes[i], 0);
  says: addMembers adds new members under consensus
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0000b4e58d1796e4572063870042b7c74eb0e7f1'
  is: '100'
  says: the squad holds 100 wei of ETH
  for:
  - evidence-2
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000b4e58d1796e4572063870042b7c74eb0e7f1'
  is: '0'
  says: the squad holds no DAI
  for:
  - evidence-2
- id: nft1155
  call: '0x6c15560e4a043151390b85743708ef576972714e'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x0000b4e58d1796e4572063870042b7c74eb0e7f1'
  - '0'
  is: '1'
  says: the squad holds one unsolicited ERC-1155 token of id 0
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0000b4e5, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Fantastic12 squad: group actions need ECDSA signatures from 2 of its 3 members and settings from
    all 3, no ERC-1271; all members are accounts without code. A member leaves with rageQuit and the others add
    its new address. INFORMATIONAL PQ-17; live. Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _consensusReached (Fantastic12.sol:740-773) compares ECDSA.recover with each listed member, no ERC-1271; node reads 3 codeless members, threshold 2; rageQuit and addMembers exist"
  claims: "335f8ef651951dc8e9df776362a232f706cbf28aded2d30dc6ee723ee1929542"
related: []
---

## What happens

Group actions of this squad, such as transfers and adding members, need ECDSA signatures of 2 of its 3 members. The path is live: all three members have no code. A member whose account takes real code stops counting; an EIP-7702 delegation keeps working. It can still leave by calling rageQuit.

## Evidence

- The [verified source](https://etherscan.io/address/0x867904b0582b3a423bfb9d042042562ab47ae028#code) recovers each member's signature with ECDSA and needs as many as the consensus threshold.
- At the block the [squad](https://etherscan.io/address/0x0000b4e58d1796e4572063870042b7c74eb0e7f1) has 3 members, a threshold of 2, and holds 100 wei of ETH and no DAI.

## Reviewer notes

### Mechanism

This address is a minimal clone of the Fantastic12 implementation 0x8679…e028. Every group action (transferDAI, transferTokens, mintShares, addMembers, postBounty and the bounty calls) uses withConsensus, which calls _consensusReached with consensusThreshold(); setWithdrawLimit, setConsensusThreshold and setMaxMembers use withUnanimity, which needs memberCount signatures (all three at the block). _consensusReached (lines 740-773) rejects fewer signatures than the threshold, requires each listed address to be a member with an unused salt, recovers each signature with OpenZeppelin ECDSA.recover over an eth-signed hash and requires it to equal the member. There is no ERC-1271 path and no way for a member to act by calling directly. Members join only by addMembers or addMembersWithShares under consensus; a member leaves only by calling rageQuit or rageQuitWithTokens itself, which burns its shares and pays its part of the funds (ETH by a 2,300-gas transfer). There is no owner or admin of the squad.

### Checks

- Header facts: this address alone, at block 26,438,999; 88 addresses run this code.
- Ruled out: an ERC-1271 path for a member with code: _consensusReached has none (lines 740-773).
- Ruled out: unused implementation: this address is initialized and has its own three members.
- Ruled out: a fixed gas amount: ECDSA.recover calls the ecrecover builtin, which forwards all gas; the dossier lists no replay.
- Ruled out: a signature checked later: each signature is checked in the call that uses it and its salt is then spent.
- Ruled out: the 87 other addresses running this code have their own members and state; they are not covered here.
- Ruled out: holdings: besides 100 wei of ETH and 0 DAI it holds one unsolicited ERC-1155 token (id 0 of 0x6c15…714e); rageQuitWithTokens and transferTokens move ETH and ERC-20 tokens out.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
