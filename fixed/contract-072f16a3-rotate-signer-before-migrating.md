---
id: contract-072f16a3-rotate-signer-before-migrating
format: 2
title: Bridge stops deposits and withdrawals if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c'
  code: bytecode
  code_url: https://etherscan.io/address/0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2200d35c64b7796afcbecb5b14ee0446f5996d7a'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSinger before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) by STATICCALL with all remaining gas
  for:
  - evidence-1
  - what
- id: wcmp
  bytecode: '0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c'
  has: 6001549091506001600160a01b03166107d98284610c54565b6001600160a01b03161461082f
  says: withdraw compares the recovered address with storage slot 1, the signer, and reverts on a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: dcmp
  bytecode: '0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c'
  has: 909101206001549091506001600160a01b03166103f58284610c54565b6001600160a01b03161461044b57
  says: deposit compares the recovered address with the same storage slot 1
  for:
  - what
- id: sigerr
  bytecode: '0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c'
  has: 436861696e4272696467653a207369676e6174757265206572726f72
  says: 'the mismatch reverts with ''ChainBridge: signature error'''
  for:
  - evidence-1
- id: nobase
  bytecode: '0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c'
  has: 631626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271 isValidSignature
  for:
  - what
- id: wsel
  selector: '0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c'
  fn: withdraw(uint256,address,address,uint256,uint256,bytes)
  says: the signed withdraw function is in the code
  for:
  - what
- id: setsel
  selector: '0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c'
  fn: setSinger(address)
  says: the code has setSinger
  for:
  - action
  - evidence-2
- id: setbody
  bytecode: '0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c'
  has: 5b6000546001600160a01b03163314610aab5760405162461bcd60e51b815260040161031f906116ae565b600180546001600160a01b0319166001600160a01b039290921691909117905556
  says: setSinger requires the caller to be the owner (slot 0) and writes the new signer into slot 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: singer
  call: '0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c'
  fn: singer()(address)
  is: '0x000066955f34137a297a3aeb7e54844028610b4b'
  says: the stored signer at the block
  for:
  - what
- id: slot1
  storage: '0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c'
  slot: 1
  is: '0x000066955f34137a297a3aeb7e54844028610b4b'
  says: slot 1, which the recovery is compared with, holds the signer
  for:
  - notes
- id: singercode
  code: '0x000066955f34137a297a3aeb7e54844028610b4b'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: owner
  call: '0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c'
  fn: owner()(address)
  is: '0x2200d35c64b7796afcbecb5b14ee0446f5996d7a'
  says: the owner that can call setSinger
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x2200d35c64b7796afcbecb5b14ee0446f5996d7a'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x2200d35c64b7796afcbecb5b14ee0446f5996d7a'
  is: 6
  says: the owner has sent 6 transactions
  for:
  - evidence-2
  - justification
- id: paused
  call: '0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: extract
  selector: '0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c'
  fn: extractFee(address,uint256)
  says: the owner-only extractFee is in the code
  for:
  - notes
- id: realtx
  tx: '0xf144b7b25c9ea789c0bbf25cb5cc1cc6f865258e42d15b18b9123d6314cd3092'
  to: '0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c'
  ok: true
  says: a real signed withdraw to this address succeeded in block 12,952,363
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-072f16a3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified bridge: deposits and withdrawals need an ecrecover signature from one stored signer
    (slot 1); the live owner replaces it with setSinger; extractFee lets the owner move any balance. PQ-17, INFORMATIONAL
    (re-rated from LOW), candidate on bytecode. Refuter agreed.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: withdraw and deposit compare the ecrecover result with slot 1 (singer 0x0000669...), owner-only setSinger writes slot 1; owner is a live EOA (nonce 6); not paused at the block"
  claims: "d6aee175c88b053032d086da72bf3e9526b0197db0f62bded0dcbcb54409a3d8"
related: []
---

## What happens

This bridge accepts deposits and withdrawals only with an ECDSA signature from one stored signer key; at the block it is not paused. If that signer's account takes real code, both stop until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c#code) recovers the signature with ecrecover and requires it to match the stored signer.
- [setSinger](https://etherscan.io/address/0x072f16a3a9b5810c1dbaffb94dbb786ab695f41c#code) lets the [owner](https://etherscan.io/address/0x2200d35c64b7796afcbecb5b14ee0446f5996d7a), an account that has sent transactions, replace the signer.

## Reviewer notes

### Mechanism

Unverified bytecode, read from its disassembly. withdraw(uint256,address,address,uint256,uint256,bytes) (0x9c9b9040) requires the contract not paused, hashes a 0x02-prefixed message with the stored chain id and the arguments, recovers the signature through precompile 0x01 with all gas, and requires the result to equal storage slot 1 (singer()), else reverts 'ChainBridge: signature error'. It then marks the receipt id used and sends ETH or the token. The payable deposit function (selector 0x6308ec88) does the same with a 0x01-prefixed message and the same slot. setSinger(address) (0xf25259f6) checks the caller against owner (slot 0) and writes slot 1. The owner is an EOA with nonce 6; the signer 0x000066955f34137a297a3aeb7e54844028610b4b has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the final isValidSignature selector 0x1626ba7e is absent from the code, and the only comparison after recovery is against slot 1.
- Ruled out: a direct path without the signer: the owner-only extractFee(address,uint256) (0xb83c5e5c) sends any ETH or token amount to the owner, so the owner can still move the balance; users cannot withdraw without the signer.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS, so EIP-8151 does not break it by itself.
- Ruled out: an unused address: real withdrawals called it (tx 0xf144b7b2…, block 12,952,363, succeeded); nothing called it in the 90 days to the block.
- Ruled out: the signer already a contract: it has no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
