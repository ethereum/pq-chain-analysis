---
id: contract-3033f753-withdraw-needs-no-code
format: 2
title: Bettors who move their account to code cannot withdraw their balance
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a bettor moves its account to code; then withdraw, the only payout, refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0x3033f7535ee265ab243f0ac1d51ac9df0ebc9d18"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3033f7535ee265ab243f0ac1d51ac9df0ebc9d18#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1903
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell bettors to withdraw their balance before they move their accounts to code; the game's code cannot change.
evidence_level: onchain
sources:
- who: "skylenet:T-01a28eae-aa2a-7700-b5ab-4cb597101628, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EXTCODESIZE gate at 0x1018 on withdraw, the only send to a caller; two bettors withdraw without code and it reverts with Safe code or a 7702 designator"
  claims: "73581ac869eb8480805039397f90313bd930ef52c62d0f9b86f38dfafa1c6656"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: both owed accounts found from state; whose users to mixed, because one is the deployer."
  claims: "5cefe897f141136c33b54c56b586520c5f146acd385034f12c740bcd5405547f"
related: []
checks:
- id: name
  call: "0x3033f7535ee265ab243f0ac1d51ac9df0ebc9d18"
  fn: "name()(string)"
  is: "Index Bet"
  says: "the contract answers the name Index Bet"
  for:
  - notes
- id: gate-reason
  bytecode: "0x3033f7535ee265ab243f0ac1d51ac9df0ebc9d18"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason sorry humans only"
  for:
  - what
  - evidence-1
- id: withdraw-selector
  bytecode: "0x3033f7535ee265ab243f0ac1d51ac9df0ebc9d18"
  has: "633ccfd60b"
  says: "the dispatcher carries the selector of withdraw"
  for:
  - what
  - evidence-1
- id: code-size
  bytecode: "0x3033f7535ee265ab243f0ac1d51ac9df0ebc9d18"
  has: "5b50803b801561105c57"
  says: "the withdraw path reads the caller's code size and tests whether it is zero"
  for:
  - what
  - evidence-1
  - justification
- id: caller-with-code
  call: "0x3033f7535ee265ab243f0ac1d51ac9df0ebc9d18"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "withdraw called from an address with code reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - evidence-2
- id: caller-without-code
  call: "0x3033f7535ee265ab243f0ac1d51ac9df0ebc9d18"
  data: "0x3ccfd60b"
  from: "0x1070bac0e2c0373ffaa339e65c115360435f12f0"
  is: "0x"
  says: "withdraw called from a bettor account without code succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0x1070bac0e2c0373ffaa339e65c115360435f12f0"
  is: "empty"
  says: "the bettor's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x1070bac0e2c0373ffaa339e65c115360435f12f0"
  is: 39
  says: "the bettor's key has sent transactions"
  for:
  - notes
- id: caller-without-code-2
  call: "0x3033f7535ee265ab243f0ac1d51ac9df0ebc9d18"
  data: "0x3ccfd60b"
  from: "0x16db246816e882279c8cda7b3b6aaaaa0dcc2625"
  is: "0x"
  says: "withdraw called from a second bettor account without code succeeds"
  for:
  - notes
- id: player-code-2
  code: "0x16db246816e882279c8cda7b3b6aaaaa0dcc2625"
  is: "empty"
  says: "the second bettor's account has no code today"
  for:
  - notes
- id: player-nonce-2
  nonce: "0x16db246816e882279c8cda7b3b6aaaaa0dcc2625"
  is: 2574
  says: "the second bettor's key has sent transactions"
  for:
  - notes
- id: contract-balance
  call: "0x3033f7535ee265ab243f0ac1d51ac9df0ebc9d18"
  fn: "getBalance()(uint256)"
  is: 1217396629356705985
  says: "the contract reports 1.22 ETH held for bettors"
  for:
  - evidence-2
  - notes
- id: caller-code-override
  call: "0x3033f7535ee265ab243f0ac1d51ac9df0ebc9d18"
  data: "0x3ccfd60b"
  from: "0x1070bac0e2c0373ffaa339e65c115360435f12f0"
  override:
    "0x1070bac0e2c0373ffaa339e65c115360435f12f0":
      code: "0x00"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the code-size check once the bettor's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-safe-code
  call: "0x3033f7535ee265ab243f0ac1d51ac9df0ebc9d18"
  data: "0x3ccfd60b"
  from: "0x1070bac0e2c0373ffaa339e65c115360435f12f0"
  override:
    "0x1070bac0e2c0373ffaa339e65c115360435f12f0":
      code: "0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the gate when the account carries a Safe proxy's code"
  for:
  - evidence-2
  - justification
- id: caller-7702-code
  call: "0x3033f7535ee265ab243f0ac1d51ac9df0ebc9d18"
  data: "0x3ccfd60b"
  from: "0x1070bac0e2c0373ffaa339e65c115360435f12f0"
  override:
    "0x1070bac0e2c0373ffaa339e65c115360435f12f0":
      code: "0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b"
  reverts_with: "sorry humans only"
  says: "the same call reverts at the gate when the account carries an EIP-7702 designator"
  for:
  - evidence-2
  - justification
- id: safe-code
  code: "0x690f0581ececcf8389c223170778cd9d029606f2"
  is: "contract"
  says: "the Safe code used in the override is deployed contract code"
  for:
  - evidence-2
- id: deployer
  tx: '0x0a63c0f9b924b55270314bf51f9ea2d8f9513e0e305b765b535bd37a7c3e1b2c'
  ok: true
  says: 0x16db2468 deployed the contract in this transaction
  for:
  - whose
  - notes
---

## What happens

Index Bet is a betting game that keeps each bettor's balance and pays it only in withdraw, which refuses a caller that has code. A bettor whose account moves to code can no longer withdraw, and the game's code cannot change.

## Evidence

- The [runtime code](https://etherscan.io/address/0x3033f7535ee265ab243f0ac1d51ac9df0ebc9d18#code) gates withdraw on a code-size check and carries the revert reason "sorry humans only".
- Called from a contract, withdraw reverts with "sorry humans only"; [a bettor account](https://etherscan.io/address/0x1070bac0e2c0373ffaa339e65c115360435f12f0) and [another](https://etherscan.io/address/0x16db246816e882279c8cda7b3b6aaaaa0dcc2625) succeed today; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

The unverified runtime code pushes the selector 0x3ccfd60b of withdraw; the function requires the caller to be the transaction origin, reads the caller's code size, and reverts with "sorry humans only" unless it is zero (the code-size test bytes are 5b50803b801561105c57; EXTCODESIZE at offset 0x1018). It then pays the caller's stored balance to msg.sender and zeroes it; it is the only ETH transfer to a caller in the code. An account that adopts code under EIP-8298 keeps it for good, so its balance stays here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: withdraw called from WETH reverts with "sorry humans only"; from 0x1070bac0e2c0373ffaa339e65c115360435f12f0 (no code, 39 transactions) and 0x16db246816e882279c8cda7b3b6aaaaa0dcc2625 (no code, 2574 transactions) it succeeds; with a state override that gives 0x1070bac0e2c0373ffaa339e65c115360435f12f0 one byte of code it reverts with the same reason. getBalance returns 1.217396629356705985 ETH, equal to the contract balance.
- Whose: withdraw was run from every address in the contract's calls and events (40): two succeed and are paid the whole balance between them, 1.0424 ETH to 0x1070bac0 and 0.1750 ETH to 0x16db2468, which deployed the contract. So 14.4% is the operator's: mixed.

### History

- 2026-12-19: read from the scan of caller-code gates on #3692; scaffolded by tools/new_finding.py at block 26664000.
- 2026-12-19: confirmed by a second reader (#3772); added the exit with a Safe proxy's code and with an EIP-7702 designator at the holder; named the gate's disassembly offset.
- 2026-12-20: #3960 read at block 26,670,000 (all transaction senders, log addresses and internal-call addresses): 2 bettors owed 1.21739663 ETH; 0 refused today (0.00000000 ETH); 0 delegated, 0 contracts.
- 2026-12-23: #4849: both owed accounts found from state; `whose` users to mixed, because one is the deployer.
