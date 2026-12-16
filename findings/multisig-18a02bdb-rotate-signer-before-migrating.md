---
id: multisig-18a02bdb-rotate-signer-before-migrating
format: 2
title: Multisig's only signer stops counting in signed calls if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer takes real code; the signer can also add a fresh key with setSigner by
  a direct call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x18a02bdb660bff84253b09397939e04125cf2526'
  name: MultiSig
  code: verified
  code_url: https://etherscan.io/address/0x18a02bdb660bff84253b09397939e04125cf2526#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a fresh no-code signer key with setSigner before the current signer's account takes real code, which
  can then never be removed.
evidence_level: source
checks:
- id: ecdsa
  source: '0x18a02bdb660bff84253b09397939e04125cf2526'
  file: MultiSig.sol
  lines:
  - 108
  - 110
  has: address signer = ecrecover(transactionHash, v[i], r[i], s[i]);
  says: each signature is recovered with ecrecover and the recovered address must be a listed signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x18a02bdb660bff84253b09397939e04125cf2526'
  file: MultiSig.sol
  lines:
  - 128
  - 130
  has: require(address(this) == msg.sender || signers[msg.sender] == 1, "not authorized");
  says: setSigner can be called by the contract or directly by a signer whose value is 1
  for:
  - action
  - evidence-2
  - justification
- id: nocode
  source: '0x18a02bdb660bff84253b09397939e04125cf2526'
  file: MultiSig.sol
  line: 134
  has: require(!Address.isContract(signer));
  says: a signer can only be set or removed if its account has no code
  for:
  - action
  - evidence-2
- id: iscontract
  source: '0x18a02bdb660bff84253b09397939e04125cf2526'
  file: Address.sol
  lines:
  - 34
  - 35
  has: extcodehash(account)
  says: isContract is true for any account whose code hash is not the empty hash
  for:
  - action
  - evidence-2
- id: count
  call: '0x18a02bdb660bff84253b09397939e04125cf2526'
  fn: signerCount()(uint16)
  is: 1
  says: the multisig has one signer
  for:
  - what
- id: level
  call: '0x18a02bdb660bff84253b09397939e04125cf2526'
  fn: signers(address)(uint8)
  args:
  - '0x29fe8914e76da5ce2d90de98a64d0055f199d06d'
  is: 1
  says: 0x29fe...d06d is a signer that signs alone
  for:
  - action
  - justification
  - what
- id: signer-eoa
  code: '0x29fe8914e76da5ce2d90de98a64d0055f199d06d'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: signer-live
  nonce: '0x29fe8914e76da5ce2d90de98a64d0055f199d06d'
  is: 26
  says: the signer key has sent 26 transactions
  for:
  - notes
- id: seq
  call: '0x18a02bdb660bff84253b09397939e04125cf2526'
  fn: nextSequenceNumber()(uint256)
  is: 2593385657861585822036293226625868765976276991635688343789920845825
  says: the sequence number is still the start value (address shifted by 64 bits) plus one
  for:
  - what
- id: seqinit
  source: '0x18a02bdb660bff84253b09397939e04125cf2526'
  file: MultiSig.sol
  line: 32
  has: sequenceNumber = uint256(address(this)) << 64;
  says: the sequence number starts at the address shifted by 64 bits
  for:
  - what
- id: seqinc
  source: '0x18a02bdb660bff84253b09397939e04125cf2526'
  file: MultiSig.sol
  line: 54
  has: sequenceNumber = nextSequenceNumber();
  says: every successful execute raises the sequence number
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
- who: r-18a02bdb, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title/justification/action: setSigner (line 129) authorises a direct call by a level-1 signer
    with no signature, so the signer can still add a fresh no-code key after its account takes real code. The card
    should drop ''must ... before''; what is lost after migrating is only the ability to remove its own key (line
    134). (the card was edited after this answer)'
- who: reader-125, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MultiSig: execute recovers each signature it is given with ecrecover and accepts only listed
    signers, with no ERC-1271 path; at block 26,438,999 it has one signer (no code, 26 transactions) that signs
    alone, and no call has run through execute. A signer moving to real code stops counting in signed calls: a migration
    notice, INFORMATIONAL, PQ-17 (was LOW). Holds no ETH or priced tokens; whose stays empty. Correction on the
    refuter''s objection: setSigner also accepts a direct call from a signer of level 1, so the signer can add a
    fresh no-code key even after migrating, though it can then never remove its own key; I rewrote the title, justification,
    action and second Evidence bullet to say so, and tightened the wording of what execute checks and of the ruled-out
    list. No copies.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiSig.sol 108-110 (ecrecover, signers check) and 128-134 (setSigner, no-code target) match; signerCount 1, signers(0x29fe..) 1, EOA nonce 26, sequence unused, all read at block"
  claims: "3d4c20b9aac95400b777e7a48e3e68b0deb2f4a6545a6fde08daf409b9975824"
related: []
---

## What happens

This multisig recovers each signature given to execute with ECDSA and accepts only listed signers. It has one signer, who signs alone. If that signer's account takes real code, its signature stops counting; an EIP-7702 delegation keeps working. No call has run through execute yet.

## Evidence

- [execute](https://etherscan.io/address/0x18a02bdb660bff84253b09397939e04125cf2526#code) recovers each signature given with ecrecover and requires each to be a listed signer.
- [setSigner](https://etherscan.io/address/0x18a02bdb660bff84253b09397939e04125cf2526#code) lets the signer add or remove keys by a direct call, but only accounts with no code.

## Reviewer notes

### Mechanism

execute (MultiSig.sol, lines 53-60) bumps the sequence number, hashes the call and calls verifySignatures (lines 105-115): each signature goes through ecrecover and the recovered address must have a cosignaturesNeeded value above zero and no larger than the number of signatures. At the block signerCount is 1 and signers(0x29fe8914e76da5ce2d90de98a64d0055f199d06d) is 1, the key set by the constructor in tx 0xf0b6e85b...9113 (SignerChange log, block 10,529,456); that account has no code and nonce 26. setSigner (lines 128-131) may be called by the contract itself or directly by any signer whose value is 1, and _setSigner (line 134) refuses any target account with code (Address.isContract compares extcodehash with the empty hash, lines 27-35), so a signer with code can neither be added nor removed. nextSequenceNumber equals the start value plus one, so no call has run through execute.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verifySignatures has none (lines 105-115).
- Ruled out: a closed path: the only signer is an account with no code and nonce 26 at the block, so it can still sign and call setSigner.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards the available gas.
- Ruled out: copies: the dossier lists none.
- Ruled out: a direct path for setSigner: the signer can call it from its own address even after moving to real code, if its new code can make calls, and add a fresh no-code key; it cannot then remove its own key (line 134).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
