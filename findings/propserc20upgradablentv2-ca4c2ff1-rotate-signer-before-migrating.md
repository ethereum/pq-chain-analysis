---
id: propserc20upgradablentv2-ca4c2ff1-rotate-signer-before-migrating
format: 2
title: Krap Egg's earning key must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Signed earning stops if the stored key's account takes real code; an admin can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca4c2ff1f20f3be07078cf5f37b9c90764aa0388'
  name: PropsERC20UpgradableNTV2
  label: Krap Egg
  code: verified
  code_url: https://etherscan.io/address/0x615f0be1a394d5bf42e11ebfbe47a6ffe4e36150#code
  proxy_of: '0x615f0be1a394d5bf42e11ebfbe47a6ffe4e36150'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa74703f64d121f4f01779749c5bb12ae6d01d0ca'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new key with setSignatureVerifier before the current signing key's account moves to real code.
evidence_level: source
checks:
- id: earn
  source: '0x615f0be1a394d5bf42e11ebfbe47a6ffe4e36150'
  file: contracts/modules/PropsERC20UpgradableNTV2.sol
  lines:
  - 311
  - 345
  has: revertOnInvalidMintSignature(_msgSender(), _item);
  says: earnWithSignature checks each voucher before crediting points
  for:
  - what
- id: notransfer
  source: '0x615f0be1a394d5bf42e11ebfbe47a6ffe4e36150'
  file: contracts/modules/PropsERC20UpgradableNTV2.sol
  lines:
  - 248
  - 256
  has: revert NonTransferable();
  says: the token cannot be transferred
  for:
  - what
- id: recover
  source: '0x615f0be1a394d5bf42e11ebfbe47a6ffe4e36150'
  file: contracts/modules/PropsERC20UpgradableNTV2.sol
  line: 273
  has: address recoveredAddress = ECDSAUpgradeable.recover(
  says: the voucher signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x615f0be1a394d5bf42e11ebfbe47a6ffe4e36150'
  file: contracts/modules/PropsERC20UpgradableNTV2.sol
  line: 287
  has: if (recoveredAddress != signatureVerifier) revert InvalidSignature();
  says: only the stored signatureVerifier is accepted
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x615f0be1a394d5bf42e11ebfbe47a6ffe4e36150'
  file: contracts/modules/PropsERC20UpgradableNTV2.sol
  lines:
  - 186
  - 191
  has: signatureVerifier = _address;
  says: setSignatureVerifier, gated by CONTRACT_ADMIN_ROLE or a role above it, replaces the key
  for:
  - action
  - evidence-2
  - justification
- id: verifier
  call: '0xca4c2ff1f20f3be07078cf5f37b9c90764aa0388'
  fn: signatureVerifier()(address)
  is: '0x09ea29f029d68b560350f1177548307ceef47c78'
  says: the stored signing key at the block
  for:
  - action
  - what
- id: signer-eoa
  code: '0x09ea29f029d68b560350f1177548307ceef47c78'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - what
- id: paused
  call: '0xca4c2ff1f20f3be07078cf5f37b9c90764aa0388'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - notes
- id: admin
  call: '0xca4c2ff1f20f3be07078cf5f37b9c90764aa0388'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x2ce8d04a9c35987429af538825cd2438cc5c5bb5dc427955f84daaa3ea105016'
  - '0'
  is: '0x8d1900608ece22ddd67d9e433bd015ee20a1daf6'
  says: a live account holds CONTRACT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: admin-live
  nonce: '0x8d1900608ece22ddd67d9e433bd015ee20a1daf6'
  min: 1
  says: the contract admin has sent transactions
  for:
  - justification
- id: owner
  call: '0xca4c2ff1f20f3be07078cf5f37b9c90764aa0388'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x0cc6ad9172131942acbbac3c6ce5885ca40a31ff'
  says: the owner Safe holds DEFAULT_ADMIN_ROLE, the role above CONTRACT_ADMIN_ROLE
  for:
  - evidence-2
- id: safe
  call: '0x0cc6ad9172131942acbbac3c6ce5885ca40a31ff'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe with threshold 2
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r76-ca4c2ff1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: pause does not guard earning; earnWithSignature has no whenNotPaused and credits claimedTokens
    directly. Say: ''Earning is open at the block: the key is set, and pausing the contract does not stop it.''
    (the card was edited after this answer)'
- who: reader-76, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; Krap Egg proxy credits points only for vouchers signed by the stored
    signatureVerifier; the admin (and owner Safe) can setSignatureVerifier. Reader corrected what-2 per the refuter''s
    one objection: earning has no pause check, so ''not paused'' is not why it is open. Added by reader-76 step
    5.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: earnWithSignature recovers and compares signatureVerifier, admin setter; state stated: open, no pause check"
  claims: "800279dcbf588d1fc5575d5bbcd7f3e41dc7a6b81f5144e4ef9d6b6c7b9a3ecc"
related: []
---

## What happens

Krap Egg credits non-transferable points to a user who presents a voucher signed by one stored key. Earning is open at the block: the key is set, and earning has no pause check. If that key's account takes real code, every voucher fails; an EIP-7702 delegation keeps working.

## Evidence

- The [verified code](https://etherscan.io/address/0x615f0be1a394d5bf42e11ebfbe47a6ffe4e36150#code) recovers each voucher with ECDSA and reverts unless it equals signatureVerifier.
- [setSignatureVerifier](https://etherscan.io/address/0x615f0be1a394d5bf42e11ebfbe47a6ffe4e36150#code) replaces the key; a contract admin, or the owner Safe above it, can call it.

## Reviewer notes

### Mechanism

The proxy runs PropsERC20UpgradableNTV2. earnWithSignature (lines 311-345, nonReentrant, no pause check) loops over cart items and calls revertOnInvalidMintSignature (lines 262-288): it checks expiry and the per-uid allocation, recovers keccak256(sender, uid, quantity, price, allocation, expirationTime) as an EIP-191 message with OpenZeppelin ECDSA recover, and reverts unless the result equals signatureVerifier. It then forwards any payment to the asset contract's receivingWallet and adds quantity to claimedTokens. setSignatureVerifier (lines 186-191) is guarded by minRole(CONTRACT_ADMIN_ROLE); _hasMinRole walks up the role tree, and CONTRACT_ADMIN_ROLE's admin is DEFAULT_ADMIN_ROLE (line 86). At the block CONTRACT_ADMIN_ROLE has one member, 0x8d19...daf6 (an account with no code and 1,610 transactions), and DEFAULT_ADMIN_ROLE has the owner 0x0cc6...31ff, a Safe with threshold 2 of 5 owners. signatureVerifier is 0x09ea...7c78, an account with no code that has never sent a transaction (an off-chain signing key). Under EIP-8151, if that account takes real code ecrecover returns nothing, OpenZeppelin recover reverts, and earnWithSignature fails for every voucher until an admin sets a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer with code: revertOnInvalidMintSignature only compares the ECDSA-recovered address (lines 273-287).
- Ruled out: A fixed gas amount: OpenZeppelin ECDSA uses Solidity's ecrecover, which forwards all gas (ECDSAUpgradeable line 152), so nothing fails with nobody migrating.
- Ruled out: An unused implementation: the row's address is the proxy itself, initialized with name Krap Egg and a set signatureVerifier; implementation 0x615f0be1... is not this row.
- Ruled out: A rated voucher finding: the admin can already void outstanding vouchers by replacing signatureVerifier without migrating, and users pay only when they redeem, so this stays a notice.
- Ruled out: A paused or closed path: paused() is false, and earnWithSignature has no pause check anyway; a contract admin can also credit points directly with mint and batchMint (lines 197-211), which needs no voucher.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
