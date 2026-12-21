---
id: contract-4e5d0b4d-rotate-signer-before-migrating
format: 2
title: Payment dispatcher refuses a signer whose account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a signer that moves its account to real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  code: bytecode
  code_url: https://etherscan.io/address/0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a#code
  copies: 2
  family: 2daefd8168eba5ae8d27aad6e74fffb7
  upgradeable: 'no'
  admin: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace any signer with a new key through the owner Safe before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: parse
  bytecode: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  has: 5b81519190604183036154fd576154f69250602082015190606060408401519301515f1a9061565b56
  says: a 65-byte signature is split into r, s and v and passed to the ECDSA recovery
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  has: 82805260015afa1561502757
  says: the recovery calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: member
  bytecode: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  has: 5b614c0e92614197614bf29361418f61419d946125326150d7565b6001600160a01b03165f90815260056020526040902054151590565b15614c1557565b6306c6d2a760e01b5f5260045ffd
  says: the signer recovered from the EIP-712 request is looked up in the set at storage slot 5 and the call reverts
    when it is not there
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code has no ERC-1271 isValidSignature call
  for:
  - evidence-1
  - what
- id: signers
  call: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  data: '0x8fc61b38'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000002ab19fc874c17e3469559cfd70230471f80d2e5f00000000000000000000000078ace9b2ee9a31737fad748015266a59f32dc79a000000000000000000000000236806fdc4afcfeb101e89d8be41003b33b38917'
  says: the signer set lists three addresses
  for:
  - what
- id: count
  storage: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the signer set at slot 4 has three members
  for:
  - what
- id: member78
  call: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  data: '0x41cd146500000000000000000000000078ace9b2ee9a31737fad748015266a59f32dc79a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x78ace9...c79a is a member of the signer set
  for:
  - what
- id: code78
  code: '0x78ace9b2ee9a31737fad748015266a59f32dc79a'
  is: delegation
  says: this signer holds an EIP-7702 delegation, not real code
  for:
  - what
- id: code23
  code: '0x236806fdc4afcfeb101e89d8be41003b33b38917'
  is: delegation
  says: this signer holds an EIP-7702 delegation, not real code
  for:
  - what
- id: code2a
  code: '0x2ab19fc874c17e3469559cfd70230471f80d2e5f'
  is: empty
  says: this signer has no code
  for:
  - what
- id: setadd
  call: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  data: '0x336cf15d000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  is: 0x
  says: the owner can add a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setremove
  call: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  data: '0x336cf15d00000000000000000000000078ace9b2ee9a31737fad748015266a59f32dc79a0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  is: 0x
  says: the owner can remove an existing signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setother
  call: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  data: '0x336cf15d000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x45df5e6c3bccb8a03049653472096156aaec8012'
  reverts_with: '0x118cdaa7'
  says: any caller other than the owner is refused (OwnableUnauthorizedAccount)
  for:
  - evidence-2
  - what
- id: owner
  call: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  fn: owner()(address)
  is: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  says: the owner is the Safe 0x9287...6384
  for:
  - action
  - evidence-2
  - what
- id: threshold
  call: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  fn: getThreshold()(uint256)
  is: '3'
  says: the owner Safe needs 3 of its owners
  for:
  - evidence-2
  - what
- id: owners
  call: '0x9287b8e84d972dd02f618bbed45b9a6d7ed16384'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000005000000000000000000000000ba430e784fe11adbc20fa1a99193eed87acd68c7000000000000000000000000c7f81b58ec3937d11bf4ba74c04ff69e944423f2000000000000000000000000a52bb0bebfadeda9dfffa3ba5ebfe86d9f6db321000000000000000000000000bd5bbf1ef0d6eec9010df20ba0d325df97d5957b00000000000000000000000027f05308f4b80242d3dca1d5e9c3ae976098e9c8'
  says: the owner Safe has five owners
  data: '0xa0e67e2b'
  for:
  - evidence-2
  - what
- id: paused
  call: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - evidence-3
- id: txuse
  tx: '0x1961702fe1da55c2fb2eebed1bc50f3edba0d519bf084b70aa6a84dd93d4b5d6'
  to: '0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a'
  ok: true
  says: a call to the contract succeeded at block 26,269,515
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4e5d0b4d, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified BGWDispatcher: a signed request passes only when ECDSA recovers a member of a stored
    set of three signers (slots 4/5), with no ERC-1271 path; the owner, a 3-of-5 Safe, can add and remove signers
    (selector 0x336cf15d). A key-rotation notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-17). Refuter
    agreed; it noted a second path through per-id signer sets, empty at the block and guarded by the same owner.
    Candidate on bytecode evidence. The payer''s own spend-consent recovery gets a signed-shortcut-lost row.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "3dbdcf9ab60d3a8bce9d26244bb7cdaadf414cf0ac309420b7f0004e38ae522e"
- who: "skylenet:T-01a26f54-4708-73fe-9ac0-66ead4223d92, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The dispatcher recovers an EIP-712 signer and reverts with 0x06c6d2a7 unless it is in the slot-5 set of three; the 3-of-5 Safe owner can add and remove signers and the contract is not paused."
  claims: "3dbdcf9ab60d3a8bce9d26244bb7cdaadf414cf0ac309420b7f0004e38ae522e"
related: []
---

## What happens

The contract accepts a signed request when ECDSA recovers an address in its stored set of three signers. A signer whose account takes real code stops recovering; an EIP-7702 delegation, which two signers have, keeps working. Its owner, a 3-of-5 Safe, can add and remove signers.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x4e5d0b4db21fe0e41d80d42d9b133988c27be35a#code) recovers a 65-byte signature with ECDSA and reverts unless the signer is in the stored set.
- The [owner Safe](https://etherscan.io/address/0x9287b8e84d972dd02f618bbed45b9a6d7ed16384) can add or remove a signer; any other caller is refused.
- [A recent transaction](https://etherscan.io/tx/0x1961702fe1da55c2fb2eebed1bc50f3edba0d519bf084b70aa6a84dd93d4b5d6) to the contract succeeded; the contract is not paused.

## Reviewer notes

### Mechanism

Unverified code; read from the disassembly. The helper at 0x54cd takes a 65-byte signature (r, s, v) and jumps to 0x565b, the standard ECDSA tryRecover: s-malleability check, then STATICCALL to precompile 1 with all gas (0x56a5). 0x5507 reverts on a zero result (ECDSAInvalidSignature 0xf645eedf). At 0x4bd8 the code hashes an EIP-712 request (domain 'BGWDispatcher', 0x50d7), recovers it (0x4197 -> 0x54cd) and looks the signer up in mapping slot 5, the positions of an enumerable set whose length is slot 4 (3 entries): not found reverts with 0x06c6d2a7. Selector 0x8fc61b38 lists the set, 0x41cd1465 tests membership, 0x336cf15d(address,bool) adds or removes a member and reverts OwnableUnauthorizedAccount for anyone but owner(). A trace lead in the study's data has tx 0x1961...b5d6 (selector 0xbe36e4f1) recover 0x78ace9...c79a, a member of the set.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) ERC-1271 selector appears in the code.
- Ruled out: a fixed gas amount: the precompile call forwards all gas (GAS before STATICCALL at 0x56aa).
- Ruled out: a second recovery at 0x4112 checks a payer's own spend consent (SPEND_CONSENT_TYPEHASH) against an argument, not the signer set; that is a payer's signed shortcut, a separate notice, not this card.
- Ruled out: the payer's USDC in the cited transaction moves by USDC's own transferWithAuthorization, which USDC checks, not this contract.
- Ruled out: the signer set is not empty or unset: slot 4 holds 3 and the list returns three addresses; the contract is not paused.

### Questions

- A third recovery at 0x293d checks the signer against per-id sets keyed by a uint16 (mapping slot 8), changed by selectors 0x05c32e71 and 0x4eee642f; ids 0 to 3 are empty at the block. Which ids are in use, and who can change them? That needs the contract's events.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
