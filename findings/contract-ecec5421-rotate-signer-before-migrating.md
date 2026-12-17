---
id: contract-ecec5421-rotate-signer-before-migrating
format: 2
title: Prover set refuses prover keys whose accounts move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a listed prover moves its account to real code; the admin can enable a new prover
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xecec5421a81dec20e32494d0b47a8509dd7e90cf'
  code: bytecode
  code_url: https://etherscan.io/address/0xecec5421a81dec20e32494d0b47a8509dd7e90cf#code
  proxy_of: '0x92151948e0e024a626bfb9219763e9906d32d3aa'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Enable a new prover key with enableProver from the admin account, and disable the old one, before a prover's
  account moves to real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xecec5421a81dec20e32494d0b47a8509dd7e90cf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000092151948e0e024a626bfb9219763e9906d32d3aa'
  says: the proxy's EIP-1967 implementation slot points to 0x9215...
  for:
  - notes
- id: sel-1271
  selector: '0x92151948e0e024a626bfb9219763e9906d32d3aa'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation has an ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: sel-enable
  selector: '0x92151948e0e024a626bfb9219763e9906d32d3aa'
  fn: enableProver(address,bool)
  says: the implementation has an enableProver function
  for:
  - action
  - evidence-2
  - justification
- id: sel-isprover
  selector: '0x92151948e0e024a626bfb9219763e9906d32d3aa'
  fn: isProver(address)
  says: the implementation has an isProver function
  for:
  - notes
- id: sel-upgrade
  selector: '0x92151948e0e024a626bfb9219763e9906d32d3aa'
  fn: upgradeTo(address)
  says: the implementation has a UUPS upgradeTo function
  for:
  - notes
- id: ecrecover
  bytecode: '0x92151948e0e024a626bfb9219763e9906d32d3aa'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature check calls the ecrecover precompile with GAS, so it forwards all gas
  for:
  - evidence-1
  - what
- id: secp
  bytecode: '0x92151948e0e024a626bfb9219763e9906d32d3aa'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the recovery enforces the secp256k1 half-order bound of ECDSA
  for:
  - evidence-1
  - what
- id: slot-read
  bytecode: '0x92151948e0e024a626bfb9219763e9906d32d3aa'
  has: 6001600160a01b038216600090815260fb602052604090205460ff16
  says: isValidSignature reads the slot-251 prover mapping for the recovered address
  for:
  - evidence-1
  - what
- id: enable-write
  bytecode: '0x92151948e0e024a626bfb9219763e9906d32d3aa'
  has: 805460ff1916851515908117909155
  says: enableProver rewrites the low byte of the slot-251 prover mapping
  for:
  - notes
- id: recover-off
  call: '0xecec5421a81dec20e32494d0b47a8509dd7e90cf'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  is: '0x00000000'
  says: a signature by key 1, not on the prover list, is refused
  for:
  - evidence-1
  - what
- id: recover-on
  call: '0xecec5421a81dec20e32494d0b47a8509dd7e90cf'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0xe7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c'
  override:
    '0xecec5421a81dec20e32494d0b47a8509dd7e90cf':
      stateDiff:
        '0xbb5d9e14ba567a82dd9e66ab4584e5281084219f29667eee81f5cb927214c5c2': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x1626ba7e'
  says: with key 1 set in the prover mapping, the same signature is accepted
  for:
  - evidence-1
  - justification
  - what
- id: recover-wrong
  call: '0xecec5421a81dec20e32494d0b47a8509dd7e90cf'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61c'
  override:
    '0xecec5421a81dec20e32494d0b47a8509dd7e90cf':
      stateDiff:
        '0xbb5d9e14ba567a82dd9e66ab4584e5281084219f29667eee81f5cb927214c5c2': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000'
  says: with key 1 enabled, a signature by another key is refused
  for:
  - evidence-1
  - what
- id: isprover-admin
  call: '0xecec5421a81dec20e32494d0b47a8509dd7e90cf'
  fn: isProver(address)(bool)
  args:
  - '0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09'
  is: true
  says: the admin is an enabled prover at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin
  call: '0xecec5421a81dec20e32494d0b47a8509dd7e90cf'
  fn: admin()(address)
  is: '0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09'
  says: the admin at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xecec5421a81dec20e32494d0b47a8509dd7e90cf'
  fn: owner()(address)
  is: '0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: paused
  call: '0xecec5421a81dec20e32494d0b47a8509dd7e90cf'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: admin-code
  code: '0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09'
  is: empty
  says: the admin is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: admin-nonce
  nonce: '0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09'
  is: 53343
  says: the admin key is live, with 53,343 transactions sent
  for:
  - action
  - evidence-2
- id: enable-admin
  call: '0xecec5421a81dec20e32494d0b47a8509dd7e90cf'
  data: '0xcb4cd0a40000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09'
  is: 0x
  says: the admin can call enableProver at the block
  for:
  - action
  - evidence-2
  - justification
- id: enable-random
  call: '0xecec5421a81dec20e32494d0b47a8509dd7e90cf'
  data: '0xcb4cd0a40000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another account cannot call enableProver
  for:
  - action
  - evidence-2
- id: resolve
  call: '0xecec5421a81dec20e32494d0b47a8509dd7e90cf'
  fn: resolve(bytes32,bool)(address)
  args:
  - '0x7461696b6f000000000000000000000000000000000000000000000000000000'
  - true
  is: '0x06a9ab27c7e2255df1815e6cc0168d7755feb19a'
  says: the contract resolves the name taiko to the inbox 0x06a9...
  for:
  - evidence-3
  - what
- id: addr-mgr
  call: '0xecec5421a81dec20e32494d0b47a8509dd7e90cf'
  fn: addressManager()(address)
  is: '0x579f40d0be111b823962043702cabe6aaa290780'
  says: the contract resolves names through 0x579f...
  for:
  - notes
- id: inbox-impl
  storage: '0x06a9ab27c7e2255df1815e6cc0168d7755feb19a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000038dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  says: the inbox runs implementation 0x38dd...
  for:
  - evidence-3
  - what
- id: inbox-no1271
  selector: '0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the inbox implementation has no ERC-1271 selector
  for:
  - evidence-3
  - what
- id: inbox-no-propose
  selector: '0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  fn: proposeBlock(bytes,bytes)
  absent: true
  says: the inbox implementation has no proposeBlock
  for:
  - notes
- id: inbox-no-proposev2
  selector: '0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  fn: proposeBlockV2(bytes,bytes)
  absent: true
  says: the inbox implementation has no proposeBlockV2
  for:
  - notes
- id: inbox-no-proposesv2
  selector: '0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  fn: proposeBlocksV2(bytes[],bytes[])
  absent: true
  says: the inbox implementation has no proposeBlocksV2
  for:
  - notes
- id: inbox-no-prove
  selector: '0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  fn: proveBlock(uint64,bytes)
  absent: true
  says: the inbox implementation has no proveBlock
  for:
  - notes
- id: inbox-no-proves
  selector: '0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  fn: proveBlocks(uint64[],bytes[],bytes)
  absent: true
  says: the inbox implementation has no proveBlocks
  for:
  - notes
- id: proxiable
  call: '0x92151948e0e024a626bfb9219763e9906d32d3aa'
  fn: proxiableUUID()(bytes32)
  is: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  says: proxiableUUID returns the EIP-1967 slot, so the implementation is UUPS
  for:
  - evidence-2
  - what
- id: upgrade-ok
  call: '0xecec5421a81dec20e32494d0b47a8509dd7e90cf'
  data: '0x3659cfe600000000000000000000000092151948e0e024a626bfb9219763e9906d32d3aa'
  from: '0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09'
  is: 0x
  says: the owner can upgrade the implementation at the block
  for:
  - evidence-2
  - what
- id: upgrade-random
  call: '0xecec5421a81dec20e32494d0b47a8509dd7e90cf'
  data: '0x3659cfe600000000000000000000000092151948e0e024a626bfb9219763e9906d32d3aa'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another account cannot upgrade the implementation
  for:
  - evidence-2
- id: inbox-owner
  call: '0x06a9ab27c7e2255df1815e6cc0168d7755feb19a'
  fn: owner()(address)
  is: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
  says: the inbox's owner is 0x75ba... at the block
  for:
  - evidence-3
  - what
- id: inbox-owner-code
  code: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
  is: contract
  says: the inbox's owner is a contract
  for:
  - evidence-3
  - what
- id: inbox-owner-impl
  storage: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004347df63bdc82b8835fc9ff47bc5a71a12cc0f06'
  says: the inbox owner is a proxy running implementation 0x4347...
  for:
  - evidence-3
- id: inbox-upgrade-sel
  selector: '0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  fn: upgradeTo(address)
  says: the inbox implementation has upgradeTo
  for:
  - evidence-3
- id: inbox-proxiable
  call: '0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  fn: proxiableUUID()(bytes32)
  is: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  says: proxiableUUID returns the EIP-1967 slot, so the inbox implementation is UUPS
  for:
  - evidence-3
- id: inbox-upgrade-ok
  call: '0x06a9ab27c7e2255df1815e6cc0168d7755feb19a'
  data: '0x3659cfe600000000000000000000000038dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  from: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
  is: 0x
  says: the inbox owner can upgrade the inbox at the block
  for:
  - evidence-3
  - what
- id: inbox-upgrade-random
  call: '0x06a9ab27c7e2255df1815e6cc0168d7755feb19a'
  data: '0x3659cfe600000000000000000000000038dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another account cannot upgrade the inbox
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ecec5421-3, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-129, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Proxy 0xecec5421 (170 bytes; EIP-1967 implementation 0x92151948e0e024a626bfb9219763e9906d32d3aa,
    unverified) answers ERC-1271: isValidSignature recovers with ECDSA (STATICCALL to precompile 1 with GAS) and
    reads the slot-251 prover mapping, returning 0x1626ba7e when nonzero; override probes accept a listed key and
    refuse a non-listed key and zero recovery. enableProver gated on caller == admin (slot 252) or admin.recipient(),
    succeeds from admin 0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09 (EOA, no code, nonce 53,343), reverts from a
    random caller; isProver(admin) true; admin is proxy owner and upgradeTo passes from owner. Dormant: resolve(''taiko'')
    inbox 0x06a9... implementation 0x38dd... has no ERC-1271 selector; the inbox owner 0x75ba... contract and the
    proxy owner can upgrade (both upgrade paths pass). First refuter r-ecec5421-1 disagreed: what-3 must state plainly
    the signed path is dormant and name who can reopen it; reader had the author rewrite what-3 with checks for
    the inbox owner and both upgrade paths, dropped the old what-3. Two fresh refuters (r-ecec5421-2, r-ecec5421-3)
    agreed on the corrected text. Candidate (bytecode evidence, open questions on other provers and callers). PQ-17
    migration notice INFORMATIONAL fits; card check accepted.'
- who: "reader-129"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every stated claim holds from the re-run checks at block 26,438,999: proxy 0xecec5421 (170 bytes) has EIP-1967 implementation 0x92151948 (unverified); isValidSignature recovers the signer via a STATICCALL to precompile 0x01 with GAS and reads the slot-251 prover mapping, returning 0x1626ba7e when nonzero; override probes show a listed key accepted, a non-listed key and an invalid recovery refused. enableProver is gated on caller == admin (slot 252) and succeeds from admin 0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09 (EOA, no code, nonce 53,343), reverts from a random caller; isProver(admin) true; the admin is the proxy owner and can upgrade (upgradeTo passes from the owner, reverts from a random caller). resolve('taiko') returns inbox 0x06a9... whose implementation 0x38dd... has no ERC-1271 selector; the inbox owner 0x75ba... is a contract whose upgrade path also passes. PQ-17 migration notice INFORMATIONAL fits; candidate status and open questions are appropriate for bytecode evidence; no other finding for this address."
  claims: "771ad19265d682f05f33d4e575261506cfe1dc0a87630f3028648562606cdd2f"
related: []
---

## What happens

It answers ERC-1271 for ECDSA signatures from its prover list; a key whose account has real code stops counting; EIP-7702 delegations work. Its admin is a listed prover. Dormant: the Taiko inbox it resolves asks no ERC-1271; its owner can upgrade it, and the proxy owner can upgrade this contract.

## Evidence

- The [implementation](https://etherscan.io/address/0x92151948e0e024a626bfb9219763e9906d32d3aa#code) recovers the signer with ECDSA and accepts a hash only from a key on its prover list.
- Only the [admin](https://etherscan.io/address/0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09), an account without code, can call enableProver; it is a listed prover and the owner who can upgrade.
- The inbox it resolves has no ERC-1271 selector; its [owner](https://etherscan.io/address/0x75ba76403b13b26ad1bec70d6ee937314eeacd0a), a contract, can upgrade the inbox.

## Reviewer notes

### Mechanism

Proxy 0xecec5421a81dec20e32494d0b47a8509dd7e90cf runs unverified implementation 0x92151948e0e024a626bfb9219763e9906d32d3aa from the EIP-1967 slot. isValidSignature recovers the signer through 0x1ad0/0x1e74 (STATICCALL to precompile 0x01 with GAS) and reads the slot-251 prover mapping, returning 0x1626ba7e when nonzero. enableProver checks caller == admin (slot 252) or admin.recipient(), requires a change, writes the same mapping and emits ProverEnabled. At block admin() and owner() are 0x9a5cc6e3a3325cdc19fc76926cc9666c80139c09 (no code, nonce 53,343); isProver(admin) is true, paused is false; enableProver from admin succeeds, from another account reverts. It is UUPS (proxiableUUID returns the EIP-1967 slot; upgradeTo from the owner succeeds). It resolves 'taiko' via addressManager 0x579f...0780 to inbox 0x06a9...b19a, whose implementation 0x38dd...8187 has no ERC-1271 selector. Inbox owner is 0x75ba... (a contract); upgradeTo on the inbox succeeds from it and reverts from another account, and the inbox implementation is UUPS.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a prover with code: isValidSignature calls only ecrecover and reads the slot-251 mapping (ecrecover, slot-read); unverified, so this rests on bytecode and simulated calls.
- Ruled out: a fixed gas amount: the recovery is a STATICCALL to 0x01 with GAS (ecrecover); no replay is listed and no transaction fails on a sender's gas limit.
- Ruled out: a signature re-checked after reliance (same call) or a direct path for the same act (relay functions are msg.sender-gated; the inbox lacks their selectors).
- Ruled out: signer-upgrade-only: enableProver replaces the key without an upgrade; the admin (no code) can call it (enable-admin succeeds, enable-random reverts; admin-code, admin-nonce).
- Ruled out: a path closed for good or an empty list: not paused, the admin is a live enabled prover (isprover-admin), the proxy owner can upgrade (upgrade-ok), and the inbox owner 0x75ba... can upgrade the inbox (inbox-owner, inbox-upgrade-ok); dormant, not closed.
- Ruled out: an unused implementation: this is the initialized ERC-1967 proxy (impl-slot; slot 0 is 1), not the bare implementation, removed as its own row.
- Ruled out: a rated issue: no failing transaction and no signature re-checked after reliance (sel-1271, ecrecover).
- Ruled out: the resolved inbox has no ERC-1271 selector (inbox-no1271) and lacks the relay selectors (inbox-no-propose, inbox-no-prove).

### Questions

- Which provers are enabled besides the admin? Only isProver(admin) was read; ProverEnabled logs would show the rest.
- Which contract, if any, calls isValidSignature at the block? The Taiko inbox it resolves has no ERC-1271 selector; another caller was not checked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
