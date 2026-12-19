---
id: coanftproxy-0ce468af-rotate-signer-before-migrating
format: 2
title: Payment signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner account takes real code; transferOwnership can replace the owner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ce468af87737aebea2c3597f55f024e301ed74b'
  name: COANFTProxy
  code: verified
  code_url: https://etherscan.io/address/0x0ce468af87737aebea2c3597f55f024e301ed74b#code
  copies: 2
  family: 80832b44a4b3d92450261c298c166c9b
  upgradeable: 'no'
  admin: '0xff55549a3ceea32fba4794bf1a649a2363fcda53'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call transferOwnership to a new key before moving the owner's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x0ce468af87737aebea2c3597f55f024e301ed74b'
  file: contracts/COANFTProxy.sol
  line: 26
  has: contract COANFTProxy is Ownable {
  says: the contract is named COANFTProxy
  for:
  - name
- id: recover
  source: '0x0ce468af87737aebea2c3597f55f024e301ed74b'
  file: contracts/COANFTProxy.sol
  lines:
  - 115
  - 124
  has: address signer = payment_.nonce.toEthSignedMessageHash().recover(payment_.signature);
  says: _payment recovers the signer with ECDSA and requires it to equal owner()
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x0ce468af87737aebea2c3597f55f024e301ed74b'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 69
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to a new address
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x0ce468af87737aebea2c3597f55f024e301ed74b'
  fn: owner()(address)
  is: '0xff55549a3ceea32fba4794bf1a649a2363fcda53'
  says: the owner at the block
  for:
  - action
  - what
- id: ownercode
  code: '0xff55549a3ceea32fba4794bf1a649a2363fcda53'
  is: empty
  says: the owner address holds no code
  for:
  - justification
  - what
- id: ownernonce
  nonce: '0xff55549a3ceea32fba4794bf1a649a2363fcda53'
  is: 106
  says: the owner address has sent 106 transactions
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
- who: r-0x0ce468af, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the owner account takes real code; transferOwnership can replace
    the owner first.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _payment (COANFTProxy.sol:115-124) ECDSA-recovers the signer and requires signer == owner(); owner code empty, nonce 106, transferOwnership read."
  claims: "34aa9d62ed1e11515b094e7a0ea4ce05151aefd94aa075e591a3e1d7a91ad0df"
related: []
---

## What happens

Each payment step recovers an ECDSA signer and requires it to equal the owner. The owner address holds no code and has sent 106 transactions; if it takes real code its signatures stop being accepted. transferOwnership replaces the owner.

## Evidence

- [_payment](https://etherscan.io/address/0x0ce468af87737aebea2c3597f55f024e301ed74b#code) recovers the signer and requires it to equal owner().

## Reviewer notes

### Mechanism

recover: _payment recovers the signer from the signature with ECDSA and requires it to equal owner(). transfer: transferOwnership replaces the owner. owner, ownercode, ownernonce: the owner read at the block, its code and its nonce.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with real code: _payment has none (recover shows the whole function).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
