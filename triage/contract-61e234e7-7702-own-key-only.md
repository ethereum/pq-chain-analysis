---
id: contract-61e234e7-7702-own-key-only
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
  address: "0x61e234e7ab3702f417502c406b7db7d40cad2d57"
  name: 
  project:
  label:
  code: decompiled
  code_url: code/a92365cd0f3fa0f9a92e69f2e601bcd1974b5b76588d6eee91dbfb2af2a73342.sol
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
action: "Keep the EIP-7702 delegation, or move anything the account holds out, before taking real code at its address."
evidence_level: bytecode
checks:
- id: validate
  selector: "0x61e234e7ab3702f417502c406b7db7d40cad2d57"
  fn: "validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)"
  says: "the code has validateUserOp"
  for: [what, evidence-1]
- id: account-code
  code: "0x61e234e7ab3702f417502c406b7db7d40cad2d57"
  is: "contract"
  bytes: 22432
  says: "the address runs its own code at the block, not a proxy"
  for: [what, evidence-2]
sources:
- who: "skylenet:T-01a28f8c-b9f0-770a-97b5-b2c41a33ecb8"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

ERC-4337 account logic: validateUserOp recovers the signature with ECDSA and accepts it only when it equals address(this), the account's own address, and requires the sender to be the account itself. As a delegation it keeps working; as real code its signatures stop counting and what it holds locks.

## Evidence

- [validateUserOp](code/a92365cd0f3fa0f9a92e69f2e601bcd1974b5b76588d6eee91dbfb2af2a73342.sol) recovers the signature with ecrecover and compares the result with address(this).
- [The account](https://etherscan.io/address/0x61e234e7ab3702f417502c406b7db7d40cad2d57) runs its own 22,432 bytes of code at the block, not a proxy.

## Reviewer notes

### Mechanism

The decompiled validateUserOp at selector 0x19822f7c reaches the ecrecover precompile and compares the recovered address with address(this), the account's own address; it also requires the operation's sender to be the account itself. No stored key or separate ERC-1271 path stands beside it. Under EIP-8151 the recovery returns no address for an account with real code, so the signatures stop counting; as an EIP-7702 delegation the account is exempt and keeps working. The account holds no value at the block.

### Checks

- Header facts: this address alone, at block 26,660,000; not a proxy, no EIP-1967 slots; value 0.
- The function selector, key value or storage slot, and key account code were checked at the block.
- The runtime code was decompiled from bytecode at the block.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: filed from the ERC-4337 validation family scan.
