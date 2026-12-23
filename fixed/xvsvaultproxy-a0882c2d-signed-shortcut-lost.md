---
id: xvsvaultproxy-a0882c2d-signed-shortcut-lost
format: 2
title: XVS Vault stakers whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: Only signed delegation stops for an account with real code; delegate() by a direct call keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0882c2d5df29233a092d2887a258c2b90e9b994'
  name: XVSVaultProxy
  project: venus
  code: verified
  code_url: https://etherscan.io/address/0x437042777255a1f25be60ed25c814dea6e43bc28#code
  proxy_of: '0x437042777255a1f25be60ed25c814dea6e43bc28'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd969e79406c35e80750aaae061d402aab9325714'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Delegate votes with a direct delegate() call, or a signature made before, prior to moving a staker's account
  to real code.
evidence_level: source
checks:
- id: impl
  storage: '0xa0882c2d5df29233a092d2887a258c2b90e9b994'
  slot: '0x2'
  is: '0x000000000000000000000000437042777255a1f25be60ed25c814dea6e43bc28'
  says: the proxy's implementation slot points to 0x43704277
  for:
  - proxy_of
  - upgradeable
  - what
- id: fallback
  source: '0xa0882c2d5df29233a092d2887a258c2b90e9b994'
  file: contracts/XVSVault/XVSVaultProxy.sol
  line: 135
  has: (bool success, ) = implementation.delegatecall(msg.data);
  says: the proxy runs the implementation's code for every other call
  for:
  - proxy_of
- id: setimpl
  source: '0xa0882c2d5df29233a092d2887a258c2b90e9b994'
  file: contracts/XVSVault/XVSVaultProxy.sol
  lines:
  - 38
  - 45
  has: pendingXVSVaultImplementation = newPendingImplementation;
  says: the admin can set a new pending implementation
  for:
  - upgradeable
- id: admin-slot
  storage: '0xa0882c2d5df29233a092d2887a258c2b90e9b994'
  slot: '0x0'
  is: '0x000000000000000000000000d969e79406c35e80750aaae061d402aab9325714'
  says: the admin is 0xd969e794, a live contract address
  for:
  - upgradeable
- id: team
  source: '0xa0882c2d5df29233a092d2887a258c2b90e9b994'
  file: contracts/XVSVault/XVSVaultProxy.sol
  line: 8
  has: '@author Venus'
  says: the verified source names Venus as its author
  for:
  - project
  - what
- id: bysig
  source: '0x437042777255a1f25be60ed25c814dea6e43bc28'
  file: contracts/XVSVault/XVSVault.sol
  lines:
  - 720
  - 738
  has: return _delegate(signatory, delegatee);
  says: delegateBySig delegates the votes of whoever the signature recovers to
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x437042777255a1f25be60ed25c814dea6e43bc28'
  file: contracts/XVSVault/XVSVault.sol
  line: 733
  has: address signatory = ECDSA.recover(digest, v, r, s);
  says: the signer is recovered with ECDSA, with no other scheme
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x437042777255a1f25be60ed25c814dea6e43bc28'
  file: contracts/XVSVault/XVSVault.sol
  lines:
  - 707
  - 709
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x437042777255a1f25be60ed25c814dea6e43bc28'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271
  for:
  - what
- id: no-1271-oz
  bytecode: '0x437042777255a1f25be60ed25c814dea6e43bc28'
  has: 0b135d3f
  absent: true
  says: nor through the shifted ERC-1271 selector
  for:
  - what
- id: deposit
  source: '0x437042777255a1f25be60ed25c814dea6e43bc28'
  file: contracts/XVSVault/XVSVault.sol
  line: 303
  has: pool.token.safeTransferFrom(msg.sender, address(this), _amount);
  says: stakers' deposits are held by the vault
  for:
  - whose
- id: xvs-held
  call: '0xd3cc9d8f3689b83c91b7b59cab4946b063eb894a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa0882c2d5df29233a092d2887a258c2b90e9b994'
  is: '74647871985563829980797'
  says: the vault holds about 74,647 XVS
  for:
  - whose
- id: not-paused
  call: '0xa0882c2d5df29233a092d2887a258c2b90e9b994'
  fn: vaultPaused()(bool)
  is: 'false'
  says: the vault is not paused at the block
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
- who: r-a0882c2d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Venus XVS Vault proxy (implementation 0x43704277): delegateBySig delegates for the ECDSA-recovered
    signer, with no ERC-1271 path; delegate() by direct call does the same. INFORMATIONAL PQ-19 migration notice.
    The vault is in use (about 74,647 XVS staked) and not paused; upgradeable through a timelock admin. The refuter
    noted the action''s wording means a signature sent before migrating. Author, refuter and card check agree; no
    corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig recovers the signatory with ECDSA.recover and delegates for it (XVSVault.sol:720-738); delegate() does the same for msg.sender (707-709); no 1626ba7e or 0b135d3f in the code"
  claims: "f55e64de18cf7a87b4e04778d8accbb553a70a446e0a7d2c7b7fa6851892a260"
related: []
---

## What happens

Venus's XVS Vault on Ethereum lets a staker delegate voting power with an ECDSA signature that anyone submits. A staker whose account takes real code loses that signed path; a direct delegate() call still works, and an EIP-7702 delegation keeps signing.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x437042777255a1f25be60ed25c814dea6e43bc28#code) recovers the signer with ECDSA and delegates for that address; delegate() does the same for the caller.

## Reviewer notes

### Mechanism

The proxy (XVSVaultProxy) delegates every unknown call to the address in storage slot 2, 0x43704277 at the block. In XVSVault.sol, delegateBySig (lines 720-738) builds an EIP-712 digest, recovers the signatory with ECDSA.recover (ecrecover; a zero result reverts), checks and bumps nonces[signatory] and the expiry, then calls _delegate(signatory, delegatee). delegate (lines 707-709) calls _delegate(msg.sender, delegatee) with no signature. Under EIP-8151 a signer with real code recovers nothing, so its signed delegation reverts; its direct call is unaffected. The vault is not paused at the block (isActive passes). The admin (a timelock, slot 0) can set a new implementation through _setPendingImplementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation's code holds neither 0x1626ba7e, nor 0x0b135d3f, nor 0x20c13b0b.
- Ruled out: other recoveries: delegateBySig is the only caller of ECDSA.recover in XVSVault.sol; deposits, withdrawals and claims take no signature.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all remaining gas.
- Ruled out: an unused address: the vault holds 74,647 XVS staked by users, its XVS pool was updated at block 26,430,110 and it is not paused.
- Ruled out: the implementation 0x43704277 on its own: it was removed as an implementation never used alone; this card is the proxy that runs it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
