---
id: minterverify-b8f52770-rotate-signer-before-migrating
format: 2
title: MinterVerify signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: 'A migration notice: the stored signer key is replaced by setSignerAddress, which onlyOwner guards.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8f52770d054e06846c423b1b577624714804110'
  name: MinterVerify
  code: verified
  code_url: https://etherscan.io/address/0xb8f52770d054e06846c423b1b577624714804110#code
  copies: 4
  family: 3d3e0182cba120db6f24edead5ba7e9f
  upgradeable: 'no'
  admin: '0xd77ec5ba85742194487ac7218d2775b8b2da40ae'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call setSignerAddress with a new key before the signer account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0xb8f52770d054e06846c423b1b577624714804110'
  file: contracts/MinterVerify.sol
  line: 14
  has: contract MinterVerify is Ownable, EIP712 {
  says: the contract is named MinterVerify
  for:
  - name
- id: mod
  source: '0xb8f52770d054e06846c423b1b577624714804110'
  file: contracts/MinterVerify.sol
  lines:
  - 41
  - 42
  has: address recoveredAddress = ECDSA.recover(digest, signature);
  says: the modifier recovers the signer with ECDSA.recover and requires it to equal signerAddress
  for:
  - evidence-1
  - what
- id: mintsrc
  source: '0xb8f52770d054e06846c423b1b577624714804110'
  file: contracts/MinterVerify.sol
  line: 76
  has: function mint(uint _quantity, uint _nonce, bytes calldata _signature) public requiresSignature(_signature,
    _quantity, _nonce) {
  says: mint runs the signature modifier
  for:
  - what
- id: setter
  source: '0xb8f52770d054e06846c423b1b577624714804110'
  file: contracts/MinterVerify.sol
  lines:
  - 62
  - 64
  has: function setSignerAddress(address _newSigner) public onlyOwner {
  says: setSignerAddress replaces signerAddress and only the owner may call it
  for:
  - action
  - justification
  - what
- id: sigread
  call: '0xb8f52770d054e06846c423b1b577624714804110'
  fn: signerAddress()(address)
  is: '0xa3041d0c4c99349ae2f5f8c7b2bc4744966e69b5'
  says: the stored signer at the block
  for:
  - what
- id: sigcode
  code: '0xa3041d0c4c99349ae2f5f8c7b2bc4744966e69b5'
  is: empty
  says: the signer has no code
  for:
  - what
- id: signonce
  nonce: '0xa3041d0c4c99349ae2f5f8c7b2bc4744966e69b5'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: ownerread
  call: '0xb8f52770d054e06846c423b1b577624714804110'
  fn: owner()(address)
  is: '0xd77ec5ba85742194487ac7218d2775b8b2da40ae'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownercode
  code: '0xd77ec5ba85742194487ac7218d2775b8b2da40ae'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: pubsrc
  source: '0xb8f52770d054e06846c423b1b577624714804110'
  file: contracts/MinterVerify.sol
  line: 71
  has: require(publicMint, "Public mint is not active");
  says: mintPublic requires publicMint
  for:
  - what
- id: pubread
  call: '0xb8f52770d054e06846c423b1b577624714804110'
  fn: publicMint()(bool)
  is: false
  says: publicMint reads false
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
- who: r-0xb8f52770, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-114, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A migration notice: the stored signer key is replaced by setSignerAddress,
    which onlyOwner guards.; the refuter was agree, with no objections.'
- who: "reader-114"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mod/mintsrc/setter source checks (MinterVerify.sol:41-42,76,62-64) and sigread/sigcode/signonce/ownerread/pubsrc/pubread reads back every sentence of what/evidence-1/justification/action."
  claims: "096989de98a727561716764b9cfeb8d3e471de00923c2659fabf843aaa00b071"
related: []
---

## What happens

The mint function recovers an ECDSA signature and requires it to equal signerAddress. The signer has no code and has sent no transaction at the block. setSignerAddress replaces the key and is onlyOwner. mintPublic needs no signature but requires publicMint, which reads false.

## Evidence

- [the signature modifier](https://etherscan.io/address/0xb8f52770d054e06846c423b1b577624714804110#code) recovers the signer with ECDSA.recover and compares it with signerAddress.

## Reviewer notes

### Mechanism

mod: the modifier recovers with ECDSA.recover and requires the result to equal signerAddress; mintsrc: mint uses the modifier; setter: setSignerAddress replaces signerAddress under onlyOwner; sigread, sigcode, signonce: the current signer's state.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: pubsrc and pubread: the call without a signature requires publicMint, which reads false at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
