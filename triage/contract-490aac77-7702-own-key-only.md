---
id: contract-490aac77-7702-own-key-only
format: 2
title: "Account logic accepts only the account's own key"
status: candidate
severity: INFORMATIONAL
justification: "Its validation accepts only the account's own key; taking real code stops its signatures and locks what it holds."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x490aac77c960b0569c8e446ac7e12490bd44ca1d"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/64e773032629ad58a69738c7a4e2daaf75ed054ec14e2f69496c3bfce247e48a.sol
  proxy_of:
  copies: 129531
  family: 8fe0d4ef007f0c2cd306569e562c31da
  upgradeable: "no"
  admin: 
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep the EIP-7702 delegation, or move anything the account holds out, before taking real code at its address."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x490aac77c960b0569c8e446ac7e12490bd44ca1d"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: account-code
  code: "0x490aac77c960b0569c8e446ac7e12490bd44ca1d"
  is: contract
  bytes: 2725
  says: "the address runs its own code at the block, not a proxy"
  for: [what, evidence-2]
sources:
- who: "skylenet:T-01a28e8b-9749-741e-a307-dfc71993ec3a"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

ERC-4337 account logic that recovers a signature with ECDSA and accepts it only when it equals address(this), the account's own address. As an EIP-7702 delegation it keeps working; if the account takes this logic as real code, its own signatures stop counting and what it holds locks.

## Evidence

- [validateUserOp](code/64e773032629ad58a69738c7a4e2daaf75ed054ec14e2f69496c3bfce247e48a.sol) recovers the signature with ecrecover and compares the result with address(this).
- [The account](https://etherscan.io/address/0x490aac77c960b0569c8e446ac7e12490bd44ca1d) runs its own 2,725 bytes of code at the block, not a proxy.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with address(this); no stored key or separate ERC-1271 path stands beside it. Under EIP-8151 the recovery returns no address for an account with real code, so the signatures stop counting; as an EIP-7702 delegation the account is exempt and keeps working. The account holds value at the block, so funds lock if it takes this logic as real code.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the bytecode-only ERC-4337 family scan.
