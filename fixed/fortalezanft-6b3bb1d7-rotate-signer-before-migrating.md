---
id: fortalezanft-6b3bb1d7-rotate-signer-before-migrating
format: 2
title: Mint signing key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures stop counting once the owner account takes real code; the owner can replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b3bb1d71ab520747bc31da3c2a5b34ffb81082a'
  name: FortalezaNFT
  code: verified
  code_url: https://etherscan.io/address/0x6b3bb1d71ab520747bc31da3c2a5b34ffb81082a#code
  copies: 2
  family: 52e786305ff0edf462266214f8819641
  upgradeable: 'no'
  admin: '0xca3af649da2464c218c23ca5ec6d2ec63c47a4d2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the owner with transferOwnership before the owner's account moves to real code.
evidence_level: source
checks:
- id: mint-src
  source: '0x6b3bb1d71ab520747bc31da3c2a5b34ffb81082a'
  file: contracts/Fortaleza721.sol
  lines:
  - 76
  - 92
  has: verifySign(_tokenURI, msg.sender, sign);
  says: mint calls verifySign with the caller and the signature
  for:
  - what
- id: cmp
  source: '0x6b3bb1d71ab520747bc31da3c2a5b34ffb81082a'
  file: contracts/Fortaleza721.sol
  lines:
  - 136
  - 159
  has: owner ==
  says: verifySign requires the ecrecover result to equal owner
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x6b3bb1d71ab520747bc31da3c2a5b34ffb81082a'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0 at the block
  for:
  - what
- id: owner
  call: '0x6b3bb1d71ab520747bc31da3c2a5b34ffb81082a'
  fn: owner()(address)
  is: '0xca3af649da2464c218c23ca5ec6d2ec63c47a4d2'
  says: the stored owner at the block
  for:
  - what
- id: owner-code
  code: '0xca3af649da2464c218c23ca5ec6d2ec63c47a4d2'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0xca3af649da2464c218c23ca5ec6d2ec63c47a4d2'
  min: 1
  says: the owner account has sent transactions
  for:
  - what
- id: rotate-src
  source: '0x6b3bb1d71ab520747bc31da3c2a5b34ffb81082a'
  file: contracts/Fortaleza721.sol
  lines:
  - 52
  - 66
  has: function transferOwnership(address newOwner)
  says: transferOwnership is onlyRole(ADMIN_ROLE) and assigns owner = newOwner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-ok
  call: '0x6b3bb1d71ab520747bc31da3c2a5b34ffb81082a'
  fn: transferOwnership(address)(bool)
  args:
  - '0xca3af649da2464c218c23ca5ec6d2ec63c47a4d2'
  from: '0xca3af649da2464c218c23ca5ec6d2ec63c47a4d2'
  is: true
  says: the call passes when sent from the owner
  for:
  - action
  - justification
  - what
- id: rotate-no
  call: '0x6b3bb1d71ab520747bc31da3c2a5b34ffb81082a'
  fn: transferOwnership(address)(bool)
  args:
  - '0xca3af649da2464c218c23ca5ec6d2ec63c47a4d2'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: the same call reverts from the probe account 0x1
  for:
  - action
  - justification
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
- who: r-0x6b3bb1d7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures stop counting once the owner account takes real code; the owner
    can replace it first.; the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: mint-src/cmp (source lines 76-92, 136-159) show mint gated only by an ecrecover==owner() check with no pause or other guard; supply 0, owner EOA with nonce 10, rotate-src/ok/no show transferOwnership is ADMIN_ROLE-gated and passes from the owner. No other mint path or isValidSignature exists in the source."
  claims: "2c5e9a4d0e2114151168957e82a736e659bd522aa16b88055dbb788a905b7611"
related: []
---

## What happens

mint checks that its signature recovers to owner(); total supply reads 0. The owner reads an account with no code that has sent transactions. That owner can replace itself with transferOwnership; the probe account 0x1 reverts.

## Evidence

- [verifySign](https://etherscan.io/address/0x6b3bb1d71ab520747bc31da3c2a5b34ffb81082a#code) compares the ecrecover result with owner().
- [transferOwnership](https://etherscan.io/address/0x6b3bb1d71ab520747bc31da3c2a5b34ffb81082a#code) sets a new owner and requires the admin role.

## Reviewer notes

### Mechanism

mint-src and cmp: mint calls verifySign, which compares the ecrecover result with owner(). owner, owner-code, owner-nonce read the signer. rotate-src, rotate-ok, rotate-no show the replacement path and its caller guard.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: supply: total supply reads 0 (supply).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
