---
id: tollanuniverseitems-f3df375e-sender-gas-limits
format: 2
title: Item claims sent with a tight gas limit fail once the signature check costs more
status: candidate
severity: LOW
justification: A sender's tight gas limit runs out when the signature check costs more; a higher limit fixes it.
category: breaks-at-activation
pattern: PQ-18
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
  whose: users
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of claim transactions under EIP-8151 wherever it is set, before activation.
evidence_level: onchain
checks:
- id: tx
  tx: '0x11a9bf62b3af4bc22202b0eb6da811f6c31f7de05550c5a16574b327df2cd308'
  to: '0xf3df375e58bc5e9afcc7892e02739f9eb3f1d250'
  ok: true
  says: a real claim sent to this contract succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sender
  code: '0xe29ca5344708e5ed872b6d895bdc0e90b2ee0ef7'
  is: empty
  says: the sender of tx 0x11a9bf62 is an account with no code
  for:
  - notes
- id: claimfn
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 224
  - 230
  has: function claim( bytes32[] calldata claimIds, uint256[] calldata tokenIds, uint256[] calldata amounts, uint256
    deadline, bytes calldata signature ) external {
  says: claim is open to any caller
  for:
  - what
- id: caller
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 238
  - 239
  has: CLAIM_TYPEHASH, _msgSender(),
  says: the signed claim names the caller, so each player sends its own claim
  for:
  - whose
- id: validate
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  line: 246
  has: _validateSignature(structHash, signature, CLAIM_SIGNER_ROLE);
  says: claim checks one signature against the claim signer role
  for:
  - evidence-1
  - what
- id: tryrecover
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 409
  - 412
  has: (address recovered, ECDSA.RecoverError err, ) = ECDSA.tryRecover( _hashTypedDataV4(structHash), signature
    );
  says: the signer is recovered with OpenZeppelin's ECDSA library
  for:
  - evidence-2
- id: role
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 413
  - 414
  has: if (err != ECDSA.RecoverError.NoError || !hasRole(signerRole, recovered)) revert InvalidSigner();
  says: the recovered address must hold the signer role, else the call reverts
  for:
  - what
- id: ecrecover
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the precompile with the built-in, which sets no gas amount
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0xf3df375e58bc5e9afcc7892e02739f9eb3f1d250'
  file: lib/openzeppelin-contracts/contracts/proxy/Proxy.sol
  line: 31
  has: let result := delegatecall(gas(), implementation, 0x00, calldatasize(), 0x00, 0x00)
  says: the proxy passes all remaining gas to the implementation
  for:
  - action
  - evidence-2
  - justification
- id: mintto
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  line: 253
  has: _mintBatch(_msgSender(), tokenIds, amounts, "");
  says: the claimed items are minted to the caller
  for:
  - what
  - whose
- id: useid
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 387
  - 388
  has: if ($.usedIds[id]) revert ClaimIdUsed(id); $.usedIds[id] = true;
  says: each claim id works once
  for:
  - notes
- id: deadline
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 400
  - 401
  has: if (deadline == 0) revert DeadlineRequired(); if (block.timestamp > deadline) revert SignatureExpired();
  says: a claim carries its own deadline; the contract stores no window
  for:
  - notes
- id: pauseguard
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC1155/extensions/ERC1155PausableUpgradeable.sol
  lines:
  - 36
  - 41
  has: ) internal virtual override whenNotPaused {
  says: every mint and transfer needs the contract not paused
  for:
  - what
- id: defined
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItemsView.sol
  line: 125
  has: _isItemDefined(ids[i]);
  says: a mint needs each item defined
  for:
  - notes
- id: capguard
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItemsView.sol
  lines:
  - 131
  - 132
  has: uint256 cap = $.amountCap[ids[i]]; if (cap != 0 && totalSupply(ids[i]) > cap) {
  says: a mint must stay within the item's cap; a cap of 0 is no cap
  for:
  - notes
- id: pausefns
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 102
  - 108
  has: function pause() external onlyOwner { _pause(); } function unpause() external onlyOwner { _unpause(); }
  says: only the owner pauses and unpauses
  for:
  - notes
- id: grant
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 62
  - 67
  has: function grantRole( bytes32 role, address account ) public override onlyOwner { _grantRole(role, account);
    }
  says: only the owner grants a role
  for:
  - notes
- id: revoke
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 69
  - 74
  has: function revokeRole( bytes32 role, address account ) public override onlyOwner { _revokeRole(role, account);
    }
  says: only the owner revokes a role
  for:
  - notes
- id: norenounce
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 80
  - 82
  has: function renounceOwnership() public view override onlyOwner { revert RenounceOwnershipDisabled(); }
  says: the owner cannot renounce
  for:
  - notes
- id: minter
  source: '0x196c463b51d9b02c5aadaedb1cca4be850ebb27d'
  file: src/TollanUniverseItems.sol
  lines:
  - 173
  - 177
  has: ) external onlyRole(MINTER_ROLE) {
  says: minting without a signature needs the minter role
  for:
  - notes
- id: paused
  call: '0xf3df375e58bc5e9afcc7892e02739f9eb3f1d250'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: hasrole
  call: '0xf3df375e58bc5e9afcc7892e02739f9eb3f1d250'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0ef29d234fa2d688cebdd72371a2fed0705633af97ae1707dc03d645587211cb'
  - '0x349c47aa45732c727cc792d40e8857ffa4dc16f2'
  is: true
  says: 0x349c47aa holds CLAIM_SIGNER_ROLE at the block
  for:
  - what
- id: signer
  code: '0x349c47aa45732c727cc792d40e8857ffa4dc16f2'
  is: empty
  says: that signer key is an account with no code
  for:
  - what
- id: owner
  call: '0xf3df375e58bc5e9afcc7892e02739f9eb3f1d250'
  fn: owner()(address)
  is: '0x449b94d779f86f7743d4c7fd82acd0c350cedd0b'
  says: the owner at the block, who alone pauses, unpauses and grants roles
  for:
  - notes
- id: cap22
  call: '0xf3df375e58bc5e9afcc7892e02739f9eb3f1d250'
  fn: getAmountCap(uint256)(uint256)
  args:
  - 22
  is: 0
  says: item 22, the item of tx 0x11a9bf62, has no cap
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
- who: r-f3df375e, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Tollan Universe items proxy: claim recovers one signer-role signature with all remaining gas; a real
    claim (0x11a9bf62) used 207,072 of its 209,883 gas, less room than the 3,100 a cold recovery adds under EIP-8151,
    and the path is live at the block (not paused, signer role held, no cap on the item). PQ-18 LOW, a candidate:
    the row''s dossier lists no replay, so the card rests on the transaction''s gas figures and asks for the replay
    runs. Fix: senders re-estimate their gas limit. No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tx 0x11a9bf62 used 207,072 of 209,883 gas, 2,811 spare against 3,100 more for a cold recovery; claim forwards all gas; stated live: not paused, role held; candidate with the replay asked for"
  claims: "82f3888ea8b2ce452daf254facb56fea6bb002a0587cfbf4751f3668ef73cc47"
related: [tollanuniverseitems-f3df375e-rotate-signer-before-migrating]
---

## What happens

Players mint game items with claim, which needs one signature from a key holding the claim signer role. The contract is not paused at the block and a signer key holds the role. A real claim used 207,072 of its 209,883 gas; its signature check costs up to 3,100 more under EIP-8151.

## Evidence

- [A real claim](https://etherscan.io/tx/0x11a9bf62b3af4bc22202b0eb6da811f6c31f7de05550c5a16574b327df2cd308) used 207,072 of its 209,883 gas, less room than EIP-8151 adds for its one signature check.
- [claim](https://etherscan.io/address/0x196c463b51d9b02c5aadaedb1cca4be850ebb27d#code) recovers the signer with whatever gas is left; the code sets no gas amount.

## Reviewer notes

### Mechanism

The proxy passes every call with all remaining gas (Proxy.sol line 31) to TollanUniverseItems. claim (0x8e6de61b, lines 224-255) is open to any caller: it checks the deadline, hashes the caller and the claim (lines 236-245), and _validateSignature (lines 404-415) recovers one signer with ECDSA.tryRecover (OpenZeppelin 5.5, ECDSA.sol line 190, the ecrecover built-in, no gas amount) and reverts unless it holds CLAIM_SIGNER_ROLE. It then marks each claim id used and mints to the caller (line 253); the mint needs the contract not paused, each item defined and under its cap. Tx 0x11a9bf62 called claim from 0xe29ca534, an account with no code, with a 209,883 gas limit and no access list, and used 207,072 (2,811 left) for five claim ids of item 22 under one signature. Under EIP-8151 the recovery of a cold signer costs 3,100 gas more, above that margin; the sender's limit decides. A reverted claim uses up no claim id, so the same signature can be sent again with a higher limit until its deadline. The owner 0x449b94d7 alone pauses, unpauses, grants and revokes roles (lines 62-108) and cannot renounce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only ecrecover in the source is the built-in at ECDSA.sol line 190, and the proxy delegates with gas().
- Ruled out: a closed or dormant path: at the block paused() is false, 0x349c47aa holds CLAIM_SIGNER_ROLE and has no code, item 22 has no cap, the owner is set; claim has no stored window and no per-sender counter.
- Ruled out: another signed step in tx 0x11a9bf62: a direct call from an account with no code, so the mint calls no receiver; claim makes one recovery; the source has no ERC-1271 path.
- Ruled out: who signed tx 0x11a9bf62: not recomputed; 0x349c47aa is the key the study's replay record names (a lead). The card says only that it holds the role.
- Ruled out: the signer's own migration notice: this address's rotate-signer-before-migrating row; not folded in.
- Ruled out: tx 0x72b2ef8a104693da0dedd24e7562574c45fe3cc9ba860710734f74bda6adafc3, which the implementation's removed row lists as failing under EIP-8151 alone: not cited, not read here.
- Ruled out: more gas fixes it: no replay shows it; it rests on the code passing all remaining gas to the recovery.

### Questions

- No replay of tx 0x11a9bf62b3af4bc22202b0eb6da811f6c31f7de05550c5a16574b327df2cd308 is in this row's dossier (the implementation's removed row lists it as failing under EIP-8151 alone). Please add its today, eip8151 and eip8151_more_gas runs so the card can show it fails as sent and succeeds with more gas, and give the extra gas it used.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
