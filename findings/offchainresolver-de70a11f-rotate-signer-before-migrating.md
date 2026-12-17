---
id: offchainresolver-de70a11f-rotate-signer-before-migrating
format: 2
title: 'ENS offchain resolver: replace its signer before that account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde70a11f68bc27c5cf10782810e268f673dd71ec'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0xde70a11f68bc27c5cf10782810e268f673dd71ec#code
  copies: 1
  upgradeable: 'no'
  admin: '0x44d321dccb1b3246ce4f59e27f22d217d1f513cf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigners and disable the old one before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xde70a11f68bc27c5cf10782810e268f673dd71ec'
  file: contracts/SignatureVerifier.sol
  line: 29
  has: address signer = ECDSA.recover(makeSignatureHash(sender, expires, extraData, result), sig);
  says: verify recovers the signer of the gateway's answer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xde70a11f68bc27c5cf10782810e268f673dd71ec'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: match
  source: '0xde70a11f68bc27c5cf10782810e268f673dd71ec'
  file: contracts/OffchainResolver.sol
  line: 83
  has: 'require(signers[signer], "SignatureVerifier: Invalid sigature");'
  says: resolveWithProof accepts the answer only if the recovered address is on the signer list
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xde70a11f68bc27c5cf10782810e268f673dd71ec'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xde70a11f68bc27c5cf10782810e268f673dd71ec'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: add
  source: '0xde70a11f68bc27c5cf10782810e268f673dd71ec'
  file: contracts/OffchainResolver.sol
  lines:
  - 36
  - 41
  has: function addSigners(address[] memory _signers) external onlyOwner {
  says: the owner can add signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: disable
  source: '0xde70a11f68bc27c5cf10782810e268f673dd71ec'
  file: contracts/OffchainResolver.sol
  lines:
  - 43
  - 45
  has: function disableSigner(address signer) external onlyOwner {
  says: the owner can disable a signer
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xde70a11f68bc27c5cf10782810e268f673dd71ec'
  fn: owner()(address)
  args: []
  is: '0x44d321dccb1b3246ce4f59e27f22d217d1f513cf'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x44d321dccb1b3246ce4f59e27f22d217d1f513cf'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: owner-nonce
  nonce: '0x44d321dccb1b3246ce4f59e27f22d217d1f513cf'
  is: 125
  says: the owner has sent 125 transactions, so it is a live key
  for:
  - action
  - justification
- id: signer-on
  call: '0xde70a11f68bc27c5cf10782810e268f673dd71ec'
  fn: signers(address)(bool)
  args:
  - '0x56b5d20afb05edaf36fdac47c52d7912fe9684a7'
  is: true
  says: the signer set at deployment is still enabled at the block
  for:
  - what
- id: signer-eoa
  code: '0x56b5d20afb05edaf36fdac47c52d7912fe9684a7'
  is: empty
  says: that signer's account has no code at the block, so its signatures recover today
  for:
  - what
- id: signer-set
  logs: '0xde70a11f68bc27c5cf10782810e268f673dd71ec'
  topic: '0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7'
  from: 20041283
  to: 20041283
  has: 56b5d20afb05edaf36fdac47c52d7912fe9684a7
  says: the constructor's NewSigners event names 0x56b5d20a… as the signer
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
- who: r-de70a11f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: ENS OffchainResolver accepts signatures from listed signers; the live owner can
    addSigners and disableSigner. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "851b890bdc1e9edcb0501ee69d8006efd4d0cd4883f01842754c485014c66f13"
related: []
---

## What happens

This ENS resolver answers lookups from an offchain gateway and accepts an answer only if it is signed with ECDSA by a key on its signer list. If that key's account takes real code, its answers are refused and lookups fail; an EIP-7702 delegation keeps working. The owner can add and disable signers.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xde70a11f68bc27c5cf10782810e268f673dd71ec#code) recovers the gateway's signature with ECDSA and requires the address to be on the signer list; it never asks that account.
- [addSigners and disableSigner](https://etherscan.io/address/0xde70a11f68bc27c5cf10782810e268f673dd71ec#code) change who may sign; only the owner can call them.

## Reviewer notes

### Mechanism

resolve (OffchainResolver.sol, lines 65-76) reverts with OffchainLookup so a CCIP-read client fetches a signed answer from the gateway URL and calls resolveWithProof (line 81). SignatureVerifier.verify (line 29) recovers the signer with OpenZeppelin ECDSA.recover, which calls ecrecover (ECDSA.sol line 171), and requires the signature not to have expired; resolveWithProof then requires signers[signer] (line 83). No ERC-1271 selector is in the code. addSigners (line 36) and disableSigner (line 43) are onlyOwner. At the block the owner is an account with no code and nonce 125, and the signer set in the constructor, 0x56b5d20afb05edaf36fdac47c52d7912fe9684a7, is still enabled and has no code. Under EIP-8151 the recovery returns nothing for a signer whose account has real code, so every lookup through this resolver fails until the owner adds another signer. The resolver is a view: it holds no funds and moves none.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the runtime code, and verify has no code branch (SignatureVerifier.sol line 29).
- Ruled out: a rated issue: resolveWithProof forwards all gas to the recovery and nothing here re-checks a signature another party acted on; it is a view that returns resolution data.
- Ruled out: a pause or other guard on the signed path: the only checks are the expiry in the signed response and the signer list; there is no pause flag.
- Ruled out: a dead owner: owner() is an account with no code and nonce 125 at the block, so it can still call addSigners.
- Ruled out: not read: signers added later by addSigners (that needs NewSigners logs over the contract's life), and which ENS names use this resolver; the constructor's one signer is still enabled at the block. The gateway URL names a proof of concept; whether names rely on it was not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
