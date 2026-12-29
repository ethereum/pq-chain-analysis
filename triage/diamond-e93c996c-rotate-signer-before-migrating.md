---
id: diamond-e93c996c-rotate-signer-before-migrating
format: 2
title: Custody container withdrawals stop if its key holders move to real code
status: candidate
severity: CRITICAL
justification: Clients' withdrawals need the custodian's keys, and only those keys with approvers can replace them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe93c996c408888b2bca4be78ca38d6dc87d37c63'
  name:
  project: prometheum
  code: bytecode
  code_url: https://etherscan.io/address/0xe93c996c408888b2bca4be78ca38d6dc87d37c63#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Add a replacement with addCASTLKey or addApprovalKey, and retire the old key, before any key's account moves
  to real code.
evidence_level: bytecode
checks:
- id: team
  source: '0xe93c996c408888b2bca4be78ca38d6dc87d37c63'
  file: src/Diamond.sol
  line: 10
  has: /// @author Prometheum Inc.
  says: the verified source names Prometheum Inc. as its author
  for:
  - project
  - what
- id: route-withdraw
  call: '0xe93c996c408888b2bca4be78ca38d6dc87d37c63'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xfb3148c6'
  is: '0x1e6d92e7133e04544575e37005b112033573b7b0'
  says: withdraw runs in the CustodyWalletUnrestrictedFacet code
  for:
  - evidence-1
  - what
- id: recover
  source: '0x1e6d92e7133e04544575e37005b112033573b7b0'
  file: src/libraries/VerifySignatureUtil.sol
  line: 35
  has: return ECDSA.recover(messageHash, signature);
  says: every signature is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: castl-withdraw
  source: '0x1e6d92e7133e04544575e37005b112033573b7b0'
  file: src/facets/CustodyWalletFacet.sol
  line: 400
  has: if (s.castlKeys[castlKey] != IKeyManagement.KeyStatus.Enabled) revert InvalidCASTLSig();
  says: withdraw requires the recovered CASTL key to be enabled
  for:
  - evidence-1
  - justification
  - what
- id: approvers-count
  source: '0x1e6d92e7133e04544575e37005b112033573b7b0'
  file: src/facets/CustodyWalletFacet.sol
  line: 376
  has: if (approvalSignatures.length < 3 || approvalSignatures.length > 5) revert InvalidSigAmount();
  says: withdraw needs three to five approver signatures
  for:
  - what
- id: approvers-withdraw
  source: '0x1e6d92e7133e04544575e37005b112033573b7b0'
  file: src/facets/CustodyWalletFacet.sol
  lines:
  - 422
  - 428
  has: KeyMgmtUtil.verifyApprovalAddress(
  says: each recovered approver key must belong to its enabled user
  for:
  - evidence-1
  - what
- id: payout
  source: '0x1e6d92e7133e04544575e37005b112033573b7b0'
  file: src/facets/CustodyWalletFacet.sol
  lines:
  - 437
  - 444
  has: bool sent = IERC20(dasAddress).transfer(to, amount);
  says: withdraw then sends the ETH or token
  for:
  - what
- id: add-castl
  source: '0xe72898204af461af5ee3ab0dd94cc069e4cc79ac'
  file: src/facets/KeyManagementOthersFacet.sol
  lines:
  - 216
  - 251
  has: s.castlKeys[keyAddress] = KeyStatus.Enabled;
  says: addCASTLKey enables a new CASTL key
  for:
  - action
  - evidence-2
  - justification
- id: expire-castl
  source: '0xe72898204af461af5ee3ab0dd94cc069e4cc79ac'
  file: src/facets/KeyManagementOthersFacet.sol
  lines:
  - 254
  - 314
  has: s.castlKeys[keyAddress] = KeyStatus.Expired;
  says: expireCASTLKey retires a CASTL key
  for:
  - action
  - evidence-2
- id: add-approver
  source: '0x5522a42eec4291617e299e466dfb6f14e0b8870d'
  file: src/facets/KeyManagementInitFacet.sol
  line: 230
  has: s.complianceUserKeys[userId].approvalKeys.push(keyAddress);
  says: addApprovalKey adds an approval key to a user
  for:
  - action
  - evidence-2
  - justification
- id: route-add-castl
  call: '0xe93c996c408888b2bca4be78ca38d6dc87d37c63'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x4f6f35da'
  is: '0xe72898204af461af5ee3ab0dd94cc069e4cc79ac'
  says: addCASTLKey is installed on this container
  for:
  - action
  - evidence-2
- id: route-expire-castl
  call: '0xe93c996c408888b2bca4be78ca38d6dc87d37c63'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x337dd589'
  is: '0xe72898204af461af5ee3ab0dd94cc069e4cc79ac'
  says: expireCASTLKey is installed on this container
  for:
  - action
  - evidence-2
- id: route-add-approver
  call: '0xe93c996c408888b2bca4be78ca38d6dc87d37c63'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xe96365bf'
  is: '0x5522a42eec4291617e299e466dfb6f14e0b8870d'
  says: addApprovalKey is installed on this container
  for:
  - action
  - evidence-2
- id: state
  call: '0xe93c996c408888b2bca4be78ca38d6dc87d37c63'
  fn: getGlobalState()(uint8)
  is: 2
  says: the container is in state ActiveNormal, where withdraw runs
  for:
  - what
- id: castl-count
  call: '0xe93c996c408888b2bca4be78ca38d6dc87d37c63'
  fn: getTotalActiveCASTLKeys()(uint8)
  is: 5
  says: 5 CASTL keys are active
  for:
  - what
- id: users-count
  call: '0xe93c996c408888b2bca4be78ca38d6dc87d37c63'
  fn: getTotalActiveUsers()(uint256)
  is: 6
  says: 6 approvers are active
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe93c996c408888b2bca4be78ca38d6dc87d37c63'
  is: 0
  says: the container holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-e93c996c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Prometheum COWS container diamond (verified facets): withdraw needs ECDSA signatures from an enabled
    CASTL key and 3 to 5 approvers (ecrecover only); the installed facets addCASTLKey, expireCASTLKey and addApprovalKey
    can replace keys in state ActiveNormal, so the old fixed-signer claim was wrong: moved to rotate-signer-before-migrating.
    5 CASTL keys, no code. Holds /bin/bash; whose not established. PQ-17, INFORMATIONAL. Refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Prometheum COWS container diamond (verified facets): withdraw needs ECDSA signatures from an enabled CASTL key and 3 to 5 approvers (ecrecover only); the installed facets addCASTLKey, expireCASTLKe..."
  claims: "0bff65d904beaf6d57ed25b7208290110ff3d61d99e263abda00a1ff6f5b5f3d"
related: []
---

## What happens

This Prometheum custody container pays out only with ECDSA signatures from an enabled CASTL key and three to five approvers' keys. A key whose account moves to real code stops counting; an EIP-7702 delegation keeps working. It is active, with 5 CASTL keys and 6 approvers, and holds no ETH.

## Evidence

- [withdraw](https://etherscan.io/address/0x1e6d92e7133e04544575e37005b112033573b7b0#code) recovers the CASTL and approver signatures with ECDSA and checks them against stored keys.
- [addCASTLKey and expireCASTLKey](https://etherscan.io/address/0xe72898204af461af5ee3ab0dd94cc069e4cc79ac#code) and [addApprovalKey](https://etherscan.io/address/0x5522a42eec4291617e299e466dfb6f14e0b8870d#code) replace keys.

## Reviewer notes

### Mechanism

The container is a diamond whose fallback delegates each selector to a facet fixed at deployment. withdraw routes to CustodyWalletUnrestrictedFacet: it requires the ActiveNormal state, recovers the CASTL signature with OpenZeppelin ECDSA.recover over an Ethereum signed message and requires castlKeys[recovered] to be Enabled, then recovers three to five approver signatures and requires each to be an approval key of its enabled, unblocked user (KeyMgmtUtil.verifyApprovalAddress), then transfers ETH or the token. The keys are stored: addCASTLKey and expireCASTLKey (KeyManagementOthersFacet) enable or expire a CASTL key with a CASTL signature and three to five approvers; addApprovalKey and removeApprovalKey (KeyManagementInitFacet) change a user's approval keys the same way. So any key can be replaced before its holder moves to real code. ECDSA.recover uses the ecrecover builtin, which forwards all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for keys with real code: VerifySignatureUtil.verifySignature calls only ECDSA.recover (line 35 of the library).
- Ruled out: a fixed signer: the CASTL and approver keys are storage mappings that addCASTLKey, expireCASTLKey, addApprovalKey and removeApprovalKey change; the root issue is a stored key that functions replace, not a fixed one.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, which calls the ecrecover builtin with all gas.
- Ruled out: a direct path without signatures: withdraw has no owner or caller check that bypasses the CASTL and approver signatures (lines 337-447).

### Questions

- What does the container hold besides ETH (none at the block), and whose is it? The rating assumes clients' assets, with no facet that replaces the keys without the CASTL key's signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: back from fixed/ (#6053): its setter needs the current signer's own signature.
- 2026-12-28: re-read: INFORMATIONAL to CRITICAL: only the custodian's and approvers' own signatures replace the CASTL keys, and clients lose withdrawals.
- 2026-12-28: code set to bytecode: the explorer shows a Similar Match only.
