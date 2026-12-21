---
id: vault-659c6747-signed-shortcut-lost
format: 2
title: Vault users with real code lose signed approvals of contracts
status: candidate
severity: INFORMATIONAL
justification: Signed approvals fail for accounts with real code; they still move their own funds directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x659c674774e47cf042b608f4b0594be48afdcfa2'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x659c674774e47cf042b608f4b0594be48afdcfa2#code
  copies: 3
  family: 0c1e1e1f9f6a1fd5b9eb40b1c64935a1
  upgradeable: 'no'
  admin: '0x53b070178d0dc05ddf84088f164267633c4d40e5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Revoke signed approvals of unlisted contracts before moving an account to real code; the owner can list
  contracts for direct approval.
evidence_level: source
checks:
- id: ecdsa
  source: '0x659c674774e47cf042b608f4b0594be48afdcfa2'
  file: contracts/Vault.sol
  lines:
  - 130
  - 131
  has: require(recoveredAddress == _user, "INVALID_SIGNATURE");
  says: the signed path recovers the signer with ecrecover and requires it to be the user
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x659c674774e47cf042b608f4b0594be48afdcfa2'
  file: contracts/Vault.sol
  lines:
  - 97
  - 105
  has: require(allowedContracts[_contract], "NOT_WHITELISTED");
  says: the direct path needs the user as caller and a contract the owner listed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allowlist
  source: '0x659c674774e47cf042b608f4b0594be48afdcfa2'
  file: contracts/Vault.sol
  lines:
  - 76
  - 81
  has: function allowContract(address _contract, bool _status) external onlyOwner {
  says: the owner lists contracts for direct approval
  for:
  - action
  - what
- id: allowedmod
  source: '0x659c674774e47cf042b608f4b0594be48afdcfa2'
  file: contracts/Vault.sol
  lines:
  - 32
  - 35
  has: msg.sender == _from || userApprovedContracts[_from][msg.sender] == true
  says: a user always acts on its own funds by calling directly
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-659c6747-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: approveContract (Vault.sol 86-134): with v, r, s all zero, the caller must be the user, must
    not be tx.origin, and the contract must be in allowedContracts (set by the owner via allowContract, 76-82).
    Otherwise an EIP-712 digest with the user''s nonce is recovered with ecrecover and must equal _user. The result
    sets userApprovedContracts, which the allowed modifier (32-35) accepts beside msg.sender == _from for deposit,
    withdraw and transfer. INFORMATIONAL PQ-19 (was LOW); a candidate on bytecode evidence, as the author found
    and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim matches Vault.sol lines 32-35, 76-81, 86-134: direct approval or revocation needs the user as a contract caller and an owner-listed contract, the signed path uses ecrecover with no ERC-1271 path, and direct deposit, withdraw and transfer stay open. PQ-19 INFORMATIONAL liveness fits; the open question on whether the address is in use rightly keeps it a candidate."
  claims: "ba64cc567dee75a59e24aa8bc63aaf65c1856efdbf9c22dadb42b2571d37d6a6"
related: []
---

## What happens

Users approve a contract to move their vault funds by ECDSA signature, or by a direct call only for contracts the owner listed. A user whose account takes real code cannot approve or revoke unlisted contracts, but still moves its own funds directly. An EIP-7702 delegation keeps working.

## Evidence

- [approveContract](https://etherscan.io/address/0x659c674774e47cf042b608f4b0594be48afdcfa2#code) requires the recovered signer to equal the user, or a direct call for a listed contract.

## Reviewer notes

### Mechanism

approveContract (Vault.sol 86-134): with v, r, s all zero, the caller must be the user, must not be tx.origin, and the contract must be in allowedContracts (set by the owner via allowContract, 76-82). Otherwise an EIP-712 digest with the user's nonce is recovered with ecrecover and must equal _user. The result sets userApprovedContracts, which the allowed modifier (32-35) accepts beside msg.sender == _from for deposit, withdraw and transfer.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: approveContract has none (lines 86-134).
- Ruled out: a fixed gas amount: ecrecover is called by Solidity with all gas (line 130).

### Questions

- runs.tsv shows a proxy runs this code (proxies_here=1); which proxy, and is this address itself in use? It is initialized (owner set) but its implementation slot is empty and it holds no ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
