---
id: depunk-ce7a61d1-sender-gas-limits
format: 2
title: DePunk upgrade mints sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: Real upgrade mints revert under the change at their senders' own gas limits; senders can set higher
  limits.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce7a61d155623f5eb867a322100a5a6e2c917311'
  name: DePunk
  code: verified
  code_url: https://etherscan.io/address/0x18a2c00163140cb8c04ce0a948f9ec64165792d4#code
  proxy_of: '0x18a2c00163140cb8c04ce0a948f9ec64165792d4'
  copies: 2
  family: cdf2aab3fd2a52c5f4c9b13c8d1ba2b4
  upgradeable: 'yes'
  admin: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
value:
  usd: 9
  basis: held
activity:
  txs_90d: 2497
impact: liveness
action: Re-estimate upgradeMint gas limits under EIP-8151 instead of reusing today's margin; two real upgrade mints
  ran out under it.
evidence_level: executed
checks:
- id: callpath
  source: '0x18a2c00163140cb8c04ce0a948f9ec64165792d4'
  file: src/DePunk.sol
  lines:
  - 378
  - 388
  has: _verifyUpgradeSignature(dePunkTokenId, attributeIds, newMetadataURI, price, signature);
  says: every upgradeMint call checks the signature before burning attributes
  for:
  - action
  - evidence-1
  - what
- id: compare
  source: '0x18a2c00163140cb8c04ce0a948f9ec64165792d4'
  file: src/DePunk.sol
  line: 423
  has: if (_recoverSigner(ethSignedMessageHash, signature) != signerAddress) {
  says: the recovered address must equal the stored signerAddress
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x18a2c00163140cb8c04ce0a948f9ec64165792d4'
  file: src/DePunk.sol
  line: 1100
  has: return ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover, which gives the precompile all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: proxy-gas
  source: '0xce7a61d155623f5eb867a322100a5a6e2c917311'
  file: '@openzeppelin/contracts/proxy/Proxy.sol'
  line: 31
  has: let result := delegatecall(gas(), implementation, 0, calldatasize(), 0, 0)
  says: the proxy forwards all gas to the implementation, keeping back 1/64
  for:
  - justification
- id: signer
  call: '0xce7a61d155623f5eb867a322100a5a6e2c917311'
  fn: signerAddress()(address)
  is: '0x1d19b2f358cf27eb0b7adb9d924db47addfd7197'
  says: the stored signer at the block is the key recovered in the real transactions
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x1d19b2f358cf27eb0b7adb9d924db47addfd7197'
  is: empty
  says: the signer has no code, so EIP-8151 changes only the price of its recovery
  for:
  - evidence-2
  - what
- id: paused
  call: '0xce7a61d155623f5eb867a322100a5a6e2c917311'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: lock
  call: '0xce7a61d155623f5eb867a322100a5a6e2c917311'
  fn: lockTime()(uint256)
  is: 0
  says: lockTime is unset, so beforeLock passes
  for:
  - notes
- id: owner
  call: '0xce7a61d155623f5eb867a322100a5a6e2c917311'
  fn: owner()(address)
  is: '0xfe93d561a66c7f71862219bbd640bddb9f7eb1be'
  says: the owner who can upgrade and set the signer is the admin the tool read
  for:
  - notes
- id: rotate
  source: '0x18a2c00163140cb8c04ce0a948f9ec64165792d4'
  file: src/DePunk.sol
  lines:
  - 530
  - 533
  has: function setSignerAddress(address _signerAddress) external onlyOwner {
  says: the owner can replace the signer key
  for:
  - notes
- id: tx
  tx: '0xfa2d1b624f0bb80809c9bd705edc6ab77eb0401a76f9e1c2d0e137e9b11108d9'
  to: '0xce7a61d155623f5eb867a322100a5a6e2c917311'
  ok: true
  says: the upgrade mint was a direct call to this address and succeeded
  for:
  - evidence-2
- id: tx2
  tx: '0x1b003a020a71489547f8e2ade1e2b012d40b8f2487ef4f71659aa81d217ed564'
  to: '0xce7a61d155623f5eb867a322100a5a6e2c917311'
  ok: true
  says: a second upgrade mint was a direct call to this address and succeeded
  for:
  - notes
- id: replay-today
  replay: '0xfa2d1b624f0bb80809c9bd705edc6ab77eb0401a76f9e1c2d0e137e9b11108d9'
  run: today
  ok: true
  says: the engine reproduces the real receipt
  for:
  - evidence-2
  - justification
- id: replay-8151
  replay: '0xfa2d1b624f0bb80809c9bd705edc6ab77eb0401a76f9e1c2d0e137e9b11108d9'
  run: eip8151
  ok: false
  says: under EIP-8151 the same upgrade mint, with its own gas limit, reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: replay-delegated
  replay: '0xfa2d1b624f0bb80809c9bd705edc6ab77eb0401a76f9e1c2d0e137e9b11108d9'
  run: eip8151_signer_delegated
  ok: false
  says: 'it fails the same way with a 7702 delegation at the signer: the price fails it, not code'
  for:
  - evidence-2
  - what
- id: replay2-today
  replay: '0x1b003a020a71489547f8e2ade1e2b012d40b8f2487ef4f71659aa81d217ed564'
  run: today
  ok: true
  says: the engine reproduces the second real receipt
  for:
  - justification
- id: replay2-8151
  replay: '0x1b003a020a71489547f8e2ade1e2b012d40b8f2487ef4f71659aa81d217ed564'
  run: eip8151
  ok: false
  says: under EIP-8151 the second upgrade mint, with its own gas limit, reverts
  for:
  - action
  - justification
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151 at the study''s commit: a successful recovery costs 200 gas more warm, 3,100 more cold'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-ce7a61d1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: DePunk proxy running a verified implementation: upgradeMint checks the signer''s quote with plain
    ecrecover (all remaining gas) before burning attributes. Two real upgradeMint transactions revert on the fork
    engine under EIP-8151 at their senders'' own limits (about 1.17M gas, the attribute burn runs short), and the
    same with a 7702-delegated signer, so the price causes it. PQ-18, LOW kept: senders set higher limits; candidate,
    no eip8151_more_gas replay on record. Signer 0x1d19...7197 has no code; setSignerAddress is a separate migration
    notice. whose left empty for the about  of ETH and WETH. Refuter agrees; no corrections.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks re-run ok; claims match the source or bytecode and the node reads; replays, where cited, come from the study record"
  claims: "ddb92e9099b2774336e7a6c16d6b673d319bf5cadfb74df8950149d4c3402013"
related: []
---

## What happens

DePunk lets a token holder upgrade a DePunk with attributes only with a quote signed by its signer key, checked with ecrecover on every upgradeMint call. Under EIP-8151 that check costs more gas, and two real upgrade mints sent with tight gas limits revert.

## Evidence

- [upgradeMint](https://etherscan.io/address/0x18a2c00163140cb8c04ce0a948f9ec64165792d4#code) recovers the quote's signer with ecrecover and requires the stored signer key.
- A [real upgrade mint](https://etherscan.io/tx/0xfa2d1b624f0bb80809c9bd705edc6ab77eb0401a76f9e1c2d0e137e9b11108d9) succeeds today and reverts under EIP-8151 with the gas limit it was sent with.

## Reviewer notes

### Mechanism

This address is an ERC-1967 proxy; its fallback delegatecalls the implementation with gas() (Proxy.sol 31). upgradeMint (DePunk.sol 378-396) calls _verifyUpgradeSignature, which recovers the signer with Solidity ecrecover (line 1100, all remaining gas) and reverts unless it equals signerAddress (423), then burns attributes through the Attribute contract in a try/catch. Tx 0xfa2d...d9 (block 26,362,497, gas limit 1,190,564) used 1,166,862 gas; on the fork engine it reverts under EIP-8151 at 1,172,796, leaving about 1/64 of the limit, so an inner call ran out of gas. With real code at the signer it reverts at 84,120 (the signature check); with a 7702 delegation it reverts at 1,172,796 like the plain run, so the signature passed and the price fails it. Tx 0x1b00...a4 (limit 1,167,272, used 1,134,334) reverts under EIP-8151 at 1,149,860. At the block: not paused, lockTime 0, signer has no code, owner 0xfe93...b1be can upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: fixed gas in code: ecrecover forwards all gas (line 1100); the scanner reports no gas constant.
- Ruled out: code at the signer: 0x1d19...7197 has no code; the delegated-signer replay fails like the plain EIP-8151 run.
- Ruled out: a bundled step: both txs are direct upgradeMint calls; burnForUpgrade in the shipped Attribute source checks no signature.
- Ruled out: path closed: paused() false, lockTime() 0; 2,497 calling txs in the 90 days to the block.
- Ruled out: a separate notice: if the signer's account takes real code, signed paths stop until the owner calls setSignerAddress (line 530); not folded here.
- Ruled out: whose: about $9 of ETH and WETH whose owner is not shown; left empty.
- Ruled out: no number in the action: the dossier has no eip8151_more_gas replay.

### Questions

- Does tx 0xfa2d1b624f0bb80809c9bd705edc6ab77eb0401a76f9e1c2d0e137e9b11108d9 succeed under EIP-8151 with more gas (run eip8151_more_gas)? No such run is in the dossier; that more gas fixes it rests on the code forwarding all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
