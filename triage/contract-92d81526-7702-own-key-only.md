---
id: contract-92d81526-7702-own-key-only
format: 2
title: "Account's funds lock if it takes this batch-call logic as real code"
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead."
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x92d8152682e88a3bad714f924d46ea8eff743b7e#code
  proxy_of:
  copies: 35
  family: '0xdbc8a3b08b8ecd394c552b26f5602b4b8065695e166d273e9aa16829946fca52'
  upgradeable:
  admin:
value:
  usd: 35966
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code."
evidence_level: onchain
checks:
- id: deleg
  code: "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: delegation
  target: "0x26ca1304cf40c1c3514dc38c8163e6806be73ae5"
  says: "the account's code is an EIP-7702 delegation to 0x26ca...3ae5"
  for:
  - what
  - whose
  - justification
  - evidence-2
- id: impl
  code: "0x26ca1304cf40c1c3514dc38c8163e6806be73ae5"
  is: contract
  bytes: 4248
  says: "the delegate is a 4,248-byte contract"
  for:
  - what
- id: nonce
  nonce: "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: 309
  says: "the account has sent 309 transactions"
  for:
  - whose
  - evidence-2
- id: sel-signed
  selector: "0x26ca1304cf40c1c3514dc38c8163e6806be73ae5"
  fn: "execute((address,uint256,bytes)[],bytes)"
  says: "the delegate has a signed batch entry point"
  for:
  - what
  - notes
- id: sel-self
  selector: "0x26ca1304cf40c1c3514dc38c8163e6806be73ae5"
  fn: "execute((address,uint256,bytes)[])"
  says: "the delegate has an unsigned batch entry point"
  for:
  - what
  - notes
- id: prec
  bytecode: "0x26ca1304cf40c1c3514dc38c8163e6806be73ae5"
  has: 5f6001888888886040515f8152602001604052604051610718949392919061101f565b6020604051602081039080840390855afa
  says: "the signer is recovered by a staticcall to the 0x01 precompile with all gas"
  for:
  - evidence-1
  - notes
- id: own
  bytecode: "0x26ca1304cf40c1c3514dc38c8163e6806be73ae5"
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146102e8
  says: "the signed batch goes on only when the recovered address equals the account's own address"
  for:
  - what
  - evidence-1
- id: self
  bytecode: "0x26ca1304cf40c1c3514dc38c8163e6806be73ae5"
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461010a
  says: "the unsigned batch goes on only when the caller is the account itself"
  for:
  - what
  - evidence-1
- id: self-call
  call: "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  data: "0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  is: "0x"
  says: "an empty unsigned batch called by the account itself succeeds"
  for:
  - evidence-1
  - notes
- id: other-call
  call: "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  data: "0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "Invalid authority"
  says: "the same batch from any other caller reverts"
  for:
  - what
  - evidence-1
- id: bad-signature
  call: "0x92d8152682e88a3bad714f924d46ea8eff743b7e"
  data: "0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "0xf645eedf"
  says: "a signed batch whose signature recovers nothing reverts with OpenZeppelin's ECDSAInvalidSignature"
  for:
  - notes
sources:
- who: "CPerezz:01a28342, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This account delegates through EIP-7702 to batch-call logic that runs a batch only when the account calls itself or when the signature recovers the account. As real code its own key recovers nothing and it cannot send transactions, so its funds lock.

## Evidence

- The [delegate's code](https://etherscan.io/address/0x26ca1304cf40c1c3514dc38c8163e6806be73ae5#code) runs a signed batch only when the signer is the account itself, and an unsigned one only when the account calls itself.
- This [account](https://etherscan.io/address/0x92d8152682e88a3bad714f924d46ea8eff743b7e) points to that code with an EIP-7702 delegation and has sent 309 transactions.

## Reviewer notes

### Mechanism

The delegate (4,248 bytes, no verified source) has two batch entry points. execute((address,uint256,bytes)[]) compares the caller with ADDRESS and reverts "Invalid authority" otherwise. execute((address,uint256,bytes)[],bytes) recovers the batch's signer through the 0x01 precompile (a signature that recovers nothing reverts with OpenZeppelin's ECDSAInvalidSignature) and goes on only when it equals ADDRESS. No stored key and no ERC-1271 call stand beside these comparisons in the code. Under EIP-8151 a recovery of an address with real code returns nothing, and EIP-3607 stops its transactions, so as real code neither entry point can run for this account.

### Checks

- At block 26,663,900: an empty unsigned batch called by the account itself succeeds; from WETH it reverts with "Invalid authority"; a signed batch with a 65-byte signature that recovers nothing reverts with 0xf645eedf.
- Accounts: 35 accounts point to this delegate at block 26,663,900 (the accounts on it at block 26,438,999, each re-read at this block); this one holds the most ETH. An account that first delegated to it after block 26,438,999 is not counted.

### History

- 2026-12-19: found by the own-key-only class of delegate code and read on #3659; scaffolded by tools/new_finding.py at block 26663900.
