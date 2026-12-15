---
id: wellgiveaway-9164b7d3-rotate-signer-before-migrating
format: 2
title: Claim signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures from the stored signer stop counting if its account takes real code; the owner can replace
  it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9164b7d3ab0b5e26cff7416f911d461c505f20f6'
  name: WellGiveaway
  code: verified
  code_url: https://etherscan.io/address/0x57038b7312623192c56e8d77eea43cb18d3bd702#code
  proxy_of: '0x57038b7312623192c56e8d77eea43cb18d3bd702'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5e83cebdc248d2901b0ed7ff87e20f96a26cee45'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signer with setupSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x57038b7312623192c56e8d77eea43cb18d3bd702'
  file: contracts/WellGiveaway.sol
  says: the implementation's contract line names WellGiveaway
  has: contract WellGiveaway is
  line: 12
  for:
  - name
- id: implslot
  storage: '0x9164b7d3ab0b5e26cff7416f911d461c505f20f6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000057038b7312623192c56e8d77eea43cb18d3bd702'
  says: the proxy's implementation slot holds the implementation address
  for:
  - proxy_of
- id: upg
  source: '0x57038b7312623192c56e8d77eea43cb18d3bd702'
  file: contracts/WellGiveaway.sol
  says: an upgrade is authorized by the upgrader
  has: function _authorizeUpgrade(address) internal override onlyUpgrader {}
  line: 46
  for:
  - upgradeable
- id: upgrader
  call: '0x9164b7d3ab0b5e26cff7416f911d461c505f20f6'
  fn: upgrader()(address)
  is: '0x5e83cebdc248d2901b0ed7ff87e20f96a26cee45'
  says: the upgrader address
  for:
  - upgradeable
- id: owner
  call: '0x9164b7d3ab0b5e26cff7416f911d461c505f20f6'
  fn: owner()(address)
  is: '0x5e83cebdc248d2901b0ed7ff87e20f96a26cee45'
  says: the owner address
  for:
  - action
  - admin
  - evidence-2
  - justification
- id: ownercode
  code: '0x5e83cebdc248d2901b0ed7ff87e20f96a26cee45'
  is: empty
  says: the owner's account holds no code
  for:
  - action
- id: ecdsa
  source: '0x57038b7312623192c56e8d77eea43cb18d3bd702'
  file: contracts/WellGiveaway.sol
  says: checkValidity recovers the signature with ECDSA and requires it to equal the stored signer
  has: == signer
  lines:
  - 89
  - 97
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x57038b7312623192c56e8d77eea43cb18d3bd702'
  file: contracts/WellGiveaway.sol
  says: claim calls checkValidity
  has: checkValidity(signature
  lines:
  - 108
  - 111
  for:
  - what
- id: claim2
  source: '0x57038b7312623192c56e8d77eea43cb18d3bd702'
  file: contracts/WellGiveaway.sol
  says: claimV2 calls checkValidity
  has: checkValidity(signature
  lines:
  - 118
  - 124
  for:
  - what
- id: avail
  source: '0x57038b7312623192c56e8d77eea43cb18d3bd702'
  file: contracts/WellGiveaway.sol
  says: claim requires isClaimAvailable
  has: require(isClaimAvailable
  lines:
  - 109
  - 109
  for:
  - what
- id: avail2
  source: '0x57038b7312623192c56e8d77eea43cb18d3bd702'
  file: contracts/WellGiveaway.sol
  says: claimV2 requires isClaimAvailable
  has: require(isClaimAvailable
  lines:
  - 119
  - 119
  for:
  - what
- id: availval
  call: '0x9164b7d3ab0b5e26cff7416f911d461c505f20f6'
  fn: isClaimAvailable()(bool)
  is: false
  says: isClaimAvailable reads false
  for:
  - what
- id: claimrev
  call: '0x9164b7d3ab0b5e26cff7416f911d461c505f20f6'
  data: '0x2d0fd64800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016100000000000000000000000000000000000000000000000000000000000000'
  reverts_with: claim not available
  says: a claim call reverts with claim not available
  for:
  - what
- id: claim2rev
  call: '0x9164b7d3ab0b5e26cff7416f911d461c505f20f6'
  data: '0x4971fb26000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: claim not available
  says: a claimV2 call reverts with claim not available
  for:
  - what
- id: signer
  call: '0x9164b7d3ab0b5e26cff7416f911d461c505f20f6'
  fn: signer()(address)
  is: '0xd0086081cfe61484618f012139b1146dfdf63213'
  says: the stored signer read through the proxy
  for:
  - what
- id: scode
  code: '0xd0086081cfe61484618f012139b1146dfdf63213'
  is: empty
  says: the stored signer's account holds no code
  for:
  - what
- id: snonce
  nonce: '0xd0086081cfe61484618f012139b1146dfdf63213'
  is: 1
  says: the stored signer's account has sent one transaction
  for:
  - what
- id: setter
  source: '0x57038b7312623192c56e8d77eea43cb18d3bd702'
  file: contracts/WellGiveaway.sol
  says: setupSigner replaces the stored signer
  has: function setupSigner(
  lines:
  - 78
  - 80
  for:
  - action
  - evidence-2
  - justification
- id: setterguard
  source: '0x57038b7312623192c56e8d77eea43cb18d3bd702'
  file: contracts/WellGiveaway.sol
  says: setupSigner is onlyOwner
  has: onlyOwner
  lines:
  - 78
  - 80
  for:
  - action
  - evidence-2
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
- who: r-0x9164b7d3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures from the stored signer stop counting if its account takes real
    code; the owner can replace it first.; the refuter was agree, with no objections.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkValidity recovers ECDSA == signer (WellGiveaway.sol:89-97), claim/claimV2 call it behind require(isClaimAvailable), which reads false; setupSigner is onlyOwner (:78-80)."
  claims: "c2e9b4512d66893bd1d4bef82106e25bde04b5edc94056396ae5930f3771ff19"
related: []
---

## What happens

claim and claimV2 check a signature with ECDSA against the stored signer. Both revert with claim not available while isClaimAvailable reads false. The stored signer's account holds no code and has sent one transaction.

## Evidence

- [checkValidity](https://etherscan.io/address/0x57038b7312623192c56e8d77eea43cb18d3bd702#code) recovers the signature with ECDSA and requires it to equal the stored signer.
- [setupSigner](https://etherscan.io/address/0x57038b7312623192c56e8d77eea43cb18d3bd702#code) lets the owner replace the stored signer.

## Reviewer notes

### Mechanism

ecdsa shows the signature must recover to the stored signer; claim and claim2 reach it; setter and setterguard show the owner-only replacement.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: claim and claim2 revert at the isClaimAvailable guard (avail, avail2, availval, claimrev, claim2rev); this card states that value only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
