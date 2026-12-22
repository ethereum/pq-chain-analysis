---
id: contract-88c11f2b-signed-shortcut-lost
format: 2
title: Trading bot's signature check fails if its operator key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the one operator key, fixed in the code, moves to real code; nothing here can replace
  it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88c11f2b23e5a27f0d5ba30bc725af5c35559c14'
  code: bytecode
  code_url: https://etherscan.io/address/0x88c11f2b23e5a27f0d5ba30bc725af5c35559c14#code
  copies: 1
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Act through the operator's direct calls, or deploy a bot that asks it through ERC-1271, before the operator's
  account takes real code.
evidence_level: bytecode
checks:
- id: erc1271
  selector: '0x88c11f2b23e5a27f0d5ba30bc725af5c35559c14'
  fn: isValidSignature(bytes32,bytes)
  says: the code dispatches the ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x88c11f2b23e5a27f0d5ba30bc725af5c35559c14'
  has: '6020866080846001'
  says: the code calls the ecrecover precompile at address 1 with remaining gas
  for:
  - evidence-1
  - what
- id: signer-const
  bytecode: '0x88c11f2b23e5a27f0d5ba30bc725af5c35559c14'
  has: 73ad7149152a65e6ec97add7b1b1f917dcafcf9b21865114156103a357630b135d3f
  says: the recovered address is compared with the constant operator address before the magic value is returned
  for:
  - action
  - evidence-1
  - justification
  - what
- id: callers
  bytecode: '0x88c11f2b23e5a27f0d5ba30bc725af5c35559c14'
  has: 73d267fda7ecbe322e64bf807de06e8e2284b72da98114
  says: trading paths check the caller against constant operator addresses
  for:
  - action
  - what
  - whose
- id: op-delegation
  code: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the operator account holds an EIP-7702 delegation, not real code
  for:
  - evidence-2
  - justification
  - what
- id: op-nonce
  nonce: '0xad7149152a65e6ec97add7b1b1f917dcafcf9b21'
  is: 16957
  says: the operator key is live
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x88c11f2b23e5a27f0d5ba30bc725af5c35559c14'
  is: '0'
  says: the bot holds no ETH at the block
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-88c11f2b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost (PQ-19): the fixed key 0xad71 still runs the contract by a caller-gated
    direct call; refuter agreed'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: All claims settled by re-run checks: magic returned only for constant operator (signer-const), operator keeps direct calls (callers) and holds a 7702 delegation (op-delegation); bot holds 0 ETH."
  claims: "d2c01d260787467c65728ca142caa10803723021b82af84cfe83b2d947c98d67"
related: []
---

## What happens

This trading bot answers ERC-1271 requests by recovering the signer with ECDSA and comparing it with one operator address in its code. If that account takes real code, these checks fail; the operator still calls the bot directly, and its EIP-7702 delegation keeps working. The bot holds no ETH.

## Evidence

- The [bytecode](https://etherscan.io/address/0x88c11f2b23e5a27f0d5ba30bc725af5c35559c14#code) answers isValidSignature only when the recovered address equals the constant operator address.
- The [operator account](https://etherscan.io/address/0xad7149152a65e6ec97add7b1b1f917dcafcf9b21) holds an EIP-7702 delegation and has sent 16,957 transactions.

## Reviewer notes

### Mechanism

Selector 0x1626ba7e (isValidSignature) at 0x316: for a 65-byte or 64-byte (EIP-2098) signature it builds (hash, v, r, s), checks s below the half order, STATICCALLs the precompile at address 1 with all remaining gas, and returns the magic 0x1626ba7e only when the result equals the PUSH20 constant 0xad7149152a65e6ec97add7b1b1f917dcafcf9b21 (0x378 and 0x3fd); otherwise it returns another word. The contract has no storage-held signer and is not a proxy. Trading entry points require the caller (or tx.origin) to be one of eight constant addresses (routine at 0x580), and destroy() and delegate() require the caller to be the operator.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: a way to replace the signer: it is a PUSH20 constant in the runtime code; delegate() lets the operator delegatecall code, but that cannot change the runtime constant, and no proxy slot is set.
- Ruled out: the operator already having real code: it holds an EIP-7702 delegation, which EIP-8151 still recovers.
- Ruled out: a direct-call alternative for the same act: the bot's own trades go by direct calls from whitelisted callers, but no direct call stands in for the ERC-1271 answer that other protocols ask.

### Questions

- Which protocol asks this contract's isValidSignature (an order book, Permit2), and is the bot still in use? Its transactions need logs or an explorer to list.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
