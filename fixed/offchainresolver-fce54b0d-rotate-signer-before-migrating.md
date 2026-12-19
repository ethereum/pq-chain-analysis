---
id: offchainresolver-fce54b0d-rotate-signer-before-migrating
format: 2
title: ENS resolver refuses gateway answers if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfce54b0d9fba39fc02c2ac515b79088a70dad703'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0xfce54b0d9fba39fc02c2ac515b79088a70dad703#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbcd6de065fd7e889e3ec86aa2d2780d7553ab3cc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigners and remove the old one before the signer key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfce54b0d9fba39fc02c2ac515b79088a70dad703'
  file: contracts/SignatureVerifier.sol
  line: 49
  has: address signer = ECDSA.recover(
  says: the gateway's answer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: allowed
  source: '0xfce54b0d9fba39fc02c2ac515b79088a70dad703'
  file: contracts/OffchainResolver.sol
  line: 153
  has: 'require(signers[signer], ''SignatureVerifier: Invalid sigature'');'
  says: the recovered address must be on the stored signer list
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xfce54b0d9fba39fc02c2ac515b79088a70dad703'
  file: contracts/OffchainResolver.sol
  lines:
  - 80
  - 95
  has: function addSigners(address[] memory _signers) external onlyOwner {
  says: the owner adds and removes signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xfce54b0d9fba39fc02c2ac515b79088a70dad703'
  fn: owner()(address)
  is: '0xbcd6de065fd7e889e3ec86aa2d2780d7553ab3cc'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xbcd6de065fd7e889e3ec86aa2d2780d7553ab3cc'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xbcd6de065fd7e889e3ec86aa2d2780d7553ab3cc'
  is: 100
  says: the owner has sent 100 transactions
  for:
  - notes
- id: url
  call: '0xfce54b0d9fba39fc02c2ac515b79088a70dad703'
  fn: url()(string)
  is: http://localhost:8081
  says: the gateway clients are sent to is localhost
  for:
  - what
- id: signer-log
  logs: '0xfce54b0d9fba39fc02c2ac515b79088a70dad703'
  topic: '0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7'
  from: 16390213
  to: 16390213
  has: 300ade3df46e3531004f9c0e19edea62be3f67f2
  says: the constructor set signer 0x300a...67f2
  for:
  - notes
- id: signer-on
  call: '0xfce54b0d9fba39fc02c2ac515b79088a70dad703'
  fn: signers(address)(bool)
  args:
  - '0x300ade3df46e3531004f9c0e19edea62be3f67f2'
  is: true
  says: that signer is still allowed at the block
  for:
  - notes
- id: signer-eoa
  code: '0x300ade3df46e3531004f9c0e19edea62be3f67f2'
  is: empty
  says: the signer has no code today
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-fce54b0d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OffchainResolver accepts a gateway answer only if ECDSA recovers a signer on its stored list;
    no ERC-1271 path. The owner (a live account) rotates signers with addSigners and removeSigners, so it breaks
    only if a signer migrates unprepared: a migration notice, PQ-17 INFORMATIONAL (was LOW). The one signer named
    at deployment is still allowed and has no code; the gateway URL is fixed at localhost, which the card says.
    It holds 0 ETH. The refuter agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof requires the ECDSA-recovered signer in signers (OffchainResolver.sol:153, SignatureVerifier.sol:49); onlyOwner addSigners/removeSigners (80-95); node reads match"
  claims: "197501b2f44b73dc39d805bea7fe1fcb282836553033efa9ea54f11fd90076ab"
related: []
---

## What happens

This ENS resolver sends name lookups to an offchain gateway, set to localhost, and accepts an answer only if ECDSA recovers a signer on its stored list. If that signer's account moves to real code, answers are refused until the owner adds a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0xfce54b0d9fba39fc02c2ac515b79088a70dad703#code) recovers the signer with ECDSA and requires it to be on the signer list.
- The [owner](https://etherscan.io/address/0xbcd6de065fd7e889e3ec86aa2d2780d7553ab3cc), an account without code, can add and remove signers.

## Reviewer notes

### Mechanism

resolve (OffchainResolver.sol 118-138) reverts with OffchainLookup pointing clients to the stored url. resolveWithProof (144-155) calls SignatureVerifier.verify, which decodes (result, expires, sig), recovers the signer with OpenZeppelin ECDSA.recover over an EIP-191 hash of the resolver, expiry, request and result (SignatureVerifier.sol 49), checks expiry, and resolveWithProof then requires signers[signer]. Under EIP-8151 a signer with real code recovers nothing, ECDSA.recover reverts, and the lookup fails. addSigners and removeSigners (80-95) are onlyOwner. The constructor set one signer, 0x300ade3df46e3531004f9c0e19edea62be3f67f2 (NewSigners log in the deployment block 16,390,213), still allowed at block 26,438,999; it has no code and nonce 0. The owner 0xbcd6...b3cc is an account without code with nonce 100, and deployed the contract. The url, read at the block, is http://localhost:8081, and only the constructor writes it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verify and resolveWithProof have none (SignatureVerifier.sol 41-60, OffchainResolver.sol 144-155).
- Ruled out: a rated finding: resolveWithProof is a view call that forwards all gas; nothing fixes the precompile's gas and no signature held by another party is rechecked later.
- Ruled out: a proxy or unused implementation: the address is not a proxy and was deployed and configured on its own (constructor sets owner, url and signers).
- Ruled out: value: the address holds 0 ETH and no priced tokens; the resolver holds no funds by design (no payable or transfer function in the source).
- Ruled out: other signers: added later signers can only be listed from NewSigners logs after the deployment block, which were not scanned; the card names no signer count.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
