---
id: cyberpaymaster-672cf56a-rotate-signer-before-migrating
format: 2
title: Signer key must rotate before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x672cf56a66b6f6a0a97f188abe57249fb7eef909'
  name: CyberPaymaster
  code: verified
  code_url: https://etherscan.io/address/0x672cf56a66b6f6a0a97f188abe57249fb7eef909#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7884f7f04f994da14302a16cf15e597e31eebecf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setVerifyingSigner with a new key before the signer's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x672cf56a66b6f6a0a97f188abe57249fb7eef909'
  file: src/paymaster/CyberPaymaster.sol
  line: 11
  has: contract CyberPaymaster is BasePaymaster
  says: the contract's declared name
  for:
  - name
- id: ecdsa
  source: '0x672cf56a66b6f6a0a97f188abe57249fb7eef909'
  file: src/paymaster/CyberPaymaster.sol
  line: 127
  has: if (verifyingSigner != ECDSA.recover(hash, signature)) {
  says: the recovered address is compared with verifyingSigner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x672cf56a66b6f6a0a97f188abe57249fb7eef909'
  file: src/paymaster/CyberPaymaster.sol
  lines:
  - 177
  - 179
  has: function setVerifyingSigner(address _verifyingSigner) external onlyOwner {
  says: setVerifyingSigner is owner-only and stores the new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0x672cf56a66b6f6a0a97f188abe57249fb7eef909'
  file: lib/kernel/lib/openzeppelin-contracts/contracts/access/Ownable.sol
  line: 51
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be owner()
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x672cf56a66b6f6a0a97f188abe57249fb7eef909'
  fn: owner()(address)
  is: '0x7884f7F04F994da14302a16Cf15E597e31eebECf'
  says: owner() at the block
  for:
  - action
  - justification
- id: ownercode
  code: '0x7884f7f04f994da14302a16cf15e597e31eebecf'
  is: empty
  says: the owner account has no code
  for:
  - action
  - justification
- id: signer
  call: '0x672cf56a66b6f6a0a97f188abe57249fb7eef909'
  fn: verifyingSigner()(address)
  is: '0x2A2EA826102c067ECE82Bc6E2B7cf38D7EbB1B82'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0x2a2ea826102c067ece82bc6e2b7cf38d7ebb1b82'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: signernonce
  nonce: '0x2a2ea826102c067ece82bc6e2b7cf38d7ebb1b82'
  min: 1
  says: the signer account has sent transactions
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
- who: r-0x672cf56a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the signer''s account takes real code; the owner can replace
    the key first.; the refuter was agree, with no objections.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 115-134 show only ECDSA.recover vs verifyingSigner (no ERC-1271); setVerifyingSigner onlyOwner (177-179); signer EOA nonce 299, owner has no code."
  claims: "d01b8d64f457beed970e2bd5a79cd51a69f8dd715ebf46c0fcd9bf20626c4f19"
related: []
---

## What happens

Each request must carry a signature that recovers with ECDSA to the stored verifyingSigner. That signer reads an account with no code that has sent transactions. An account with real code stops matching; setVerifyingSigner replaces the key.

## Evidence

- [The signature check](https://etherscan.io/address/0x672cf56a66b6f6a0a97f188abe57249fb7eef909#code) compares ECDSA.recover with verifyingSigner.
- [setVerifyingSigner](https://etherscan.io/address/0x672cf56a66b6f6a0a97f188abe57249fb7eef909#code) is guarded by onlyOwner.

## Reviewer notes

### Mechanism

ecdsa shows the recovered address compared with verifyingSigner; setter and guard show the owner-only replacement; owner and ownercode read the owner at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
