---
id: contract-8aef4c03-signer-upgrade-only
format: 2
title: Bridge imports stop if the trusted signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer takes real code; only a proxy upgrade replaces the key and users cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8aef4c03d8cca88387b9228869fddeeb40ee5926'
  code: bytecode
  code_url: https://etherscan.io/address/0x8aef4c03d8cca88387b9228869fddeeb40ee5926#code
  proxy_of: '0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11'
  copies: 1
  upgradeable: 'yes'
  admin: '0x16722f796138d17437eab3a72c1f623eaee448f9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the proxy to a new implementation with a new signer before the signer account takes real code.
evidence_level: bytecode
checks:
- id: impl-const
  bytecode: '0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11'
  has: 6001600160a01b037f000000000000000000000000986053f60ed661b45afe12e2bddec884b575189c81169116036110a657
  says: the recovered address is compared with the constant 0x986053f60ed661b45afe12e2bddec884b575189c; a mismatch
    jumps to the revert at 0x10a6
  for:
  - evidence-1
  - justification
  - what
- id: impl-ecdsa
  bytecode: '0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11'
  has: 60015afa1561165f5781516001600160a01b03811615611659579190565b5060019056
  says: the ecrecover precompile (0x01) is called with GAS, and a zero result is returned as an invalid signature
  for:
  - evidence-1
  - what
- id: impl-revert
  bytecode: '0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the ECDSA library reverts with ''ECDSA: invalid signature'' when recovery returns nothing or zero'
  for:
  - evidence-1
  - what
- id: impl-type
  bytecode: '0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11'
  has: 427269646765496d706f72744d6573736167652861646472657373206163636f
  says: the signed message is an EIP-712 BridgeImportMessage whose first field is an account address
  for:
  - evidence-1
  - what
- id: impl-selector
  bytecode: '0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11'
  has: 632cabd2e5
  says: selector 0x2cabd2e5 is in the implementation's dispatch
  for:
  - evidence-1
  - what
- id: impl-no1271
  bytecode: '0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: impl-slot
  storage: '0x8aef4c03d8cca88387b9228869fddeeb40ee5926'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f0e556a573dd384bfc42102fe84eb66aaa7e7a11'
  says: the proxy's EIP-1967 implementation slot holds 0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-slot
  storage: '0x8aef4c03d8cca88387b9228869fddeeb40ee5926'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000016722f796138d17437eab3a72c1f623eaee448f9'
  says: the proxy's EIP-1967 admin slot holds 0x16722f796138d17437eab3a72c1f623eaee448f9
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-code
  code: '0x16722f796138d17437eab3a72c1f623eaee448f9'
  is: empty
  says: the admin account has no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-nonce
  nonce: '0x16722f796138d17437eab3a72c1f623eaee448f9'
  is: 3
  says: the admin account has sent 3 transactions, so it is live
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x986053f60ed661b45afe12e2bddec884b575189c'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0x986053f60ed661b45afe12e2bddec884b575189c'
  is: 0
  says: the signer account has never sent a transaction; the key is presumed live
  for:
  - notes
- id: upgrade-admin
  call: '0x8aef4c03d8cca88387b9228869fddeeb40ee5926'
  data: '0x3659cfe6000000000000000000000000f0e556a573dd384bfc42102fe84eb66aaa7e7a11'
  from: '0x16722f796138d17437eab3a72c1f623eaee448f9'
  is: 0x
  says: an upgrade call from the admin succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: upgrade-other
  call: '0x8aef4c03d8cca88387b9228869fddeeb40ee5926'
  data: '0x3659cfe6000000000000000000000000f0e556a573dd384bfc42102fe84eb66aaa7e7a11'
  from: '0x5def3fd2ec2707ee02ccc6022e9f39361b367525'
  reverts: true
  says: the same upgrade call from another account reverts
  for:
  - action
  - evidence-3
  - justification
  - what
- id: proxy-admin-const
  bytecode: '0x8aef4c03d8cca88387b9228869fddeeb40ee5926'
  has: b53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103
  says: the proxy code reads the EIP-1967 admin slot
  for:
  - action
  - evidence-3
- id: proxy-impl-const
  bytecode: '0x8aef4c03d8cca88387b9228869fddeeb40ee5926'
  has: 360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc
  says: the proxy code reads the EIP-1967 implementation slot
  for:
  - action
  - evidence-3
- id: proxy-upgraded
  bytecode: '0x8aef4c03d8cca88387b9228869fddeeb40ee5926'
  has: bc7cd75a20ee27fd9adebab32041f755214dbc6bffa90cc0225b39da2e5c2d3b
  says: the proxy code emits the Upgraded event of its upgrade path
  for:
  - action
  - evidence-3
- id: tx-import
  tx: '0xde17f632896cfa63704a29a194d43a1d96e1fb8f5fb84567663090c51fa13678'
  to: '0x8aef4c03d8cca88387b9228869fddeeb40ee5926'
  ok: true
  says: the bridge-import transaction succeeded
  for:
  - evidence-2
  - what
- id: call-sender
  call: '0x8aef4c03d8cca88387b9228869fddeeb40ee5926'
  data: '0x2cabd2e50000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001cd3b611da38aae5d7c53ca5adaffdc35b73b0bdadf8bbebd12cd522ecc4cda454776457fae58d92f8d686ee7b391654f34b61c89bba37f586769f3696d31a67490000000000000000000000000000000000000000000000000000000001761762de6e2acae8189b5398d1937b0f7291863e06121f04f9acbde49d607c50da9e4b000000000000000000000000000000000000000000000000000000000101cadea25ee97efafcdb0775c2adb75d2051dfc817e9188f5fa9555083987fc78a825efd88aac02bab10eda68222986b0759fa7e522f372d072bcca0702ef4fd7b38df000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000004e955f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000053d06f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000074a8840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000094b52e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000094b55d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bad1a400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e433a900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000fe6e8700000000000000000000000000000000000000000000000000000000010171d3'
  from: '0x5def3fd2ec2707ee02ccc6022e9f39361b367525'
  at: 24516550
  is: 0x
  says: the same calldata from the sender succeeds against the state before block 24,516,551
  for:
  - evidence-2
  - what
- id: call-signer
  call: '0x8aef4c03d8cca88387b9228869fddeeb40ee5926'
  data: '0x2cabd2e50000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001cd3b611da38aae5d7c53ca5adaffdc35b73b0bdadf8bbebd12cd522ecc4cda454776457fae58d92f8d686ee7b391654f34b61c89bba37f586769f3696d31a67490000000000000000000000000000000000000000000000000000000001761762de6e2acae8189b5398d1937b0f7291863e06121f04f9acbde49d607c50da9e4b000000000000000000000000000000000000000000000000000000000101cadea25ee97efafcdb0775c2adb75d2051dfc817e9188f5fa9555083987fc78a825efd88aac02bab10eda68222986b0759fa7e522f372d072bcca0702ef4fd7b38df000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000004e955f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000053d06f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000074a8840000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000094b52e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000094b55d00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000bad1a400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e433a900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000fe6e8700000000000000000000000000000000000000000000000000000000010171d3'
  from: '0x986053f60ed661b45afe12e2bddec884b575189c'
  at: 24516550
  reverts_with: Signature is invalid
  says: 'the same calldata from the signer reverts: the signed message binds account = msg.sender'
  for:
  - evidence-2
  - justification
  - what
- id: price
  call: '0x8aef4c03d8cca88387b9228869fddeeb40ee5926'
  fn: getPrice()(uint256)
  is: 0
  says: the asking price is 0, so the function requires msg.value == 0
  for:
  - notes
- id: value-check
  bytecode: '0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11'
  has: 5472616e73616374696f6e2076616c756520646f6573206e6f74206d61746368
  says: the function reverts when msg.value differs from the asking price
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8aef4c03d8cca88387b9228869fddeeb40ee5926'
  is: 0
  says: the proxy holds 0 ETH at the block
  for:
  - notes
- id: proxy-code
  code: '0x8aef4c03d8cca88387b9228869fddeeb40ee5926'
  is: contract
  bytes: 2148
  says: the address is a contract, the 2,148-byte proxy
  for:
  - notes
- id: impl-code
  code: '0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11'
  is: contract
  bytes: 5806
  says: the implementation is a contract, 5,806 bytes
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8aef4c03, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-17 INFORMATIONAL migration notice with unfixed: third-party: the proxy''s implementation
    recovers bridge-import messages with ECDSA and compares the signer with a fixed constant; the sender submits
    the import and cannot make the signer vouch; the admin EOA can upgrade the proxy to replace the signer. Candidate
    at bytecode evidence. Author and refuter agree; no reader correction. Card checked with verify_card.py.'
- who: "reader-187"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: the proxy's implementation recovers bridge-import messages with ECDSA and compares the signer with a fixed constant; the sender submits the import and cannot make the signer vouch, so unfixed third-party fits; the admin EOA can upgrade the proxy to replace the signer; candidate because the code is unverified bytecode; no other card covers this contract."
  claims: "ca4e9d791bdaf0fe6ce256a6e17e5c8b056c711cd67588c5c74f108006dccbaf"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovered address is compared with a constant; the real import passes one block earlier and only for its named sender; the live admin can upgrade, others can't."
  claims: "8fadb70449875d62f06523ac01ba780d5aaacc282fae3e59b6be10f33531e8e8"
related: []
---

## What happens

The proxy accepts bridge-import messages only when an ECDSA signature recovers to a fixed signer address compiled into the implementation. If the signer takes real code, imports revert until an upgrade; an EIP-7702 delegation still recovers, and the sender cannot make the signer vouch.

## Evidence

- The [implementation](https://etherscan.io/address/0xf0e556a573dd384bfc42102fe84eb66aaa7e7a11#code) recovers each bridge-import message with ECDSA and compares the signer with the fixed address 0x9860…189c.
- [Transaction 0xde17…3678](https://etherscan.io/tx/0xde17f632896cfa63704a29a194d43a1d96e1fb8f5fb84567663090c51fa13678) imports biomapping data from sender 0x5def…7525 with the signer's signature.
- [The proxy](https://etherscan.io/address/0x8aef4c03d8cca88387b9228869fddeeb40ee5926#code) delegates to that implementation; its admin [0x1672…48f9](https://etherscan.io/address/0x16722f796138d17437eab3a72c1f623eaee448f9) can upgrade it.

## Reviewer notes

### Mechanism

The proxy is an EIP-1967 proxy: its implementation slot holds 0xf0e556a5 and its admin slot holds 0x16722f79, an EOA with nonce 3. The implementation's selector 0x2cabd2e5 takes (v, r, s, targetChainBlockNumber, targetChainBlockHash, humanodeBlockNumber, humanodeBlockHash, humanodeGenesisHash, accountLastBridgedBiomappedGeneration, bridgingLatestGeneration, BiomappingData[]). It builds an EIP-712 BridgeImportMessage with account = msg.sender, hashes it with the compiled domain separator, and recovers the signer with the ECDSA library: ecrecover is called by STATICCALL with GAS (PUSH1 0x01, GAS, STATICCALL), and a zero result reverts 'ECDSA: invalid signature'. The recovered address is compared with the constant 0x986053f60ed661b45afe12e2bddec884b575189c; a mismatch reverts 'Signature is invalid' (0x10a6). On success it records biomapping and generation data and emits events 0x77820b83… and 0x78af3758…. No other selector calls ecrecover; the rest are view getters. The constant is in the implementation bytecode, so only a proxy upgrade replaces it: upgradeTo from the admin succeeds and from another account reverts. Transaction 0xde17… at block 24,516,551 calls 0x2cabd2e5 from 0x5def… and succeeds; the same calldata from the signer reverts 'Signature is invalid' because account = msg.sender. The function requires msg.value == 0 (getPrice() is 0).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature selector (0x1626ba7e absent) and its only STATICCALL to 0x01 is the ECDSA recovery.
- Ruled out: a fixed gas amount: the ecrecover STATICCALL forwards all remaining gas (PUSH1 0x01, GAS, STATICCALL).
- Ruled out: a stored or settable signer: the compared address is a PUSH32 constant in the implementation bytecode; no setter exists, and only the admin-gated upgradeTo changes the implementation.
- Ruled out: a direct path without a signature: every selector other than 0x2cabd2e5 is a view getter; only 0x2cabd2e5 writes the biomapping data.
- Ruled out: the signer making itself vouch: the message binds account = msg.sender; the same calldata from the signer reverts 'Signature is invalid'.
- Ruled out: the path closed or paused: the function has no pause or closed check; getPrice() is 0; the admin is a live EOA (nonce 3) and the implementation slot points at the code.
- Ruled out: funds: getPrice() is 0, the function rejects any other msg.value, and the proxy holds 0 ETH at the block.
- Ruled out: PQ-15: the signature is checked in the same call that records the data, not a signature another party already acted on.
- Ruled out: the study's census records 30 recoveries, last at block 24,516,551 (2026-02-23), where transaction 0xde17… succeeded; the contract is quiet since then but not closed.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
