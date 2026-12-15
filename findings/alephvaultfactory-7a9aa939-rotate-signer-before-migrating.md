---
id: alephvaultfactory-7a9aa939-rotate-signer-before-migrating
format: 2
title: Vault deployments stop if the auth signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the auth signer's account takes real code; the operations multisig can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a9aa939261fb51ddc9491c929224417a8459229'
  name: AlephVaultFactory
  code: verified
  code_url: https://etherscan.io/address/0xd7d4cefdc1f50afb3460901abcdd25e12be4219d#code
  proxy_of: '0xd7d4cefdc1f50afb3460901abcdd25e12be4219d'
  copies: 2
  family: f5591f90527afe4a533a2598b3a048d7
  upgradeable: 'yes'
  admin: '0xd0a8426e7e7bfd0f570c51f5c06662fc7cc6b08c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the auth signer with setAuthSigner before the account holding its key moves to real code.
evidence_level: source
checks:
- id: deploy
  source: '0xd7d4cefdc1f50afb3460901abcdd25e12be4219d'
  file: src/factory/AlephVaultFactory.sol
  lines:
  - 198
  - 204
  has: _sd.authSigner,
  says: deployVault verifies the caller's auth signature against the stored auth signer
  for:
  - evidence-1
  - what
- id: create2
  source: '0xd7d4cefdc1f50afb3460901abcdd25e12be4219d'
  file: src/factory/AlephVaultFactory.sol
  line: 229
  has: address _vault = Create2.deploy(0, _salt, _bytecode);
  says: the vault is created in deployVault after the signature check
  for:
  - what
- id: recover
  source: '0xd7d4cefdc1f50afb3460901abcdd25e12be4219d'
  file: src/libraries/AuthLibrary.sol
  line: 149
  has: address _signer = _hash.toEthSignedMessageHash().recover(_authSignature.authSignature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xd7d4cefdc1f50afb3460901abcdd25e12be4219d'
  file: src/libraries/AuthLibrary.sol
  lines:
  - 150
  - 152
  has: revert InvalidAuthSignature();
  says: the call reverts unless the recovered address is the auth signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd7d4cefdc1f50afb3460901abcdd25e12be4219d'
  file: src/factory/AlephVaultFactory.sol
  lines:
  - 152
  - 164
  has: _sd.authSigner = _authSigner;
  says: setAuthSigner, restricted to the operations multisig role, replaces the auth signer and pushes it to every
    deployed vault
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role
  call: '0x7a9aa939261fb51ddc9491c929224417a8459229'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8a8b5c700000000000000000000000000000000000000000000000000000000'
  - '0x1e8d0483a7e48948abb96d1874b6985547bcd28a'
  is: true
  says: the operations multisig holds the role that may call setAuthSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x1e8d0483a7e48948abb96d1874b6985547bcd28a'
  fn: getThreshold()(uint256)
  is: 2
  says: the operations multisig needs two signatures
  for:
  - evidence-2
- id: signer
  storage: '0x7a9aa939261fb51ddc9491c929224417a8459229'
  slot: '0x45123401c8f3a83897dd67fec52e51408832485a7ef6a16bf4b78470cfed809'
  is: '0x0000000000000000000000003f4055ea9036bbbdcf15f4446b5173bea398866e'
  says: the stored auth signer is 0x3f4055ea9036bbbdcf15f4446b5173bea398866e
  for:
  - action
  - what
- id: signer-code
  code: '0x3f4055ea9036bbbdcf15f4446b5173bea398866e'
  is: empty
  says: the auth signer's account has no code at the block
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-7a9aa939, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aleph vault factory: deployVault requires an ECDSA signature from the stored auth signer (0x3f4055ea…,
    no code, nonce 0); no ERC-1271 path. Nothing breaks unless that key holder moves to code: migration notice,
    LOW to INFORMATIONAL, PQ-17. Action: the operations multisig (2-of-3) replaces it with setAuthSigner, which
    also updates the vaults (simulated call succeeds). The vaults check the same signer for deposits and settlements;
    added row for rETH Prime 0x9477df93, the family''s largest. Refuter agrees; no corrections.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; severity INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "4dfcdd320d731f2f27d4bfeb7bf5bf004491e0aa0d9967da22d70835878cc22f"
related: []
---

## What happens

This factory deploys a new vault only when the caller brings an ECDSA signature from its stored auth signer. If that signer's account moves to real code, deployments stop until the operations multisig sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [deployVault](https://etherscan.io/address/0xd7d4cefdc1f50afb3460901abcdd25e12be4219d#code) recovers the auth signature with ECDSA and reverts unless it matches the stored auth signer.
- [setAuthSigner](https://etherscan.io/address/0xd7d4cefdc1f50afb3460901abcdd25e12be4219d#code) lets the operations multisig, with a threshold of 2, replace the signer here and in the deployed vaults.

## Reviewer notes

### Mechanism

deployVault (AlephVaultFactory.sol, lines 192-234) calls AuthLibrary.verifyVaultDeploymentAuthSignature with the stored authSigner (line 202). _verifyAuthSignature (AuthLibrary.sol, lines 142-153) checks expiry, recovers the signer of the eth-signed hash with OpenZeppelin ECDSA.recover, which calls ecrecover (ECDSA.sol line 148), and reverts InvalidAuthSignature unless it equals authSigner. Create2.deploy appears only in deployVault (line 229), so no other function deploys a vault. setAuthSigner (lines 152-164), restricted to OPERATIONS_MULTISIG, writes the new signer and calls migrateAuthSigner on every deployed vault. At block 26,438,999 the factory storage (slot keccak256('storage.aleph.vault.factory') - 1, plus 4) holds authSigner 0x3f4055ea...866e, an account with no code and nonce 0; the operations multisig 0x1e8d0483...d28a holds the role and answers getThreshold 2. Three vaults are recorded (set length 3).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: _verifyAuthSignature only compares the ECDSA-recovered address (AuthLibrary.sol lines 149-150), and ECDSA.recover uses ecrecover (ECDSA.sol line 148).
- Ruled out: a direct deploy without the signature: Create2.deploy is called only in deployVault (line 229), after the signature check.
- Ruled out: key-state: authSigner is set (not zero) and the account has no code at the block, so the key is live and is the one deployVault checks (line 202).
- Ruled out: breaks-by-itself: the recovery goes through Solidity's ecrecover with all gas forwarded; no fixed gas amount is in this path. The dossier lists no transactions or replays for this address, so none is cited.
- Ruled out: children: the deployed vaults also check signatures of the same auth signer (deposit requests and settlements, AuthLibrary.sol lines 93-134); those are the vaults' own contracts and belong to their own rows, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
