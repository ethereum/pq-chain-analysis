---
id: offchainresolver-cdf89ef6-rotate-signer-before-migrating
format: 2
title: ENS offchain resolver refuses a signer whose account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the owner can add another signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcdf89ef69b46922bed153b815df325d67fbacaad'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0xcdf89ef69b46922bed153b815df325d67fbacaad#code
  copies: 2
  family: 6a428d87ad7afc64c9b852d6e3af8ad1
  upgradeable: 'no'
  admin: '0x78cddd795a3ed0eff3effffc2651a0b22c1b877e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signer with setSigner before any listed signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcdf89ef69b46922bed153b815df325d67fbacaad'
  file: contracts/l1-resolver.sol
  line: 51
  has: address signer = hash.toEthSignedMessageHash().recover(sig);
  says: resolveWithProof recovers the signer of the gateway's answer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xcdf89ef69b46922bed153b815df325d67fbacaad'
  file: contracts/l1-resolver.sol
  line: 53
  has: 'require(signers[signer], "SignatureVerifier: Invalid sig");'
  says: the recovered address must be on the signer list
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcdf89ef69b46922bed153b815df325d67fbacaad'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcdf89ef69b46922bed153b815df325d67fbacaad'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcdf89ef69b46922bed153b815df325d67fbacaad'
  file: contracts/l1-resolver.sol
  lines:
  - 77
  - 81
  has: function setSigner(address _signer, bool _active) external onlyOwner {
  says: the owner adds or removes a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xcdf89ef69b46922bed153b815df325d67fbacaad'
  fn: owner()(address)
  is: '0x78cddd795a3ed0eff3effffc2651a0b22c1b877e'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x78cddd795a3ed0eff3effffc2651a0b22c1b877e'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x78cddd795a3ed0eff3effffc2651a0b22c1b877e'
  is: 68
  says: the owner has sent 68 transactions, so its key is live
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-cdf89ef6, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (signer list not established on the card): ENS OffchainResolver accepts
    ECDSA signatures from stored signers; the live owner can setSigner. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "b1d11ee9ad51bd7d136f6f88d4f28dd345548f9d8c428858e3ce5a8ff144aa9e"
related: []
---

## What happens

OffchainResolver answers name lookups with records signed off chain, recovers the signer with ECDSA and accepts only an address on its signer list. A signer whose account takes real code is refused; an EIP-7702 delegation keeps working. The owner can add or remove signers.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xcdf89ef69b46922bed153b815df325d67fbacaad#code) recovers the signature with ECDSA and requires the address to be on the signer list; it never asks that account.
- [setSigner](https://etherscan.io/address/0xcdf89ef69b46922bed153b815df325d67fbacaad#code) adds or removes a signer; only the owner, an account without code, can call it.

## Reviewer notes

### Mechanism

resolve (contracts/l1-resolver.sol, lines 39-44) reverts with OffchainLookup pointing at the stored gateway URL. resolveWithProof (lines 46-56) decodes the gateway's result, expiry and signature, builds the hash on line 49, recovers the signer with OpenZeppelin ECDSA on line 51, requires signers[signer] on line 53 and an unexpired timestamp on line 54. It is a view function and moves no value. setSigner (lines 77-81) is onlyOwner and writes the signers mapping; setUrl (line 72) changes the gateway. Under EIP-8151 the recovery returns no address for a signer with real code, so OpenZeppelin's recover reverts or the list check fails and lookups through this resolver stop until the owner adds a key that still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the runtime code, and resolveWithProof has no code-size branch (lines 46-56).
- Ruled out: a dead owner: owner() is an account without code and nonce 68 at the block, so setSigner can still be called.
- Ruled out: a rated issue: the signature is checked when a lookup is made and moves no value, and no fixed gas amount is given to the recovery (OpenZeppelin ECDSA uses the precompile with all gas).

### Questions

- Which addresses are on the signer list at block 26,438,999? Only the NewSigner and SignerRemoved logs of this address show it; if the list is empty, lookups already fail today.
- Does any ENS name use this address as its resolver at the block? Only ENS registry logs show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
