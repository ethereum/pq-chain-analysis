---
id: contract-9536a784-signed-shortcut-lost
format: 2
title: Nowswap WETH/USDT LP permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit is lost; the holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9536a78440f72f5e9612949f1848fe5e9d4934cc'
  code: bytecode
  code_url: https://etherscan.io/address/0x9536a78440f72f5e9612949f1848fe5e9d4934cc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 43
impact: liveness
action: Approve spenders with a direct approve before your account takes real code; an EIP-7702 delegation keeps
  permit working.
evidence_level: bytecode
checks:
- id: permit-selector
  selector: '0x9536a78440f72f5e9612949f1848fe5e9d4934cc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has the permit function
  for:
  - justification
  - what
- id: approve-selector
  selector: '0x9536a78440f72f5e9612949f1848fe5e9d4934cc'
  fn: approve(address,uint256)
  says: the direct approve function exists
  for:
  - action
  - justification
  - what
- id: ecdsa-owner
  bytecode: '0x9536a78440f72f5e9612949f1848fe5e9d4934cc'
  has: 5afa158015611757573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b0381161580159061178d5750886001600160a01b0316816001600160a01b0316145b6117de57
  says: after a staticcall with all gas, the recovered address must be nonzero and equal the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name-nowswap
  call: '0x9536a78440f72f5e9612949f1848fe5e9d4934cc'
  fn: name()(string)
  is: Nowswap V1
  says: pair is Nowswap
  for:
  - what
- id: token1-usdt
  call: '0x9536a78440f72f5e9612949f1848fe5e9d4934cc'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: token1 is USDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9536a784, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: 'agree: title names Nowswap WETH/USDT with no check behind it; replacement checks name-nowswap and token1-usdt
    (the card was edited after this answer)'
- who: reader-72, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; its one objection (the title names Nowswap WETH/USDT with no check) is resolved:
    the name() and token1() checks it proposed are on the card (name-nowswap, token1-usdt). Card re-checked with
    the node and accepted by a reviewer model.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers the signer and requires it equal owner (ecdsa-owner bytecode check), while approve(0x095ea7b3) exists: a PQ-19 signed shortcut lost, direct call kept."
  claims: "37441c95353c797c64425036c0fa1a55690829b27112fc4ba498c75c50d35754"
related: []
---

## What happens

This Nowswap pair's LP token accepts permit: the signature must recover to the named owner. A holder whose account takes real code can no longer sign a permit; a direct approve still works.

## Evidence

- [Pair bytecode](https://etherscan.io/address/0x9536a78440f72f5e9612949f1848fe5e9d4934cc#code) recovers the permit signature and requires it to equal the owner argument.

## Reviewer notes

### Mechanism

Unverified 8,972-byte code, read from the deployed bytecode (disassembled). permit (0xd505accf) hashes the standard Permit typehash with owner, spender, value, the owner's nonce (incremented) and deadline under the EIP-712 domain separator, calls a staticcall with all gas to recover the signer, and reverts unless the result is nonzero and equals owner; then it approves. approve (0x095ea7b3) is present, so the holder acts directly. The forwarded gas is GAS, not a constant, so no fixed-gas issue.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas for the recovery: the staticcall is given GAS (all remaining gas), not a constant.
- Ruled out: an ERC-1271 path: the bytecode compares the recovered address with owner only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
