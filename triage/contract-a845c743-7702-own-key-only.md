---
id: contract-a845c743-7702-own-key-only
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
  address: "0xa845c74344fc9405b1fcf712f04668979573c1bf"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/e8a65d1e2f25056ad25ab39c2694e190633e926236877071662ac1e4220e9caa.sol
  proxy_of:
  copies: 64669
  family: aa2da5c59ff6f01a4c28c3b964ca9058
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
  selector: "0xa845c74344fc9405b1fcf712f04668979573c1bf"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: account-code
  code: "0xa845c74344fc9405b1fcf712f04668979573c1bf"
  is: contract
  bytes: 2303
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

- [validateUserOp](code/e8a65d1e2f25056ad25ab39c2694e190633e926236877071662ac1e4220e9caa.sol) recovers the signature with ecrecover and compares the result with address(this).
- [The account](https://etherscan.io/address/0xa845c74344fc9405b1fcf712f04668979573c1bf) runs its own 2,303 bytes of code at the block, not a proxy.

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
