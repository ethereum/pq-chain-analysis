---
id: mockmultisigwallet-9f222b0c-rotate-signer-before-migrating
format: 2
title: Multisig wallet signers must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; the admin can replace that signer's key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f222b0c87106b6960179a788fd5921f26722013'
  name: MockMultiSigWallet
  code: verified
  code_url: https://etherscan.io/address/0x9f222b0c87106b6960179a788fd5921f26722013#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 153
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Revoke a signer's role and grant it to a new key with revokeRole and grantRole before that signer's account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x9f222b0c87106b6960179a788fd5921f26722013'
  file: contracts/mock/MockMultisigWallet.sol
  lines:
  - 29
  - 31
  has: address signer = _messageHash.recover(_signature);
  says: submitSignature recovers the signer with ECDSA and requires the signer role
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0x9f222b0c87106b6960179a788fd5921f26722013'
  file: contracts/mock/MockMultisigWallet.sol
  lines:
  - 32
  - 35
  has: messageSignatures[_messageHash] += 1;
  says: each signer counts once per message
  for:
  - what
- id: valid
  source: '0x9f222b0c87106b6960179a788fd5921f26722013'
  file: contracts/mock/MockMultisigWallet.sol
  lines:
  - 44
  - 50
  has: messageSignatures[_messageHash] >= minimumSignatures &&
  says: isValidSignature recovers the signer again and needs the minimum count, the role and a prior submission
  for:
  - evidence-1
  - what
- id: min2
  storage: '0x9f222b0c87106b6960179a788fd5921f26722013'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: minimumSignatures is 2 at the block
  for:
  - what
- id: rotate
  source: '0x9f222b0c87106b6960179a788fd5921f26722013'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  lines:
  - 145
  - 162
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin grants and revokes roles by direct call
  for:
  - action
  - justification
- id: rotate-admin
  call: '0x9f222b0c87106b6960179a788fd5921f26722013'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xbfbf3e351935230c2e03553518036fb61304811b6623b6b16ccefa3e16f1e266'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: admin
  call: '0x9f222b0c87106b6960179a788fd5921f26722013'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x19bcc1039684e2dbcc1ade0e260caeb88a903d45'
  is: 'true'
  says: 0x19bc...3d45 holds the admin role at the block
  for:
  - action
  - justification
- id: admin-live
  nonce: '0x19bcc1039684e2dbcc1ade0e260caeb88a903d45'
  min: 562
  says: the admin is a live account that has sent transactions
  for:
  - notes
- id: signer1
  call: '0x9f222b0c87106b6960179a788fd5921f26722013'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xbfbf3e351935230c2e03553518036fb61304811b6623b6b16ccefa3e16f1e266'
  - '0x19bcc1039684e2dbcc1ade0e260caeb88a903d45'
  is: 'true'
  says: 0x19bc...3d45 holds the signer role
  for:
  - notes
- id: signer2
  call: '0x9f222b0c87106b6960179a788fd5921f26722013'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xbfbf3e351935230c2e03553518036fb61304811b6623b6b16ccefa3e16f1e266'
  - '0x1d475dd6312d21b80eb6123937fe7abc4640ada5'
  is: 'true'
  says: 0x1d47...ada5 holds the signer role
  for:
  - notes
- id: signer1-code
  code: '0x19bcc1039684e2dbcc1ade0e260caeb88a903d45'
  is: empty
  says: the first signer has no code yet
  for:
  - notes
- id: signer2-code
  code: '0x1d475dd6312d21b80eb6123937fe7abc4640ada5'
  is: empty
  says: the second signer has no code yet
  for:
  - notes
- id: approve
  source: '0x9f222b0c87106b6960179a788fd5921f26722013'
  file: contracts/mock/MockMultisigWallet.sol
  lines:
  - 56
  - 58
  has: require(hasRole(DEFAULT_ADMIN_ROLE, msg.sender), "Approver must have DEFAULT_ADMIN_ROLE role");
  says: only the admin moves the wallet's tokens, by direct call
  for:
  - whose
- id: minting
  storage: '0x9f222b0c87106b6960179a788fd5921f26722013'
  slot: '0x4'
  is: '0x000000000000000000000000bdda0fedd0b81088846379d3f35721b7de028802'
  says: the wallet's minting contract is 0xbdda...8802
  for:
  - what
- id: whitelisted
  call: '0xbdda0fedd0b81088846379d3f35721b7de028802'
  fn: isWhitelistedBenefactor(address)(bool)
  args:
  - '0x9f222b0c87106b6960179a788fd5921f26722013'
  is: 'true'
  says: the minting contract whitelists this wallet as a benefactor
  for:
  - what
- id: tx1
  tx: '0xd220b77fb5c3c8d1520e6a228c742186c57c7520d07b9aefd0be89d2bf6fbaa2'
  to: '0x9f222b0c87106b6960179a788fd5921f26722013'
  ok: true
  says: a signer called submitSignature successfully at block 20,143,008
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9f222b0c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MockMultiSigWallet (verified): accepts a message only on ECDSA signatures of two signer-role holders,
    also checked through isValidSignature; no ERC-1271 or code-size branch; minimum 2, no setter. Open. The live
    admin (562 txs) can replace a signer with revokeRole/grantRole. Candidate: other role holders need logs. PQ-17,
    INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MockMultiSigWallet (verified): accepts a message only on ECDSA signatures of two signer-role holders, also checked through isValidSignature; no ERC-1271 or code-size branch; minimum 2, no setter. O..."
  claims: "d20f276107cfbc8a9c917cb94b1f1663bb346c2bedfec54f338e9df658dc6dd3"
- who: "skylenet:T-01a260d3-9ae5-755b-8608-cd8613e294f0, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MockMultiSigWallet: two signer-role ECDSA submissions gate isValidSignature; the live admin can revoke and grant the role, and the wallet holds 0.085 stETH."
  claims: "d20f276107cfbc8a9c917cb94b1f1663bb346c2bedfec54f338e9df658dc6dd3"
related: []
---

## What happens

Two holders of this wallet's signer role must each submit an ECDSA signature before it approves a message by ERC-1271. A signer whose account takes real code can no longer submit or confirm one; an EIP-7702 delegation keeps working. Its minting contract lists it as a whitelisted benefactor.

## Evidence

- [submitSignature](https://etherscan.io/address/0x9f222b0c87106b6960179a788fd5921f26722013#code) recovers the signer with ECDSA and requires the signer role; isValidSignature recovers it again.
- [A signer submitted a signature](https://etherscan.io/tx/0xd220b77fb5c3c8d1520e6a228c742186c57c7520d07b9aefd0be89d2bf6fbaa2) through this path in June 2024.

## Reviewer notes

### Mechanism

submitSignature (lines 29-36) recovers the signer of a message hash with OpenZeppelin ECDSA.recover, which reverts when ecrecover returns zero, requires SMART_CONTRACT_SIGNER_ROLE and counts the signer once per hash. isValidSignature (lines 38-54) recovers the signer of the presented signature again and returns the ERC-1271 magic value only if the hash has at least minimumSignatures (2 in storage slot 1) submissions, the signer holds the role and has submitted. Under EIP-8151 a signer with real code recovers nothing, so it can neither submit nor have its signature accepted by isValidSignature. The role's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin), and grantRole/revokeRole (AccessControl lines 145-162) are direct calls by that admin, so they keep working after the admin moves to code. At block 26,438,999, 0x19bc...3d45 holds both the admin and signer roles and 0x1d47...ada5 holds the signer role; both are accounts without code. The wallet holds about 0.085 stETH and no ETH; approveERC20 lets the admin approve spending by a direct call, so its tokens do not depend on signatures. The ethenaMinting address in slot 4 (0xbdda...8802) whitelists this wallet as a benefactor and its code holds the ERC-1271 selector 0x1626ba7e.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: submitSignature and isValidSignature only recover with ECDSA (lines 29-54).
- Ruled out: a pause, phase or cap on the signed path: the contract has none; the only guards are the signer role and the two-signature minimum, both read at the block.
- Ruled out: funds locked by a signer migrating: the wallet's tokens move through approveERC20, a direct call by the admin (line 57), not by signature.
- Ruled out: a rated issue under EIP-8151 alone: no fixed gas amount; the recovery is a plain ecrecover in OpenZeppelin ECDSA, and no replay is listed for this code.
- Ruled out: other copies: the dossier lists none.

### Questions

- Which other accounts hold DEFAULT_ADMIN_ROLE or SMART_CONTRACT_SIGNER_ROLE? AccessControl here is not enumerable, so only the RoleGranted and RoleRevoked logs show the full list; the card names only the two accounts read with hasRole.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
