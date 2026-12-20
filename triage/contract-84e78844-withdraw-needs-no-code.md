---
id: contract-84e78844-withdraw-needs-no-code
format: 2
title: "The operator's pots and players' rewards here require a codeless account"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless the holder of a pot or reward moves its account to code; then the payout refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0x84e788440e9d84ea0dc1b5c62c81fbcc7643e4c7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x84e788440e9d84ea0dc1b5c62c81fbcc7643e4c7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 109
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell the operator to take the pots out and players to claim rewards before their accounts take code."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0x84e788440e9d84ea0dc1b5c62c81fbcc7643e4c7"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE) in nine places"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x84e788440e9d84ea0dc1b5c62c81fbcc7643e4c7"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - evidence-1
- id: pot-selectors
  bytecode: "0x84e788440e9d84ea0dc1b5c62c81fbcc7643e4c7"
  has: "ae9c1962"
  says: "the dispatcher pushes the selector 0xae9c1962 of withdrawCommunityPot"
  for:
  - what
  - evidence-1
- id: caller-given-code
  call: "0x84e788440e9d84ea0dc1b5c62c81fbcc7643e4c7"
  data: "0xae9c1962"
  from: "0xf1f28ddf09d6af0e8e8629b3d98748640736859e"
  override:
    "0xf1f28ddf09d6af0e8e8629b3d98748640736859e":
      code: "0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032"
  reverts_with: "sorry humans only"
  says: "the community-pot payout reverts when the caller's account carries a Safe's code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-7702-code
  call: "0x84e788440e9d84ea0dc1b5c62c81fbcc7643e4c7"
  data: "0xae9c1962"
  from: "0xf1f28ddf09d6af0e8e8629b3d98748640736859e"
  override:
    "0xf1f28ddf09d6af0e8e8629b3d98748640736859e":
      code: "0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b"
  reverts_with: "sorry humans only"
  says: "the community-pot payout reverts when the caller's account carries an EIP-7702 designator"
  for:
  - what
  - evidence-2
  - justification
- id: caller-without-code
  call: "0x84e788440e9d84ea0dc1b5c62c81fbcc7643e4c7"
  data: "0xae9c1962"
  from: "0xf1f28ddf09d6af0e8e8629b3d98748640736859e"
  is: "0x"
  says: "the community-pot payout called by the operator's account, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: community-pot
  call: "0x84e788440e9d84ea0dc1b5c62c81fbcc7643e4c7"
  fn: "communityPot_()(uint256)"
  is: 70000000000000000
  says: "the community pot holds 0.07 ETH at the block"
  for:
  - evidence-2
  - notes
- id: team-pot
  call: "0x84e788440e9d84ea0dc1b5c62c81fbcc7643e4c7"
  fn: "teamPot_()(uint256)"
  is: 0
  says: "the team pot is empty at the block"
  for:
  - notes
- id: invite-reward-refused
  call: "0x84e788440e9d84ea0dc1b5c62c81fbcc7643e4c7"
  data: "0x9e8f2750"
  from: "0xf1f28ddf09d6af0e8e8629b3d98748640736859e"
  reverts_with: "you have no invite reward to withdraw"
  says: "the invite-reward claim from the same account stops at the reward check"
  for:
  - notes
- id: operator-code
  code: "0xf1f28ddf09d6af0e8e8629b3d98748640736859e"
  is: "empty"
  says: "the operator's account has no code today"
  for:
  - evidence-2
- id: operator-nonce
  nonce: "0xf1f28ddf09d6af0e8e8629b3d98748640736859e"
  is: 22
  says: "the operator's key has sent transactions"
  for:
  - notes
sources:
- who: "skylenet:T-01a29273-0872-7687-bc3e-dd216a26b031, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29273-0872-7687-bc3e-dd216a26b031, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gates, the pot reads and the replays hold on the node: the operator's pot payout succeeds as sent and reverts with the file's reason once the account carries code; the pot value is read on chain. The whose and rewards questions keep the entry a candidate."
  claims: "8ab65faf55c61b5632bd6fcbceab64c889c69de5871f50803257356418c7ae9d"
related: []
---

## What happens

This unverified order game pays its community and team pots only to the operator's account, and only when that account has no code; players claim rewards and refunds through functions with the same gate. If the account a pot or reward belongs to takes code, the payout refuses it for good.

## Evidence

- The [bytecode](https://etherscan.io/address/0x84e788440e9d84ea0dc1b5c62c81fbcc7643e4c7#code) reads the caller's code size in nine places and carries the revert reason "sorry humans only".
- [The operator's account](https://etherscan.io/address/0xf1f28ddf09d6af0e8e8629b3d98748640736859e) calls the community-pot payout successfully today; with a Safe's code or an EIP-7702 designator on the account, the same call reverts with "sorry humans only".

## Reviewer notes

### Mechanism

The code is an unverified order-and-invite game (order, enableInvite, getInviteInfo, the pots); it was read from its decompilation. withdrawCommunityPot (selector 0xae9c1962) and withdrawTeamPot (selector 0x82757f99) require the caller to be the operator's address, the game to be active, and the caller's code size to be zero, then transfer the pot to the caller and clear it. withdrawInviteReward (selector 0x9e8f2750) and withdrawOrderRefund (selector 0x1f0f2ce4) carry the same code-size gate and pay the caller's own reward or refund. The ETH the contract holds is the community pot. An account that adopts code under EIP-8298 keeps it for good, so what the game holds for the account stays here; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: the community pot reads 0.07 ETH and the team pot reads nothing. withdrawCommunityPot from 0xf1f28ddf09d6af0e8e8629b3d98748640736859e (no code, 22 transactions) succeeds; with a Safe proxy's code from 0x690f0581ececcf8389c223170778cd9d029606f2 or the 0xef0100 designator for 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b placed on the same account, it reverts with "sorry humans only". The invite-reward claim from the same account reverts with "you have no invite reward to withdraw", past the gate.

### Questions

- Whose money the community pot is (players pay into it through the entry that fills it, and only the operator's account can take it out) is not established by a funding check, so the field stays open.
- Which players, if any, hold invite rewards or order refunds here is not established: the three players probed stop at the reward check, so the balance the contract holds may belong to no claim.

### History

- 2026-12-20: read from its decompilation and filed from #3691's left-over holders.
