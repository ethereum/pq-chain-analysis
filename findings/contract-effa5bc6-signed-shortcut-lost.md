---
id: contract-effa5bc6-signed-shortcut-lost
format: 2
title: Test Coin permits stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder moving its account to real code loses permit; a direct approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeffa5bc667f05b9512fac88177812d4962153e2f'
  code: bytecode
  code_url: https://etherscan.io/address/0xeffa5bc667f05b9512fac88177812d4962153e2f#code
  proxy_of: '0x6c21b861edbdf3449898191c6a74ea78dce52bf1'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xeffa5bc667f05b9512fac88177812d4962153e2f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000006c21b861edbdf3449898191c6a74ea78dce52bf1'
  says: the proxy runs logic 0x6c21b861
  for:
  - notes
- id: permit-ok
  call: '0xeffa5bc667f05b9512fac88177812d4962153e2f'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c73b46ea856377639a785d052c83a496e7d923d5159bceb5c93ded284a946e1601c9bca5c6f4188839371ca40ba8f206899e522be8774b77ad60ac7b525202e4d'
  is: 0x
  says: a permit signed with ECDSA by the owner's key (a throwaway test key) is accepted
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xeffa5bc667f05b9512fac88177812d4962153e2f'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000000000000000000000000000000000000000003e900000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c73b46ea856377639a785d052c83a496e7d923d5159bceb5c93ded284a946e1601c9bca5c6f4188839371ca40ba8f206899e522be8774b77ad60ac7b525202e4d'
  reverts_with: '0x4b800e46000000000000000000000000007c8dc34e690f250139caab47be006512044478000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  says: the same signature over a changed amount recovers another address and is refused as ERC2612InvalidSigner
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x6c21b861edbdf3449898191c6a74ea78dce52bf1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic code never asks an account through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: approve-direct
  call: '0xeffa5bc667f05b9512fac88177812d4962153e2f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - 1000
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: true
  says: a holder can set the same allowance with a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xeffa5bc667f05b9512fac88177812d4962153e2f'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - what
- id: not-paused
  call: '0xeffa5bc667f05b9512fac88177812d4962153e2f'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: admin-role
  call: '0xeffa5bc667f05b9512fac88177812d4962153e2f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0ad77cff563c498393d7b7cdabb2506af614a7fc'
  is: true
  says: 0x0ad77cff holds DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: admin-upgrade
  call: '0xeffa5bc667f05b9512fac88177812d4962153e2f'
  data: '0x4f1ef2860000000000000000000000006c21b861edbdf3449898191c6a74ea78dce52bf100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0ad77cff563c498393d7b7cdabb2506af614a7fc'
  is: 0x
  says: the admin can call upgradeToAndCall
  for:
  - notes
- id: other-upgrade
  call: '0xeffa5bc667f05b9512fac88177812d4962153e2f'
  data: '0x4f1ef2860000000000000000000000006c21b861edbdf3449898191c6a74ea78dce52bf100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: '0xe2517d3f00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000000'
  says: an account without DEFAULT_ADMIN_ROLE cannot upgrade
  for:
  - notes
- id: burn-permit
  selector: '0x6c21b861edbdf3449898191c6a74ea78dce52bf1'
  fn: burnFromWithPermit(address,uint256,bytes32,uint256,uint8,bytes32,bytes32)
  says: the logic has a role-gated burn that consumes a holder's permit
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-effa5bc6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: Test Coin proxy running unverified UUPS logic 0x6c21b861: permit ECDSA-only, approve open;
    supply 0; candidate on bytecode evidence. PQ-19 INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: contract-effa5bc6-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "a82a8bb956f0c0be841a0b8660a5c4d4a409cac71a4999585ea36549b2f188ef"
related: []
---

## What happens

Test Coin sets an allowance when a holder signs a permit with ECDSA, and checks that the recovered address is the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and a direct approve still works. The token has no supply at this block.

## Evidence

- A [permit](https://etherscan.io/address/0xeffa5bc667f05b9512fac88177812d4962153e2f) signed by the holder's key passes; one with a changed amount reverts naming another recovered signer.
- The [token code](https://etherscan.io/address/0x6c21b861edbdf3449898191c6a74ea78dce52bf1#code) has no ERC-1271 call, so a holder with real code is not asked another way.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot names the logic 0x6c21b861 (unverified, judged from its bytecode and from calls at the block). permit(owner, spender, value, deadline, v, r, s) reverts with ERC2612ExpiredSignature after the deadline, recovers the signer of the EIP-712 digest with ECDSA and reverts with ERC2612InvalidSigner unless it is the owner, then sets the allowance; a call at the block with a valid signature from a throwaway key returns, and the same signature with a changed amount reverts naming a random recovered address. The contract is not paused. burnFromWithPermit (selector 0x1a331dad) lets a burner role use a holder's permit before burning; it is role-gated and the holder can approve directly instead. Upgrades need DEFAULT_ADMIN_ROLE: upgradeToAndCall from 0x0ad77cff (granted the role at deployment, still holds it, nonce 0, no code) succeeds in a call; from another account it reverts with AccessControlUnauthorizedAccount. Total supply is 0, the proxy holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the logic code.
- Ruled out: a pause that closes permit: paused() is false at the block.
- Ruled out: unused address: the proxy is initialized (name Test Coin, roles granted at deployment), unlike its logic 0x6c21b861, which another row removed as not in use.
- Ruled out: a rated issue: no gas amount below the new price was seen and nobody holds a permit already acted on; a holder that does not migrate keeps permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
