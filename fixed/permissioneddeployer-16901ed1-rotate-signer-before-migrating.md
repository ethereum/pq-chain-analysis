---
id: permissioneddeployer-16901ed1-rotate-signer-before-migrating
format: 2
title: Deployer stops honouring a signer key whose account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signing key's account moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16901ed1f9e98b70b154787cf034308909379d28'
  name: PermissionedDeployer
  code: verified
  code_url: https://etherscan.io/address/0x16901ed1f9e98b70b154787cf034308909379d28#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3b016025cd3d213c5779e10fe94a35ba440bd1c9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Remove a signing key with removeSignatureVerifier and add a new one before that key's account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x16901ed1f9e98b70b154787cf034308909379d28'
  file: contracts/core/libraries/SignatureVerifier.sol
  line: 34
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x16901ed1f9e98b70b154787cf034308909379d28'
  file: contracts/core/libraries/SignatureVerifier.sol
  lines:
  - 14
  - 17
  has: if (!validSigners[signer]) {
  says: the recovered address must be on the signer list, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: gate1
  source: '0x16901ed1f9e98b70b154787cf034308909379d28'
  file: contracts/tools/PermissionedDeployer/deploy/Deployer.sol
  line: 38
  has: _verifyDeploymentParams(deployParams, authorizedDeploySignature);
  says: deploy checks the signature first
  for:
  - what
- id: gate2
  source: '0x16901ed1f9e98b70b154787cf034308909379d28'
  file: contracts/tools/PermissionedDeployer/deploy/Deployer.sol
  line: 76
  has: _verifyDeploymentParams(deployParams, authorizedDeploySignature);
  says: deployAndInit checks the signature first
  for:
  - what
- id: gate3
  source: '0x16901ed1f9e98b70b154787cf034308909379d28'
  file: contracts/tools/PermissionedDeployer/deploy/Create2Deployer.sol
  line: 30
  has: _verifyDeploymentParams(deployParams, authorizedDeploySignature);
  says: deployCreate2 checks the signature first
  for:
  - what
- id: gate4
  source: '0x16901ed1f9e98b70b154787cf034308909379d28'
  file: contracts/tools/PermissionedDeployer/deploy/Create2Deployer.sol
  line: 58
  has: _verifyDeploymentParams(deployParams, authorizedDeploySignature);
  says: deployCreate2AndInit checks the signature first
  for:
  - what
- id: add
  source: '0x16901ed1f9e98b70b154787cf034308909379d28'
  file: contracts/tools/PermissionedDeployer/SignatureLogic.sol
  line: 38
  has: function addSignatureVerifier(address _signatureVerifier) public onlyOwner {
  says: the owner can add a signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x16901ed1f9e98b70b154787cf034308909379d28'
  file: contracts/tools/PermissionedDeployer/SignatureLogic.sol
  line: 42
  has: function removeSignatureVerifier(address _signatureVerifier) public onlyOwner {
  says: the owner can remove a signing key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x16901ed1f9e98b70b154787cf034308909379d28'
  fn: owner()(address)
  is: '0x3b016025cd3d213c5779e10fe94a35ba440bd1c9'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x3b016025cd3d213c5779e10fe94a35ba440bd1c9'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs 2 signatures
  for:
  - what
- id: version
  call: '0x3b016025cd3d213c5779e10fe94a35ba440bd1c9'
  fn: VERSION()(string)
  is: 1.3.0
  says: the owner answers as a Safe 1.3.0
  for:
  - what
- id: owners
  call: '0x3b016025cd3d213c5779e10fe94a35ba440bd1c9'
  fn: getOwners()(address[])
  is:
  - '0x2af30b4bf6528f9db1350a8679cd453e3e334205'
  - '0x036a0ff78ff35947eb05ec7c2434df3feaae93ef'
  - '0x543d49ed4c0c5cd3ec9f07e8f2343b6238f755d0'
  says: the Safe has 3 owners
  for:
  - what
- id: setlog
  logs: '0x16901ed1f9e98b70b154787cf034308909379d28'
  topic: '0x0f35112fc04ac27795ba9e631146295f8a5f09f6c4016988f701e7919bdce46f'
  from: 19142768
  to: 19142768
  count: 4
  says: four SignatureVerifierAdded events in the creation block
  for:
  - what
- id: v1
  call: '0x16901ed1f9e98b70b154787cf034308909379d28'
  fn: isSignatureVerifier(address)(bool)
  args:
  - '0xaba36de8208002e05a757377a76d50093233eb51'
  is: true
  says: first initial key is a signer at the block
  for:
  - what
- id: v2
  call: '0x16901ed1f9e98b70b154787cf034308909379d28'
  fn: isSignatureVerifier(address)(bool)
  args:
  - '0xaf212671793921bcb84f04ceeed1dec1ef742dac'
  is: true
  says: second initial key is a signer at the block
  for:
  - what
- id: v3
  call: '0x16901ed1f9e98b70b154787cf034308909379d28'
  fn: isSignatureVerifier(address)(bool)
  args:
  - '0xbb08295b3a9c3c1787ad26bf04a08a1b5867d952'
  is: true
  says: third initial key is a signer at the block
  for:
  - what
- id: v4
  call: '0x16901ed1f9e98b70b154787cf034308909379d28'
  fn: isSignatureVerifier(address)(bool)
  args:
  - '0xdd8913000a02be65af040931bb3537ece1d139ae'
  is: true
  says: fourth initial key is a signer at the block
  for:
  - what
- id: c4
  code: '0xdd8913000a02be65af040931bb3537ece1d139ae'
  is: empty
  says: the active signing key has no code at the block
  for:
  - notes
- id: used
  nonce: '0x16901ed1f9e98b70b154787cf034308909379d28'
  is: 6
  says: the deployer has created five contracts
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
- who: r-16901ed1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PermissionedDeployer: deploys only with a signature from a key on its stored signer list, checked
    with ecrecover and no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if
    a signer''s account takes real code, and its owner, a live 2-of-3 Safe, can add or remove signer keys first.
    The refuter agreed on every part; no corrections. Project and whose left empty (no team named in the source;
    it holds nothing).'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All four deploy paths call _verifyDeploymentParams, which requires an ecrecover signer on an owner-managed list (SignatureVerifier.sol 14-34, SignatureLogic.sol 38-44); the state was read at the block."
  claims: "9fcdb744a9000323aef6d7ee50ec32fe93ca593707319e315b92425b538434be"
related: []
---

## What happens

This deployer creates a contract only when a key on its signer list has signed the deployment with ECDSA. A key whose account moves to real code stops counting; an EIP-7702 delegation keeps working. Four keys set at deployment are still signers, and the owner, a 2-of-3 Safe, can add or remove keys.

## Evidence

- The [verified source](https://etherscan.io/address/0x16901ed1f9e98b70b154787cf034308909379d28#code) recovers the signer with ecrecover and requires it to be on the signer list.
- The [owner](https://etherscan.io/address/0x3b016025cd3d213c5779e10fe94a35ba440bd1c9) can call addSignatureVerifier and removeSignatureVerifier.

## Reviewer notes

### Mechanism

deploy, deployAndInit, deployCreate2 and deployCreate2AndInit each call _verifyDeploymentParams (SignatureLogic.sol 50-71), which calls SignatureVerifier.verifySignature: the hash of the deployment parameters is prefixed as an eth_sign message, the signer is recovered with ecrecover (SignatureVerifier.sol 14, 34) and must be true in isSignatureVerifier (line 16), else InvalidSignature. Under EIP-8151 ecrecover returns nothing for an account with real code, so that key's signatures fail. The list is a mapping set by addSignatureVerifier and cleared by removeSignatureVerifier, both onlyOwner (SignatureLogic.sol 38-44). The owner at the block is a Safe 1.3.0 proxy with threshold 2 of 3 owners. The constructor added four keys (four SignatureVerifierAdded events in the creation block 19,142,768); each is still a signer, has no code and three have never sent a transaction. The contract's nonce is 6, so it has created contracts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for signers with code: verifySignature has none (SignatureVerifier.sol 8-35).
- Ruled out: a deploy path without a signature: all four deploy functions call _verifyDeploymentParams first; the owner has no direct deploy.
- Ruled out: a break with nobody migrating: ecrecover is called through Solidity with all gas forwarded; no fixed gas amount.
- Ruled out: the owner Safe's own owners migrating is a separate Safe notice, not this contract's.
- Ruled out: keys added after the creation block were not listed (needs a log scan); the card speaks only of the four set at deployment.
- Ruled out: holdings: value 0 at the block; the contract holds no ETH and is a deployment tool, not a vault.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
