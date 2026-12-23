---
id: softstaking-8e33650d-rotate-signer-before-migrating
format: 2
title: Owner keys must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Owner signatures stop counting if an account takes real code; the owners can replace a key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e33650d192a33333d168dc14c4a5b60723b3bdc'
  name: SoftStaking
  code: verified
  code_url: https://etherscan.io/address/0x4e59918efd3c7b1ded61833082194e7081d875cc#code
  proxy_of: '0x4e59918efd3c7b1ded61833082194e7081d875cc'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace an owner with changeOwner, signed by all owners, before moving that owner's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x4e59918efd3c7b1ded61833082194e7081d875cc'
  file: contracts/SoftStaking.sol
  has: contract SoftStaking is Base
  says: the contract is named SoftStaking
  line: 13
  for:
  - name
- id: impl
  storage: '0x8e33650d192a33333d168dc14c4a5b60723b3bdc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004e59918efd3c7b1ded61833082194e7081d875cc'
  says: the address runs the code of the implementation
  for:
  - proxy_of
- id: upg
  source: '0x4e59918efd3c7b1ded61833082194e7081d875cc'
  file: contracts/base/Base.sol
  has: onlyRole(UPGRADER)
  says: the implementation has an upgrade function guarded by a role
  lines:
  - 63
  - 65
  for:
  - upgradeable
- id: recover
  source: '0x4e59918efd3c7b1ded61833082194e7081d875cc'
  file: contracts/libs/SignatureHelper.sol
  has: signers[i] = ECDSA.recover(digest, signatures[i]);
  says: each signature is recovered with ECDSA
  line: 127
  for:
  - evidence-1
  - justification
  - what
- id: isowner
  source: '0x4e59918efd3c7b1ded61833082194e7081d875cc'
  file: contracts/SoftStaking.sol
  has: if (!isOwner(signers[i])) {
  says: each recovered address must be a stored owner
  line: 162
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x4e59918efd3c7b1ded61833082194e7081d875cc'
  file: contracts/SoftStaking.sol
  has: if (signatures.length != $._owners.length) {
  says: the number of signatures must equal the number of owners
  line: 140
  for:
  - action
  - justification
  - what
- id: execguard
  source: '0x4e59918efd3c7b1ded61833082194e7081d875cc'
  file: contracts/SoftStaking.sol
  has: external onlyOwner returns (bool)
  says: the signed function is called by an owner
  line: 130
  for:
  - justification
- id: selfcall
  source: '0x4e59918efd3c7b1ded61833082194e7081d875cc'
  file: contracts/SoftStaking.sol
  has: address(this).call{
  says: the signed function then calls the contract itself
  line: 169
  for:
  - action
  - justification
  - what
- id: chg
  source: '0x4e59918efd3c7b1ded61833082194e7081d875cc'
  file: contracts/SoftStaking.sol
  has: function changeOwner(
  says: changeOwner replaces a stored owner
  lines:
  - 403
  - 406
  for:
  - action
  - evidence-2
  - justification
- id: chgguard
  source: '0x4e59918efd3c7b1ded61833082194e7081d875cc'
  file: contracts/SoftStaking.sol
  has: ) external onlyThisContract {
  says: changeOwner can be called only by the contract itself
  line: 406
  for:
  - action
  - evidence-2
  - justification
- id: owners
  call: '0x8e33650d192a33333d168dc14c4a5b60723b3bdc'
  fn: getOwners()(address[])
  is:
  - '0xC34EE36DdA5Cb8eFFC43C46570bd92A371a01e72'
  - '0xB5A0e3996c43De7683A19F55eEF5EBaA43715FDF'
  - '0xf350D1032da0eFc5Ef8dE251483a0A59eD364DFE'
  says: the three stored owners
  for:
  - action
  - what
- id: code0
  code: '0xc34ee36dda5cb8effc43c46570bd92a371a01e72'
  is: empty
  says: owner 1 holds no code
  for:
  - what
- id: nonce0
  nonce: '0xc34ee36dda5cb8effc43c46570bd92a371a01e72'
  is: 3
  says: owner 1 has sent 3 transactions
  for:
  - what
- id: code1
  code: '0xb5a0e3996c43de7683a19f55eef5ebaa43715fdf'
  is: empty
  says: owner 2 holds no code
  for:
  - what
- id: nonce1
  nonce: '0xb5a0e3996c43de7683a19f55eef5ebaa43715fdf'
  is: 0
  says: owner 2 has sent 0 transactions
  for:
  - what
- id: code2
  code: '0xf350d1032da0efc5ef8de251483a0a59ed364dfe'
  is: empty
  says: owner 3 holds no code
  for:
  - what
- id: nonce2
  nonce: '0xf350d1032da0efc5ef8de251483a0a59ed364dfe'
  is: 0
  says: owner 3 has sent 0 transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x8e33650d, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Owner signatures stop counting if an account takes real code; the owners
    can replace a key first.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute (SoftStaking.sol:130-169) needs an owner caller plus ECDSA signatures from all owners (162, 140), then self-calls; changeOwner (403-406) is onlyThisContract, with no other caller."
  claims: "38288fe4d4148dcc7e4812ef60de28c272fbd0fe82a4c2f1bff56e3a76701420"
related: []
---

## What happens

The contract calls itself after signatures from all three stored owners, each recovered with ECDSA. The three owner accounts hold no code; one has sent three transactions, two none. An owner whose account takes real code stops counting.

## Evidence

- [The signature check](https://etherscan.io/address/0x4e59918efd3c7b1ded61833082194e7081d875cc#code) recovers each signature with ECDSA and requires each signer to be an owner.
- [changeOwner](https://etherscan.io/address/0x4e59918efd3c7b1ded61833082194e7081d875cc#code) can be called only by the contract itself.

## Reviewer notes

### Mechanism

recover and isowner: each signature is recovered with ECDSA and the recovered address must be a stored owner. count: the number of signatures equals the number of owners. selfcall: the signed function then calls the contract itself. chg and chgguard: that self-call is the only route to changeOwner. owners, code0-code2, nonce0-nonce2: the three stored owners and their state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: recover shows the recovery used; no check here reads an ERC-1271 path, so none is claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
