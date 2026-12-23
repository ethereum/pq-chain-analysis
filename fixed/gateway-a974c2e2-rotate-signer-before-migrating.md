---
id: gateway-a974c2e2-rotate-signer-before-migrating
format: 2
title: Signed identity deployments stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the approved signer's account takes real code; the owner can approve a new
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa974c2e2fa9bbc14f4d13413e1aacb5fe446cdac'
  name: Gateway
  code: verified
  code_url: https://etherscan.io/address/0xa974c2e2fa9bbc14f4d13413e1aacb5fe446cdac#code
  copies: 1
  upgradeable: 'no'
  admin: '0x469b9f70ece4644f5c7e9a7c6842c966760040d0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Approve a replacement signer with approveSigner and revoke the old one before that signer's account takes
  real code.
evidence_level: source
checks:
- id: comment
  source: '0xa974c2e2fa9bbc14f4d13413e1aacb5fe446cdac'
  file: contracts/gateway/Gateway.sol
  line: 42
  has: Constructor for the ONCHAINID Factory Gateway.
  says: the verified source calls this contract the ONCHAINID Factory Gateway
  for:
  - what
- id: signedfn
  source: '0xa974c2e2fa9bbc14f4d13413e1aacb5fe446cdac'
  file: contracts/gateway/Gateway.sol
  lines:
  - 154
  - 160
  has: function deployIdentityWithSaltAndManagementKeys(
  says: the signed deployment function is external to any caller and takes a signature
  for:
  - what
- id: recover
  source: '0xa974c2e2fa9bbc14f4d13413e1aacb5fe446cdac'
  file: contracts/gateway/Gateway.sol
  lines:
  - 169
  - 180
  has: address signer = ECDSA.recover(
  says: the request's signer is recovered with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: approved
  source: '0xa974c2e2fa9bbc14f4d13413e1aacb5fe446cdac'
  file: contracts/gateway/Gateway.sol
  lines:
  - 182
  - 184
  has: revert UnapprovedSigner(signer);
  says: the call reverts unless the recovered address is an approved signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xa974c2e2fa9bbc14f4d13413e1aacb5fe446cdac'
  file: contracts/utils/cryptography/ECDSA.sol
  lines:
  - 139
  - 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile and treats a zero result as an invalid signature
  for:
  - justification
  - what
- id: zero
  source: '0xa974c2e2fa9bbc14f4d13413e1aacb5fe446cdac'
  file: contracts/utils/cryptography/ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'a zero recovery reverts with ECDSA: invalid signature'
  for:
  - what
- id: approve
  source: '0xa974c2e2fa9bbc14f4d13413e1aacb5fe446cdac'
  file: contracts/gateway/Gateway.sol
  lines:
  - 66
  - 78
  has: function approveSigner(address signer) external onlyOwner {
  says: only the owner approves a signer
  for:
  - action
  - what
- id: revoke
  source: '0xa974c2e2fa9bbc14f4d13413e1aacb5fe446cdac'
  file: contracts/gateway/Gateway.sol
  lines:
  - 84
  - 96
  has: function revokeSigner(address signer) external onlyOwner {
  says: only the owner revokes a signer
  for:
  - action
- id: walletfn
  source: '0xa974c2e2fa9bbc14f4d13413e1aacb5fe446cdac'
  file: contracts/gateway/Gateway.sol
  lines:
  - 197
  - 203
  has: return idFactory.createIdentity(identityOwner, Strings.toHexString(identityOwner));
  says: deployIdentityForWallet takes no signature and salts the identity with the wallet's own address
  for:
  - evidence-3
- id: owner
  call: '0xa974c2e2fa9bbc14f4d13413e1aacb5fe446cdac'
  fn: owner()(address)
  is: '0x469b9f70ece4644f5c7e9a7c6842c966760040d0'
  says: the owner that can rotate the signer set at the block
  for:
  - action
- id: ownercode
  code: '0x469b9f70ece4644f5c7e9a7c6842c966760040d0'
  is: empty
  says: the owner has no code at the block
  for:
  - action
- id: ownernonce
  nonce: '0x469b9f70ece4644f5c7e9a7c6842c966760040d0'
  is: 17
  says: the owner has sent 17 transactions
  for:
  - action
- id: owneractive
  nonce: '0x469b9f70ece4644f5c7e9a7c6842c966760040d0'
  at: 25000000
  is: 8
  says: the owner had sent 8 transactions by block 25,000,000, so it acted in 2026
  for:
  - notes
- id: signer
  call: '0xa974c2e2fa9bbc14f4d13413e1aacb5fe446cdac'
  fn: approvedSigners(address)(bool)
  args:
  - '0x8f39ffa5f3a332fd179ee5fd38c86396ac1bf478'
  is: true
  says: the signer the recent deployments recovered is approved at the block
  for:
  - evidence-2
  - what
- id: signercode
  code: '0x8f39ffa5f3a332fd179ee5fd38c86396ac1bf478'
  is: empty
  says: the approved signer's account holds no code at the block
  for:
  - justification
  - what
- id: txok
  tx: '0x2435bbc7fbbae252c88212e6f125b3047b53ca1cd78735581a0bb59d6405c316'
  to: '0xa974c2e2fa9bbc14f4d13413e1aacb5fe446cdac'
  ok: true
  says: a real call to this Gateway succeeded in block 26,285,262
  for:
  - evidence-2
- id: linked
  logs: '0x23b64fbc42ef1775f8a099965659c4c5c91e0cec'
  topic: '0x8e0c709111388f5480579514d86663489ab1f206fe6da1a0c4d03ac8c318b3c6'
  from: 26285262
  to: 26285262
  has: 0000000000000000000000000c0b8a62ebcaa2c3ae6765e3a7d2dacefd0fd191
  says: in that block the factory linked a new wallet to a fresh identity, as a Gateway deployment does
  for:
  - evidence-2
- id: walletcall
  call: '0xa974c2e2fa9bbc14f4d13413e1aacb5fe446cdac'
  fn: deployIdentityForWallet(address)(address)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x0000000000000000000000000000000000000001'
  is: '0x6af7c55ad8c89bf0a15c0910b8426a88aed0b825'
  says: any caller deploys an identity through the Gateway with no signature at the block
  for:
  - evidence-3
- id: factoryowner
  call: '0x23b64fbc42ef1775f8a099965659c4c5c91e0cec'
  fn: owner()(address)
  is: '0xa974c2e2fa9bbc14f4d13413e1aacb5fe446cdac'
  says: the Gateway owns the factory at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a974c2e2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ONCHAIN ID Gateway (verified source): deployIdentityWithSaltAndManagementKeys installs identities
    with chosen salts and management keys only when the request carries an ECDSA signature from a stored, owner-replaceable
    approved signer (approveSigner/revokeSigner, owner-only, owner a live EOA), with no ERC-1271 ask and the signature
    verified in the same call. Re-rated LOW to INFORMATIONAL: PQ-17 migration notice — the approved signer whose
    account takes real code stops counting (a zero recovery cannot pass; approvedSigners(0x0) is false), until the
    owner approves a fresh signer; an EIP-7702 delegation keeps working. The path is in live use (a real deployment
    succeeded in block 26,285,262, recovering the approved signer 0x8f39f478, approved at the block and codeless).
    The unsigned deployIdentityForWallet path is not the same act (it forces the wallet''s own address as salt and
    cannot install custom management keys) — consistent with the sibling card gateway-3bee2f05. The signer set beyond
    0x8f39 is not fully enumerable (SignerApproved events over ~4.2M blocks exceed the log window) and the card
    deliberately does not claim it is the only signer; 0 ETH; project stays empty as in the sibling card. Author
    and refuter agree; no correction to the draft.'
- who: "reader-88"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: both signed functions recover with OZ ECDSA against approvedSigners only; signer approved and keyless at block; owner live; cited tx selector 0xe9ba2363 recovered to it."
  claims: "33ff2f4293cd965ed6873e837ea20e75de080b37ed225623d3d9f19971cc96c3"
related: []
---

## What happens

This ONCHAINID Gateway deploys identities with a chosen salt and management keys when the request carries a signature from an approved signer. If that signer's account takes real code, its signed deployments revert until the owner approves another signer; an EIP-7702 delegation keeps working.

## Evidence

- [deployIdentityWithSaltAndManagementKeys](https://etherscan.io/address/0xa974c2e2fa9bbc14f4d13413e1aacb5fe446cdac#code) recovers the signature with ECDSA and reverts unless the signer is approved.
- [A deployment signed by the approved signer](https://etherscan.io/tx/0x2435bbc7fbbae252c88212e6f125b3047b53ca1cd78735581a0bb59d6405c316) succeeded in block 26,285,262.
- [deployIdentityForWallet](https://etherscan.io/address/0xa974c2e2fa9bbc14f4d13413e1aacb5fe446cdac#code) deploys with no signature, salted with the wallet's own address, and worked at the block.

## Reviewer notes

### Mechanism

deployIdentityWithSalt (line 106) and deployIdentityWithSaltAndManagementKeys (line 154) are external with no caller check. Each hashes its request as an Ethereum signed message and recovers the signer with OpenZeppelin ECDSA (lines 120-130, 169-180), which calls the ecrecover precompile with all gas (ECDSA.sol line 139). The call reverts UnapprovedSigner unless the recovered address is in the approvedSigners mapping (lines 132-134, 182-184), and only then does the factory create the identity (lines 140, 190). The factory only creates for its owner, this Gateway, so identities reach the chain through it. approvedSigners is set in the constructor and edited only by approveSigner and revokeSigner (lines 66-78, 84-96), both onlyOwner. At block 26,438,999 the owner is 0x469b9f70ece4644f5c7e9a7c6842c966760040d0, an account with no code that has sent 17 transactions, and approvedSigners holds 0x8f39ffa5f3a332fd179ee5fd38c86396ac1bf478, an account with no code. The five calls in the previous 90 days all used deployIdentityWithSaltAndManagementKeys; the latest (0x2435bbc7, block 26,285,262) carries a 65-byte signature the traces recover to 0x8f39ffa5f3a332fd179ee5fd38c86396ac1bf478, and it succeeded. Under EIP-8151 the precompile returns nothing for an account with real code, so that signer's deployments revert with "ECDSA: invalid signature" until the owner approves a replacement; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or any second check for a signer with code: both signed functions recover with ECDSA and compare against approvedSigners only (lines 132-134, 182-184).
- Ruled out: a signature checked after the fact: each signature is checked in the same call that deploys the identity.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards all gas, and the study's scan of this code found no fixed gas constant.
- Ruled out: path closed for good: a real call through the signed path succeeded in block 26,285,262, and the factory still belongs to this Gateway.
- Ruled out: the same act open without a signature: deployIdentityForWallet takes no signature but fixes the salt to the wallet's own address and takes no management keys; callFactory is the owner's alone.
- Ruled out: key unset or already migrated: approvedSigners holds 0x8f39ffa5f3a332fd179ee5fd38c86396ac1bf478 at the block, an account with no code, and the study's traces recover the recent deployments to it.
- Ruled out: implementation-only code: the address is a standalone Gateway in use, with five calls in the 90 days before the block.
- Ruled out: something failing with nobody migrating: with an account without code at the signer the recovery succeeds today, as the successful deployment in block 26,285,262 shows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
