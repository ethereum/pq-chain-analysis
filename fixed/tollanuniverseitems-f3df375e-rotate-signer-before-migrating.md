---
id: tollanuniverseitems-f3df375e-rotate-signer-before-migrating
format: 2
title: Item claims stop if a claim signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signer's account takes real code; the owner can give the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3df375e58bc5e9afcc7892e02739f9eb3f1d250'
  name: TollanUniverseItems
  code: verified
  code_url: https://etherscan.io/address/0x196c463b51d9b02c5aadaedb1cca4be850ebb27d#code
  proxy_of: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x09b72e36a8e6d23a0c589676fff9b1630c263062'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer roles to a new key and revoke the old one before moving a signer's account to real code.
evidence_level: source
checks:
- id: items
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  line: 15
  has: '@notice Upgradeable ERC1155 contract for Tollan in-game items.'
  says: the code is an ERC-1155 token of in-game items
  for:
  - what
- id: recover
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 409
  - 412
  has: (address recovered, ECDSA.RecoverError err, ) = ECDSA.tryRecover( _hashTypedDataV4(structHash), signature
    );
  says: _validateSignature recovers the signer of the EIP-712 hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role-test
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 413
  - 414
  has: if (err != ECDSA.RecoverError.NoError || !hasRole(signerRole, recovered)) revert InvalidSigner();
  says: the call reverts unless the recovered address holds the signer role; nothing else is asked
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin's ECDSA library recovers through the ecrecover built-in
  for:
  - evidence-1
  - what
- id: oz-version
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 2
  has: OpenZeppelin Contracts (last updated v5.5.0) (utils/cryptography/ECDSA.sol)
  says: the ECDSA library is OpenZeppelin 5.5; the contract does not use SignatureChecker
  for:
  - notes
- id: claim-sig
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  line: 246
  has: _validateSignature(structHash, signature, CLAIM_SIGNER_ROLE);
  says: claim needs a signature from a holder of CLAIM_SIGNER_ROLE
  for:
  - what
- id: batch-sig
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  line: 283
  has: _validateSignature(structHash, signature, CLAIM_BATCH_SIGNER_ROLE);
  says: claimBatch needs a signature from a holder of CLAIM_BATCH_SIGNER_ROLE
  for:
  - what
- id: exchange-sig
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  line: 326
  has: _validateSignature(structHash, signature, CLAIM_SIGNER_ROLE);
  says: exchange needs a signature from a holder of CLAIM_SIGNER_ROLE
  for:
  - what
- id: claim-mint
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  line: 253
  has: _mintBatch(_msgSender(), tokenIds, amounts, "");
  says: claim mints the signed items to the caller
  for:
  - what
- id: grant
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 62
  - 67
  has: function grantRole( bytes32 role, address account ) public override onlyOwner { _grantRole(role, account);
    }
  says: grantRole is owner-only and grants any role, the signer roles included
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 69
  - 74
  has: function revokeRole( bytes32 role, address account ) public override onlyOwner { _revokeRole(role, account);
    }
  says: revokeRole is owner-only and removes a role from an account
  for:
  - action
  - evidence-2
- id: grant-writes
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  lines:
  - 204
  - 207
  has: $._roles[role].hasRole[account] = true;
  says: _grantRole writes the flag that hasRole reads in the signature test
  for:
  - action
  - justification
  - what
- id: renounce-role
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  lines:
  - 177
  - 183
  has: _revokeRole(role, callerConfirmation);
  says: a role holder can drop its own role by calling renounceRole from its account
  for:
  - notes
- id: no-renounce
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 80
  - 82
  has: revert RenounceOwnershipDisabled();
  says: renounceOwnership reverts, so the owner cannot leave the contract without one
  for:
  - notes
- id: pause
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 102
  - 108
  has: function unpause() external onlyOwner {
  says: pause and unpause are owner-only
  for:
  - notes
- id: paused-guard
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC1155/extensions/ERC1155PausableUpgradeable.sol
  lines:
  - 36
  - 41
  has: ) internal virtual override whenNotPaused {
  says: every mint, burn and transfer reverts while the contract is paused
  for:
  - notes
- id: deadline
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 399
  - 402
  has: if (block.timestamp > deadline) revert SignatureExpired();
  says: a signed call needs a deadline that has not passed
  for:
  - notes
- id: used-id
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 385
  - 389
  has: if ($.usedIds[id]) revert ClaimIdUsed(id);
  says: each claim or exchange id works once
  for:
  - notes
- id: defined
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItemsView.sol
  line: 125
  has: _isItemDefined(ids[i]);
  says: a mint reverts for an item no editor has defined
  for:
  - notes
- id: cap
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItemsView.sol
  lines:
  - 131
  - 134
  has: if (cap != 0 && totalSupply(ids[i]) > cap) { revert AmountCapExceeded(values[i], cap); }
  says: a mint reverts when it takes an item past its cap; a cap of 0 means none
  for:
  - notes
- id: cap-setter
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 136
  - 143
  has: ) public onlyRole(EDITOR_ROLE) { _updateItem(tokenId, physicalId, metadataURI, amountCap); }
  says: an account with EDITOR_ROLE defines an item and sets its cap with updateItem
  for:
  - notes
- id: direct-mint
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 173
  - 180
  has: ) external onlyRole(MINTER_ROLE) {
  says: minting without a signature is for MINTER_ROLE, not for callers
  for:
  - notes
- id: no-init
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 36
  - 38
  has: _disableInitializers();
  says: the implementation disables its own initializers, so it is used through a proxy
  for:
  - notes
- id: proxy-admin
  source: '0xf3df375e58bc5e9afcc7892e02739f9eb3f1d250'
  file: lib/openzeppelin-contracts/contracts/proxy/transparent/TransparentUpgradeableProxy.sol
  lines:
  - 79
  - 83
  has: _admin = address(new ProxyAdmin(initialOwner));
  says: the proxy deploys its own ProxyAdmin and records it in the EIP-1967 admin slot
  for:
  - notes
- id: upgrade
  source: '0xf3df375e58bc5e9afcc7892e02739f9eb3f1d250'
  file: lib/openzeppelin-contracts/contracts/proxy/transparent/ProxyAdmin.sol
  lines:
  - 38
  - 44
  has: ') public payable virtual onlyOwner { proxy.upgradeToAndCall{value: msg.value}(implementation, data); }'
  says: the ProxyAdmin's owner replaces the proxy's code with upgradeAndCall
  for:
  - notes
- id: impl
  storage: '0xf3df375e58bc5e9afcc7892e02739f9eb3f1d250'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  says: the proxy's EIP-1967 implementation slot holds TollanUniverseItems at 0x196c…b27d
  for:
  - evidence-1
  - what
- id: admin-slot
  storage: '0xf3df375e58bc5e9afcc7892e02739f9eb3f1d250'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x09b72e36a8e6d23a0c589676fff9b1630c263062'
  says: the proxy's EIP-1967 admin slot holds its ProxyAdmin
  for:
  - notes
- id: admin-owner
  call: '0x09b72e36a8e6d23a0c589676fff9b1630c263062'
  fn: owner()(address)
  is: '0x0e7e99884c1422749ae895e357b010f995abd85e'
  says: the owner of the ProxyAdmin, who can replace the code
  for:
  - notes
- id: owner
  call: '0xf3df375e58bc5e9afcc7892e02739f9eb3f1d250'
  fn: owner()(address)
  is: '0x449b94d779f86f7743d4c7fd82acd0c350cedd0b'
  says: the owner at the block, the account that grants and revokes the signer roles
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x449b94d779f86f7743d4c7fd82acd0c350cedd0b'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
- id: not-paused
  call: '0xf3df375e58bc5e9afcc7892e02739f9eb3f1d250'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-3
- id: signer-role
  call: '0xf3df375e58bc5e9afcc7892e02739f9eb3f1d250'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0ef29d234fa2d688cebdd72371a2fed0705633af97ae1707dc03d645587211cb'
  - '0x349c47aa45732c727cc792d40e8857ffa4dc16f2'
  is: true
  says: 0x349c…16f2 holds CLAIM_SIGNER_ROLE at the block
  for:
  - evidence-3
- id: batch-role
  call: '0xf3df375e58bc5e9afcc7892e02739f9eb3f1d250'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x06e7fab931f88fc8800f86f6acfe0bbb5e4574c1dc607765bf71c1d32a95dc61'
  - '0x349c47aa45732c727cc792d40e8857ffa4dc16f2'
  is: true
  says: 0x349c…16f2 also holds CLAIM_BATCH_SIGNER_ROLE at the block
  for:
  - evidence-3
- id: signer-code
  code: '0x349c47aa45732c727cc792d40e8857ffa4dc16f2'
  is: empty
  says: the claim signer's account has no code, so an ECDSA key controls it
  for:
  - evidence-3
- id: no-1271
  bytecode: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  has: 1626ba7e
  absent: true
  says: the code that runs holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  has: 0b135d3f
  absent: true
  says: the code that runs holds no shifted form of the ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: claim-tx
  tx: '0x72b2ef8a104693da0dedd24e7562574c45fe3cc9ba860710734f74bda6adafc3'
  to: '0xf3df375e58bc5e9afcc7892e02739f9eb3f1d250'
  ok: true
  says: a transaction sent to this address at block 26,406,581 succeeded; its logs show a claim of item 24
  for:
  - evidence-3
- id: item-cap
  call: '0xf3df375e58bc5e9afcc7892e02739f9eb3f1d250'
  fn: getAmountCap(uint256)(uint256)
  args:
  - 24
  is: 0
  says: item 24, minted by the cited claim, has no supply cap at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f3df375e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''Nothing breaks unless a signer''s account takes real code'' is contradicted
    by the cited claim''s own gas figures (limit 121,835, used 119,718, 2,117 spare against 3,100 more for a cold
    recovery; all gas forwarded; not replayed). The card should say the signer role is stored and the owner can
    move it first, and that a sender''s tight gas limit is a separate issue (this address''s sender-gas-limits row);
    everything else holds (the card was edited after this answer)'
- who: reader-58, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Tollan Universe items proxy: claim, exchange and claimBatch mint only on an ECDSA signature from
    a key holding a signer role (no ERC-1271 path); the owner, a live account, grants and revokes the roles; not
    paused and the role is held at the block, so the path is live. PQ-17 INFORMATIONAL: the signer rotates before
    moving its account to real code. Correction by the reader: the refuter objected that the justification said
    nothing breaks unless a signer migrates, while a real claim here has a tight gas limit; the justification now
    says only that the signed path works until a signer''s account takes real code, and the gas limit is this address''s
    separate sender-gas-limits card. The refuter held every other part.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim, exchange and claimBatch accept only a signer-role key's ECDSA signature; the owner grants the role; no ERC-1271; stated live: not paused, role held by a key without code at the block"
  claims: "17b571e396c2449249b887d7115e9509a9b5ebf6aea99eb94e09530fa9f1214b"
related: [tollanuniverseitems-f3df375e-sender-gas-limits]
---

## What happens

Callers mint game items through claim, claimBatch and exchange, each with an ECDSA signature from a key that holds a signer role. If a signer's account takes real code, its signatures are refused; an EIP-7702 delegation keeps working. The owner can give the role to another key.

## Evidence

- [The code](https://etherscan.io/address/0x196c463b51d9b02c5aadaedb1cca4be850ebb27d#code) recovers each signer with ECDSA and reverts unless it holds a signer role; it never asks that account.
- grantRole and revokeRole are owner-only; the owner at the block is [0x449b…dd0b](https://etherscan.io/address/0x449b94d779f86f7743d4c7fd82acd0c350cedd0b), an account without code.
- The signed paths are live: the contract is not paused, and [0x349c…16f2](https://etherscan.io/address/0x349c47aa45732c727cc792d40e8857ffa4dc16f2), an account without code, holds both signer roles.

## Reviewer notes

### Mechanism

The address is an OpenZeppelin 5.5 TransparentUpgradeableProxy; the code that runs is TollanUniverseItems. claim (src/TollanUniverseItems.sol, lines 224-255) and exchange (301-341) hash the caller and the arguments under EIP-712 and call _validateSignature with CLAIM_SIGNER_ROLE; claimBatch (262-292) does so with CLAIM_BATCH_SIGNER_ROLE. _validateSignature (404-415) runs ECDSA.tryRecover (the ecrecover built-in) and reverts unless hasRole(signerRole, recovered); it has no ERC-1271 branch. Other guards: a deadline that is set and not passed (399-402), single-use ids (385-389), every item defined and under its cap (TollanUniverseItemsView.sol, 125 and 131-134; 0 means no cap), and the pause flag in every mint (ERC1155PausableUpgradeable.sol, line 41). grantRole and revokeRole (62-74) are onlyOwner and write the role, so the owner replaces a signer; a holder can also drop its own role with renounceRole. pause and unpause (102-108) are the owner's; an editor sets caps with updateItem (136-143). renounceOwnership reverts. At the block: the owner is 0x449b…dd0b, an account without code; the contract is not paused; 0x349c…16f2, an account without code, holds both signer roles. The ProxyAdmin 0x09b7…3062, owned by 0x0e7e…d85e, can replace the code with upgradeAndCall.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with real code: _validateSignature has only the role test, and neither 1626ba7e nor 0b135d3f is in the code that runs.
- Ruled out: a direct path for callers: mint and mintBatch (lines 173-192) need MINTER_ROLE, the operator's own mint; burn needs no signature and mints nothing.
- Ruled out: a path closed for good: the contract is not paused and the key holds both roles; the owner can unpause and grant roles, and renounceOwnership reverts.
- Ruled out: caps: item 24, minted by the cited claim, has no cap; the other items are listed only in ItemUpdated logs and were not enumerated.
- Ruled out: a signature checked later that another party relies on: a claim is bound to the caller and a deadline, and the signer can already void its signatures without migrating (renounceRole from its own account; the owner's revokeRole or pause). What a caller gave for a migration claim (claimBatch) is not visible in this code.
- Ruled out: something failing with nobody migrating: the recovery gets all the call's gas, no fixed amount. The implementation row's replay record lists two claims sent here (0x72b2ef8a… and 0x11a9bf62…) that fail under EIP-8151 alone; that is this address's sender-gas-limits row, and no replay is cited.
- Ruled out: the implementation on its own: it disables its initializers (line 37); its row was removed and this card is the proxy's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
