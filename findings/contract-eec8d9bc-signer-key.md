---
id: contract-eec8d9bc-signer-key
format: 2
title: "Bridge releases its tokens on one operator key's forgeable signature"
status: confirmed
severity: MEDIUM
justification: "One forged key releases the tokens; the owner can replace the operator by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe04c5a43dd1a6c9a70fae558ea91bf7ca1e84ed1"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks a post-quantum operator signature and move the tokens to it."
evidence_level: bytecode
checks:
- id: "ecr"
  bytecode: "0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5"
  has: "60019060a0016020604051602081039080840390855afa15801561"
  says: "the code calls precompile address 1 (ecrecover) with all remaining gas"
  for: [evidence-1, what, justification, action, notes]
- id: "cmp"
  bytecode: "0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5"
  has: "6001546001600160a01b0316610ae66105b988888888611005565b6001600160a01b031614610b34"
  says: "the recovered address is compared with the address stored in slot 1"
  for: [evidence-1, what, justification, action, notes]
- id: "unlock"
  selector: "0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5"
  fn: "unlock(address,address,uint256,uint256,bytes)"
  says: "the unlock function that takes a signature is present"
  for: [evidence-1, what, notes]
- id: "side"
  call: "0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5"
  fn: "side()(uint8)"
  is: 0
  says: "the contract is on side 0, the anchor side"
  for: [what, notes]
- id: "side-unlock"
  bytecode: "0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5"
  has: "60007f00000000000000000000000000000000000000000000000000000000000000006001811115610a3057610a306112b3565b"
  says: "unlock requires side 0, and mint requires side 1"
  for: [what, notes]
- id: "operator"
  call: "0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5"
  fn: "operator()(address)"
  is: "0xe04c5a43dd1a6c9a70fae558ea91bf7ca1e84ed1"
  says: "the stored operator at the block"
  for: [evidence-2, what, notes]
- id: "owner"
  call: "0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5"
  fn: "owner()(address)"
  is: "0xe04c5a43dd1a6c9a70fae558ea91bf7ca1e84ed1"
  says: "the owner is the same account"
  for: [evidence-2, what, notes]
- id: "setop"
  selector: "0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5"
  fn: "setOperator(address)"
  says: "a function that replaces the operator is present"
  for: [notes]
- id: "balance"
  call: "0x3e18342c65be17e2622b0c5124cffba787fe03c0"
  fn: "balanceOf(address)(uint256)"
  args: ["0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5"]
  is: 1000010000000000000000000000
  says: "the bridge holds 1,000,010,000 tokens of noone"
  for: [what, notes]
- id: "deposit-1"
  logs: "0x3e18342c65be17e2622b0c5124cffba787fe03c0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 25826317
  to: 25826317
  topics: ["0x000000000000000000000000e04c5a43dd1a6c9a70fae558ea91bf7ca1e84ed1", "0x000000000000000000000000eec8d9bc8df9c13165804c2c9ddab8e75939ceb5"]
  count: 1
  says: "one transfer of 1,000,000,000 tokens from the operator to the bridge in block 25,826,317"
  has: "0x0000000000000000000000000000000000000000033b2e3c9fd0803ce8000000"
  for: [evidence-3, what, notes]
- id: "deposit-2"
  logs: "0x3e18342c65be17e2622b0c5124cffba787fe03c0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 25832639
  to: 25832639
  topics: ["0x000000000000000000000000e04c5a43dd1a6c9a70fae558ea91bf7ca1e84ed1", "0x000000000000000000000000eec8d9bc8df9c13165804c2c9ddab8e75939ceb5"]
  count: 1
  says: "one transfer of 10,000 tokens from the operator to the bridge in block 25,832,639"
  has: "0x00000000000000000000000000000000000000000000021e19e0c9bab2400000"
  for: [evidence-3, what, notes]
- id: "dep-tx"
  tx: "0xada1d5d33c9d304059fff883d9692ea54fdc55df44dd8d9e206b2dca8f9f09c4"
  to: "0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5"
  ok: true
  says: "the deposit succeeded and was a call to the bridge"
  for: [evidence-3, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: bridge releases its tokens on one operator key's forgeable signature."
  claims: "45916fc2c3aa2f771374e93ce87d483389902d5750b1d8bd5dd54000d0baac93"
related:
- contract-eec8d9bc-rotate-signer-before-migrating
---

## What happens

This bridge holds noone tokens and releases them when its stored operator signs an unlock with ECDSA. The operator is also the owner. A quantum attacker who derives that key can sign unlocks of the tokens to any address.

## Evidence

- [Unlock](https://etherscan.io/address/0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5#code) recovers the signer with the ecrecover precompile and compares it with the stored operator.
- [The operator](https://etherscan.io/address/0xe04c5a43dd1a6c9a70fae558ea91bf7ca1e84ed1) is also the owner, and its account has no code at the block.
- [A deposit](https://etherscan.io/tx/0xada1d5d33c9d304059fff883d9692ea54fdc55df44dd8d9e206b2dca8f9f09c4) from that account locked 10,000 noone tokens here in block 25,832,639.

## Reviewer notes

### Mechanism

Unverified code. unlock(address,address,uint256,uint256,bytes) needs side() to be 0 and an unused id, recovers an EIP-712-style digest with ecrecover, requires the operator in slot 1, applies a daily limit and transfers the token. setOperator is the owner's; no other path moves tokens out. No proxy. The signed path is live: side() is 0, the operator is set and unlock is open to any account. Rated MEDIUM (exposure rubric, step 3): a new contract; the owner can unlock the tokens to it.

### Checks

- eth_getCode at block 26,700,000: 5,240 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xe04c5a43dd1a6c9a70fae558ea91bf7ca1e84ed1
- Sourcify and Etherscan for 0xeec8d9bc8df9c13165804c2c9ddab8e75939ceb5: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: draining it in one call: a daily limit spreads the release over days.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
