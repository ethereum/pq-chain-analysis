---
id: contract-3f295a71-fixed-signer
format: 2
title: Bridge withdrawals stop once too many validator keys have real code
status: confirmed
severity: HIGH
justification: Validators sign each withdrawal and their own replacement; with real code there, only an upgrade gets users paid.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x3f295a715848e31d00c04ce196a7cc666424c76a'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/a4ac47d6ffdf79f4b7e46940265e3f22dcb797271d773916364b52b3d7271649.sol
  proxy_of: '0xcbe0d91b7fbd8cc9fa207759b6c659c2b781c04c'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0xa0fce335075de9f33a91a629ebb314fcee4493da'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Upgrade the bridge so its owner can replace validators by a direct call, before a validator's account takes real code.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a16b-635e-72fc-9f9d-0e33f6d13ac8, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The withdrawal passes one block before it was sent and fails with one digit changed; the validator hash is unchanged, the owner can upgrade, and the bridge is not paused."
  claims: "8d43364f70f25677f8cd92aab2eaa23925424d7af2889c23d78fe1a45fe591b2"
- who: "siriusthemaster:reader-5514, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 9 checks re-ran ok at block 26660000 (1 written-record checks skipped): withdrawals need validator ECDSA signatures, replacement needs the same validators, owner can upgrade."
  claims: "b8a4d9b09478763d58f1c9e42f493a5e85dad1aad54224ad819d38e460c2a33d"
related: []
unfixed: third-party
checks:
- id: withdrawn
  tx: '0x93ad1d5a1c302f90d1eaa82c5cf146bb3d91f054ba5cecd3eb15903d62a7a579'
  to: '0x3f295a715848e31d00c04ce196a7cc666424c76a'
  ok: true
  says: a withdrawal was paid with validators' signatures
  for:
  - what
  - evidence-1
  - notes
- id: real
  call: '0x3f295a715848e31d00c04ce196a7cc666424c76a'
  data: '0x609d9e8200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ea817d77ffdc48a6c6666283a049bebbfcc2eab7000000000000000000000000fdae1ba7c826abdc4c99903c8056f82a1a04a615000000000000000000000000000000000000000000000000000acca09ee8d80000000000000000000000000000000000000000000000000018ddc4299042f45200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000035b5db9667c106533651683cbe7d2cf93d78821e7f8576414aaa240ae8cac6730322bdcdc41da15b6b12bdbe28e42a2031e5387cb655af4a24cc69ce9407e1929000000000000000000000000000000000000000000000000000000000000001c16e7ebbffe5f6752de3d6fbe3f67a5118f97b2c36039a6810a2c97a07d72f39429c4d0cd5b50a859aa4d88f087d8b82daad6824283697e29488213a0f43a2786000000000000000000000000000000000000000000000000000000000000001c5cba416227a5d0389da6227473309daeffdff2d428a245dacef4e577ada49194794ff0e7554d9c393d7ce734f740f359215a41c1988ec967014a3046bda4caf3000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000003000000000000000000000000f1cd0e9be5750bbc2c3ff8ff19d25cc02daed64a000000000000000000000000c664e80a8b0a21dcf0483ab88d2884da5e387c030000000000000000000000000a74e5b8d9d494205608721c1787bca26489b6860000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000640000000000000000000000000000000000000000000000000000000000000064'
  at: 26176069
  is: 0x
  from: '0xf1cd0e9be5750bbc2c3ff8ff19d25cc02daed64a'
  says: a real withdrawal passes in the block before it was sent
  for:
  - what
  - notes
  - evidence-1
- id: changed
  call: '0x3f295a715848e31d00c04ce196a7cc666424c76a'
  data: '0x609d9e8200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ea817d77ffdc48a6c6666283a049bebbfcc2eab7000000000000000000000000fdae1ba7c826abdc4c99903c8056f82a1a04a615000000000000000000000000000000000000000000000000000acca09ee8d80000000000000000000000000000000000000000000000000018ddc4299042f45200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000035b5db9667c106533651683cbe7d2cf93d78821e7f8576414aaa240ae8cac6730322bdcdc41da15b6b12b1be28e42a2031e5387cb655af4a24cc69ce9407e1929000000000000000000000000000000000000000000000000000000000000001c16e7ebbffe5f6752de3d6fbe3f67a5118f97b2c36039a6810a2c97a07d72f39429c4d0cd5b50a859aa4d88f087d8b82daad6824283697e29488213a0f43a2786000000000000000000000000000000000000000000000000000000000000001c5cba416227a5d0389da6227473309daeffdff2d428a245dacef4e577ada49194794ff0e7554d9c393d7ce734f740f359215a41c1988ec967014a3046bda4caf3000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000003000000000000000000000000f1cd0e9be5750bbc2c3ff8ff19d25cc02daed64a000000000000000000000000c664e80a8b0a21dcf0483ab88d2884da5e387c030000000000000000000000000a74e5b8d9d494205608721c1787bca26489b6860000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000000000640000000000000000000000000000000000000000000000000000000000000064'
  at: 26176069
  reverts_with: Insufficient validator power
  from: '0xf1cd0e9be5750bbc2c3ff8ff19d25cc02daed64a'
  says: the same withdrawal with one digit of a validator's signature changed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: set
  storage: '0x3f295a715848e31d00c04ce196a7cc666424c76a'
  slot: '0x0'
  is: '0xbabc34cd99bc4268e1467b926d68a7e58e6b408c6af3c70af528a696ca943566'
  says: the bridge stores only a hash of its validators
  for:
  - what
  - notes
  - evidence-2
- id: owner
  storage: '0x3f295a715848e31d00c04ce196a7cc666424c76a'
  slot: '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300'
  is: '0x000000000000000000000000a0fce335075de9f33a91a629ebb314fcee4493da'
  says: the owner is an account that signs for itself
  for:
  - notes
- id: upgrade
  call: '0x3f295a715848e31d00c04ce196a7cc666424c76a'
  data: '0x4f1ef286000000000000000000000000cbe0d91b7fbd8cc9fa207759b6c659c2b781c04c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  from: '0xa0fce335075de9f33a91a629ebb314fcee4493da'
  says: the owner can upgrade the bridge by a direct call
  for:
  - what
  - evidence-3
  - action
  - notes
- id: upgrade-other
  call: '0x3f295a715848e31d00c04ce196a7cc666424c76a'
  data: '0x4f1ef286000000000000000000000000cbe0d91b7fbd8cc9fa207759b6c659c2b781c04c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  from: '0x1111111111111111111111111111111111111122'
  says: nobody else can
  for:
  - notes
- id: no-1271
  bytecode: '0xcbe0d91b7fbd8cc9fa207759b6c659c2b781c04c'
  has: 1626ba7e
  absent: true
  says: the code never asks a validator for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
- id: paused
  call: '0x3f295a715848e31d00c04ce196a7cc666424c76a'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused at the block
  for:
  - what
  - notes
---

## What happens

This bridge pays a user's withdrawal, sent by anyone, only with validators' signatures of enough power. Validators are replaced only by the present ones' signatures. If too many take real code, withdrawals stop and senders cannot make them vouch. The owner can upgrade. The withdrawal path is open.

## Evidence

- [A withdrawal](https://etherscan.io/tx/0x93ad1d5a1c302f90d1eaa82c5cf146bb3d91f054ba5cecd3eb15903d62a7a579) was paid this way; with one digit of a validator's signature changed, the same call is refused ("Insufficient validator power").
- The [decompiled code](code/a4ac47d6ffdf79f4b7e46940265e3f22dcb797271d773916364b52b3d7271649.sol) changes the validators only in updateValidatorSet, with the present validators' signatures.
- The [owner](https://etherscan.io/address/0xa0fce335075de9f33a91a629ebb314fcee4493da) can upgrade the contract by a direct call; run at the block.

## Reviewer notes

### Mechanism

The address is a UUPS proxy to 0xcbe0d91b7fbd8cc9fa207759b6c659c2b781c04c. batchedRequestWithdrawals (0x609d9e82) checks that the validator set in the call hashes to the stored one, recovers each signature with ecrecover, adds up the powers of the validators that signed and pays when they pass two thirds. updateValidatorSet (0xf062b884) uses the same check to store a new set. Neither checks its caller. The owner adds and removes tokens, pauses and upgrades.

### Checks

- eth_getCode at block 26,660,000: 163 bytes
- EIP-1967 implementation slot at block 26,660,000: 0xcbe0d91b7fbd8cc9fa207759b6c659c2b781c04c
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,660,000: 0xa0fce335075de9f33a91a629ebb314fcee4493da
- Routescan for 0x3f295a715848e31d00c04ce196a7cc666424c76a: verified, name ERC1967Proxy
- Sourcify and Routescan for 0xcbe0d91b7fbd8cc9fa207759b6c659c2b781c04c: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Deposits (0xf19ed6be, 0x0ccd9329, 0x20241c08) keep working while withdrawals fail.
- The five withdrawals so far were sent by 0xf1cd0e9b.
- The bridge holds no ETH; what it holds in unpriced tokens was not counted.
- The bridge is not paused at the block (check paused); the implementation's upgradeToAndCall works for the owner (check upgrade).
- Ruled out: an ERC-1271 path, a direct change of the validators.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read for #4709: the decompiled code, every branch of the signed functions, and calls at the block. Filed: others send the validators' signatures and users lose their withdrawals.
- 2026-12-23: answered the open question: the implementation has upgradeToAndCall and the owner can call it (check upgrade); the bridge is not paused (check paused).
- 2026-12-26: INFORMATIONAL to HIGH (R4; the owner, 2026-12-26, #5325): users lose if a signer migrates first, and the contract's own team can upgrade it.
