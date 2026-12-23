---
id: contract-348045fa-rotate-signer-before-migrating
format: 2
title: Trading pool stops filling quotes if its signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the operator can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x348045fa9556cb158fe5799970470e6358e3ad03'
  code: bytecode
  code_url: https://etherscan.io/address/0x348045fa9556cb158fe5799970470e6358e3ad03#code
  proxy_of: '0x7eaf99d4599c74ec4d3fe28f1918dec137612521'
  copies: 4
  family: f56bbfbb47fa5e32f871e4111eb81acc
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the quote signer with updateSigner from the operations account before the signer's account takes
  real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x348045fa9556cb158fe5799970470e6358e3ad03'
  has: 363d3d373d3d3d363d737eaf99d4599c74ec4d3fe28f1918dec1376125215af4
  says: the address is an EIP-1167 clone that runs the code of 0x7eaf…2521
  for:
  - evidence-1
- id: recover
  bytecode: '0x7eaf99d4599c74ec4d3fe28f1918dec137612521'
  has: 60006001868686866040516000815260200160405260405162004336949392919062004e8c565b6020604051602081039080840390855afa
  says: a STATICCALL to the ecrecover precompile (address 1) that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x7eaf99d4599c74ec4d3fe28f1918dec137612521'
  has: 6035546001600160a01b031662003c31838363ffffffff6200402216565b6001600160a01b03161462003c5a57
  says: the recovered address is compared with the signer in storage slot 0x35; a mismatch jumps to the revert
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x7eaf99d4599c74ec4d3fe28f1918dec137612521'
  has: 48617368666c6f7753706f74507562506f6f6c3a20496e76616c696420736967
  says: 'the revert reason ''HashflowSpotPubPool: Invalid sig(ner)'' is in the code'
  for:
  - evidence-1
  - what
- id: signer
  call: '0x348045fa9556cb158fe5799970470e6358e3ad03'
  fn: getSigner()(address)
  is: '0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7'
  says: the pool's stored quote signer
  for:
  - evidence-2
  - what
- id: signer-slot
  storage: '0x348045fa9556cb158fe5799970470e6358e3ad03'
  slot: '0x35'
  is: '0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7'
  says: slot 0x35, the slot the comparison reads, holds the signer
  for:
  - notes
- id: signer-eoa
  code: '0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
- id: ops
  call: '0x348045fa9556cb158fe5799970470e6358e3ad03'
  fn: getOperations()(address)
  is: '0x377be7e1fd5f25933e23eae5b3c73e0fb52a6ad6'
  says: the pool's operations account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ops-eoa
  nonce: '0x377be7e1fd5f25933e23eae5b3c73e0fb52a6ad6'
  min: 156
  says: the operations account has sent 156 transactions, so its key is live
  for:
  - what
- id: sel
  selector: '0x7eaf99d4599c74ec4d3fe28f1918dec137612521'
  fn: updateSigner(address)
  says: the code has updateSigner(address)
  for:
  - action
- id: event
  bytecode: '0x7eaf99d4599c74ec4d3fe28f1918dec137612521'
  has: 72959271bae82854684905271432777342373a732ba892607d189cbf5049086f
  says: the code emits UpdateSigner(address,address)
  for:
  - notes
- id: rotate-ok
  call: '0x348045fa9556cb158fe5799970470e6358e3ad03'
  data: '0xa7ecd37e000000000000000000000000244abe1c84a8bf759a27e2a51fd3ee084eba69f7'
  from: '0x377be7e1fd5f25933e23eae5b3c73e0fb52a6ad6'
  is: 0x
  says: updateSigner called from the operations account succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-deny
  call: '0x348045fa9556cb158fe5799970470e6358e3ad03'
  data: '0xa7ecd37e000000000000000000000000244abe1c84a8bf759a27e2a51fd3ee084eba69f7'
  from: '0x244abe1c84a8bf759a27e2a51fd3ee084eba69f7'
  reverts_with: 'HashflowPool: Account not authorized to perform this operation'
  says: updateSigner from another account, the signer itself included, reverts as not authorized
  for:
  - action
  - evidence-2
  - what
- id: no1271
  bytecode: '0x7eaf99d4599c74ec4d3fe28f1918dec137612521'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature(bytes32,bytes) call in the code
  for:
  - what
- id: no1271-legacy
  bytecode: '0x7eaf99d4599c74ec4d3fe28f1918dec137612521'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) call in the code
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x348045fa9556cb158fe5799970470e6358e3ad03'
  is: 0
  says: the pool holds no ETH at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-348045fa, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified pool (read from the bytecode): a trade is accepted only on a quote signed with ECDSA
    by its stored signer; the operations account can replace the key with updateSigner first. A migration notice
    (PQ-17), re-rated from the old LOW to INFORMATIONAL; a candidate. The pool holds no ETH; whose is left empty.
    The refuter agreed. Copy 0xbeed0d1c5f7e2988570ff70a22332d555d6d7657 (ZCapital Origin, about $42 in stablecoins)
    runs the same code and is listed on the task.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Clone's code compares ecrecover result to slot 0x35 signer (checks cmp, signer-slot); updateSigner works from ops EOA (rotate-ok), no ERC-1271 (no1271); no other card for this address."
  claims: "51458a25033ddff1b9f3bfc2c2af3c8ffc9a7614ccab9c127c523b2e40bb504b"
related: []
---

## What happens

This pool fills a trade on a quote signed with ECDSA by one stored signer key. If that key's account takes real code, its trades revert; an EIP-7702 delegation keeps working. The pool's operations account can replace the key. The pool holds no ETH.

## Evidence

- The pool's [code](https://etherscan.io/address/0x7eaf99d4599c74ec4d3fe28f1918dec137612521#code) recovers the quote's signer with ecrecover and reverts with Invalid signer unless it is the stored key.
- The [pool](https://etherscan.io/address/0x348045fa9556cb158fe5799970470e6358e3ad03) signer is 0x244a…69f7, an account without code; updateSigner works from its operations account 0x377b…6ad6 and reverts from the signer.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of 0x7eaf…2521 (unverified). The trade path hashes the quote, recovers the signer through OpenZeppelin ECDSA (a STATICCALL to precompile 1 that forwards all gas, at offset 0x430f) and compares it with storage slot 0x35 (getSigner) at offsets 0x3c14 and 0x3cc3, or, for a quote whose nonce is not above slot 0x3b, with the signer recorded for that nonce in the _poolData map (offset 0x3d0f; entries 0-14 hold the same key at the block). A mismatch reverts with 'HashflowSpotPubPool: Invalid signer'. updateSigner(address) (0xa7ecd37e) rewrites slot 0x35 and emits UpdateSigner; it requires msg.sender to be slot 0x36 (getOperations, an EOA with nonce 156). No ERC-1271 call exists in the code. EIP-8151 makes ecrecover return nothing for a signer with real code, so quotes stop verifying; the operations account can rotate the key first.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's bytecode.
- Ruled out: a fixed gas for the recovery: the STATICCALL to precompile 1 passes GAS, all remaining gas.
- Ruled out: an unused implementation: this address is an initialized clone with its own state (signer, operations, pool name 'TSC Origin Pool' set at the block); the implementation 0x7eaf…2521 is the code behind it.
- Ruled out: a shared key: the signer key does not gate updateSigner; a call from it reverts as not authorized, so the operations account, a separate key, rotates it.
- Ruled out: dormancy is not claimed: the tool reads no call to this address in the 90 days before the block, and no state check here covers the span.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
