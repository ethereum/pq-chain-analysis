---
id: contract-000f3d00-signed-shortcut-lost
format: 2
title: Multisig owner's ECDSA slot is lost, but execute and approve stay direct
status: confirmed
severity: INFORMATIONAL
justification: Breaks only the off-chain signature path; any owner can call execute or approve directly instead.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x000f3d00ba48baa5536a77f15b31709d437f2db2"
  name: "Multisig"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd54cb65224410f3ff97a8e72f363f224419f4fb0#code
  proxy_of: "0xd54cb65224410f3ff97a8e72f363f224419f4fb0"
  copies: 12
  family: "0xca195fdffa34ca3a8a52cd236d6b8f61524860ba674e31623d34b4b5be72f183"
  upgradeable: "no"
  admin: "none"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have each owner call approve on a pending hash directly, or relay execute themselves, before their account takes real code.
evidence_level: bytecode
checks:
- id: cloneaddr
  bytecode: "0x000f3d00ba48baa5536a77f15b31709d437f2db2"
  has: "d54cb65224410f3ff97a8e72f363f224419f4fb0"
  says: the minimal proxy's embedded target is the Multisig implementation
  for:
  - notes
  - name
  - proxy_of
  - upgradeable
- id: clonecode
  code: "0x000f3d00ba48baa5536a77f15b31709d437f2db2"
  is: contract
  bytes: 45
  says: a 45-byte minimal-proxy clone, not an EIP-7702 delegation
  for:
  - notes
- id: threshold
  call: "0x000f3d00ba48baa5536a77f15b31709d437f2db2"
  fn: threshold()(uint16)
  is: "1"
  says: this clone's threshold
  for:
  - what
  - notes
- id: owners
  call: "0x000f3d00ba48baa5536a77f15b31709d437f2db2"
  fn: getOwners()(address[])
  is:
  - "0x069924db4fede9371ee0a2b5291dce30eeb295d0"
  says: this clone's one owner
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: "0x069924db4fede9371ee0a2b5291dce30eeb295d0"
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
  - evidence-3
- id: owner-nonce
  nonce: "0x069924db4fede9371ee0a2b5291dce30eeb295d0"
  is: 15
  says: the owner has sent transactions
  for:
  - notes
- id: execute-ecdsa
  source: "0xd54cb65224410f3ff97a8e72f363f224419f4fb0"
  file: src/Multisig.sol
  lines: [151, 153]
  has: ecrecover(hash, uint8(sigs[o + 64]), bytes32(sigs[o:o + 32]), bytes32(sigs[o + 32:o + 64]));
  says: a normal (v=27/28) signature slot recovers the signer by ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: execute-v0
  source: "0xd54cb65224410f3ff97a8e72f363f224419f4fb0"
  file: src/Multisig.sol
  lines: [148, 150]
  has: require(msg.sender == signer || approved[signer][hash], InvalidSig());
  says: a v=0 slot needs no ECDSA at all; it passes if the caller is that owner, or that owner already approved the exact hash
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-src
  source: "0xd54cb65224410f3ff97a8e72f363f224419f4fb0"
  file: src/Multisig.sol
  lines: [176, 180]
  has: require(isOwner(msg.sender), Unauthorized());
  says: approve is a direct, unsigned call any owner can make to record its own approval of a hash
  for:
  - action
  - evidence-2
  - what
- id: exec-direct-owner
  call: "0x000f3d00ba48baa5536a77f15b31709d437f2db2"
  data: "0xda0980c7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000069924db4fede9371ee0a2b5291dce30eeb295d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x069924db4fede9371ee0a2b5291dce30eeb295d0"
  is: 0x
  says: the owner can call execute directly with a v=0 self-identifying slot, no ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-direct-other
  call: "0x000f3d00ba48baa5536a77f15b31709d437f2db2"
  data: "0xda0980c7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000069924db4fede9371ee0a2b5291dce30eeb295d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: another caller cannot use the owner's address as a v=0 slot
  for:
  - evidence-2
- id: approve-owner
  call: "0x000f3d00ba48baa5536a77f15b31709d437f2db2"
  fn: approve(bytes32,bool)()
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000001"
  - true
  from: "0x069924db4fede9371ee0a2b5291dce30eeb295d0"
  is: 0x
  says: the owner can call approve directly, with no signature
  for:
  - action
  - evidence-2
  - what
  - whose
- id: approve-other
  call: "0x000f3d00ba48baa5536a77f15b31709d437f2db2"
  fn: approve(bytes32,bool)
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000001"
  - true
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: a non-owner cannot call approve
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
  pattern: PQ-19
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute recovers v=27/28 slots by ecrecover; a v=0 slot accepts the owner as caller or a prior approve, which is an unsigned owner call; checked on chain."
  claims: "be536195071fa7665619d8fa865be74d690ae533b7cd0ce1a773f448591bc932"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of 0xd54cb652, verified on Sourcify or Blockscout (#1114)"
  claims: "b716a8fa9d14ff55fe066f3c449da964e656e6adac688fb85988b564b18e664c"
related: []
---

## What happens

This Multisig checks a bundle of owner ECDSA signatures (or pre-approved hashes) before running a call. If an owner migrates, its ECDSA slot fails, but any owner can still call execute or approve directly, with no signature at all.

## Evidence

- [execute](https://sourcify.dev/server/repo-ui/1/0xd54cb65224410f3ff97a8e72f363f224419f4fb0) recovers a normal signature by ECDSA, but a v=0 slot needs only that the caller be the named owner, or that the owner already approved the hash.
- [approve](https://sourcify.dev/server/repo-ui/1/0xd54cb65224410f3ff97a8e72f363f224419f4fb0) is a plain, unsigned call any owner can make to record its own approval of a hash.
- This clone's one [owner](https://etherscan.io/address/0x069924db4fede9371ee0a2b5291dce30eeb295d0) is a plain address.

## Reviewer notes

### Mechanism

The address is a 45-byte minimal-proxy clone whose embedded target is Multisig 0xd54cb65224410f3ff97a8e72f363f224419f4fb0; the clone keeps its own storage (owners, threshold, delay, executor, nonce), set once by init. execute (lines 134-174) takes a packed bundle of 65-byte signature slots. For each slot: a trailing byte of 27 or 28 recovers the signer by ecrecover (lines 151-153), which returns nothing once that signer's account has real code; a trailing byte of 0 instead reads the slot's first 32 bytes as the claimed signer address directly, with no cryptography, and accepts it if msg.sender equals that address or if that address already called approve(hash, true) for the exact hash (lines 148-150). approve (lines 176-180) only checks isOwner(msg.sender) and writes the approval, with no signature step. isValidSignature (lines 107-132), used when this contract is itself asked to validate a signature over some other hash, has the identical v=0/ECDSA split against the "approved" mapping. This clone's threshold is 1 and its one owner is 0x069924db4fede9371ee0a2b5291dce30eeb295d0, a plain address.

### Checks

- Header facts: this address alone, at block 26,590,000; the family counts 12 clones of this code; no account of this family holds value, so the first row was taken (per the brief). A read of all 12 clones found thresholds of 1 or 2 and owner counts of 1 to 3 (not uniform), but every clone shares the same execute/approve logic and the same executor address.
- Ruled out: a wallet fully locked by its stored key (PQ-17): both execute's v=0 branch and approve are direct, unsigned calls open to every owner regardless of its code, confirmed on chain for this clone's owner (exec-direct-owner, approve-owner) and refused for a non-owner (exec-direct-other, approve-other).
- Ruled out: an ERC-1271 route: neither execute nor isValidSignature ever calls back into a signer's own code; an owner with real code can only act by being msg.sender or by having called approve beforehand.
- Ruled out: a break with nobody migrating: ecrecover gets no fixed gas.
- Ruled out: an unset owner: getOwners returns a non-empty list and threshold is non-zero.

### History

- 2026-12-09: filed as the parent of a post-snapshot family, from the verified source and reads at block 26,590,000.
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
