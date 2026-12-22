---
id: roundmanager-8e2e02e7-entry-by-own-signature-only
format: 2
title: Authority officers whose accounts take real code cannot create rounds here
status: candidate
severity: INFORMATIONAL
justification: Works until an officer moves to real code; the one officer holds the owner role and can send createRound itself.
category: migration-notice
pattern: PQ-21
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8e2e02e745cac3d9cc689b44988926a9b761006e'
  name: RoundManager
  code: verified
  code_url: https://etherscan.io/address/0xf13bf61388ad507cc31c0165cb26e7dbbf84041d#code
  proxy_of: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  copies: 3
  family: '0x34b742de9f46169ea0668553c564f5d9b159937a1342246f58b53bd1428e69ac'
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have an officer with real code send createRound from a wallet that vouches for its signature; give new officers the owner role.
evidence_level: source
checks:
- id: impl
  storage: '0x8e2e02e745cac3d9cc689b44988926a9b761006e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f13bf61388ad507cc31c0165cb26e7dbbf84041d'
  says: the proxy stores the RoundManager implementation in the EIP-1967 slot
  for:
  - notes
- id: code
  code: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  is: contract
  bytes: 21977
  says: the implementation behind the proxy is a verified contract
  for:
  - notes
- id: create-round
  source: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  file: src/RoundManager.sol
  lines:
  - 199
  - 202
  has: ) external onlyOwner returns (bytes32) {
  says: createRound can be called only by the owner role
  for:
  - evidence-2
  - justification
  - what
- id: owner-mod
  source: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  file: src/libs/auth.sol
  lines:
  - 190
  - 193
  has: AUTH.onlyRole(AUTH.OWNER_ROLE(), msg.sender);
  says: onlyOwner checks the caller holds the AUTH owner role
  for:
  - evidence-2
  - justification
  - what
- id: auth-addr
  call: '0x8e2e02e745cac3d9cc689b44988926a9b761006e'
  fn: AUTH()(address)
  is: '0x74aab65942af082f34d197c1e27b7e07ace048a8'
  says: the contract's AUTH is BorgAuth 0x74aab65942af082f34d197c1e27b7e07ace048a8
  for:
  - evidence-2
- id: escrow-verify
  source: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  file: src/libs/EIP712Lib.sol
  lines:
  - 122
  - 131
  has: address recoveredSigner = digest.recover(signature);
  says: verifyEscrowedSignature recovers the signer and compares it with the authority officer
  for:
  - action
  - evidence-1
  - evidence-3
  - justification
  - what
- id: recover
  source: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  file: dependencies/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover
  for:
  - action
  - evidence-1
  - evidence-3
  - what
- id: revert
  source: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  file: dependencies/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 149
  - 151
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty recovery is treated as an invalid signature
  for:
  - evidence-3
- id: no-1271
  selector: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
- id: no-1271-legacy
  selector: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8e2e02e745cac3d9cc689b44988926a9b761006e'
  is: 0
  says: the proxy holds no ETH at the block
  for:
  - notes
- id: rounds
  logs: '0x8e2e02e745cac3d9cc689b44988926a9b761006e'
  topic: '0xbfd483d2d37e99be2cf44b6f1f45898c140983b1515ed1e08909df9ab28073b1'
  from: 26037541
  count: 0
  says: no round has been created here since the proxy was deployed
  for:
  - what
  - evidence-3
  - notes
- id: company
  storage: '0x8e2e02e745cac3d9cc689b44988926a9b761006e'
  slot: '0xfd22fa7b1ddc4a3e53f4cb43fdc8ec8d214e5c8819e06125aecd5bc36cd665f1'
  is: '0x00000000000000000000000064d445b8a9e31de2bb4c1aeb488a1c51208c991b'
  says: the company contract of this RoundManager is 0x64d445b8a9e31de2bb4c1aeb488a1c51208c991b
  for:
  - evidence-3
  - notes
- id: company-officers
  storage: '0x64d445b8a9e31de2bb4c1aeb488a1c51208c991b'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the company contract registers one officer
  for:
  - evidence-3
  - notes
  - what
- id: company-officer
  storage: '0x64d445b8a9e31de2bb4c1aeb488a1c51208c991b'
  slot: '0x0175b7a638427703f0dbe7bb9bbf987a2551717b34e79f33b5b1008d1fa01db9'
  is: '0x0000000000000000000000003324ef7a4b6f7f2b09c09548f47bffdbe2e62be1'
  says: that officer is 0x3324ef7a4b6f7f2b09c09548f47bffdbe2e62be1
  for:
  - evidence-3
  - notes
  - what
- id: empty-reverts
  source: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  file: dependencies/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts when the recovery is empty
  for:
  - what
  - notes
- id: officer-role
  call: '0x74aab65942af082f34d197c1e27b7e07ace048a8'
  fn: userRoles(address)(uint256)
  args: ['0x3324ef7a4b6f7f2b09c09548f47bffdbe2e62be1']
  is: 200
  says: that officer holds role 200, above the 99 the owner role needs
  for:
  - what
  - justification
  - evidence-3
  - action
  - notes
- id: officer-code
  code: '0x3324ef7a4b6f7f2b09c09548f47bffdbe2e62be1'
  is: empty
  says: that account has no code at the block
  for:
  - notes
- id: role-rule
  source: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  file: src/libs/auth.sol
  line: 129
  has: if (authorized < role) {
  says: a caller whose role is at least the required one passes
  for:
  - evidence-2
  - notes
- id: owner-role
  source: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  file: src/libs/auth.sol
  line: 52
  has: uint256 public constant OWNER_ROLE = 99;
  says: the owner role is 99
  for:
  - evidence-2
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29b61-21f2-777b-89f7-d98bee8a6efe, Amazon Ergo"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "fixed: no round exists yet; the company's only registered officer 0x3324ef7a4b6f7f2b09c09548f47bffdbe2e62be1 holds role 200 (the owner role is 99), so it can send createRound itself and its own account runs first and vouches for its signature."
related:
- roundmanager-b97480f8-entry-by-own-signature-only
- roundmanager-19a3d6e1-entry-by-own-signature-only
---

## What happens

createRound needs the authority officer's own signature, and only the owner role can send it. An officer whose account takes real code can no longer sign for a call someone else sends. No round exists yet; the company's one registered officer holds the owner role and can send it itself.

## Evidence

- [RoundManager.sol](https://etherscan.io/address/0x8e2e02e745cac3d9cc689b44988926a9b761006e#code) recovers the escrowed signature with ECDSA and requires it to equal roundDraft.authorityOfficer; no ERC-1271 path.
- [createRound](https://etherscan.io/address/0x8e2e02e745cac3d9cc689b44988926a9b761006e#code) is onlyOwner: the caller needs role 99 or higher in the BorgAuth.
- No round has been created [here](https://etherscan.io/address/0x8e2e02e745cac3d9cc689b44988926a9b761006e) yet. The company's one registered officer, 0x3324ef7a, holds the owner role.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (implementation slot 0x3608...2bbc holds 0xf13bf61388ad507cc31c0165cb26e7dbbf84041d). In RoundManager (src/RoundManager.sol 199-265), createRound is external onlyOwner (202); onlyOwner (src/libs/auth.sol 190-193) calls AUTH.onlyRole(AUTH.OWNER_ROLE(), msg.sender) on the BorgAuth at AUTH() = 0x74aab65942af082f34d197c1e27b7e07ace048a8. It builds the round id and calls EIP712Lib.verifyEscrowedSignature(address(this), roundDraft.authorityOfficer, data, signature) (230-249), which hashes the typed data, recovers with ECDSA.recover (src/libs/EIP712Lib.sol 122-131) and returns recoveredSigner == signer. recover calls ecrecover (dependencies/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol 148) and an empty answer makes recover itself revert with ECDSAInvalidSignature (93, 173), so createRound reverts. Neither ERC-1271 selector is in the runtime code. createRound never calls the officer's account before the check, so an officer whose account has real code cannot vouch when someone else sends the call. An officer that sends it from its own account runs its code first and can vouch. The proxy holds 0 ETH at the block.

Officer by officer: no round names an officer yet (no RoundCreated event). The company contract 0x64d445b8a9e31de2bb4c1aeb488a1c51208c991b registers one officer (its array at slot 11), 0x3324ef7a4b6f7f2b09c09548f47bffdbe2e62be1, an account without code that holds role 200 in the BorgAuth; the owner role needs 99. createRound does not require an officer to hold the role, so an officer without it would need another account to send the call and could not vouch.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for officers with real code: the runtime code has neither isValidSignature selector and verifyEscrowedSignature recovers with ECDSA only.
- Covered by the amended EIP-8151: the company's only registered officer holds the owner role and can send createRound itself, so its own wallet can vouch.
- Copies: three proxies in use run this implementation (0xb97480f8, 0x19a3d6e1, 0x8e2e02e7); each has its own BorgAuth, officers and card.

### History

- 2026-12-21: #4277: filed as a copy of roundmanager-b97480f8-entry-by-own-signature-only (the same proxy code and implementation), with this address's own officers and roles read at the block.
- 2026-12-22: #4384: read officer by officer at the block; no round exists and the company's only registered officer holds the owner role and can send createRound itself, so the amended EIP-8151 covers this copy; moved to fixed/.
