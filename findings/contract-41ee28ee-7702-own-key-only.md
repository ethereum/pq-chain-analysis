---
id: contract-41ee28ee-7702-own-key-only
format: 2
title: Account's own-key signatures stop if it takes this unverified logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x41ee28ee05341e7fdddc8d433ba66054cd302ca1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x41ee28ee05341e7fdddc8d433ba66054cd302ca1#code
  proxy_of:
  copies: 2
  family: '0x7b701e432908a127a4725da2d9d6ee43aaa74db193e2bf0797e18a9c9b23b887'
  upgradeable:
  admin:
value:
  usd: 8977
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0x41ee28ee05341e7fdddc8d433ba66054cd302ca1'
  is: delegation
  target: '0xd452e4fbff356ca74463b9de654aec4f61c9e311'
  says: the account's code is an EIP-7702 delegation to 0xd452e4fb
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x41ee28ee05341e7fdddc8d433ba66054cd302ca1'
  is: 153084
  says: the account's nonce is 153084
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x41ee28ee05341e7fdddc8d433ba66054cd302ca1'
  is: '692714670793520518'
  says: the account holds 0.6927 ETH
  for:
  - evidence-3

- id: sel
  bytecode: '0xd452e4fbff356ca74463b9de654aec4f61c9e311'
  has: 'ab98c5f8'
  says: the delegate dispatches the signed path 0xab98c5f8
  for:
  - evidence-2
- id: no1271
  selector: '0xd452e4fbff356ca74463b9de654aec4f61c9e311'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the delegate has no ERC-1271 function
  for:
  - notes

- id: relay
  bytecode: '0xd452e4fbff356ca74463b9de654aec4f61c9e311'
  has: 9ccc2f3ecde026230e11a5c8799ac7524f2bb294
  says: the signed path names one fixed caller
  for:
  - what
  - evidence-1
  - justification
- id: relaycode
  code: '0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294'
  is: contract
  says: the fixed caller is a contract
  for:
  - notes
- id: execsel
  bytecode: '0xd452e4fbff356ca74463b9de654aec4f61c9e311'
  has: 1e1bff3f
  says: the delegate has a function that sets executors
  for:
  - evidence-2

- id: execadded
  logs: '0x41ee28ee05341e7fdddc8d433ba66054cd302ca1'
  topic: '0x278b09622564dd3991fe7744514513d64ea2c8ed2b2b9ec1150ad964fde80a99'
  from: 26577077
  to: 26577077
  count: 5
  says: five ExecutorSet(true) events, all in the transaction at block 26,577,077
  for:
  - notes
- id: exec1
  call: '0x41ee28ee05341e7fdddc8d433ba66054cd302ca1'
  data: '0xdebfda300000000000000000000000001b59718eafa2bffe5318e07c1c3cb2edde354f9c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: executor 0x1b59718eafa2bffe5318e07c1c3cb2edde354f9c is set
  for:
  - notes
- id: exec2
  call: '0x41ee28ee05341e7fdddc8d433ba66054cd302ca1'
  data: '0xdebfda3000000000000000000000000074a4c2e957747fddee20d251fd75a75e8b63ba8f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: executor 0x74a4c2e957747fddee20d251fd75a75e8b63ba8f is set
  for:
  - notes
- id: exec3
  call: '0x41ee28ee05341e7fdddc8d433ba66054cd302ca1'
  data: '0xdebfda30000000000000000000000000be75079fd259a82054caab2ce007cd0c20b177a8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: executor 0xbe75079fd259a82054caab2ce007cd0c20b177a8 is set
  for:
  - notes
- id: exec4
  call: '0x41ee28ee05341e7fdddc8d433ba66054cd302ca1'
  data: '0xdebfda30000000000000000000000000d07477d008280afb437706fd3f7d4561b87512a8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: executor 0xd07477d008280afb437706fd3f7d4561b87512a8 is set
  for:
  - notes
- id: exec5
  call: '0x41ee28ee05341e7fdddc8d433ba66054cd302ca1'
  data: '0xdebfda30000000000000000000000000ff764b36272177d5fb4e5f17c8fa3d27b2323a84'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: executor 0xff764b36272177d5fb4e5f17c8fa3d27b2323a84 is set
  for:
  - notes

- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg shows the delegation; the bytecode checks back the signed path and its relayer the card describes; the open question on executors keeps it a candidate"
  claims: "ecca6247fa4e15d8831cf40a4968178ec2138d78d58f52ca64739c20a47d6364"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at the block: the delegation, the fixed-caller signed path, and the five executors named in the block 26,577,077 transaction with isExecutor true for each."
  claims: "fe66a461792de4b6bac79b1fcaea939e72ef142a2b176cfb91f4f2031ecd6b92"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at the block: the delegation, the fixed-caller signed path, and the five executors named in the block 26,577,077 transaction with isExecutor true for each."
  claims: "b678b118bfff6d8e9ec534855a6d46af0f235befa57a93fc447dc5a3951d7232"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: Its delegate runs the account's signed calls only from one fixed contract, and only with a signature that recovers to the account. All 16 checks re-ran ok on the node at block 26,590,000."
  claims: "fe66a461792de4b6bac79b1fcaea939e72ef142a2b176cfb91f4f2031ecd6b92"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its signed calls, relayed by one fixed contract, need a signature that recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- Its [delegate](https://etherscan.io/address/0xd452e4fbff356ca74463b9de654aec4f61c9e311#code) runs the account's signed calls only from one fixed contract, and only with a signature that recovers to the account.
- Its [delegate](https://etherscan.io/address/0xd452e4fbff356ca74463b9de654aec4f61c9e311#code) is unverified bytecode that also lets executors the account names act for it.
- The [account](https://etherscan.io/address/0x41ee28ee05341e7fdddc8d433ba66054cd302ca1) delegates to this code, has nonce 153084 and holds 0.6927 ETH.

## Reviewer notes

### Mechanism

The address is an EOA delegating to unverified 0xd452e4fbff356ca74463b9de654aec4f61c9e311. From the decompiled code: the account's signed path, 0xab98c5f8, runs only for the fixed caller 0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294 and requires a 65-byte signature that recovers, with ecrecover, to the account's own address. The account itself can also mark executors (0x1e1bff3f, event ExecutorSet), which may then act for it; the delegate refuses to run at its own address or on another chain. As a delegation the account keeps recovering under EIP-8151; as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending.

At the block five executors are set, all named true in one transaction at block 26,577,077: 0x1b59718eafa2bffe5318e07c1c3cb2edde354f9c, 0x74a4c2e957747fddee20d251fd75a75e8b63ba8f, 0xbe75079fd259a82054caab2ce007cd0c20b177a8, 0xd07477d008280afb437706fd3f7d4561b87512a8 and 0xff764b36272177d5fb4e5f17c8fa3d27b2323a84; isExecutor returns true for each at the block.

### Checks

- eth_getCode at block 26,590,000: 23 bytes (an EIP-7702 delegation to 0xd452e4fbff356ca74463b9de654aec4f61c9e311)
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- owner() and admin() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x41ee28ee05341e7fdddc8d433ba66054cd302ca1: not verified
- Sourcify/Blockscout for 0xd452e4fbff356ca74463b9de654aec4f61c9e311: not verified
- value at block 26,590,000: 0.69 ETH + 2 priced tokens = $8,977
- Delegated accounts: 2 accounts delegate to 0xd452e4fb at block 26,590,000 (XATU code diffs from block 26,438,999, each account's latest delegation); this one holds the most ETH (XATU balance diffs). Value at block 26,590,000: 0.69 ETH + 2 priced tokens = $8,977.
- Ruled out: the delegate's own address as the row's subject: a contract nothing uses as an account.
- ExecutorSet logs read on the account: the five events of block 26,577,077, all setting an executor true; isExecutor(address) called on the account for each of the five: 1.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-14: answered the open question (parithosh:01a25f3a-cd7a, Zhipu GLM): five executors are set at the block — 0x1b59718eafa2bffe5318e07c1c3cb2edde354f9c, 0x74a4c2e957747fddee20d251fd75a75e8b63ba8f, 0xbe75079fd259a82054caab2ce007cd0c20b177a8, 0xd07477d008280afb437706fd3f7d4561b87512a8, 0xff764b36272177d5fb4e5f17c8fa3d27b2323a84, all named in one transaction at block 26,577,077 — and they would keep acting after a migration. Moved to findings/ as a candidate; the finder's own check cannot confirm (left for another participant).
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies stay 2, every account on the delegate at block 26,590,000 (#3670).
