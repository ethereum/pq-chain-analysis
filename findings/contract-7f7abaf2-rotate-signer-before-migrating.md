---
id: contract-7f7abaf2-rotate-signer-before-migrating
format: 2
title: Seaport zone refuses orders if its signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the zone signer's account moves to real code, and the owner can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f7abaf20b32b317f5b9e46c1d309a3722033885'
  code: bytecode
  code_url: https://etherscan.io/address/0x7f7abaf20b32b317f5b9e46c1d309a3722033885#code
  copies: 2
  family: 28472cf34ab6eb8fff1549848b3b62da
  upgradeable: 'no'
  admin: '0x037a76534da0cc67738613f1aa6c585cd7ab02a8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 12
impact: liveness
action: Replace the zone signer with setZoneSigner from the owner Safe before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x7f7abaf20b32b317f5b9e46c1d309a3722033885'
  has: 6020604060805f60015afa
  says: a staticcall to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: match
  bytecode: '0x7f7abaf20b32b317f5b9e46c1d309a3722033885'
  has: 61157e565b90508473ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1603611575576001
  says: the recovery routine returns true only when the recovered address equals the expected signer
  for:
  - evidence-1
  - justification
  - what
- id: slotcmp
  bytecode: '0x7f7abaf20b32b317f5b9e46c1d309a3722033885'
  has: 6001546112d09073ffffffffffffffffffffffffffffffffffffffff16828461152a565b611306576040517f4305860a
  says: authorizeOrder passes the address in slot 1 (zoneSigner) to the check and reverts with 0x4305860a when it
    fails
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x7f7abaf20b32b317f5b9e46c1d309a3722033885'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: auth
  selector: '0x7f7abaf20b32b317f5b9e46c1d309a3722033885'
  fn: authorizeOrder((bytes32,address,address,(uint8,address,uint256,uint256)[],(uint8,address,uint256,uint256,address)[],bytes,bytes32[],uint256,uint256,bytes32))
  says: the contract implements Seaport's zone hook authorizeOrder
  for:
  - what
- id: seaport
  bytecode: '0x7f7abaf20b32b317f5b9e46c1d309a3722033885'
  has: 6e19496ff77d166523cb20d77ab55e7f
  says: the code holds the Seaport contract's address as the allowed caller
  for:
  - what
- id: seaportname
  call: '0x000000000019496ff77d166523cb20d77ab55e7f'
  fn: name()(string)
  is: Seaport
  says: the allowed caller is a Seaport contract
  for:
  - what
- id: signer
  call: '0x7f7abaf20b32b317f5b9e46c1d309a3722033885'
  fn: zoneSigner()(address)
  is: '0x0000009b1f2ca316176fc2517da58ced8051e5b9'
  says: the stored zone signer at the block
  for:
  - evidence-1
  - what
- id: signerslot
  storage: '0x7f7abaf20b32b317f5b9e46c1d309a3722033885'
  slot: 1
  is: '0x0000009b1f2ca316176fc2517da58ced8051e5b9'
  says: slot 1 holds the zone signer
  for:
  - notes
- id: signercode
  code: '0x0000009b1f2ca316176fc2517da58ced8051e5b9'
  is: empty
  says: the zone signer's account has no code at the block
  for:
  - notes
- id: rotate
  call: '0x7f7abaf20b32b317f5b9e46c1d309a3722033885'
  data: '0x8937d6fd000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x037a76534da0cc67738613f1aa6c585cd7ab02a8'
  is: 0x
  says: setZoneSigner called by the owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  call: '0x7f7abaf20b32b317f5b9e46c1d309a3722033885'
  fn: setZoneSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x0000009b1f2ca316176fc2517da58ced8051e5b9'
  reverts_with: '0x94578f7f'
  says: setZoneSigner from any other caller reverts with the only-owner error
  for:
  - action
  - evidence-2
- id: owner
  call: '0x7f7abaf20b32b317f5b9e46c1d309a3722033885'
  fn: owner()(address)
  is: '0x037a76534da0cc67738613f1aa6c585cd7ab02a8'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: safe
  call: '0x037a76534da0cc67738613f1aa6c585cd7ab02a8'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs 2 owner signatures
  for:
  - evidence-2
- id: paused
  call: '0x7f7abaf20b32b317f5b9e46c1d309a3722033885'
  fn: isPaused()(bool)
  is: false
  says: the zone is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7f7abaf2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Seaport 1.6 zone (bytecode, decompile as a lead): authorizeOrder recovers the signature
    with ECDSA and compares it with the zone signer in slot 1, no ERC-1271 fallback; the owner, a 2-signature Safe
    that has sent transactions, can replace it with setZoneSigner. A signer moving to real code is a migration notice:
    PQ-17, INFORMATIONAL, rotate first. Refuter agreed on every part; it noted the card leaves out that an offerer
    also needs a module config, which is incomplete, not wrong. Candidate: bytecode evidence, and who holds the
    signer key is open. No corrections.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovers with all gas and compares with slot 1 (zoneSigner, codeless), no ERC-1271 selector in any form; owner Safe (threshold 2) can call setZoneSigner, others revert; not paused"
  claims: "8baf7f49ff8e3da6a1a78c8c52b2246964067023e3e7da179ecd057c72537e7a"
related: []
---

## What happens

This zone approves Seaport 1.6 orders that name it when a signature recovers with ECDSA to its stored zone signer, a key the owner can replace. If that key's account moves to real code, the zone refuses its orders until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x7f7abaf20b32b317f5b9e46c1d309a3722033885#code) recovers the signature with ECDSA and compares it with the stored zone signer, with no ERC-1271 fallback.
- The [owner](https://etherscan.io/address/0x037a76534da0cc67738613f1aa6c585cd7ab02a8), a Safe that needs 2 signatures, can replace the signer with setZoneSigner; other callers are refused.

## Reviewer notes

### Mechanism

The code is unverified; a decompiler reading was checked against the bytecode. authorizeOrder (0x01e4d72a) and validateOrder (0x17b1f942) accept calls only from the Seaport 1.6 contract at 0x0000000000 19496ff77d166523cb20d77ab55e7f (a constant in the code) and revert while isPaused is set. authorizeOrder takes a 64- or 65-byte signature and an expiry from the order's extra data, refuses a digest already used, loads slot 1 (zoneSigner) and calls a routine that recovers the signer through the ecrecover precompile with all remaining gas and returns true only when the recovered address equals it; otherwise it reverts with 0x4305860a. It then marks the digest used. setZoneSigner (owner only, revert 0x94578f7f otherwise, non-zero key) writes slot 1. At block 26,438,999: not paused, zoneSigner 0x0000009b1f2ca316176fc2517da58ced8051e5b9 (no code), owner a Safe 1.4.1 with 3 owners and threshold 2.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the ERC-1271 selector 0x1626ba7e is absent from the code, and the recovery routine only compares addresses.
- Ruled out: a fixed gas amount for the recovery: the precompile call passes GAS, all remaining gas, so nothing breaks under the change by itself.
- Ruled out: a fill that skips the zone: this zone's code makes no call to a Seaport fulfil function; its only outgoing calls are balanceOf (0x70a08231), 0xd83d7af6 and 0x186f0354.
- Ruled out: the second address running this code is not named in the dossier and was not read; this card is about this address only.

### Questions

- Who holds the zone signer key 0x0000009b1f2ca316176fc2517da58ced8051e5b9 (the team or a separate signing service)? Nothing on chain names it; it has sent no transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
