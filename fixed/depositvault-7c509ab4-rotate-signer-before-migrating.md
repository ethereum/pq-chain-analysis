---
id: depositvault-7c509ab4-rotate-signer-before-migrating
format: 2
title: Deposit vault's withdrawals stop if its administrator keys take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an administrator key's account takes real code; the credential manager can deliver new keys.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7c509ab4ebff0377c91b373a4d165d44db660e4f"
  name: "DepositVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7c509ab4ebff0377c91b373a4d165d44db660e4f#code
  proxy_of: "0xb38b57285a31c92189fa49b714ed8f20e477836d"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 78243
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Deliver a governance snapshot with fresh administrator keys before a current key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  line: 1129
  has: address signer = ECDSA.tryRecoverCalldata(digest, signatures[i]);
  says: withdraw recovers each signature with ECDSA only
  for:
  - what
  - evidence-1
- id: admin-only
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  line: 1133
  has: if (!isAdministrator(signer)) revert InvalidSignature();
  says: each recovered signer must be an administrator key
  for:
  - what
  - evidence-1
- id: quorum-check
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  line: 1153
  has: if (numSeenAdmins < quorum) revert MissedQuorum(numSeenAdmins, quorum);
  says: and the distinct administrators must reach the withdrawal quorum
  for:
  - what
  - evidence-1
- id: settle-signed
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  line: 1197
  has: address signer = ECDSA.tryRecoverCalldata(digest, signature);
  says: settlements need one administrator's ECDSA signature as well
  for:
  - what
- id: keys-from-snapshot
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  line: 507
  has: if (members[i].key == account) return true;
  says: the administrator keys are the members' keys of the governance snapshot
  for:
  - what
  - justification
- id: set-snapshot
  source: '0xb38b57285a31c92189fa49b714ed8f20e477836d'
  file: src/DepositVault.sol
  lines:
  - 540
  - 543
  has: if (msg.sender != credentialManager) revert NotCredentialManager();
  says: only the credential manager replaces the snapshot, and with it the keys
  for:
  - justification
  - action
  - evidence-2
- id: quorum
  call: '0x7c509ab4ebff0377c91b373a4d165d44db660e4f'
  fn: withdrawalQuorum()(uint256)
  is: '2'
  says: a withdrawal needs two administrators
  for:
  - evidence-2
- id: admin-0
  call: '0x7c509ab4ebff0377c91b373a4d165d44db660e4f'
  fn: administrators(uint256)(address)
  args:
  - '0'
  is: '0xe95db6796685e45209d6b6f9f5041b8ea4b14edf'
  says: the first administrator key
  for:
  - evidence-2
- id: admin-1
  call: '0x7c509ab4ebff0377c91b373a4d165d44db660e4f'
  fn: administrators(uint256)(address)
  args:
  - '1'
  is: '0x08fe67fe09435af5783355a7186e07d1e6c19245'
  says: the second administrator key
  for:
  - evidence-2
- id: admin-2
  call: '0x7c509ab4ebff0377c91b373a4d165d44db660e4f'
  fn: administrators(uint256)(address)
  args:
  - '2'
  reverts: true
  says: there is no third, so both must sign
  for:
  - evidence-2
- id: admin-0-code
  code: '0xe95db6796685e45209d6b6f9f5041b8ea4b14edf'
  is: empty
  says: the first key's account has no code
  for:
  - justification
- id: admin-1-code
  code: '0x08fe67fe09435af5783355a7186e07d1e6c19245'
  is: empty
  says: nor does the second's
  for:
  - justification
- id: cm
  call: '0x7c509ab4ebff0377c91b373a4d165d44db660e4f'
  fn: credentialManager()(address)
  is: '0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95'
  says: the credential manager that delivers snapshots
  for:
  - evidence-2
  - action
- id: cm-impl
  storage: '0x8d4a4a0a1046fd6689cf92e344ad679b96fd2f95'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000004d098c7f1e037f102815acc6d5c01b3b3db5faae'
  says: the credential manager is an ERC-1967 proxy of CredentialManager 0x4d098c7f
  for:
  - notes
- id: cm-rotation
  source: '0x4d098c7f1e037f102815acc6d5c01b3b3db5faae'
  file: src/CredentialManager.sol
  lines:
  - 682
  - 689
  has: Executes a scheduled key rotation and commits the snapshot if it changed
  says: an operator's key rotation re-commits the snapshot the vault receives
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "skylenet:T-01a2ac77-4389-76f1-ab01-8fcd73a909a8"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Second reading: withdraw recovers with ECDSA and needs two distinct administrator keys, both held by the governance snapshot the credential manager delivers; the manager's key-rotation path is now read."
  claims: "6b899d8523d3ef1aacf3b686510b75dc4f22de6bdfdcbb13f8549c02e06b3319"
related: []
---

## What happens

This vault pays out withdrawals only on ECDSA signatures from two administrator keys, both of which must sign, and
settles trades on one administrator's signature. If either key's account takes real code, withdrawals stop until
the credential manager delivers a snapshot with new keys.

## Evidence

- [withdraw](https://etherscan.io/address/0xb38b57285a31c92189fa49b714ed8f20e477836d#code) recovers each signature with ECDSA and counts only administrator keys toward the quorum; settlements check one the same way.
- [The vault](https://etherscan.io/address/0x7c509ab4ebff0377c91b373a4d165d44db660e4f#readContract) needs two administrators and has exactly two, plain accounts; only its credential manager can replace them.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of DepositVault 0xb38b5728. withdraw (lines 1077-1186) recovers each signature
with Solady's ECDSA.tryRecoverCalldata (line 1129), keeps only administrator keys (line 1133) and requires
`withdrawalQuorum` distinct ones (line 1153) before transferring the token. checkApproval (lines 1196-1200) does the
same for one signature on executeAtomicSettlement and executeBatchSettlements. The keys are the member keys of the
governance snapshot (isAdministrator, lines 503-511), which only the credential manager replaces
(setGovernanceSnapshot, lines 540-545). Under EIP-8151 a key whose account has real code is not recovered, so with
two keys and a quorum of two either one migrating stops withdrawals.

### Checks

- eth_getCode at block 26,590,000: 61 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xb38b57285a31c92189fa49b714ed8f20e477836d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- the verified source of 0xb38b57285a31c92189fa49b714ed8f20e477836d can upgrade: _authorizeUpgrade in TPlusUUPSUpgradeable does not always revert
- Sourcify/Blockscout for 0x7c509ab4ebff0377c91b373a4d165d44db660e4f: not verified
- Sourcify/Blockscout for 0xb38b57285a31c92189fa49b714ed8f20e477836d: verified, name DepositVault
- value at block 26,590,000: 0.00 ETH + 11 priced tokens = $78,243
- Block 26,590,000: withdrawalQuorum 2, administrators 0xe95d...4edf and 0x08fe...9245 (index 2 reverts), both no code and nonce 0; lastSignatureUse 0.
- The credential manager 0x8d4a4a0a is an ERC-1967 proxy of CredentialManager 0x4d098c7f: its operators rotate their TEE-attested keys through an immediate operation, the manager re-commits the snapshot from live state, and syncVaultGovernanceSnapshot delivers it to the vault permissionlessly.
- Ruled out: an ERC-1271 path for the withdrawal and settlement keys: both go through tryRecoverCalldata only. Committee upgrades use SignatureCheckerLib, which asks an account with code.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified implementation (task #558, row 135).
- 2026-12-09: confirmed by a second reading: the credential manager is read (its proxy slot and its key-rotation path), which answers who controls it and how fast a new snapshot reaches the vault.
