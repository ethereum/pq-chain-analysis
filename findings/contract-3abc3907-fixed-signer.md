---
id: contract-3abc3907-fixed-signer
format: 2
title: Payers cannot pay through this USDT router once its signer key takes real code
status: confirmed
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
- id: real-call
  call: "0x3abc3907a7408ea109999a59ea31b6b71008b606"
  data: '0xb422b9b2591bb2d78bddbd929e056926ba4190abe4f3d5370cf2e498f2b11a0238f472c4000000000000000000000000c69d1efc89b10e98a8c9c7f629753c5e6ea0daee0000000000000000000000005d20984f096cf33dec220f74d3e6472133e06693000000000000000000000000a78f8e32c5432a4b61896b3595552f7b8534d79a00000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000001388000000000000000000000000000000000000000000000000000000006ad455800000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000004108ab9332a86d5d4442b1bf33c3c66e1b80581796433eedf51ecbb37487170f5a16ac2eb628088e30eb5e8569c494b4ffc066237986439e19b7b621070e77c15e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5d20984f096cf33dec220f74d3e6472133e06693'
  at: 26210294
  is: '0x'
  says: the real signed call passes in the block before it was sent
  for:
  - what
  - notes
- id: other-signer
  call: "0x3abc3907a7408ea109999a59ea31b6b71008b606"
  data: '0xb422b9b2591bb2d78bddbd929e056926ba4190abe4f3d5370cf2e498f2b11a0238f472c4000000000000000000000000c69d1efc89b10e98a8c9c7f629753c5e6ea0daee0000000000000000000000005d20984f096cf33dec220f74d3e6472133e06693000000000000000000000000a78f8e32c5432a4b61896b3595552f7b8534d79a00000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000000000000001388000000000000000000000000000000000000000000000000000000006ad455800000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000004108ab9332a86d5d4442b1bf33c3c66e1b80581796433eedf51ecbb37487170f5a16ac2eb628088e30eb5e8569c494b4ffc066237986439e19b7b621070e77c11e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5d20984f096cf33dec220f74d3e6472133e06693'
  at: 26210294
  reverts_with: '0x8baa579f'
  says: the same call with one digit of the signature changed is refused
  for:
  - what
  - justification
  - evidence-1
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
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signer is a constant among six functions, none a setter; the real payment passes and a changed signature is refused. The payer sends and loses."
  claims: "38cc2fbd393c5ec4bb441e367e80d7afa86c385e663ab37d24260a00d86b54cb"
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
- Run on the real payment, one block earlier: it passes, and is refused with one digit of the signature changed, or with another address in place of the constant key. That payment was sent by the deployer, the only one so far; pay takes the payer from its caller, whoever that is.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 from the bytecode and the state at the block.
- 2026-12-23: confirmed for task #4706 from the code, and the real payment run again with a changed signature and with another key.
