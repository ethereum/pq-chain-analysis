---
id: contract-bee3211a-rotate-signer-before-migrating
format: 2
title: Market maker's forwarder stops if its signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbee3211ab312a8d065c4fef0247448e17a8da000'
  code: bytecode
  code_url: https://etherscan.io/address/0xbee3211ab312a8d065c4fef0247448e17a8da000#code
  proxy_of: '0xe89e1c84076dbd917f6d71608db579d3f4995487'
  copies: 1
  upgradeable: 'yes'
  admin: '0x29dfb2d5341fd10cb99f191970d8ac85948fbf44'
value:
  usd: 10419984
  basis: held
activity: {}
impact: liveness
action: From owner 0x97f7d409, set a new signer before moving 0xe9f191c0 to real code, or give that account code
  that answers ERC-1271.
evidence_level: bytecode
checks:
- id: checker-1271
  bytecode: '0xe89e1c84076dbd917f6d71608db579d3f4995487'
  has: 7f1626ba7e0000000000000000000000000000000000000000000000000000000087
  says: when ECDSA does not match, the signer is asked through ERC-1271 isValidSignature
  for:
  - action
  - evidence-1
  - what
- id: checker-cmp
  bytecode: '0xe89e1c84076dbd917f6d71608db579d3f4995487'
  has: 905073ffffffffffffffffffffffffffffffffffffffff8083169116145f6130eb56
  says: the recovered address is compared with the signer
  for:
  - what
- id: ecrec
  bytecode: '0xe89e1c84076dbd917f6d71608db579d3f4995487'
  has: 60015afa1561081457
  says: the implementation calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: fwd-cmp
  bytecode: '0xe89e1c84076dbd917f6d71608db579d3f4995487'
  has: 610d6b610d52609a54
  says: the forwarder functions compare their ECDSA-recovered address with the same slot-0x9a signer
  for:
  - evidence-1
  - what
- id: ivs-signer
  bytecode: '0xe89e1c84076dbd917f6d71608db579d3f4995487'
  has: 609a54169060405160208101917f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: isValidSignature loads the signer from slot 0x9a and hashes the message with the Ethereum signed-message
    prefix
  for:
  - what
- id: owner
  call: '0xbee3211ab312a8d065c4fef0247448e17a8da000'
  fn: owner()(address)
  is: '0x97f7d4093e5bdd0776e2ca90c90124c5e16ca569'
  says: the owner is 0x97f7d409…
  for:
  - action
  - justification
- id: owner-code
  code: '0x97f7d4093e5bdd0776e2ca90c90124c5e16ca569'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-nonce
  nonce: '0x97f7d4093e5bdd0776e2ca90c90124c5e16ca569'
  is: 245
  says: the owner has sent 245 transactions and is live
  for:
  - justification
- id: setter
  bytecode: '0xe89e1c84076dbd917f6d71608db579d3f4995487'
  has: 6112bd82603354163314612454565b16807fffffffffffffffffffffffff0000000000000000000000000000000000000000609a541617609a55
  says: a function checks the caller against the owner (slot 0x33) and writes a new signer to slot 0x9a
  for:
  - action
  - justification
- id: signer
  call: '0xbee3211ab312a8d065c4fef0247448e17a8da000'
  data: '0x61acbdcb'
  is: '0x000000000000000000000000e9f191c09679a745a1d7a7f20658681b18d9a31a'
  says: the stored signer is 0xe9f191c0…
  for:
  - action
  - what
- id: signer-code
  code: '0xe9f191c09679a745a1d7a7f20658681b18d9a31a'
  is: empty
  says: the signer is an account without code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: RefuterN2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Market maker''s forwarder stops if its signer key takes real code. Its order check accepts an
    ECDSA signature from signer 0xe9f191c0… and otherwise asks that signer through ERC-1271. Its two forwarder functions
    compare only an ECDSA-recovered address with the signer, so they stop if that account takes real code. From
    owner 0x97f7d409, set a new signer before moving 0xe9f191c0 to real code, or give that account code INFORMATIONAL
    PQ-17 (candidate), re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

Its order check accepts an ECDSA signature from signer 0xe9f191c0… and otherwise asks that signer through ERC-1271. Its two forwarder functions compare only an ECDSA-recovered address with the signer, so they stop if that account takes real code.

## Evidence

- [The implementation](https://etherscan.io/address/0xe89e1c84076dbd917f6d71608db579d3f4995487#code) falls back to ERC-1271 on the order path; the forwarders recover with ECDSA.

## Reviewer notes

### Mechanism

EIP-1967 proxy over unverified 0xe89e1c84. isValidSignature loads the signer from slot 0x9a and runs SignatureChecker: ECDSA recovery, then an ERC-1271 call to the signer when it does not match. The forwarder functions 0x4cf3fe9c and 0x8594ac40 compare an ECDSA-recovered address with the same slot. The owner (slot 0x33, 0x97f7d409, live) can write a new signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a lock of the inventory: emergencyWithdraw lets the owner take the tokens directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
