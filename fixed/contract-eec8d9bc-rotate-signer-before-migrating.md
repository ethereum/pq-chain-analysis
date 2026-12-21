---
id: contract-eec8d9bc-rotate-signer-before-migrating
format: 2
title: Bridge stops unlocking if its operator moves their account to real code
status: candidate
severity: INFORMATIONAL
justification: Unlock fails once the operator's account takes real code; the owner, the same account, can replace
  the operator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5'
  code: bytecode
  code_url: https://etherscan.io/address/0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe04c5a43dd1a6c9a70fae558ea91bf7ca1e84ed1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Call setOperator with a new key before the owner and operator account moves to real code.
evidence_level: bytecode
checks:
- id: ecr
  bytecode: '0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5'
  has: 60019060a0016020604051602081039080840390855afa15801561
  says: the code calls precompile address 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5'
  has: 6001546001600160a01b0316610ae66105b988888888611005565b6001600160a01b031614610b34
  says: the recovered address is compared with the address stored in slot 1
  for:
  - evidence-1
  - justification
  - what
- id: unlock
  selector: '0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5'
  fn: unlock(address,address,uint256,uint256,bytes)
  says: the unlock function that takes a signature is present
  for:
  - evidence-1
  - what
- id: side
  call: '0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5'
  fn: side()(uint8)
  is: 0
  says: the contract is on side 0, the anchor side
  for:
  - what
- id: side-unlock
  bytecode: '0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5'
  has: 60007f00000000000000000000000000000000000000000000000000000000000000006001811115610a3057610a306112b3565b
  says: unlock requires side 0, and mint requires side 1
  for:
  - what
- id: operator
  call: '0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5'
  fn: operator()(address)
  is: '0xe04c5a43dd1a6c9a70fae558ea91bf7ca1e84ed1'
  says: the stored operator at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5'
  fn: owner()(address)
  is: '0xe04c5a43dd1a6c9a70fae558ea91bf7ca1e84ed1'
  says: the owner is the same account
  for:
  - evidence-2
  - justification
  - what
- id: op-code
  code: '0xe04c5a43dd1a6c9a70fae558ea91bf7ca1e84ed1'
  is: empty
  says: the operator's account has no code at the block
  for:
  - evidence-2
  - what
- id: setop
  selector: '0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5'
  fn: setOperator(address)
  says: a function that replaces the operator is present
  for:
  - action
  - justification
- id: setop-guard
  call: '0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5'
  fn: setOperator(address)()
  args:
  - '0xe04c5a43dd1a6c9a70fae558ea91bf7ca1e84ed1'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000001234'
  says: any other caller of setOperator is refused
  for:
  - action
  - justification
- id: setop-owner
  call: '0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5'
  fn: setOperator(address)()
  args:
  - '0xe04c5a43dd1a6c9a70fae558ea91bf7ca1e84ed1'
  from: '0xe04c5a43dd1a6c9a70fae558ea91bf7ca1e84ed1'
  is: ''
  says: the owner's call to setOperator goes through
  for:
  - action
  - justification
- id: balance
  call: '0x3e18342c65be17e2622b0c5124cffba787fe03c0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5'
  is: 1000010000000000000000000000
  says: the bridge holds 1,000,010,000 tokens of noone
  for:
  - what
- id: deposit-1
  logs: '0x3e18342c65be17e2622b0c5124cffba787fe03c0'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25826317
  to: 25826317
  topics:
  - '0x000000000000000000000000e04c5a43dd1a6c9a70fae558ea91bf7ca1e84ed1'
  - '0x000000000000000000000000eec8d9bc8df9c13165804c2c9ddab8e75939ceb5'
  count: 1
  says: one transfer of 1,000,000,000 tokens from the operator to the bridge in block 25,826,317
  has: '0x0000000000000000000000000000000000000000033b2e3c9fd0803ce8000000'
  for:
  - evidence-3
  - what
- id: deposit-2
  logs: '0x3e18342c65be17e2622b0c5124cffba787fe03c0'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25832639
  to: 25832639
  topics:
  - '0x000000000000000000000000e04c5a43dd1a6c9a70fae558ea91bf7ca1e84ed1'
  - '0x000000000000000000000000eec8d9bc8df9c13165804c2c9ddab8e75939ceb5'
  count: 1
  says: one transfer of 10,000 tokens from the operator to the bridge in block 25,832,639
  has: '0x00000000000000000000000000000000000000000000021e19e0c9bab2400000'
  for:
  - evidence-3
  - what
- id: dep-tx
  tx: '0xada1d5d33c9d304059fff883d9692ea54fdc55df44dd8d9e206b2dca8f9f09c4'
  to: '0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5'
  ok: true
  says: the deposit succeeded and was a call to the bridge
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-eec8d9bc, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bridge stops unlocking if its operator moves their account to real code. This bridge releases locked
    tokens when its stored operator signs an unlock with ECDSA. The operator is also the owner; its two deposits
    add up to the tokens held here. If that account takes real code, its signatures stop counting; an EIP-7702 delegation
    keeps working. Call setOperator with a new key before the owner and operator account moves to real code. INFORMATIONAL
    PQ-17 (candidate), kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check
    shows whose money it is).'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the tokens held are the operator's own (deposit-1 and deposit-2 come from the operator, which is also the owner), so the one who would lose is the one who signs and acts; and setOperator is a direct call behind the owner check (setop-guard refuses another caller, setop-owner passes), so the owner replaces the operator key with no recovery. Read by #3445."
related: []
---

## What happens

This bridge releases locked tokens when its stored operator signs an unlock with ECDSA. The operator is also the owner; its two deposits add up to the tokens held here. If that account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [Unlock](https://etherscan.io/address/0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5#code) recovers the signer with the ecrecover precompile and compares it with the stored operator.
- [The operator](https://etherscan.io/address/0xe04c5a43dd1a6c9a70fae558ea91bf7ca1e84ed1) is also the owner, and its account has no code at the block.
- [A deposit](https://etherscan.io/tx/0xada1d5d33c9d304059fff883d9692ea54fdc55df44dd8d9e206b2dca8f9f09c4) from that account locked 10,000 noone tokens here in block 25,832,639.

## Reviewer notes

### Mechanism

unlock(address,address,uint256,uint256,bytes) (selector 0xf4717db7, bytecode offsets 0x9ec-0xb6b) requires the immutable side (0, readable as side()) to be the anchor side, an unused id, then recovers the signer of an EIP-712-style digest (chain id included) with the ecrecover precompile (STATICCALL to address 1 forwarding all gas, offset 0xe78) and requires it to equal the address in storage slot 1 (operator, offsets 0xacc-0xaf0). On a match it marks the id used, applies a daily limit and transfers the token out (the only transfer helper, offset 0x1042, is reached only from unlock). setOperator (0xb3ab15fb) is guarded by the owner check used by the Ownable functions. mint and burn require side == 1 and cannot run here. Owner (slot 0) and operator (slot 1) are the same externally owned account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the code's only STATICCALL is the ecrecover precompile, there is no code-size branch before the comparison.
- Ruled out: Other exit: of the 18 selectors in the dispatch only unlock sends tokens out (the other CALLs are mint, which needs side 1, and transferFrom in lock); no owner rescue or withdraw function is present. Read from bytecode, no source.
- Ruled out: Gas: the recovery forwards all gas (GAS before STATICCALL), so it is not a fixed-gas finding.
- Ruled out: Dormancy: not paused at the block (paused() is false); last call in block 25,832,639 (a deposit), 2 calls in 90 days.
- Ruled out: Copies: none (family of one).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
