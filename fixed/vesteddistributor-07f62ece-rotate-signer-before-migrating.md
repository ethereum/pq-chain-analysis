---
id: vesteddistributor-07f62ece-rotate-signer-before-migrating
format: 2
title: Token claims stop if the claim signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the key can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x07f62ece957839fe0846d8e77e0c5e5f141fba7f'
  name: VestedDistributor
  code: verified
  code_url: https://etherscan.io/address/0x07f62ece957839fe0846d8e77e0c5e5f141fba7f#code
  copies: 4
  family: 28a3e5ad9f45d0a1dafc1a5a140104a7
  upgradeable: 'no'
  admin: '0x4c0455f5226b98ba03cf0aaa54f62a3cd2d87582'
value:
  usd: 3
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the claim signer with setSigner before moving the signer key's account to real code.
evidence_level: source
checks:
- id: passes
  source: '0x07f62ece957839fe0846d8e77e0c5e5f141fba7f'
  file: src/sub/BaseDistributor.sol
  line: 222
  has: _signatureCheck(_amount, _released, _onBehalfOf, _signature, _root, signer, _extra);
  says: claim checks each claim's signature against the stored signer
  for:
  - evidence-1
  - what
- id: recover
  source: '0x07f62ece957839fe0846d8e77e0c5e5f141fba7f'
  file: src/sub/BaseDistributor.sol
  line: 279
  has: address recoveredSigner = ECDSA.recoverCalldata(prefixedHash, _signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x07f62ece957839fe0846d8e77e0c5e5f141fba7f'
  file: src/sub/BaseDistributor.sol
  line: 281
  has: if (recoveredSigner != _signer) revert InvalidSignature();
  says: the claim reverts unless the recovered address is the signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x07f62ece957839fe0846d8e77e0c5e5f141fba7f'
  file: src/sub/BaseDistributor.sol
  lines:
  - 122
  - 124
  has: function setSigner(address _signer) external onlyRoles(PROJECT_ADMIN) {
  says: a PROJECT_ADMIN can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant
  source: '0x07f62ece957839fe0846d8e77e0c5e5f141fba7f'
  file: lib/solady/src/auth/OwnableRoles.sol
  line: 207
  has: function grantRoles(address user, uint256 roles) public payable virtual onlyOwner {
  says: the owner can grant any role, including PROJECT_ADMIN
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x07f62ece957839fe0846d8e77e0c5e5f141fba7f'
  fn: owner()(address)
  is: '0x4c0455f5226b98ba03cf0aaa54f62a3cd2d87582'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: ownercode
  code: '0x4c0455f5226b98ba03cf0aaa54f62a3cd2d87582'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: ownernonce
  nonce: '0x4c0455f5226b98ba03cf0aaa54f62a3cd2d87582'
  min: 75
  says: the owner has sent transactions
  for:
  - evidence-2
- id: signer
  call: '0x07f62ece957839fe0846d8e77e0c5e5f141fba7f'
  fn: signer()(address)
  is: '0xb040081f66dec64185b024ff97f9cbd88338c7af'
  says: the stored claim signer
  for:
  - what
- id: signercode
  code: '0xb040081f66dec64185b024ff97f9cbd88338c7af'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: active
  call: '0x07f62ece957839fe0846d8e77e0c5e5f141fba7f'
  fn: active()(bool)
  is: 'true'
  says: claims are open at the block
  for:
  - what
- id: vault
  call: '0x07f62ece957839fe0846d8e77e0c5e5f141fba7f'
  fn: vault()(address)
  is: '0x4c0455f5226b98ba03cf0aaa54f62a3cd2d87582'
  says: claimed tokens come from the owner's own account
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-07f62ece, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VestedDistributor (verified), claims open: pays a claim only on an ECDSA signature from the stored
    signer (no code); setSigner (PROJECT_ADMIN, which the live owner can grant) replaces it. PQ-17, INFORMATIONAL
    (re-rated from LOW), confirmed; whose = operator. Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (BaseDistributor.sol:222,279,281) requires ECDSA recovery equal to stored signer; setSigner (122-124) under PROJECT_ADMIN, grantable by the code-less owner; active true at block."
  claims: "f35be9b314336eea5d867c41c3985210a81d7a8abb98a3b2e0e90b27de7fde3b"
related: []
---

## What happens

This distributor pays a token claim only when one stored signer key signs it with ECDSA, and claims are open. If that key's account moves to real code, every claim reverts until the key is replaced; an EIP-7702 delegation keeps working.

## Evidence

- [claim](https://etherscan.io/address/0x07f62ece957839fe0846d8e77e0c5e5f141fba7f#code) recovers the claim signature with ECDSA and reverts unless it is the stored signer.
- [setSigner](https://etherscan.io/address/0x07f62ece957839fe0846d8e77e0c5e5f141fba7f#code) replaces the key; the owner, an account without code, can grant the admin role it needs.

## Reviewer notes

### Mechanism

claim (BaseDistributor.sol, lines 191-228) checks a Merkle proof, then calls _signatureCheck with the stored signer (line 222). _signatureCheck hashes the claim with the contract address and chain id, recovers it with Solady's ECDSA.recoverCalldata (line 279) and reverts unless the result equals the signer (line 281). _execute then pulls the tokens from the vault. setSigner (lines 122-124) replaces the signer and needs the PROJECT_ADMIN role; grantRoles (OwnableRoles.sol, line 207) lets the owner give that role. At the block the signer is an account without code that has sent no transaction, claims are active, and the owner, also the vault, is an account without code with nonce 75.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: _signatureCheck has only the ECDSA comparison (lines 274-281).
- Ruled out: a claim without a signature: claim always calls _signatureCheck (line 222), and no other function moves tokens from the vault.
- Ruled out: a rated issue: Solady's recovery forwards all gas to the precompile, so nothing breaks unless the signer's account takes real code; the dossier lists no replays.
- Ruled out: the holder of PROJECT_ADMIN is not shown (owner and signer hold no role); the owner can grant it, so the key stays replaceable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
