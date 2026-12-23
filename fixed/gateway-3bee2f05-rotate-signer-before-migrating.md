---
id: gateway-3bee2f05-rotate-signer-before-migrating
format: 2
title: Identity deploys signed by a signer stop if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless an approved signer's account takes real code; the owner can revoke it and approve
  another first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bee2f05d7773ad700a59d72f02ebb0290893400'
  name: Gateway
  code: verified
  code_url: https://etherscan.io/address/0x3bee2f05d7773ad700a59d72f02ebb0290893400#code
  copies: 2
  family: f2e2d49370585bd9cc762299a0439aab
  upgradeable: 'no'
  admin: '0x4b3b9948e2986eb6318af820d57aeb2f5343adf3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve only signer keys you will rotate; swap any approved signer with approveSigner and revokeSigner before
  its account takes real code.
evidence_level: source
checks:
- id: comment
  source: '0x3bee2f05d7773ad700a59d72f02ebb0290893400'
  file: contracts/gateway/Gateway.sol
  line: 42
  has: Constructor for the ONCHAINID Factory Gateway.
  says: the verified source calls this contract the ONCHAINID Factory Gateway
  for:
  - what
- id: signedfn
  source: '0x3bee2f05d7773ad700a59d72f02ebb0290893400'
  file: contracts/gateway/Gateway.sol
  lines:
  - 106
  - 111
  has: ) external returns (address) {
  says: deployIdentityWithSalt is external with no caller check and takes a salt and a signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x3bee2f05d7773ad700a59d72f02ebb0290893400'
  file: contracts/gateway/Gateway.sol
  lines:
  - 120
  - 130
  has: address signer = ECDSA.recover(
  says: the request's signer is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: approved
  source: '0x3bee2f05d7773ad700a59d72f02ebb0290893400'
  file: contracts/gateway/Gateway.sol
  lines:
  - 132
  - 134
  has: revert UnapprovedSigner(signer);
  says: the call reverts unless the recovered address is an approved signer
  for:
  - evidence-1
  - justification
  - what
- id: signeddeploy
  source: '0x3bee2f05d7773ad700a59d72f02ebb0290893400'
  file: contracts/gateway/Gateway.sol
  line: 140
  has: return idFactory.createIdentity(identityOwner, salt);
  says: after the checks the Gateway has the factory create the identity with the given salt
  for:
  - what
- id: ecrecover
  source: '0x3bee2f05d7773ad700a59d72f02ebb0290893400'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 152
  - 155
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile and treats a zero result as an invalid signature
  for:
  - what
- id: zero
  source: '0x3bee2f05d7773ad700a59d72f02ebb0290893400'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'a zero recovery reverts with ECDSA: invalid signature'
  for:
  - justification
  - what
- id: approve
  source: '0x3bee2f05d7773ad700a59d72f02ebb0290893400'
  file: contracts/gateway/Gateway.sol
  lines:
  - 66
  - 75
  has: function approveSigner(address signer) external onlyOwner {
  says: only the owner approves a signer
  for:
  - action
  - evidence-1
  - justification
- id: revoke
  source: '0x3bee2f05d7773ad700a59d72f02ebb0290893400'
  file: contracts/gateway/Gateway.sol
  lines:
  - 84
  - 93
  has: function revokeSigner(address signer) external onlyOwner {
  says: only the owner revokes a signer
  for:
  - action
  - evidence-1
  - justification
- id: owner
  call: '0x3bee2f05d7773ad700a59d72f02ebb0290893400'
  fn: owner()(address)
  is: '0x4b3b9948e2986eb6318af820d57aeb2f5343adf3'
  says: the owner at the block
  for:
  - action
  - evidence-1
  - justification
- id: ownercode
  code: '0x4b3b9948e2986eb6318af820d57aeb2f5343adf3'
  is: empty
  says: the owner has no code at the block
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x4b3b9948e2986eb6318af820d57aeb2f5343adf3'
  is: 211
  says: the owner has sent 211 transactions
  for:
  - action
  - justification
- id: ownerlast0
  nonce: '0x4b3b9948e2986eb6318af820d57aeb2f5343adf3'
  at: 24448184
  is: 210
  says: the owner had sent 210 transactions by block 24,448,184
  for:
  - notes
- id: ownerlast1
  nonce: '0x4b3b9948e2986eb6318af820d57aeb2f5343adf3'
  at: 24448185
  is: 211
  says: its 211th and last transaction is in block 24,448,185
  for:
  - notes
- id: factory
  call: '0x3bee2f05d7773ad700a59d72f02ebb0290893400'
  fn: idFactory()(address)
  is: '0x79b7f0f2dde8f805ce38774d88cde46ed245bb29'
  says: the factory the Gateway operates
  for:
  - notes
- id: factoryowner
  call: '0x79b7f0f2dde8f805ce38774d88cde46ed245bb29'
  fn: owner()(address)
  is: '0x3bee2f05d7773ad700a59d72f02ebb0290893400'
  says: the Gateway owns the factory at the block
  for:
  - what
- id: factoryguard
  call: '0x79b7f0f2dde8f805ce38774d88cde46ed245bb29'
  fn: createIdentity(address,string)(address)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - pqtest
  from: '0x4b3b9948e2986eb6318af820d57aeb2f5343adf3'
  reverts_with: 'Ownable: caller is not the owner'
  says: the factory refuses createIdentity from any caller but its owner, even the Gateway's owner
  for:
  - notes
- id: walletfn
  source: '0x3bee2f05d7773ad700a59d72f02ebb0290893400'
  file: contracts/gateway/Gateway.sol
  lines:
  - 197
  - 202
  has: return idFactory.createIdentity(identityOwner, Strings.toHexString(identityOwner));
  says: deployIdentityForWallet takes no signature and salts the identity with the wallet's own address
  for:
  - evidence-2
- id: walletcall
  call: '0x3bee2f05d7773ad700a59d72f02ebb0290893400'
  fn: deployIdentityForWallet(address)(address)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x0000000000000000000000000000000000000001'
  is: '0xf652403fd67ffbbdd18cec17d27115f642c20f6c'
  says: any caller deploys an identity through the Gateway at the block
  for:
  - evidence-2
- id: callfactory
  source: '0x3bee2f05d7773ad700a59d72f02ebb0290893400'
  file: contracts/gateway/Gateway.sol
  lines:
  - 245
  - 247
  has: function callFactory(bytes memory data) external onlyOwner {
  says: the owner can call any factory function through the Gateway
  for:
  - evidence-2
- id: created0
  code: '0x3bee2f05d7773ad700a59d72f02ebb0290893400'
  at: 22244186
  is: empty
  says: no code at the address in block 22,244,186
  for:
  - notes
- id: created1
  code: '0x3bee2f05d7773ad700a59d72f02ebb0290893400'
  at: 22244187
  is: contract
  says: the Gateway exists from block 22,244,187
  for:
  - notes
- id: creation
  tx: '0x4f9b950dde799123288730cf1263eab3e556e4086a17f12d8d1ec2cd1c620c8b'
  ok: true
  says: the transaction that created the Gateway succeeded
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
- who: r-3bee2f05, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action/key-state: no signer is approved at the block: none in the constructor, and no SignerApproved
    log on Blockscout. The card should say the signed path is dormant and never used, and that the owner should
    approve only a key it will rotate before its account takes code, instead of ''revoke a signer''; title: deploys
    signed by the migrated signer stop, not custom-salt deploys as such; the owner keeps custom salts through callFactory
    and other signers keep working (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ONCHAINID Gateway: deploys an identity with a chosen salt only when ECDSA recovers an approved
    signer; a zero recovery reverts ''ECDSA: invalid signature''. The owner (EOA) can approve and revoke signers.
    LOW -> INFORMATIONAL PQ-17, liveness (PQ-17 not PQ-19: deployIdentityForWallet forces the wallet''s own salt,
    a different act). The refuter objected that no signer appears to be approved (the empty constructor list and
    Blockscout logs, which no check can read) and that the title overstated custom-salt deploys stopping; I reworded
    the title to signed deploys and the action to approve only keys that will be rotated, making no claim about
    which signers are approved, and resubmitted.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Gateway.sol confirms ECDSA-only custom deployments and owner-controlled signer rotation; pinned checks confirm the live owner and factory access, with no duplicate finding."
  claims: "f4e968d509a5f8694180e248a89636037a5b27445c9373627ed6514550191b60"
related: []
---

## What happens

This ONCHAINID Gateway deploys an identity with a chosen salt for any caller whose request carries an ECDSA signature from an approved signer. If that signer's account takes real code, its signatures revert; an EIP-7702 delegation keeps working.

## Evidence

- [deployIdentityWithSalt](https://etherscan.io/address/0x3bee2f05d7773ad700a59d72f02ebb0290893400#code) recovers the signature with ECDSA and reverts unless the signer is approved; the owner approves and revokes signers.
- [deployIdentityForWallet](https://etherscan.io/address/0x3bee2f05d7773ad700a59d72f02ebb0290893400#code) needs no signature and works at the block; the owner can also deploy through callFactory.

## Reviewer notes

### Mechanism

deployIdentityWithSalt and deployIdentityWithSaltAndManagementKeys are open to any caller. Each recovers the signer of the eth-signed hash of the request with OpenZeppelin ECDSA 4.8 (Solidity ecrecover, all gas forwarded) and reverts with UnapprovedSigner unless approvedSigners holds it, then has the factory create the identity. Under EIP-8151 ecrecover returns zero for a signer with real code, and the library reverts with "ECDSA: invalid signature". approveSigner and revokeSigner (onlyOwner) edit the signer set. The Gateway was created in block 22,244,187. At the block the owner is 0x4b3b...adf3, an account with no code that has sent 211 transactions, the last in block 24,448,185; the Gateway owns its factory 0x79b7...bb29, whose createIdentity reverts when the Gateway's owner calls it, and a deployment through the Gateway succeeds in a call at the block. deployIdentityForWallet deploys, with no signature, an identity salted with the wallet's own address; the owner can call the factory directly through callFactory. Neither lets a user pick a salt or management keys without a signer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the two signed functions have none, only ECDSA recovery checked against approvedSigners (lines 120-134, 169-184).
- Ruled out: path closed for good: the owner is an account with no code that has sent transactions and can approve signers with approveSigner, and the Gateway still owns the factory, so deployments through it go through at the block.
- Ruled out: unused implementation: the address is not a proxy and owns the factory itself; deployIdentityForWallet succeeds through it in a call at the block.
- Ruled out: a direct path for users: deployIdentityForWallet fixes the salt to the wallet's address and takes no management keys; callFactory is the owner's alone.
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: a signature checked later on chain: each signature is checked in the same call that deploys the identity.
- Ruled out: the row names 2 copies, but the dossier lists none; nothing about another address is claimed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
