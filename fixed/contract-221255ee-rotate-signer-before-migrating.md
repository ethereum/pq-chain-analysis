---
id: contract-221255ee-rotate-signer-before-migrating
format: 2
title: Signers of this claim contract must rotate keys before taking real code
status: candidate
severity: INFORMATIONAL
justification: A signer whose account takes real code stops counting; the owner can replace signers first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x221255ee1fbdf10d6f12d33b4af06f1325c7a064'
  code: bytecode
  code_url: https://etherscan.io/address/0x221255ee1fbdf10d6f12d33b4af06f1325c7a064#code
  copies: 1
  upgradeable: 'no'
  admin: '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x221255ee1fbdf10d6f12d33b4af06f1325c7a064'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds the upper half-order bound of ECDSA signature recovery (OpenZeppelin tryRecover)
  for:
  - evidence-1
  - justification
  - what
- id: signerrole
  bytecode: '0x221255ee1fbdf10d6f12d33b4af06f1325c7a064'
  has: 2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40
  says: the SIGNER role constant is used in the code of the signed functions
  for:
  - what
- id: no1271
  selector: '0x221255ee1fbdf10d6f12d33b4af06f1325c7a064'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not call the ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: selclaim
  selector: '0x221255ee1fbdf10d6f12d33b4af06f1325c7a064'
  fn: claim((uint256,uint256,address,uint256,address,uint256,bytes))
  says: the claim function is present
  for:
  - what
- id: selwithdraw
  selector: '0x221255ee1fbdf10d6f12d33b4af06f1325c7a064'
  fn: withdraw((uint256,uint256,address,uint256,address,uint256,bytes))
  says: the withdraw function is present
  for:
  - what
- id: seldeposit
  selector: '0x221255ee1fbdf10d6f12d33b4af06f1325c7a064'
  fn: deposit((uint256,uint256,address,uint256,uint256,bytes))
  says: the deposit function is present
  for:
  - what
- id: grant
  selector: '0x221255ee1fbdf10d6f12d33b4af06f1325c7a064'
  fn: grantRole(bytes32,address)
  says: roles can be granted
  for:
  - justification
  - what
- id: revoke
  selector: '0x221255ee1fbdf10d6f12d33b4af06f1325c7a064'
  fn: revokeRole(bytes32,address)
  says: roles can be revoked
  for:
  - what
- id: roleadmin
  call: '0x221255ee1fbdf10d6f12d33b4af06f1325c7a064'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x2aeb38be3df14d720aeb10a2de6df09b0fb3cd5c5ec256283a22d4593110ca40'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin of the SIGNER role is the default admin role
  for:
  - evidence-2
  - what
- id: adminrole
  call: '0x221255ee1fbdf10d6f12d33b4af06f1325c7a064'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  is: true
  says: the owner holds the default admin role
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x221255ee1fbdf10d6f12d33b4af06f1325c7a064'
  fn: owner()(address)
  is: '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  says: the owner address
  for:
  - what
- id: ownercode
  code: '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  is: empty
  says: the owner is an ordinary account with no code
  for:
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c'
  min: 225
  says: the owner has sent transactions
  for:
  - notes
- id: noproxy
  storage: '0x221255ee1fbdf10d6f12d33b4af06f1325c7a064'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-221255ee, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but the owner is live and can revoke/grant SIGNER; a notice must say to rotate
    the signer before it takes code; key-state: not shown that any account holds SIGNER (init granted only admin
    to owner, one tx in 90 days); card should say signers are unknown or establish them; what-1: claimV2 is also
    signed and not named'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Signers of this claim contract must rotate keys before taking real code. Its deposit, withdraw and
    claim functions take a request signed with ECDSA by an account that holds the SIGNER role. A signer whose account
    takes real code stops counting; an EIP-7702 delegation keeps working. The owner, an ordinary account, can replace
    signers. INFORMATIONAL PQ-17 (candidate), kept from the old entry. Refuter disagree, objections kept as the
    reader''s notes, none a failing part: action: empty, but the owner is live and can revoke/grant SIGNER; a notice
    must say to rotate the signer before it takes code; key-state: not shown that any account holds SIGNER (init
    granted only admin to owner, one tx in 90 days); card should say signers are unknown or establish them; what-1:
    claimV2 is also signed and not named.'
related: []
---

## What happens

Its deposit, withdraw and claim functions take a request signed with ECDSA by an account that holds the SIGNER role. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The owner, an ordinary account, can replace signers.

## Evidence

- [The bytecode](https://etherscan.io/address/0x221255ee1fbdf10d6f12d33b4af06f1325c7a064#code) recovers signatures with ECDSA and never asks a signer's own code (no ERC-1271).
- [The owner](https://etherscan.io/address/0x06cd2a24a126c3dc0fbe8798d43049c8b03a2a0c) holds the admin role that grants and revokes SIGNER, and has no code.

## Reviewer notes

### Mechanism

Judged from bytecode (unverified). deposit, withdraw, claim and claimV2 hash the request with EIP-712, recover the signer from the 65-byte signature with OpenZeppelin-style ECDSA (the ecrecover staticcall is the only one besides the token balanceOf read; there is no isValidSignature call) and then run the AccessControl hasRole check for the SIGNER role on the recovered address; a failed check reverts. SIGNER is administered by the default admin role, held by the owner, so grantRole and revokeRole replace signers. The contract is not a proxy and has no delegatecall.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: the selector isValidSignature(bytes32,bytes) is absent and the only staticcalls are the ecrecover and a token balanceOf read.
- Ruled out: an upgrade or proxy path: EIP-1967 implementation slot is empty and the code has no delegatecall.
- Ruled out: a gas fault: the ecrecover staticcall forwards GAS, no fixed amount.
- Ruled out: withdrawExcessTokens(address,uint256,address): not read for who may call it; it is not a signed path and was not judged.

### Questions

- Which accounts hold the SIGNER role at the block, and does anything sit in the contract? Needs RoleGranted and RoleRevoked logs for SIGNER from the contract's start; the gateway allows 2,000-block windows only. Initialization (block 26,222,273) granted only the admin role to the owner. Until answered the card cannot say whose service or money relies on it, and no action is addressed to a key holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
