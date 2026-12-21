---
id: roundmanager-b97480f8-entry-by-own-signature-only
format: 2
title: Authority officers whose accounts take real code cannot create rounds here
status: confirmed
severity: INFORMATIONAL
justification: Works until an authority officer moves to real code; the owner role sends createRound, so the officer
  cannot vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb97480f846a7cafa356ae4d967474f5a172a51db'
  name: RoundManager
  code: verified
  code_url: https://etherscan.io/address/0xf13bf61388ad507cc31c0165cb26e7dbbf84041d#code
  proxy_of: '0xf13bf61388ad507cc31c0165cb26e7dbbf84041d'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell authority officers to finish creating rounds here before moving their accounts to real code; an EIP-7702
  delegation keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xb97480f846a7cafa356ae4d967474f5a172a51db'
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
  call: '0xb97480f846a7cafa356ae4d967474f5a172a51db'
  fn: AUTH()(address)
  is: '0xce263cd944f9235cf3f23ece1833b62f7d982463'
  says: the contract's AUTH is BorgAuth 0xcE263Cd944F9235Cf3F23eCE1833B62f7D982463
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
  - '0xb97480f846a7cafa356ae4d967474f5a172a51db'
  is: 0
  says: the proxy holds no ETH at the block
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 13 recoveries on this code, the last at block 26,087,920
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b97480f8, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RoundManager 0xb97480f8: an EIP-1967 proxy whose implementation slot holds 0xf13bf61388ad507cc31c0165cb26e7dbbf84041d
    (21,977 bytes, verified). createRound (src/RoundManager.sol 199-265) is external onlyOwner (202); onlyOwner
    (src/libs/auth.sol 190-193) requires the caller to hold the AUTH owner role (AUTH() = 0xcE263Cd944F9235Cf3F23eCE1833B62f7D982463).
    It verifies the escrowed signature with EIP712Lib.verifyEscrowedSignature (230-249, 122-131), which recovers
    with ECDSA.recover (ECDSA.sol 148, ecrecover) and requires recoveredSigner == roundDraft.authorityOfficer; an
    empty answer is InvalidSignature (149-151). PQ-21 entry-by-own-signature-only, migration notice, INFORMATIONAL,
    liveness: an authority officer whose account takes real code cannot create a round; the owner role sends createRound
    and the officer''s account is never called before the check, so the officer cannot vouch; unfixed: no-vouch
    (lead ruling #4197). No ERC-1271 path; the proxy holds 0 ETH. Refuter r-b97480f8 agreed; draft and refute written
    in the reader session (subagent quota unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source and call checks at the block: the proxy implementation slot, createRound onlyOwner through the AUTH owner role, verifyEscrowedSignature recovering the authority officer with ECDSA, the empty-recovery rejection, no ERC-1271 path, and 0 ETH held."
  claims: "f9651c3f3597d4e814e3e944d955a8ab1d79e5d325a2f2f37e447d655549f2c3"
related: []
---

## What happens

createRound creates a round only when the owner role sends it and the escrowed signature recovers the authority officer. The officer is not the caller, so an officer whose account takes real code cannot vouch; an EIP-7702 delegation works.

## Evidence

- [RoundManager.sol](https://etherscan.io/address/0xb97480f846a7cafa356ae4d967474f5a172a51db#code) recovers the escrowed signature with ECDSA and requires it to equal roundDraft.authorityOfficer; no ERC-1271 path.
- [createRound](https://etherscan.io/address/0xb97480f846a7cafa356ae4d967474f5a172a51db#code) is onlyOwner: the AUTH owner role sends it, not the authority officer.
- [EIP712Lib.sol](https://etherscan.io/address/0xb97480f846a7cafa356ae4d967474f5a172a51db#code) compares digest.recover(signature) with the authority officer and rejects an empty recovery.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (implementation slot 0x3608...2bbc holds 0xf13bf61388ad507cc31c0165cb26e7dbbf84041d). In RoundManager (src/RoundManager.sol 199-265), createRound is external onlyOwner (202); onlyOwner (src/libs/auth.sol 190-193) calls AUTH.onlyRole(AUTH.OWNER_ROLE(), msg.sender) on the BorgAuth at AUTH() = 0xcE263Cd944F9235Cf3F23eCE1833B62f7D982463. It builds the round id and calls EIP712Lib.verifyEscrowedSignature(address(this), roundDraft.authorityOfficer, data, signature) (230-249), which hashes the typed data, recovers with ECDSA.recover (src/libs/EIP712Lib.sol 122-131) and returns recoveredSigner == signer. recover calls ecrecover (dependencies/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol 148) and an empty answer becomes InvalidSignature (149-151), so the comparison fails and createRound reverts (249). Neither ERC-1271 selector is in the runtime code. The owner role sends createRound and the authority officer's account is never called before the check, so an officer whose account has real code cannot vouch. The proxy holds 0 ETH at the block. The census records 13 recoveries on this code, the last at block 26,087,920.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for officers with real code: the runtime code has neither isValidSignature selector and verifyEscrowedSignature recovers with ECDSA only.
- Ruled out: a direct call for the officer: createRound is the only function that creates a round (199-265) and it is onlyOwner (202).
- Ruled out: the officer is the caller: onlyOwner requires the AUTH owner role (auth.sol 190-193), so the owner role sends and the officer is not the caller.
- Ruled out: the officer is called first: createRound checks the signature (230-249) before creating the round (251) and never calls the officer's account.
- Ruled out: a fixed or tight gas amount: ECDSA.recover calls ecrecover with all remaining gas (ECDSA.sol 148).
- Ruled out: a closed path: the proxy runs the implementation and the census records 13 recoveries, the last at block 26,087,920.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
