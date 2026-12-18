---
id: offchainresolver-9acf3162-rotate-signer-before-migrating
format: 2
title: Fluidkey ENS gateway signers must be rotated before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a gateway signer moves its own account to real code; the owner Safe can add a new
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9acf316290aaa62edafdddac48b124032c36eb3c'
  name: OffchainResolver
  code: verified
  code_url: https://etherscan.io/address/0x9acf316290aaa62edafdddac48b124032c36eb3c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdcc34c0da55cef7aed38bb749ad97dac12a9936c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the owner Safe add a new gateway signer with setSigners, and remove the old one, before a signer's
  account moves to real code.
evidence_level: source
checks:
- id: proof
  source: '0x9acf316290aaa62edafdddac48b124032c36eb3c'
  file: contracts/OffChainResolver.sol
  has: signers[signer],
  says: the recovered signer must be in the stored set
  lines:
  - 98
  - 101
  for:
  - evidence-1
  - what
- id: rec
  source: '0x9acf316290aaa62edafdddac48b124032c36eb3c'
  file: contracts/SignatureVerifier.sol
  has: address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);
  says: the gateway signature is recovered with ECDSA
  line: 27
  for:
  - evidence-1
  - what
- id: setsig
  source: '0x9acf316290aaa62edafdddac48b124032c36eb3c'
  file: contracts/OffChainResolver.sol
  has: function setSigners(address[] calldata _signers) external onlyOwner {
  says: the owner adds signers
  lines:
  - 128
  - 130
  for:
  - action
  - evidence-1
  - justification
- id: rmsig
  source: '0x9acf316290aaa62edafdddac48b124032c36eb3c'
  file: contracts/OffChainResolver.sol
  has: signers[_signer] = false;
  says: the owner removes a signer
  lines:
  - 140
  - 141
  for:
  - action
- id: owner
  call: '0x9acf316290aaa62edafdddac48b124032c36eb3c'
  fn: owner()(address)
  is: '0xdcc34c0da55cef7aed38bb749ad97dac12a9936c'
  says: the owner
  for:
  - action
  - justification
- id: thr
  call: '0xdcc34c0da55cef7aed38bb749ad97dac12a9936c'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner Safe needs three signatures
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9acf3162, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Fluidkey ENS gateway signers must be rotated before moving to real code. Fluidkey''s resolver answers
    ENS lookups only with a gateway response signed with ECDSA by a key in its stored signer set. If a signer''s
    account takes real code, its responses stop recovering and names it signs stop resolving; an EIP-7702 delegation
    keeps working. Have the owner Safe add a new gateway signer with setSigners, and remove the old one, before
    a signer''s INFORMATIONAL PQ-17 (candidate), kept from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

Fluidkey's resolver answers ENS lookups only with a gateway response signed with ECDSA by a key in its stored signer set. If a signer's account takes real code, its responses stop recovering and names it signs stop resolving; an EIP-7702 delegation keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x9acf316290aaa62edafdddac48b124032c36eb3c#code) needs the ECDSA-recovered signer in the stored set; setSigners is owner-only.

## Reviewer notes

### Mechanism

resolve (OffChainResolver.sol, lines 81-92) reverts with OffchainLookup pointing clients to the gateway URL. resolveWithProof (lines 97-103) recovers the gateway's signature with ECDSA.recover (SignatureVerifier.sol line 27) and requires signers[signer]. setSigners and removeSigner (lines 128-143) are onlyOwner; the owner is a Safe with threshold 3 of 5.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verify uses ECDSA.recover only (SignatureVerifier.sol line 27).

### Questions

- Which addresses are in the signer set at block 26,438,999? Please read the NewSigners and RemovedSigner logs of 0x9acf316290aaa62edafdddac48b124032c36eb3c (and the constructor's NewSigners), and give each signer's code and nonce.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
