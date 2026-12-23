---
id: contract-3abc3907-fixed-signer
format: 2
title: Payers cannot pay through this USDT router once its signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the key is fixed in the code and payers cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x3abc3907a7408ea109999a59ea31b6b71008b606"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3abc3907a7408ea109999a59ea31b6b71008b606#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Deploy a new router whose signer a function can replace, before the signer's account takes real code; an EIP-7702 delegation is safe.
evidence_level: bytecode
checks:
- id: sel-pay
  selector: "0x3abc3907a7408ea109999a59ea31b6b71008b606"
  fn: pay(bytes32,address,address,address,uint256,uint256,uint256,bytes)
  says: the runtime code has the pay selector
  for:
  - what
- id: signer-in-code
  bytecode: "0x3abc3907a7408ea109999a59ea31b6b71008b606"
  has: 7f00000000000000000000000055abbfd15d420dcbe6eb94a4262c9ede2a921e12169060019060a0016020604051602081039080840390855afa
  says: the signer is a constant in the runtime code, pushed on the path of the staticcall to the recovery precompile
  for:
  - what
  - evidence-1
  - justification
  - action
- id: signer
  call: "0x3abc3907a7408ea109999a59ea31b6b71008b606"
  fn: signer()(address)
  is: "0x55abBFd15D420dCBe6eB94A4262c9Ede2A921E12"
  says: the signer key at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: "0x55abbfd15d420dcbe6eb94a4262c9ede2a921e12"
  is: empty
  says: the signer account has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: "0x55abbfd15d420dcbe6eb94a4262c9ede2a921e12"
  is: 0
  says: the signer has never sent a transaction, so it is presumed live
  for:
  - evidence-2
- id: token
  call: "0x3abc3907a7408ea109999a59ea31b6b71008b606"
  fn: token()(address)
  is: "0xdAC17F958D2ee523a2206206994597C13D831ec7"
  says: the router moves USDT
  for:
  - what
- id: no-setter
  selector: "0x3abc3907a7408ea109999a59ea31b6b71008b606"
  fn: setSigner(address)
  absent: true
  says: no setSigner selector in the runtime code
  for:
  - notes
- id: no1271
  bytecode: "0x3abc3907a7408ea109999a59ea31b6b71008b606"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: payment
  tx: "0x4d2c95094e59a3ddbd4443ded925b3b8eaf209e1cef13b39f02673bed02976c1"
  to: "0x3abc3907a7408ea109999a59ea31b6b71008b606"
  ok: true
  says: a payer, not the signer, sent a signed USDT payment through the router
  for:
  - evidence-3
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless its own code vouched; EIP-7702 delegations recover
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a021-e907-7568-ab1b-066251840959"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This router moves a payer's USDT to a merchant only with a payment signed by one signer key, written into its code. If that key's account takes real code, every payment fails. Payers send the call and cannot make the key vouch, and nothing replaces it.

## Evidence

- [pay](https://etherscan.io/address/0x3abc3907a7408ea109999a59ea31b6b71008b606#code) recovers the payment's signer and compares it with a constant in the code; the contract has no setter and no proxy.
- The [signer](https://etherscan.io/address/0x55abBFd15D420dCBe6eB94A4262c9Ede2A921E12) has no code and has never sent a transaction.
- A [payment](https://etherscan.io/tx/0x4d2c95094e59a3ddbd4443ded925b3b8eaf209e1cef13b39f02673bed02976c1) was sent by a payer, not by the signer.

## Reviewer notes

### Mechanism

pay (0xb422b9b2) takes a payment id, a payer, a merchant, a fee receiver, amounts, a deadline and a signature. It marks the id in paid, recovers the signer with the precompile and requires it to equal the constant signer, then moves USDT from the payer. The runtime has six selectors: signer, the domain separator, paid, pay, routerVersion and token. None writes the signer, and there is no DELEGATECALL or proxy slot, so only a new deployment changes the key. Payers send pay; they lose the service when the key does not vouch, and cannot make it vouch: third-party. Nothing is held, so the loss is liveness.

### Checks

- Header facts: this address alone, at block 26,680,000; the router holds nothing, as it passes USDT straight through.
- The signer constant is pushed on the recovery path (the bytecode check), and signer() returns the same address.
- Ruled out: an ERC-1271 path (no 1626ba7e in the code); a setter (none of the six selectors writes the key).
- Read from the decompile and the dispatcher; no override run of a payment.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 from the bytecode and the state at the block.
