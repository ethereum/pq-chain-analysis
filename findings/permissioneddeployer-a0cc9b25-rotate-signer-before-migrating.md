---
id: permissioneddeployer-a0cc9b25-rotate-signer-before-migrating
format: 2
title: Deploy signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a listed signer moves to real code; the owner can then replace that key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0cc9b2573dff01b720a31fd9c4e341cf88ae576'
  name: PermissionedDeployer
  code: verified
  code_url: https://etherscan.io/address/0xa0cc9b2573dff01b720a31fd9c4e341cf88ae576#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3b016025cd3d213c5779e10fe94a35ba440bd1c9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Add a new signer with addSignatureVerifier and remove the old one before the old signer's account takes
  real code.
evidence_level: source
checks:
- id: name
  source: '0xa0cc9b2573dff01b720a31fd9c4e341cf88ae576'
  file: contracts/tools/PermissionedDeployer/deploy/PermissionedDeployer.sol
  line: 14
  has: contract PermissionedDeployer is
  says: the contract is named PermissionedDeployer
  for:
  - name
  - what
- id: verify
  source: '0xa0cc9b2573dff01b720a31fd9c4e341cf88ae576'
  file: contracts/core/libraries/SignatureVerifier.sol
  lines:
  - 14
  - 18
  has: if (!validSigners[signer]) {
  says: the recovered signer must be in the stored mapping
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xa0cc9b2573dff01b720a31fd9c4e341cf88ae576'
  file: contracts/core/libraries/SignatureVerifier.sol
  line: 34
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0xa0cc9b2573dff01b720a31fd9c4e341cf88ae576'
  file: contracts/tools/PermissionedDeployer/SignatureLogic.sol
  line: 48
  has: function addSignatureVerifier(address _signatureVerifier) public onlyOwner {
  says: only the owner adds a signer
  for:
  - action
  - justification
- id: remove
  source: '0xa0cc9b2573dff01b720a31fd9c4e341cf88ae576'
  file: contracts/tools/PermissionedDeployer/SignatureLogic.sol
  line: 52
  has: function removeSignatureVerifier(address _signatureVerifier) public onlyOwner {
  says: only the owner removes a signer
  for:
  - action
  - justification
- id: owner
  call: '0xa0cc9b2573dff01b720a31fd9c4e341cf88ae576'
  fn: owner()(address)
  is: '0x3b016025cd3D213C5779e10fE94a35Ba440bd1c9'
  says: the owner at the block
  for:
  - action
  - justification
- id: listed
  call: '0xa0cc9b2573dff01b720a31fd9c4e341cf88ae576'
  fn: isSignatureVerifier(address)(bool)
  args:
  - '0xdd8913000a02be65af040931bb3537ece1d139ae'
  is: true
  says: an address on the signer list is marked as a verifier
  for:
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xdd8913000a02be65af040931bb3537ece1d139ae'
  is: empty
  says: that address has no code at the block
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0xdd8913000a02be65af040931bb3537ece1d139ae'
  min: 88
  says: that address's transaction count is at least 88
  for:
  - notes
- id: d1
  source: '0xa0cc9b2573dff01b720a31fd9c4e341cf88ae576'
  file: contracts/tools/PermissionedDeployer/deploy/Deployer.sol
  line: 38
  has: _verifyDeploymentParams(deployParams, authorizedDeploySignature);
  says: deploy verifies the signature
  for:
  - what
- id: d2
  source: '0xa0cc9b2573dff01b720a31fd9c4e341cf88ae576'
  file: contracts/tools/PermissionedDeployer/deploy/Deployer.sol
  line: 76
  has: _verifyDeploymentParams(deployParams, authorizedDeploySignature);
  says: deployAndInit verifies the signature
  for:
  - what
- id: d3
  source: '0xa0cc9b2573dff01b720a31fd9c4e341cf88ae576'
  file: contracts/tools/PermissionedDeployer/deploy/Create2Deployer.sol
  line: 30
  has: _verifyDeploymentParams(deployParams, authorizedDeploySignature);
  says: deployCreate2 verifies the signature
  for:
  - what
- id: d4
  source: '0xa0cc9b2573dff01b720a31fd9c4e341cf88ae576'
  file: contracts/tools/PermissionedDeployer/deploy/Create2Deployer.sol
  line: 58
  has: _verifyDeploymentParams(deployParams, authorizedDeploySignature);
  says: deployCreate2AndInit verifies the signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa0cc9b25, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: deployments require an ECDSA signature from an owner-managed signer list
    (no ERC-1271 branch); a listed signer has no code; a reviewer rejected the first card (an unbacked sentence
    about the latest deploy, no live state) and the author narrowed it and stated the path live; refuter agreed
    on the first draft.'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SignatureVerifier.sol:14-34 ecrecovers and requires isSignatureVerifier[signer]; all four deploy entries call it, no pause/ERC-1271; listed signer has no code, so path is live"
  claims: "7a260c5e710fd8c2816bc151e971aaef647b0c8b4eebc6d0318a3dc097335678"
related: []
---

## What happens

PermissionedDeployer deploys a contract only for an ECDSA signature from an address on its signer list. A listed signer that takes real code is no longer recovered, so its signatures stop deploying. The four deploy entries reach the check and a signer is listed: the path is live.

## Evidence

- [verifySignature](https://etherscan.io/address/0xa0cc9b2573dff01b720a31fd9c4e341cf88ae576#code) recovers the signer with ecrecover and requires it on the stored list, with no ERC-1271 branch.
- [The signer list](https://etherscan.io/address/0xa0cc9b2573dff01b720a31fd9c4e341cf88ae576#readContract) includes an address that has no code at the block.

## Reviewer notes

### Mechanism

ecdsa shows the recovered address is looked up in the stored list (verify). d1 to d4 show the four deploy entries call the verifier. add and remove show the owner-only setters; owner reads the owner at the block. listed shows an address on the list; signer-code shows it has no code; signer-nonce shows its transaction count.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: ecdsa shows ecrecover with the result looked up in the list.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
