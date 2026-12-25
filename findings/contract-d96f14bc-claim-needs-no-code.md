---
id: contract-d96f14bc-claim-needs-no-code
format: 2
title: A lottery winner whose account moves to code cannot claim its prize
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the winner moves its account to code; then the only claim refuses it.
category: migration-notice
pattern: PQ-26
study: null
as_of: 2026-12-19
block: 26664000
contract:
  address: '0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 149
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Tell the holder of the open prize to claim it before its account takes real code; the code cannot change.
evidence_level: onchain
checks:
- id: gate
  bytecode: '0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7'
  has: 339150813b
  says: the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE) in twelve places
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: '0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7'
  has: 736f7272792068756d616e73206f6e6c79
  says: the runtime code carries the revert reason sorry humans only
  for:
  - evidence-1
- id: claim-selector
  bytecode: '0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7'
  has: c129ff32
  says: the dispatcher pushes the selector 0xc129ff32 of the ticket claim
  for:
  - what
  - evidence-1
- id: winner-paid
  call: '0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7'
  data: '0xc129ff32000000000000000000000000000000000000000000000000000000000000000e'
  is: 0x
  from: '0xe34b4c7d7e63f36aa7b2738c3b39c0e6b731acde'
  says: the one winner left can claim ticket round 14 at the block
  for:
  - what
  - evidence-2
  - whose
  - justification
  - notes
- id: winner-safe
  call: '0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7'
  data: '0xc129ff32000000000000000000000000000000000000000000000000000000000000000e'
  reverts_with: sorry humans only
  from: '0xe34b4c7d7e63f36aa7b2738c3b39c0e6b731acde'
  override:
    '0xe34b4c7d7e63f36aa7b2738c3b39c0e6b731acde':
      code: '0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032'
  says: the same claim is refused when the winner's account carries a Safe's code
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: winner-7702
  call: '0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7'
  data: '0xc129ff32000000000000000000000000000000000000000000000000000000000000000e'
  reverts_with: sorry humans only
  from: '0xe34b4c7d7e63f36aa7b2738c3b39c0e6b731acde'
  override:
    '0xe34b4c7d7e63f36aa7b2738c3b39c0e6b731acde':
      code: '0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the same claim is refused when the account carries an EIP-7702 designator
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: prize
  call: '0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7'
  data: '0xbd5d9400000000000000000000000000000000000000000000000000000000000000000e'
  is: '0x000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000005b9b210000000000000000000000000000000000000000000000000002a303fe4b530000000000000000000000000000000000000000000000000000015181ff25a98000000000000000000000000000000000000000000000000000015181ff25a98000'
  from: '0xe34b4c7d7e63f36aa7b2738c3b39c0e6b731acde'
  says: round 14 records a prize of 0.095 ETH a share and 0.095 ETH still unclaimed
  for:
  - evidence-1
  - whose
  - notes
- id: holds
  call: '0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7'
  data: '0x12065fe0'
  is: '0x000000000000000000000000000000000000000000000000015181ff25a98006'
  says: the contract reports a balance of 0.095 ETH
  for:
  - evidence-1
  - whose
  - notes
- id: other-refused
  call: '0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7'
  data: '0xc129ff32000000000000000000000000000000000000000000000000000000000000000e'
  reverts_with: no match num found
  from: '0xeab2c050b4c88b7a12d94063456758b838e02d68'
  says: another buyer has no match in round 14
  for:
  - notes
- id: kill-refused
  call: '0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7'
  data: '0x41c0e1b5'
  reverts: true
  from: '0xd50abd2a32787d33804dd6e64e064e4950d8c3e2'
  says: the owner cannot take the balance while it is not zero
  for:
  - justification
  - whose
  - notes
- id: winner-code
  code: '0xe34b4c7d7e63f36aa7b2738c3b39c0e6b731acde'
  is: empty
  says: the winner has no code today
  for:
  - evidence-2
  - notes
- id: winner-buy
  tx: '0x994d41748493c1b1fe1862c586219bc71fba364d3b7b8fd0a7df357d8d6f8994'
  to: '0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7'
  ok: true
  says: the winner's last purchase, in 2018
  for:
  - notes
sources:
- who: skylenet:T-01a29273-0872-7687-bc3e-dd216a26b031, Claude
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: skylenet:T-01a29273-0872-7687-bc3e-dd216a26b031, Claude
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: 'tools/verify_card.py, another model, from --prepare: The gates, the claim selector, the buy transaction and the replay pair
    hold on the node: with code the claim reverts with the file''s reason, past the gate without it. Whether any ticket remains claimable
    stays open.'
  claims: 8a0869c175629845ebba5bd8609e3d7dcd86283c97fd39b741947466bec19c89
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The one open prize, round 14, is claimable at the block and refused once its winner has code; the owner's kill needs an empty contract."
  claims: "1f0862d547382a310c2b0aba6c75744bc0c822984ad53d664c1588c075afa944"
related: []
---

## What happens

This lottery pays a winning ticket only to a caller without code. One prize is still open: 0.095 ETH, the contract's balance, for one player. If that player's account moves to code first, the claim refuses it, nobody else can take the prize, and the code cannot change.

## Evidence

- The [contract](https://etherscan.io/address/0xd96f14bcaf5c9fecc8bd7f8cb1f8c1666c0983f7#code) records 0.095 ETH of round 14 as unclaimed, which is its balance, and carries the reason "sorry humans only".
- [The winner](https://etherscan.io/address/0xe34b4c7d7e63f36aa7b2738c3b39c0e6b731acde) can claim it at the block; with a Safe's code or an EIP-7702 designator on the same account, the claim is refused.

## Reviewer notes

### Mechanism

The code is an unverified ticket game; it was read from its decompilation. The buy entry (selector 0xc7b82e46) takes ETH and carries an "Order Amount Error" check. The claim (selector 0xc129ff32, named ticket by the ABI match) requires the caller's code size to be zero, reverting with "sorry humans only" otherwise, checks the claim against the game's phase, and transfers the ticket's prize to msg.sender. Two view functions that report a caller's prize and locked balance carry the same gate. The gate reads the caller's own code size (CALLER, EXTCODESIZE), never ORIGIN, and the claim's transfer to the caller is at 0x1199. kill (selector 0x41c0e1b5) lets the owner in slot 2 destroy the contract only when its balance is zero, so it moves no ETH. A claim expires once the round counter is more than 144 ahead of the ticket's round; the counter is at 17 and moves only when someone plays. An account that adopts code under EIP-8298 keeps it for good, so what the game owes the holder stays here; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- Every account that ever called the contract was tested: 18 accounts by 18 rounds (0 to 17), as calls at block 26,664,000. Exactly one claim passes: round 14 by 0xe34b4c7d7e63f36aa7b2738c3b39c0e6b731acde.
- The caller list is complete: XATU's traces show direct calls only, and a ticket is recorded for its caller.
- On a local fork the claim paid 0.095 ETH and left 6 wei; a second claim failed.
- The contract handles ETH only; the claim makes no token call.

### History

- 2026-12-20: read from its decompilation and filed from #3691's left-over holders.
- 2026-12-20: #3976: the payout path read again from the runtime bytecode at block 26,664,000: the gate reads the caller's code size, and only the claim pays a holder; which tickets remain claimable stays open.
- 2026-12-23: settled for #4809: counted the owed accounts from the game's state. One prize is open, and it is the balance but for 6 wei. Corrected kill, which needs an empty contract.
- 2026-12-24: #5097: at 26,690,000, 1 account; no refused account is established at 26,699,774.
