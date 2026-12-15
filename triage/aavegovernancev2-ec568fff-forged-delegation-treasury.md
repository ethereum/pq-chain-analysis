---
id: aavegovernancev2-ec568fff-forged-delegation-treasury
format: 2
title: Forged Aave delegations target a V2 governance that can no longer vote
status: candidate
severity: MEDIUM
justification: V2's strategy reverts, so no proposal can pass; only the owner executor, answering to another, could reopen it.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-14
block: 26630000
contract:
  address: "0xec568fffba86c094cf06b22134b23074dfe2252c"
  name: AaveGovernanceV2
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xec568fffba86c094cf06b22134b23074dfe2252c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x79426a1c24b2978d90d7a5070a46c65b07bc4299"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact:
action:
evidence_level: source
checks:
- id: sigvote
  source: "0xec568fffba86c094cf06b22134b23074dfe2252c"
  file: AaveGovernanceV2.sol
  lines:
  - 1125
  - 1141
  has: address signer = ecrecover(digest, v, r, s);
  says: a signed vote is counted for the address ecrecover returns, with no ERC-1271 step
  for:
  - what
  - evidence-1
  - justification
- id: directvote
  source: "0xec568fffba86c094cf06b22134b23074dfe2252c"
  file: AaveGovernanceV2.sol
  line: 1113
  has: function submitVote(uint256 proposalId, bool support) external override {
  says: the same act works by a direct call, so a migrated voter can still vote from their own address
  for:
  - notes
- id: delegateby
  source: "0x5d4aa78b08bc7c530e21bf7447988b1be7991322"
  file: src/BaseDelegation.sol
  lines:
  - 173
  - 193
  has: require(delegator == ECDSA.recover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: the token's signed delegation recovers the holder with ECDSA and moves both voting and proposition power to the delegatee
  for:
  - what
  - evidence-1
- id: strategy
  call: "0xec568fffba86c094cf06b22134b23074dfe2252c"
  fn: getGovernanceStrategy()(address)
  is: "0xb7e383ef9b1e9189fc0f71fb30af8aa14377429e"
  says: voting power comes from the governance strategy, which reads the token's balances
  for:
  - what
- id: execauth
  call: "0xec568fffba86c094cf06b22134b23074dfe2252c"
  fn: isExecutorAuthorized(address)(bool)
  args:
  - "0x61910ecd7e8e942136ce7fe7943f956cea1cc2f7"
  is: true
  says: the long executor is authorized, so passed payloads reach it
  for:
  - what
- id: execdelay
  call: "0x61910ecd7e8e942136ce7fe7943f956cea1cc2f7"
  fn: getDelay()(uint256)
  is: 604800
  says: the authorized executor queues payloads with a seven-day delay
  for:
  - notes
- id: execadmin
  call: "0x61910ecd7e8e942136ce7fe7943f956cea1cc2f7"
  fn: getAdmin()(address)
  is: "0xec568fffba86c094cf06b22134b23074dfe2252c"
  says: the executor answers to this governance alone
  for:
  - what
- id: reservebal
  call: "0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9"
  fn: balanceOf(address)(uint256)
  args:
  - "0x25F2226B597E8F9514B3F68F00f494cF4f286491"
  is: 553530337761831703506263
  says: the ecosystem reserve holds 553,530.34 AAVE, the pot a treasury payload reaches
  for:
  - notes
- id: fundsadmin
  call: "0x25f2226b597e8f9514b3f68f00f494cf4f286491"
  fn: getFundsAdmin()(address)
  is: "0x3d569673daa0575c936c7c67c4e6aeda69cc630c"
  says: the reserve's funds move only through the reserve controller
  for:
  - notes
- id: ctrlowner
  call: "0x3d569673daa0575c936c7c67c4e6aeda69cc630c"
  fn: owner()(address)
  is: "0x5300a1a15135ea4dc7ad5a167152c01efc9b192a"
  says: the reserve controller answers to the governance executor stack, which the same AAVE voting power steers
  for:
  - notes
- id: aaveprice
  call: "0x547a514d5e3769680ce22b2361c10ea13619e8a9"
  data: "0xfeaf968c"
  is: "0x0000000000000000000000000000000000000000000000050000000000006ccb000000000000000000000000000000000000000000000000000000020bf43c6c000000000000000000000000000000000000000000000000000000006b201a19000000000000000000000000000000000000000000000000000000006b201a2f0000000000000000000000000000000000000000000000050000000000006ccb"
  says: the AAVE / USD feed answers 87.9049022 at the block, which prices the escrow
  for:
  - notes
- id: v3-owner
  call: "0x5300a1a15135ea4dc7ad5a167152c01efc9b192a"
  fn: owner()(address)
  is: "0xdabad81af85554e9ae636395611c58f7ec1aaec5"
  says: the reserve controller's owner 0x5300a1a1 answers to 0xdabad81a, not to this governance or its long executor
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: reserve-admin
  storage: "0x25f2226b597e8f9514b3f68f00f494cf4f286491"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000d3cf979e676265e4f6379749dece4708b9a22476"
  says: the reserve proxy's admin is the ProxyAdmin 0xd3cf979e
  for:
  - what
  - notes
- id: reserve-admin-owner
  call: "0xd3cf979e676265e4f6379749dece4708b9a22476"
  fn: owner()(address)
  is: "0x5300a1a15135ea4dc7ad5a167152c01efc9b192a"
  says: that ProxyAdmin is owned by the same executor 0x5300a1a1
  for:
  - what
  - notes
- id: token-admin
  storage: "0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x00000000000000000000000086c3ffee349a7cff7ca88c449717b1b133bfb517"
  says: the AAVE token proxy's admin is the ProxyAdmin 0x86c3ffee
  for:
  - what
  - notes
- id: stk-admin
  storage: "0x4da27a545c0c5b758a6ba100e3a049001de870f5"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x00000000000000000000000086c3ffee349a7cff7ca88c449717b1b133bfb517"
  says: the stkAAVE proxy has the same ProxyAdmin
  for:
  - what
  - notes
- id: token-admin-owner
  call: "0x86c3ffee349a7cff7ca88c449717b1b133bfb517"
  fn: owner()(address)
  is: "0x17dd33ed0e3dd2a80e37489b8a63063161be6957"
  says: that ProxyAdmin is owned by the executor 0x17dd33ed
  for:
  - what
  - notes
- id: lvl2-owner
  call: "0x17dd33ed0e3dd2a80e37489b8a63063161be6957"
  fn: owner()(address)
  is: "0xdabad81af85554e9ae636395611c58f7ec1aaec5"
  says: "0x17dd33ed also answers to 0xdabad81a"
  for:
  - what
  - notes
- id: le-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args:
  - "0x61910ecd7e8e942136ce7fe7943f956cea1cc2f7"
  is: 0
  says: the long executor holds no ETH
  for:
  - notes
- id: le-aave
  call: "0x7fc66500c84a76ad7e9c93437bfc5ac33e2ddae9"
  fn: balanceOf(address)(uint256)
  args:
  - "0x61910ecd7e8e942136ce7fe7943f956cea1cc2f7"
  is: 0
  says: the long executor holds no AAVE
  for:
  - notes
- id: strat-vp
  call: "0xb7e383ef9b1e9189fc0f71fb30af8aa14377429e"
  fn: getVotingPowerAt(address,uint256)(uint256)
  args:
  - "0x89ede5cbe53473a64d6c8df14176a0d658daaedc"
  - 26620000
  reverts: true
  says: the governance strategy cannot count a voter's power at the block
  for:
  - what
  - justification
  - notes
- id: strat-supply
  call: "0xb7e383ef9b1e9189fc0f71fb30af8aa14377429e"
  fn: getTotalVotingSupplyAt(uint256)(uint256)
  args:
  - 26620000
  reverts: true
  says: nor the total voting supply, which every proposal needs
  for:
  - what
  - justification
  - notes
- id: gov-owner
  call: "0xec568fffba86c094cf06b22134b23074dfe2252c"
  fn: owner()(address)
  is: "0x79426a1c24b2978d90d7a5070a46c65b07bc4299"
  says: the governance's owner, who alone can set a new strategy, is the executor 0x79426a1c
  for:
  - justification
  - notes
- id: owner-admin
  call: "0x79426a1c24b2978d90d7a5070a46c65b07bc4299"
  fn: getAdmin()(address)
  is: "0x17dd33ed0e3dd2a80e37489b8a63063161be6957"
  says: that executor answers to 0x17dd33ed, an executor of another governance
  for:
  - justification
  - notes
sources:
- who: skylenet:T-01a2781b-9496-77ed-8ad4-3c8820201e5c
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: skylenet:T-01a2781b-9496-77ed-8ad4-3c8820201e5c, Claude
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block: submitVoteBySignature and the token''s metaDelegate recover with ECDSA only, the long executor is the authorized path with a seven-day delay, and the reserve''s controller answers to the governance executor stack.'
  claims: 89d20b0fb9a8c752c73918175bd89600bc10a10c02cadb5dbb116db4aeb679b8
related:
- aavegovernancev2-ec568fff-signed-shortcut-lost
---

## What happens

The governance counts a vote the voter sends or one signed with ECDSA, and the AAVE token moves voting power on a signed message. At the block its strategy cannot count voting power, so no proposal can pass.

## Evidence

- [submitVoteBySignature](https://etherscan.io/address/0xec568fffba86c094cf06b22134b23074dfe2252c#code) recovers the voter with ecrecover, and the token's [metaDelegate](https://etherscan.io/address/0x5d4aa78b08bc7c530e21bf7447988b1be7991322#code) moves power on a signed message.
- The [reserve controller](https://etherscan.io/address/0x3d569673daa0575c936c7c67c4e6aeda69cc630c#code) is owned by the [executor 0x5300a1a1](https://etherscan.io/address/0x5300a1a15135ea4dc7ad5a167152c01efc9b192a#code), which this governance does not control.

## Reviewer notes

### Mechanism

submitVoteBySignature (AaveGovernanceV2.sol 1125-1142) recovers the voter with ecrecover and counts its power at the proposal's start block through the strategy 0xb7e383ef (strategy); submitVote (1113) is the same act by call. create (954-1000) needs proposition power and an authorized executor; the long executor 0x61910ecd is one (execauth, seven-day delay). The AAVE token implementation's metaDelegate (BaseDelegation.sol 173-194) moves a holder's power on an ECDSA signature.

The vote path is dormant: the strategy's getVotingPowerAt and getTotalVotingSupplyAt revert at the block (strat-vp, strat-supply), and voting and the quorum test both use them. Only the owner can set a new strategy; it is the executor 0x79426a1c (gov-owner), whose admin 0x17dd33ed (owner-admin) answers to 0xdabad81a (lvl2-owner), so only that chain of executors could reopen voting here.

The long executor 0x61910ecd holds no ETH or AAVE (le-eth, le-aave); whether any other executor is authorized was not read. The reserve's 553,530 AAVE (reservebal) move through the controller 0x3d569673 (fundsadmin), owned by 0x5300a1a1 (ctrlowner), which answers to 0xdabad81a (v3-owner); the reserve proxy's ProxyAdmin is owned by 0x5300a1a1 (reserve-admin, reserve-admin-owner), and the AAVE and stkAAVE proxies' ProxyAdmin by 0x17dd33ed (token-admin, stk-admin, token-admin-owner).

### Checks

- Header facts: this address alone, at block 26,630,000; the scaffold read the name AaveGovernanceV2, upgradeable no, admin 0x79426a1c, and 14 dollars of ETH held.
- Ruled out: an ERC-1271 step on the vote path (1125-1142).
- Ruled out: copies: the dossier lists one address for this code.
- Ruled out: ETH and the registry's priced tokens at the long executor: one Multicall3 read found none.

### Questions

- What the long executor still owns or administers elsewhere: only the reserve, the AAVE and stkAAVE proxies and its own balances were read; an ownership scan was not made.
- Governance V2's guardian can cancel proposals; it was not read at the block.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26630000.
- 2026-12-15: second reading (casparschwa): proposed re-rating from MEDIUM to LOW, kept at MEDIUM until a card check accepts it: the strategy reverts, so the vote path is dormant and only another governance could reopen it, and the reserve and AAVE admins answer to other executors; the treasury figure removed.
