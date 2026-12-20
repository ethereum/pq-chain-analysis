---
id: contract-ee7bf1de-withdraw-needs-no-code
format: 2
title: "Buyers who move their account to code cannot withdraw from this game"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a buyer moves its account to code; then the game's withdraw refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0xee7bf1de6d7d9cd10cf55a8921846f2bc003b091"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xee7bf1de6d7d9cd10cf55a8921846f2bc003b091#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 123
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell buyers to withdraw before they move their accounts to code; the code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0xee7bf1de6d7d9cd10cf55a8921846f2bc003b091"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE) in four places"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0xee7bf1de6d7d9cd10cf55a8921846f2bc003b091"
  has: "736f7272792c2068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry, humans only"
  for:
  - evidence-1
- id: withdraw-selector
  bytecode: "0xee7bf1de6d7d9cd10cf55a8921846f2bc003b091"
  has: "8e19899e"
  says: "the dispatcher pushes the selector 0x8e19899e of withdraw"
  for:
  - what
  - evidence-1
- id: buy-tx
  tx: "0x7a2781477e95fbb47b27137db3af5c626cb62d4a555a426421b52bcb73f1820b"
  to: "0xee7bf1de6d7d9cd10cf55a8921846f2bc003b091"
  ok: true
  says: "the buyer's 0.2 ETH buy succeeded while the game ran"
  for:
  - evidence-2
- id: past-withdraw
  tx: "0x13fb31ad765eafaa56a55e6d7e801cfb7fb08de582b8a55aac681a2e9a1d6034"
  to: "0xee7bf1de6d7d9cd10cf55a8921846f2bc003b091"
  ok: true
  says: "the buyer's withdraw call succeeded while the game ran"
  for:
  - evidence-2
- id: caller-without-code
  call: "0xee7bf1de6d7d9cd10cf55a8921846f2bc003b091"
  data: "0x8e19899e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x45000e1345bf74fc92893b4ef981bff668db97b9"
  is: "0x"
  says: "withdraw called by the buyer, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: caller-safe-code
  call: "0xee7bf1de6d7d9cd10cf55a8921846f2bc003b091"
  data: "0x8e19899e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x45000e1345bf74fc92893b4ef981bff668db97b9"
  override:
    "0x45000e1345bf74fc92893b4ef981bff668db97b9":
      code: "0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032"
  reverts_with: "sorry, humans only"
  says: "withdraw reverts when the caller's account carries a Safe's code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-7702-code
  call: "0xee7bf1de6d7d9cd10cf55a8921846f2bc003b091"
  data: "0x8e19899e0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x45000e1345bf74fc92893b4ef981bff668db97b9"
  override:
    "0x45000e1345bf74fc92893b4ef981bff668db97b9":
      code: "0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b"
  reverts_with: "sorry, humans only"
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
  code: "0x45000e1345bf74fc92893b4ef981bff668db97b9"
  is: "empty"
  says: "the buyer's account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0x45000e1345bf74fc92893b4ef981bff668db97b9"
  is: 1913
  says: "the buyer's key has sent transactions"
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
  note: "tools/verify_card.py, another model, from --prepare: The gate, the selector, the buy and withdraw transactions and the replays hold on the node: the buyer's withdraw succeeds as sent and reverts with the file's reason once the account carries code. The amount question keeps the entry a candidate."
  claims: "e08e2b2dd06eaae595d008583c786e88f9dba3544e3b72a6eca155f57cb7adeb"
related: []
---

## What happens

This unverified hashcode game takes ETH from buyers and pays a buyer its recorded balance through a withdraw that refuses a caller with code. A buyer whose account moves to code can no longer take out what the game holds for it, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0xee7bf1de6d7d9cd10cf55a8921846f2bc003b091#code) reads the caller's code size in four places and carries the revert reason "sorry, humans only".
- [This buyer](https://etherscan.io/address/0x45000e1345bf74fc92893b4ef981bff668db97b9) bought into the game and withdrew while it ran; its withdraw call still succeeds today, and with code on the account it reverts with "sorry, humans only".

## Reviewer notes

### Mechanism

The code is an unverified "hashcode" game: the buy entry records each caller's ETH, a CFO-only approve function marks an order hash as payable, and withdraw (selector 0x8e19899e) requires the caller's code size to be zero and the caller's recorded balance to be nonzero, marks the hash used, then transfers to the caller (the bytecode's value call sits after the flag write). A CFO-only distribute pays an address the CFO names. An account that adopts code under EIP-8298 keeps it for good, so what the game holds for the buyer stays here; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: withdraw with the zero hash from 0x45000e1345bf74fc92893b4ef981bff668db97b9 (no code, 1,913 transactions) succeeds; with a Safe proxy's code from 0x690f0581ececcf8389c223170778cd9d029606f2 or the 0xef0100 designator for 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b placed on the same account, it reverts with "sorry, humans only". The same buyer bought 0.2 ETH twice and withdrew successfully in August 2018.

### Questions

- The size of the balance the game still holds for this buyer, and whether other buyers hold balances, is not established: the withdraw's transfer amount is read from storage that the decompiler does not lay out.

### History

- 2026-12-20: read from its decompilation and filed from #3691's left-over holders.
