---
id: contract-1a053763-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: candidate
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
  whose:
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
  from: "0x7c59bc02fb160a3a0225d69e9fb125d328ed7986"
  is: "0x"
  says: "withdraw called by the account, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: caller-safe-code
  call: "0x1a053763034a053eeeb17e0dab59afb1416071d1"
  data: "0x3ccfd60b"
  from: "0x7c59bc02fb160a3a0225d69e9fb125d328ed7986"
  override:
    "0x7c59bc02fb160a3a0225d69e9fb125d328ed7986":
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
  from: "0x7c59bc02fb160a3a0225d69e9fb125d328ed7986"
  override:
    "0x7c59bc02fb160a3a0225d69e9fb125d328ed7986":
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
  code: "0x7c59bc02fb160a3a0225d69e9fb125d328ed7986"
  is: "empty"
  says: "the calling account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0x7c59bc02fb160a3a0225d69e9fb125d328ed7986"
  is: 2890
  says: "the calling account's key has sent transactions"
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
  note: "tools/verify_card.py, another model, from --prepare: The gate, the withdraw selector and the replays hold on the node: the codeless caller's withdraw succeeds and the same call with a Safe's code or a 7702 designator reverts with the file's reason. The owed-balance question keeps the entry a candidate."
  claims: "75746babe96c1e80c61dac1d7a29e0995be42fd945e94dda161c1aa74af74726"
related: []
---

## What happens

This unverified FoMo3D-long game keeps its players' vault winnings and the round pot, and its withdraw function pays a player only when the caller has no code. A player whose account moves to code can no longer take out what the game holds for it, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0x1a053763034a053eeeb17e0dab59afb1416071d1#code) reads the caller's code size in eleven places and carries the revert reason "sorry humans only".
- [This player](https://etherscan.io/address/0x7c59bc02fb160a3a0225d69e9fb125d328ed7986) called withdraw three times, the last in August 2025; the call succeeds today and reverts with "sorry humans only" once the account carries code.

## Reviewer notes

### Mechanism

The code is an unverified FoMo3D-long fork (buyXid, buyXaddr, reLoadXaddr, potSwap, airDropPot_, the FoMo3D event names); it was read from its decompilation. withdraw (selector 0x3ccfd60b) requires the caller's code size to be zero and reverts with "sorry humans only" otherwise, then pays out through three transfers whose recipients' code sizes the bytecode also checks, the pattern of Solidity 0.4 transfers to the player's recorded address. The buy functions carry the same code-size gate with the revert reason "no vitalik, no". potSwap only accepts ETH into the next round's pot. An account that adopts code under EIP-8298 keeps it for good, so what the game holds for the player stays here; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: withdraw from 0x7c59bc02fb160a3a0225d69e9fb125d328ed7986 (no code, 2,890 transactions) succeeds; with a Safe proxy's code from 0x690f0581ececcf8389c223170778cd9d029606f2 or the 0xef0100 designator for 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b placed on the same account, it reverts with "sorry humans only". The same account called withdraw successfully at blocks 22,951,160, 22,978,673 and 23,252,007.
- The other functions accept ETH (the buys, potSwap) or only read; the bytecode holds one more value path, a selfdestruct to the address stored in slot 0.

### Questions

- Which accounts hold vault winnings here today, and how the remaining balance splits between the current round's pot and the vaults, is not established: withdraw succeeds without a transfer when the caller's vault holds nothing, so the successful call alone does not show an owed balance.
- The function that reaches the selfdestruct to the slot-0 address, and who can call it, is not read.

### History

- 2026-12-20: read from its decompilation and filed from #3691's left-over holders.
- 2026-12-24: #5097: at 26,690,000, the number of accounts owed is not established; at 26,699,774, the number refused is not established.
