---
id: contract-3ad48113-fixed-signer
format: 2
title: Token launches stop if either fixed signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Launches need two fixed signer keys; if either takes real code, launches fail and no function replaces
  them.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  code: bytecode
  code_url: https://etherscan.io/address/0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61#code
  copies: 1
  upgradeable: 'no'
  admin: none
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Redeploy the launchpad with new signer addresses before either signer account takes real code; no function
  replaces them here.
evidence_level: bytecode
checks:
- id: sel-launch
  bytecode: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  has: 632dc904c91461048457
  says: the dispatcher sends selector 0x2dc904c9 to the launch routine at 0x484
  for:
  - evidence-1
  - what
- id: cmp-db2e
  bytecode: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  has: 7f000000000000000000000000db2e6be10168828c1a78d584fb94930c61a69a3a6001600160a01b039081169116149182610fab575b
  says: the recovered address is compared with the constant 0xdb2e6be10168828c1a78d584fb94930c61a69a3a
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp-58b6
  bytecode: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  has: 7f00000000000000000000000058b6dce3c5067208b567f704e223aedcdc13a6dc6001600160a01b03908116911614858061067d565b
  says: the second recovered address is compared with the constant 0x58b6dce3c5067208b567f704e223aedcdc13a6dc
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-recover
  bytecode: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  has: 82805260015afa15610eb9575f516001600160a01b03811615611d8e57
  says: the recovery calls precompile 1 with all remaining gas, reads the returned word and branches on zero
  for:
  - evidence-1
  - what
- id: ecdsa-err
  bytecode: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  has: 63f645eedf60e01b5f5260045ffd
  says: a recovery that yields no address reverts with ECDSAInvalidSignature (0xf645eedf)
  for:
  - what
- id: admission-err
  bytecode: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  has: 41444d495353494f4e5f5349474e415455524553
  says: the launch carries the ADMISSION_SIGNATURES revert text for a signer mismatch
  for:
  - what
- id: typehash
  bytecode: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  has: 7fd392fbadea4a594c9a06e39bed04412b20e6cc0e6fdfa7d07d53468100b586bc
  says: the launch digest uses the fixed EIP-712 type hash 0xd392fbadea4a594c9a06e39bed04412b20e6cc0e6fdfa7d07d53468100b586bc
  for:
  - what
- id: domain
  bytecode: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  has: 7fda7d9f4ce4641946ca330bed5c081de5258cf5bde88ffd63116503bbaeafb4e4
  says: the launch digest uses the fixed domain separator 0xda7d9f4ce4641946ca330bed5c081de5258cf5bde88ffd63116503bbaeafb4e4
  for:
  - what
- id: get-db2e
  call: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  data: '0x8f5e9aa9'
  is: '0x000000000000000000000000db2e6be10168828c1a78d584fb94930c61a69a3a'
  says: the public getter 0x8f5e9aa9 returns the first fixed signer 0xdb2e6be10168828c1a78d584fb94930c61a69a3a
  for:
  - evidence-1
  - what
- id: get-58b6
  call: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  data: '0xa0dc96a2'
  is: '0x00000000000000000000000058b6dce3c5067208b567f704e223aedcdc13a6dc'
  says: the public getter 0xa0dc96a2 returns the second fixed signer 0x58b6dce3c5067208b567f704e223aedcdc13a6dc
  for:
  - evidence-1
  - what
- id: signer1-code
  code: '0xdb2e6be10168828c1a78d584fb94930c61a69a3a'
  is: empty
  says: the first fixed signer account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer2-code
  code: '0x58b6dce3c5067208b567f704e223aedcdc13a6dc'
  is: empty
  says: the second fixed signer account has no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer1-nonce
  nonce: '0xdb2e6be10168828c1a78d584fb94930c61a69a3a'
  is: 0
  says: the first fixed signer account has never sent a transaction
  for:
  - evidence-2
- id: signer2-nonce
  nonce: '0x58b6dce3c5067208b567f704e223aedcdc13a6dc'
  is: 0
  says: the second fixed signer account has never sent a transaction
  for:
  - evidence-2
- id: no-1271
  selector: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - notes
- id: no-1271-legacy
  selector: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime has no legacy isValidSignature(bytes,bytes)
  for:
  - notes
- id: no-owner
  selector: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  fn: owner()
  absent: true
  says: the runtime has no owner() function
  for:
  - action
  - admin
  - justification
  - what
- id: no-setter
  selector: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  fn: setSigner(address)
  absent: true
  says: the runtime has no setSigner(address) selector
  for:
  - action
  - admin
  - justification
  - what
- id: no-upgrade
  selector: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  fn: upgradeTo(address)
  absent: true
  says: the runtime has no upgradeTo(address) selector
  for:
  - action
  - admin
  - justification
  - what
- id: code-contract
  code: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  is: contract
  bytes: 10980
  says: the address holds the 10,980-byte runtime code itself, not a delegation
  for:
  - admin
  - what
- id: eip1967-impl
  storage: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero at the block
  for:
  - action
  - admin
  - justification
  - what
- id: eip1967-admin
  storage: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is zero at the block
  for:
  - action
  - admin
  - justification
  - what
- id: eip1967-beacon
  storage: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the EIP-1967 beacon slot is zero at the block
  for:
  - action
  - admin
  - justification
  - what
- id: weth-version
  call: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  data: '0x095c376a000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the admission version stored for WETH is 1 at the block
  for:
  - evidence-3
  - what
- id: weth-config
  call: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  data: '0xf11b8188000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '0x00000000000000000000000093776ad37af2c9eb25f42024963563caf88461690000000000000000000000000000000000000000000000000000000000015180000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001d0a06b12ac47863b5c7be4185c2deaad1c61557033f56c7d4ea74429cbb25e23328d5a429122ce29da203afc04d70904be07005219e4adf661d62d47a091a81d'
  says: the contract holds a WETH asset record naming WETH's code hash and 18 decimals
  for:
  - evidence-3
  - what
- id: digest-view
  call: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  data: '0x2a79e7bd0000000000000000000000003ad48113c5b152aeffe39fe4bd5569cbc8562c61000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000093776ad37af2c9eb25f42024963563caf8846169000000000000000000000000000000000000000000000000000000000001518000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000d0a06b12ac47863b5c7be4185c2deaad1c61557033f56c7d4ea74429cbb25e23328d5a429122ce29da203afc04d70904be07005219e4adf661d62d47a091a81d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000018ee90ff6c373e0ee4e3f0ad2000000000000000000000000000000000000000000000000000000006afd0feb'
  is: '0x79f893ffa8f5333bbb45f2b4a73ed36b85c1bcf25ace2612fb543e3f6d0e4cd7'
  says: the digest view returns the EIP-712 hash of the 14 launch fields
  for:
  - what
- id: empty-recovery
  call: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  data: '0x2dc904c90000000000000000000000003ad48113c5b152aeffe39fe4bd5569cbc8562c61000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000093776ad37af2c9eb25f42024963563caf8846169000000000000000000000000000000000000000000000000000000000001518000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000d0a06b12ac47863b5c7be4185c2deaad1c61557033f56c7d4ea74429cbb25e23328d5a429122ce29da203afc04d70904be07005219e4adf661d62d47a091a81d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000018ee90ff6c373e0ee4e3f0ad2000000000000000000000000000000000000000000000000000000006afd0feb000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002800000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0xf645eedf'
  says: a launch whose signature makes the precompile return nothing reverts with ECDSAInvalidSignature
  for:
  - justification
  - what
- id: other-key
  call: '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  data: '0x2dc904c90000000000000000000000003ad48113c5b152aeffe39fe4bd5569cbc8562c61000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000093776ad37af2c9eb25f42024963563caf8846169000000000000000000000000000000000000000000000000000000000001518000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000d0a06b12ac47863b5c7be4185c2deaad1c61557033f56c7d4ea74429cbb25e23328d5a429122ce29da203afc04d70904be07005219e4adf661d62d47a091a81d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000018ee90ff6c373e0ee4e3f0ad2000000000000000000000000000000000000000000000000000000006afd0feb0000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000028000000000000000000000000000000000000000000000000000000000000000410e19acb011b735614473da97d8809a44f4071be7a0516a164779fef53e6a6a221886093be03735574c7187c2212da39849638428542ca6420d0a2c4e225fbf5d1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000410e19acb011b735614473da97d8809a44f4071be7a0516a164779fef53e6a6a221886093be03735574c7187c2212da39849638428542ca6420d0a2c4e225fbf5d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: ADMISSION_SIGNATURES
  says: a valid signature from another key is refused with ADMISSION_SIGNATURES
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3ad48113, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-174, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Contract 0x3ad48113: an unverified launchpad whose launch call (0x2dc904c9) recovers two ECDSA signatures
    and compares them with two constants in the code (0xdb2e6be1... and 0x58b6dce3..., both empty-code EOAs with
    no transactions); a signature from another key reverts ADMISSION_SIGNATURES and an empty recovery (r=0, the
    EIP-8151 path for a code-bearing signer) reverts ECDSAInvalidSignature. There is no proxy, owner, setter or
    upgrade path; the contract''s state holds a WETH asset record at the block, so the launch path has run. INFORMATIONAL
    PQ-17 migration notice, unfixed third-party: a user submitting a launch cannot make either signer vouch if its
    account takes real code; an EIP-7702 delegation keeps working. The team redeploys the launchpad with new signer
    addresses before either signer account takes real code. Refuter agreed, no objection; no corrections.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: launch recovers two ECDSA signatures and compares them with two constants in the code; a user submitting a launch cannot make either signer vouch if its account takes real code (third-party)."
  claims: "a8b16095c84309ba2d5ea528c6cd5df5b3aef2097b6f78cb0f72139dc59f094f"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both signers are constants, and a valid signature from another key is refused with ADMISSION_SIGNATURES; no setter or proxy; both keys have no code."
  claims: "af32fee2012343ed1c6282208fc8694c1d39023cf19673ba9a083e4112291958"
related: []
---

## What happens

This unverified launchpad records a token launch only when two fixed signer keys sign its fields. Both signers are plain accounts; real code at either makes its signature recover nothing and launches revert. A user submitting a launch cannot make either signer vouch. No function replaces the keys.

## Evidence

- [The contract code](https://etherscan.io/address/0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61#code) is unverified; its launch call recovers two ECDSA signatures and compares them with two constants.
- [At the block](https://etherscan.io/address/0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61) both fixed signer accounts have no code and have never sent a transaction.
- [Its state holds a WETH asset record](https://etherscan.io/address/0x3ad48113c5b152aeffe39fe4bd5569cbc8562c61) at the block, so the launch path has run.

## Reviewer notes

### Mechanism

Unverified runtime code (10,980 bytes, no proxy). The dispatcher sends 0x2dc904c9 to 0x484; every other selector is a view or a constant getter. The launch takes 14 fields and two bytes signatures. Before recovering, it checks chain id 1, that field 0 is this address, a deadline within 300 seconds of the block, an unused nonce in mapping 3, the code hashes of the token (field 1) and a second contract (field 2) against fields 6 and 7, the token's decimals against field 4 (6 to 18), and field 11 against the token's version in mapping 1. It computes keccak256(0x1901 || domain 0xda7d9f4c... || keccak256(typehash 0xd392fbad... || 14 fields)); the view at 0x2a79e7bd returns that digest. Each signature is 65 bytes; OpenZeppelin ECDSA.recover checks s <= n/2 and v in {27, 28}, calls precompile 1 with all gas, reads the returned word and reverts ECDSAInvalidSignature (0xf645eedf) when it is zero. The two recovered addresses are compared with PUSH32 constants 0xdb2e6be10168828c1a78d584fb94930c61a69a3a and 0x58b6dce3c5067208b567f704e223aedcdc13a6dc; a mismatch reverts ADMISSION_SIGNATURES. On success it writes the asset record in mappings 0, 1 and 2 keyed by the token. The signer addresses are code constants, not storage; no function writes code and no proxy or upgrade path exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither isValidSignature selector is in the runtime, and the recovered address is compared directly with the two constants.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas, so the EIP-8151 price change does not stop the launch.
- Ruled out: a way to replace the signers: the runtime has no owner, setter or upgrade selector, the EIP-1967 implementation, admin and beacon slots are zero, and the keys are PUSH32 constants in the code; only a new deployment can change them.
- Ruled out: a closed path: the launch has no pause, both signer accounts have no code and have never sent a transaction, and the contract holds a WETH asset record at the block.
- Ruled out: a direct call without the signatures: the only nonpayable function is 0x2dc904c9 and a valid signature from another key reverts ADMISSION_SIGNATURES.
- Ruled out: a later re-check of the signatures: they are checked in the same launch call that writes the asset record; no later step re-checks them.
- Ruled out: an EIP-7702 delegation at a signer: it still recovers; only real code at the signer stops the launch.
- Ruled out: other copies: the dossier lists none; this address alone runs the code.
- Ruled out: coverage by the amended vouch: the signers are only recovered and compared, never called; the user who submits the launch cannot run their code, so the amended text does not cover it (third-party).

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
