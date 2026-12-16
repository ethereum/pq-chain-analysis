---
id: nameflickensresolver-1a801add-rotate-signer-before-migrating
format: 2
title: ENS resolver rejects gateway answers if its signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the owner can add a new signer and remove
  the old one first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a801add97b35b17ba9968986ceacd2cd6e74834'
  name: NameflickENSResolver
  code: verified
  code_url: https://etherscan.io/address/0x1a801add97b35b17ba9968986ceacd2cd6e74834#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4f9e155945009828f6d6b10bad350b5e1c128650'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigners and remove the old one before moving a signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1a801add97b35b17ba9968986ceacd2cd6e74834'
  file: contracts/SignatureVerifier.sol
  line: 49
  has: address signer = ECDSA.recover(
  says: the gateway's response signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x1a801add97b35b17ba9968986ceacd2cd6e74834'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover precompile
  for:
  - what
- id: allow
  source: '0x1a801add97b35b17ba9968986ceacd2cd6e74834'
  file: contracts/NameflickENSResolver.sol
  line: 387
  has: 'require(signers[signer], "SignatureVerifier: Invalid sigature");'
  says: resolveWithProof accepts the answer only if the recovered address is in the signer list
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x1a801add97b35b17ba9968986ceacd2cd6e74834'
  file: contracts/NameflickENSResolver.sol
  line: 165
  has: function addSigners(address[] memory _signers) external onlyOwner {
  says: the owner can add signers
  for:
  - action
  - evidence-1
  - justification
- id: remove
  source: '0x1a801add97b35b17ba9968986ceacd2cd6e74834'
  file: contracts/NameflickENSResolver.sol
  line: 176
  has: function removeSigners(address[] memory _signers) external onlyOwner {
  says: the owner can remove signers
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x1a801add97b35b17ba9968986ceacd2cd6e74834'
  fn: owner()(address)
  is: '0x4f9e155945009828f6d6b10bad350b5e1c128650'
  says: the owner who can edit the signer list
  for:
  - action
  - justification
- id: ownercode
  code: '0x4f9e155945009828f6d6b10bad350b5e1c128650'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: ownernonce
  nonce: '0x4f9e155945009828f6d6b10bad350b5e1c128650'
  min: 48
  says: the owner account has sent transactions
  for:
  - notes
- id: url
  call: '0x1a801add97b35b17ba9968986ceacd2cd6e74834'
  fn: urls(uint256)(string)
  args:
  - 0
  is: https://nameflick-beta.0xflick.com/{sender}/{data}
  says: the gateway URL clients are sent to
  for:
  - what
- id: signer-added
  logs: '0x1a801add97b35b17ba9968986ceacd2cd6e74834'
  topic: '0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7'
  from: 16756958
  to: 16756958
  has: cbc456bce65a8d5c7c77b8a952fce051cfc2db8b
  says: the resolver added this signer at deployment
  for:
  - notes
- id: signer-on
  call: '0x1a801add97b35b17ba9968986ceacd2cd6e74834'
  fn: signers(address)(bool)
  args:
  - '0xcbc456bce65a8d5c7c77b8a952fce051cfc2db8b'
  is: true
  says: it is a signer at the block
  for:
  - what
- id: signer-nocode
  code: '0xcbc456bce65a8d5c7c77b8a952fce051cfc2db8b'
  is: empty
  says: the signer has no code at the block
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
- who: r-1a801add, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rated INFORMATIONAL: breaks only if the signer moves its account to code, and the owner can replace
    the signer; refuter agreed.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof (NameflickENSResolver.sol:378-389) requires signers[ECDSA.recover(...)] with no ERC-1271 path; onlyOwner addSigners/removeSigners (165-181) allow rotation; node reads match"
  claims: "fbb5aef3831db07f616843b4bebe658b5f67b4b298543401f67d065c07016e76"
related: []
---

## What happens

This ENS resolver sends name lookups to an offchain gateway and accepts an answer only if a key in its signer list signed it with ECDSA. If a signer's account takes real code, its answers stop verifying; an EIP-7702 delegation keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x1a801add97b35b17ba9968986ceacd2cd6e74834#code) recovers the gateway's ECDSA signature and requires the signer to be in the owner-managed list.

## Reviewer notes

### Mechanism

resolve and addr revert with OffchainLookup (EIP-3668) pointing clients at the stored gateway URL. The client then calls resolveWithProof, a view function: SignatureVerifier.verify (SignatureVerifier.sol lines 40-55) recovers the signer of the gateway's response with OpenZeppelin ECDSA.recover (ecrecover, ECDSA.sol line 152), and resolveWithProof requires signers[signer] (NameflickENSResolver.sol line 387). addSigners and removeSigners (lines 165-181, onlyOwner) edit the list. The owner at the block is 0x4f9e…8650, an account with no code and nonce 48. Its one signer, 0xcbc456bce65a8d5c7c77b8a952fce051cfc2db8b, was added at deployment and is still a signer at the block; an explorer survey of the resolver's logs finds no RemoveSigners and no later NewSigners.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: resolveWithProof and SignatureVerifier have none (lines 378-389, 40-55).
- Ruled out: a proxy or upgrade path: the tool read no proxy slots and no upgrade selector; the signer list is the only thing to rotate.
- Ruled out: the owner as a signer: signers(owner) is false at the block.

### Questions

- Does any ENS name use this address as its resolver at the block, or does any client still query it? The address had no transactions in the 90 days to the block, and a view-only resolver shows no transactions when used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
