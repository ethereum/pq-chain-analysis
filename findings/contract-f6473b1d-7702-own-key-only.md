---
id: contract-f6473b1d-7702-own-key-only
format: 2
title: Sweep-logic account stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xf6473b1d9d45fab88307dd33153de2bbe444a21d"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf6473b1d9d45fab88307dd33153de2bbe444a21d#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xf6473b1d9d45fab88307dd33153de2bbe444a21d'
  is: delegation
  target: '0x2051cc4579d7bddd6da39c28987f49f4360cccd0'
  says: the account's code is an EIP-7702 delegation to the logic at 0x2051cc45
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0xf6473b1d9d45fab88307dd33153de2bbe444a21d'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf6473b1d9d45fab88307dd33153de2bbe444a21d'
  is: '100000000000000'
  says: the account holds 0.0001 ETH
  for:
  - evidence-2
- id: entry
  bytecode: '0x2051cc4579d7bddd6da39c28987f49f4360cccd0'
  has: 578063abec840c1461012d57
  says: the dispatch of the logic's signed sweep entry 0xabec840c
  for:
  - evidence-1
  - what
- id: executor
  bytecode: '0x2051cc4579d7bddd6da39c28987f49f4360cccd0'
  has: 336001600160a01b037f000000000000000000000000c6148f06df42a82fdcfd01d7b85203bceab4228116146102e6
  says: CALLER compared by EQ with the fixed executor 0xc6148f06, then a branch to the rest of the entry
  for:
  - what
- id: own
  bytecode: '0x2051cc4579d7bddd6da39c28987f49f4360cccd0'
  has: 610394610217308888610757565b90506001600160a01b03811630146103ee57
  says: a recovered address from the routine at 0x0757, masked and compared by EQ with ADDRESS, then a branch on equal
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x2051cc4579d7bddd6da39c28987f49f4360cccd0'
  has: 604051602081039080840390855afa158015610a7857
  says: GAS STATICCALL whose result is checked, the logic's call to the ecrecover precompile with all gas
  for:
  - evidence-1
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every path that moves value or changes the account's state needs CALLER == the immutable executor together with a signature recovering ADDRESS (the account); checks ok at 26650000"
  claims: "0331f9fd6c475c68b498d88e6475488a9ded820e573dc9c96c77634a0b2668d6"
related: []
---

## What happens

This account runs unverified sweep logic through an EIP-7702 delegation, which keeps working. A fixed executor moves its assets only with a signature recovering the account itself. As real code its key would recover nothing and it could not send, so the account could no longer act.

## Evidence

- The [logic's code](https://etherscan.io/address/0x2051cc4579d7bddd6da39c28987f49f4360cccd0#code) runs a signed sweep only when the signature recovers the account itself.
- The [account](https://etherscan.io/address/0xf6473b1d9d45fab88307dd33153de2bbe444a21d) delegates to this logic, has nonce 1 and holds 0.0001 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0x2051cc4579d7bddd6da39c28987f49f4360cccd0, whose revert strings name it a drain executor. Its only entry that changes anything, 0xabec840c, requires CALLER to equal the immutable executor 0xc6148f06df42a82fdcfd01d7b85203bceab42281 (pc 0x269-0x299), a deadline (pc 0x2e6) and a non-zero destination, then recovers the signer over a digest that includes ADDRESS (routine 0x0757, ecrecover STATICCALL pc 0xa69) and requires it to equal ADDRESS (pc 0x394-0x3a6) before moving assets (CALL pc 0x513, 0x674). The other entries are views (0x15b077d9 verifies a signature, domainSeparator, VERSION, executor and others). The executor only submits; it cannot act without the account's signature. There is no owner, stored key or ERC-1271 path. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: it could no longer act. 1 account delegates to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0x2051cc4579d7bddd6da39c28987f49f4360cccd0)
- the delegate 0x2051cc4579d7bddd6da39c28987f49f4360cccd0 is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0xf6473b1d9d45fab88307dd33153de2bbe444a21d: not verified
- Sourcify/Blockscout/Routescan for 0x2051cc4579d7bddd6da39c28987f49f4360cccd0: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Etherscan's getsourcecode for the delegate returned no source at 2026-12-18.
- Bytecode read (disassembly of the runtime code at the block): the dispatcher, the executor check, the recovery and its comparison with ADDRESS. Each checked byte sequence occurs once in the code.
- Ruled out: another key, owner or module: the code has no SLOAD or SSTORE; the executor is a constant.
- Ruled out: a fixed gas amount: the ecrecover call forwards GAS.
- Second reading (#3551): every bytecode path to SSTORE, CALL, DELEGATECALL or CREATE that moves value or changes the account's state, listed per selector with its comparisons, needs CALLER == the immutable executor together with a signature recovering ADDRESS (the account). As real code the account recovers nothing and cannot send, so none can run; this settles the replay question.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-18: confirmed on a second reading (#3551) from the bytecode paths and, where verified, the source.
