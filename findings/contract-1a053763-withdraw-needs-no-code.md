---
id: contract-1a053763-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then the game's withdraw refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0x1a053763034a053eeeb17e0dab59afb1416071d1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x1a053763034a053eeeb17e0dab59afb1416071d1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 132
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their winnings before they move their accounts to code; the code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0x1a053763034a053eeeb17e0dab59afb1416071d1"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0x1a053763034a053eeeb17e0dab59afb1416071d1"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - evidence-1
- id: withdraw-selector
  bytecode: "0x1a053763034a053eeeb17e0dab59afb1416071d1"
  has: "633ccfd60b"
  says: "the dispatcher pushes the selector 0x3ccfd60b of withdraw"
  for:
  - what
  - evidence-1
- id: caller-without-code
  call: "0x1a053763034a053eeeb17e0dab59afb1416071d1"
  data: "0x3ccfd60b"
  from: "0xc69e2f6b80e447152d46fa3bb9252e755b250048"
  is: "0x"
  says: "withdraw called by the account, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: caller-safe-code
  call: "0x1a053763034a053eeeb17e0dab59afb1416071d1"
  data: "0x3ccfd60b"
  from: "0xc69e2f6b80e447152d46fa3bb9252e755b250048"
  override:
    "0xc69e2f6b80e447152d46fa3bb9252e755b250048":
      code: "0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032"
  reverts_with: "sorry humans only"
  says: "withdraw reverts when the caller's account carries a Safe's code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-7702-code
  call: "0x1a053763034a053eeeb17e0dab59afb1416071d1"
  data: "0x3ccfd60b"
  from: "0xc69e2f6b80e447152d46fa3bb9252e755b250048"
  override:
    "0xc69e2f6b80e447152d46fa3bb9252e755b250048":
      code: "0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b"
  reverts_with: "sorry humans only"
  says: "withdraw reverts when the caller's account carries an EIP-7702 designator"
  for:
  - what
  - evidence-2
  - justification
- id: safe-code
  code: "0x690f0581ececcf8389c223170778cd9d029606f2"
  is: "contract"
  says: "the Safe code used in the override is deployed contract code"
  for:
  - evidence-2
- id: user-code
  code: "0xc69e2f6b80e447152d46fa3bb9252e755b250048"
  is: "empty"
  says: "the calling account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0xc69e2f6b80e447152d46fa3bb9252e755b250048"
  is: 14
  says: "the calling account's key has sent transactions"
  for:
  - notes
- id: owed-6
  call: "0x1a053763034a053eeeb17e0dab59afb1416071d1"
  data: "0x630664340000000000000000000000000000000000000000000000000000000000000006"
  is: "0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007c09fda17e8e0000000000000000000000000000000000000000000000000000000000000000"
  says: "the game owes the player with number 6 0.000136 ETH"
  for: [what, evidence-2, justification]
- id: owed-5
  call: "0x1a053763034a053eeeb17e0dab59afb1416071d1"
  data: "0x630664340000000000000000000000000000000000000000000000000000000000000005"
  is: "0x00000000000000000000000000000000000000000000000000426d5de640f0a200000000000000000000000000000000000000000000000001087d66077db5da0000000000000000000000000000000000000000000000000000000000000000"
  says: "it owes the player with number 5 0.0931 ETH, more than it holds"
  for: [evidence-3, whose, notes]
- id: owed-3
  call: "0x1a053763034a053eeeb17e0dab59afb1416071d1"
  data: "0x630664340000000000000000000000000000000000000000000000000000000000000003"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000da475abf000"
  says: "it owes the player with number 3 0.000015 ETH"
  for: [notes]
- id: player-6
  call: "0x1a053763034a053eeeb17e0dab59afb1416071d1"
  data: "0xde7874f30000000000000000000000000000000000000000000000000000000000000006"
  is: "0x000000000000000000000000c69e2f6b80e447152d46fa3bb9252e755b250048626c6f636b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000"
  says: "player number 6 is the account named here"
  for: [evidence-2]
- id: player-5
  call: "0x1a053763034a053eeeb17e0dab59afb1416071d1"
  data: "0xde7874f30000000000000000000000000000000000000000000000000000000000000005"
  is: "0x00000000000000000000000046f01fbe3e0fa6b292abc58d8e36bd8c371cc9b4717569636b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000426d5de640f0a200000000000000000000000000000000000000000000000000ae6f93b8f52fbd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000"
  says: "player number 5 is the account named here"
  for: [evidence-3, whose]
- id: operator-slot
  storage: "0x1a053763034a053eeeb17e0dab59afb1416071d1"
  slot: "0x0"
  is: "0x00000000000000000000000046f01fbe3e0fa6b292abc58d8e36bd8c371cc9b4"
  says: "slot 0 names player 5's account, the only one that may empty the game"
  for: [what, evidence-3, whose]
- id: operator-empties
  call: "0x1a053763034a053eeeb17e0dab59afb1416071d1"
  data: "0xc4fec4d5"
  from: "0x46f01fbe3e0fa6b292abc58d8e36bd8c371cc9b4"
  override:
    "0x46f01fbe3e0fa6b292abc58d8e36bd8c371cc9b4":
      code: "0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b"
  is: "0x"
  says: "that account's call of 0xc4fec4d5, which destroys the contract to slot 0's account, succeeds even when it carries code"
  for: [what, evidence-3, whose]
- id: other-cannot-empty
  call: "0x1a053763034a053eeeb17e0dab59afb1416071d1"
  data: "0xc4fec4d5"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "error"
  says: "another account's call of it reverts"
  for: [what, evidence-3]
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
  note: "tools/verify_card.py, another model, from --prepare: The gate, the withdraw selector and the replays hold on the node: the codeless caller's withdraw succeeds and the same call with a Safe's code or a 7702 designator reverts with the file's reason. The owed-balance question keeps the entry a candidate."
  claims: "75746babe96c1e80c61dac1d7a29e0995be42fd945e94dda161c1aa74af74726"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw refuses a player owed 0.000136 ETH once its account carries code; the operator's account can empty the game either way; every check re-ran."
  claims: "ffe86255b2ae28a7ab19f551cf93c3eb1aa701a796d9c1e397464a3d6453de4e"
related: []
---

## What happens

This unverified FoMo3D-style game pays a player's winnings through withdraw, and only when the caller has no code. A player whose account moves to code can no longer take out what the game owes it. The code cannot change, and the one function that empties it pays only the operator's account.

## Evidence

- The [bytecode](https://etherscan.io/address/0x1a053763034a053eeeb17e0dab59afb1416071d1#code) reads the caller's code size and carries the revert reason "sorry humans only".
- [This player](https://etherscan.io/address/0xc69e2f6b80e447152d46fa3bb9252e755b250048) is owed 0.000136 ETH. Its withdraw succeeds today and reverts with "sorry humans only" once the account carries code.
- The [operator's account](https://etherscan.io/address/0x46f01fbe3e0fa6b292abc58d8e36bd8c371cc9b4) is owed 0.0931 ETH, more than the game holds, and can empty it with a direct call, also with code.

## Reviewer notes

### Mechanism

The code is an unverified FoMo3D-long fork (buyXid, buyXaddr, reLoadXaddr, potSwap, airDropPot_, the FoMo3D event names); it was read from its decompilation. withdraw (selector 0x3ccfd60b) requires the caller's code size to be zero and reverts with "sorry humans only" otherwise, then pays the player's recorded address. The buy functions carry the same code-size gate with the revert reason "no vitalik, no". potSwap only accepts ETH into the next round's pot. 0xc4fec4d5 requires the caller to be the address in slot 0 and destroys the contract to it. An account that adopts code under EIP-8298 keeps it for good, so what the game holds for the player stays here; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000, player numbers 1 to 48 were read: seven are taken (1 to 6 and 12). getPlayerVaults gives 0.09314487 ETH for number 5, 0.00013638 for number 6, 0.000015 for number 3 and 0 for the others, against 0.08466561 ETH held. None of the seven accounts has code.
- On a local fork of that block, withdraw pays numbers 3 and 6 exactly those amounts. Number 5's withdraw reverts, because it is owed more than the game holds; its 0xc4fec4d5 pays it the whole balance.
- withdraw from number 6 (no code, nonce 14) succeeds; with a Safe proxy's code from 0x690f0581ececcf8389c223170778cd9d029606f2 or the 0xef0100 designator for 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b placed on the same account, it reverts with "sorry humans only".
- Whose money: the operator's account is owed 99.8% of what is owed, and more than the balance. What other players would lose is 0.000151 ETH.

### History

- 2026-12-20: read from its decompilation and filed from #3691's left-over holders.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; at 26,699,774, the number refused is not established.
- 2026-12-27: both questions answered and confirmed: who is owed, and who can destroy the contract. The example is now a player the game owes; the one before it was owed nothing.
