---
id: proxime-721-70d55731-rotate-signer-before-migrating
format: 2
title: Signed self-minting stops if the owner's signing account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can hand ownership to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70d557311cda17a3f099228e75e8e88d2b4d1086'
  name: Proxime_721
  code: verified
  code_url: https://etherscan.io/address/0x70d557311cda17a3f099228e75e8e88d2b4d1086#code
  copies: 2
  family: d9661b2187d9164ccd91aec78d1fb629
  admin: '0x385ac8063f2ea807e0a4f96d9090567647729edd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a new signing key with transferOwnership before moving the owner account to real code.
evidence_level: source
checks:
- id: mint
  source: '0x70d557311cda17a3f099228e75e8e88d2b4d1086'
  file: contracts/Proxime_721.sol
  lines:
  - 82
  - 93
  has: verifySign(_tokenURI, msg.sender, sign);
  says: mint is open to any caller and checks the owner's signature before minting
  for:
  - what
- id: recover
  source: '0x70d557311cda17a3f099228e75e8e88d2b4d1086'
  file: contracts/Proxime_721.sol
  lines:
  - 168
  - 181
  has: "owner ==\n                ecrecover("
  says: the recovered address must equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x70d557311cda17a3f099228e75e8e88d2b4d1086'
  file: contracts/Proxime_721.sol
  lines:
  - 58
  - 70
  has: owner = newOwner;
  says: transferOwnership, restricted to ADMIN_ROLE, replaces the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-role
  call: '0x70d557311cda17a3f099228e75e8e88d2b4d1086'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x385ac8063f2ea807e0a4f96d9090567647729edd'
  is: true
  says: the current owner holds ADMIN_ROLE, so it can call transferOwnership
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x70d557311cda17a3f099228e75e8e88d2b4d1086'
  fn: owner()(address)
  is: '0x385ac8063f2ea807e0a4f96d9090567647729edd'
  says: the stored owner whose signature mint requires
  for:
  - notes
- id: owner-eoa
  code: '0x385ac8063f2ea807e0a4f96d9090567647729edd'
  is: empty
  says: the owner account has no code at the block, so its signatures recover today
  for:
  - what
- id: owner-live
  nonce: '0x385ac8063f2ea807e0a4f96d9090567647729edd'
  is: 18
  says: the owner key has sent 18 transactions
  for:
  - notes
- id: supply
  call: '0x70d557311cda17a3f099228e75e8e88d2b4d1086'
  fn: totalSupply()(uint256)
  is: 1
  says: one token exists
  for:
  - what
- id: operator-mint
  source: '0x70d557311cda17a3f099228e75e8e88d2b4d1086'
  file: contracts/Proxime_721.sol
  lines:
  - 100
  - 116
  has: onlyRole(OPERATOR_ROLE)
  says: mintAndTransfer mints for the operator role with no signature check
  for:
  - what
- id: operator-addr
  call: '0x70d557311cda17a3f099228e75e8e88d2b4d1086'
  fn: operator()(address)
  is: '0x6744f62de641310477a14ef4d5d31118dd9dd127'
  says: the operator is the transfer contract 0x6744…d127
  for:
  - what
- id: operator-role
  call: '0x70d557311cda17a3f099228e75e8e88d2b4d1086'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x6744f62de641310477a14ef4d5d31118dd9dd127'
  is: true
  says: the operator holds OPERATOR_ROLE at the block
  for:
  - what
- id: operator-calls-mint
  bytecode: '0x6744f62de641310477a14ef4d5d31118dd9dd127'
  has: 394f54bf
  says: the operator's code holds the mintAndTransfer selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-70d55731, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: minting is not only by owner-signed message; the operator''s mintAndTransfer mints with
    no signature check here; the card should say signed self-minting stops and name the operator path; title: ''NFT
    minting stops'' overstates; it should say signed self-minting stops if the owner''s account moves to real code
    (the card was edited after this answer)'
- who: reader-112, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxime 721: mint accepts a user''s mint only with a message signed by the stored owner (ecrecover,
    no ERC-1271); the owner (no code, nonce 18, ADMIN_ROLE) can hand ownership to a new key with transferOwnership.
    Nothing breaks unless the owner moves to code: migration notice, LOW to INFORMATIONAL, PQ-17. Correction after
    the refuter: the title and What happens claimed all minting stops; the operator contract 0x6744…d127 (OPERATOR_ROLE,
    its code calls mintAndTransfer) mints without a signature, so the card now says signed self-minting stops and
    names the operator path, with four checks added.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; severity INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "07b402dd0d562a3310624cc1f093b0ea7b3409fb0edf2fea2586b43a84d99958"
related: []
---

## What happens

This NFT contract lets a user mint with a message signed by the stored owner, recovered with ECDSA; its operator mints without one. If the owner's account takes real code, its signatures stop matching and signed self-minting stops. The owner can hand ownership to a new key. One token exists.

## Evidence

- [verifySign](https://etherscan.io/address/0x70d557311cda17a3f099228e75e8e88d2b4d1086#code) requires the stored owner to equal the address ecrecover returns for the mint message.
- [transferOwnership](https://etherscan.io/address/0x70d557311cda17a3f099228e75e8e88d2b4d1086#code) lets the admin role, held by the current owner, set a new owner.

## Reviewer notes

### Mechanism

mint (lines 82-98) marks the signed nonce used and calls verifySign with the caller and token URI. verifySign (lines 160-183) hashes this contract, the caller, the URI and the nonce, wraps it in the Ethereum signed message prefix and requires owner == ecrecover(...). Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so every mint voucher fails. transferOwnership (lines 58-72), callable by ADMIN_ROLE, revokes the old owner's admin role, sets owner to the new address and grants it ADMIN_ROLE. At the block owner() is 0x385ac806..., an account with no code and nonce 18, which holds ADMIN_ROLE. mintAndTransfer (lines 100-116) mints without a signature but only for OPERATOR_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: verifySign compares only the ecrecover result with owner (lines 168-182).
- Ruled out: a rechecked signature (rated): a mint voucher is free to use and the owner can already void all outstanding vouchers by transferOwnership without migrating, so migrating adds nothing to what the owner can take back.
- Ruled out: a direct path: mintAndTransfer mints without a signature, but only for the OPERATOR_ROLE holder (line 105), held by the operator contract 0x6744…d127, whose code calls it; a user cannot mint by a direct call, and whether that operator path needs the owner's signature upstream is not checked.
- Ruled out: a gas fault: ecrecover is called through Solidity with all gas forwarded (line 170); no fixed gas amount.
- Ruled out: unused address: totalSupply() is 1, so the contract has minted; it is not an uninitialised implementation (not a proxy).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
