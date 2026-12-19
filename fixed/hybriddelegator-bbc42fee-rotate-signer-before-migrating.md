---
id: hybriddelegator-bbc42fee-rotate-signer-before-migrating
format: 2
title: "Hybrid DeleGator accounts lock if their owner key takes real code unrotated"
status: confirmed
severity: "INFORMATIONAL"
justification: "Signatures verify against the stored owner or configured P-256 keys; only a signed operation changes them."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xbbc42feeb149e33c938ac99bd9ee4d8b6d14f8b7"
  name: "HybridDeleGator"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbbc42feeb149e33c938ac99bd9ee4d8b6d14f8b7#code
  proxy_of: "0x48dbe696a4d990079e039489ba2053b36e8ffec4"
  copies: 6
  family: "0xf1fe1f6dab609a33e1cb24a61b508b2d7edb42de69f8088f85c63bfbb64428a9"
  upgradeable: "yes"
  admin: "0x454a8f5261f68cdd352cca0b0d6e90588cb0fbe9"
value:
  usd: 35
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "funds-locked"
action: "Add a P-256 signer and remove the ECDSA owner through a signed operation before the owner account takes code."
evidence_level: "source"
checks:
- id: owner
  call: "0xbbc42feeb149e33c938ac99bd9ee4d8b6d14f8b7"
  fn: owner()(address)
  is: "0x454a8f5261f68cdd352cca0b0d6e90588cb0fbe9"
  says: the account trusts one owner key
  for: [what]
- id: recover
  source: "0x48dbe696a4d990079e039489ba2053b36e8ffec4"
  file: src/HybridDeleGator.sol
  lines: [369, 372]
  has: "function _isValidSignature(bytes32 _hash, bytes calldata _signature) internal view override returns (bytes4) {"
  says: the account accepts the stored owner key by ecrecover
  for: [what, evidence-1]
- id: p256
  source: "0x48dbe696a4d990079e039489ba2053b36e8ffec4"
  file: src/HybridDeleGator.sol
  lines: [25, 27]
  has: "* @dev The signers that control the DeleGator are EOA, raw P256 keys or WebAuthn P256 public keys."
  says: P-256 signers can act beside the owner key
  for: [justification, action]
- id: update
  source: "0x48dbe696a4d990079e039489ba2053b36e8ffec4"
  file: src/HybridDeleGator.sol
  line: 212
  has: "* @notice Updates all P256 signers and the owner of the contract"
  says: a signed operation replaces the signers
  for: [action, evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: redeem
  source: '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  file: src/DelegationManager.sol
  lines: [126, 133]
  has: function redeemDelegations( bytes[] calldata _permissionContexts, ModeCode[] calldata _modes, bytes[] calldata _executionCallDatas ) external whenNotPaused
  says: 'redeemDelegations is external, gated only by whenNotPaused: the holder can call it in its own transaction'
  for:
  - what
- id: delegate-caller
  source: '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  file: src/DelegationManager.sol
  lines: [155, 158]
  has: if (delegations_[0].delegate != msg.sender && delegations_[0].delegate != ANY_DELEGATE) { revert InvalidDelegate(); }
  says: 'the redeemer must be the first delegation''s delegate, so the holder redeems a delegation to itself'
  for:
  - what
- id: erc1271-check
  source: '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  file: src/DelegationManager.sol
  lines: [171, 180]
  has: bytes32 result_ = IERC1271(delegation_.delegator).isValidSignature(typedDataHash_, delegation_.signature);
  says: 'a contract delegator''s signature is checked by its own ERC-1271 isValidSignature, which recovers the
    owner, inside the holder''s transaction'
  for:
  - what
sources:
- who: "skylenet:T-01a25b90-7e03-75cb-81d4-1962b0139171"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
related: []
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the checks re-run at block 26590000 agree with the card and the header facts match the node"
  claims: "1d6737a3f7a0199749d71625a2592d6f11e7cf41fa0979a1651d11bc4c4dba96"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the holder redeems its own delegation: as the delegation''s delegate it sends redeemDelegations in its own transaction, the owner account''s code runs first in the frame and vouches for the operation signature, and the DelegationManager''s ERC-1271 check then recovers it; execute is a general call, so nothing else locks'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: I checked the three new DelegationManager source checks against the move. They back it: redeemDelegations is external behind whenNotPaused (redeem), so the holder calls it in its own transaction; the redeemer must be the first delegation's delegate (delegate-caller), so the holder redeems a delegation to itself; and a contract delegator's signature is checked by the account's own ERC-1271 inside that transaction (erc1271-check), whose body I read in the folder's verified source - a 65-byte signature must ECDSA-recover to the stored owner(). The holder is that owner, so its own frame's code runs first and vouches, and the amended text covers the lock; execute makes general calls, so nothing else locks. The other filed card is a different address, not a duplicate."
  claims: "9002bda0520b0d1c130ae4cbefa2367875d54dcb5dc3285cebded1ae563bc3b4"
---

## What happens

This account accepts its stored owner key or one of its configured P-256 signers, changed only by a signed operation. An owner key whose account takes real code stops verifying; with no P-256 signer configured, the account's funds lock. The holder can add a P-256 signer first.

## Evidence

- [The account](https://etherscan.io/address/0x48dbe696a4d990079e039489ba2053b36e8ffec4#code) verifies the stored owner key by ecrecover beside configured P-256 signers.
- [Signer changes](https://etherscan.io/address/0x48dbe696a4d990079e039489ba2053b36e8ffec4#code) run only through the account's own signed validation.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of HybridDeleGator, an ERC-7579 account. Its ERC-1271 check (DeleGatorCore.sol, line 290) accepts a signature that recovers to the stored owner() (HybridDeleGator.sol, line 372) or verifies against one of the configured P-256 signers. addSigner, removeSigner and updateAll (HybridDeleGator.sol, lines 144, 154, 212) run only through the account's own validation, so they need a working signer. The DelegationManager at 0xdb9b…47db3 (verified source) redeems a delegation in the redeemer's own transaction: redeemDelegations is external behind whenNotPaused (lines 126-133), the redeemer must be the first delegation's delegate (lines 155-158), and a contract delegator's signature is checked by its own ERC-1271 isValidSignature (lines 171-180), which recovers the stored owner (HybridDeleGator.sol line 372); the vouch set in the holder's frame covers it. Under EIP-8151 an owner key whose account has real code is not recovered; with no P-256 signer configured the account stops validating and its funds lock. The holder can add a P-256 signer first, which survives the owner key's migration.

### Checks

- Header facts at block 26,590,000; row 228 of the post-snapshot proxy rows (#524, task #559), family `0xf1fe1f6d`, 6 addresses of the sweep run this code.


### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #559).