---
id: cometwithextendedassetlist-207158a2-signed-shortcut-lost
format: 2
title: ciUSDCv3 depositors whose accounts take real code lose allowBySig
status: confirmed
severity: INFORMATIONAL
justification: A depositor whose account takes real code loses the signed path; the direct allow call keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x207158a267cbd2598bb3d611d8cbdee2709f2f8c'
  name: CometWithExtendedAssetList
  project: compound
  code: verified
  code_url: https://etherscan.io/address/0x9cbb90af4cd1861edd459024e805cf1008ba0741#code
  proxy_of: '0x9cbb90af4cd1861edd459024e805cf1008ba0741'
  copies: 1
  upgradeable: 'yes'
  admin: '0x362739f84ffe4e5f06395301617a90f62ee1f4cf'
value:
  usd: 38075210
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell depositors whose accounts take real code to set allowances with a direct allow call; an EIP-7702 delegation
  keeps the signed path.
evidence_level: source
checks:
- id: fallback
  source: '0x9cbb90af4cd1861edd459024e805cf1008ba0741'
  file: CometWithExtendedAssetList.sol
  lines:
  - 1540
  - 1544
  has: let result := delegatecall(gas(), delegate, 0, calldatasize(), 0, 0)
  says: the market's fallback runs its extension contract's code at the market's own storage
  for:
  - what
- id: ext-delegate
  call: '0x207158a267cbd2598bb3d611d8cbdee2709f2f8c'
  fn: extensionDelegate()(address)
  is: '0x0eb77e9afa9655118b14bfb6e72180e7d3b21ee2'
  says: the extension code the fallback runs lives at this extension contract
  for:
  - what
- id: allowsig
  source: '0x0eb77e9afa9655118b14bfb6e72180e7d3b21ee2'
  file: CometExt.sol
  lines:
  - 220
  - 223
  has: address signatory = ecrecover(digest, v, r, s);
  says: allowBySig recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: sigcmp
  source: '0x0eb77e9afa9655118b14bfb6e72180e7d3b21ee2'
  file: CometExt.sol
  lines:
  - 224
  - 228
  has: if (owner != signatory) revert BadSignatory();
  says: the recovered address must equal the owner named in the call, on the owner's next nonce
  for:
  - evidence-1
  - justification
  - what
- id: sig-pass
  call: '0x207158a267cbd2598bb3d611d8cbdee2709f2f8c'
  data: '0xbb24d994000000000000000000000000ddc520f922ad7e3557065473f585564d203d336c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b0a369cf0365ecde32aa5c58bbdb313174429805c2918dd5316ac72a6a2de28811fe30e31a290dd4a6f1ccb3342359f04a47de837c1ca2fb95ac93329bf843f7d'
  is: ''
  says: a call whose signature recovers to the named owner does not revert at the block
  for:
  - evidence-2
  - what
- id: sig-mismatch
  call: '0x207158a267cbd2598bb3d611d8cbdee2709f2f8c'
  data: '0xbb24d994000000000000000000000000ddc520f922ad7e3557065473f585564d203d336c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c19a8720f55b4b712a0018dfe0d83c81d9f1f6b8eb85e6b894903277c5b7ebdad308cb17af3f2cdfca4e08dcd9eb2624749836e9166bdb1db6937e9217ccbbd4f'
  reverts_with: '0x40622f2c'
  says: a signature that recovers to any other address reverts today (BadSignatory)
  for:
  - evidence-2
  - what
- id: allow-direct
  source: '0x0eb77e9afa9655118b14bfb6e72180e7d3b21ee2'
  file: CometExt.sol
  lines:
  - 184
  - 186
  has: allowInternal(msg.sender, manager, isAllowed_);
  says: the direct allow sets the same permission for the caller with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: allow-store
  source: '0x0eb77e9afa9655118b14bfb6e72180e7d3b21ee2'
  file: CometExt.sol
  lines:
  - 191
  - 194
  has: isAllowed[owner][manager] = isAllowed_;
  says: both paths write the stored permission flag that the market checks
  for:
  - evidence-3
- id: perm-gate
  source: '0x9cbb90af4cd1861edd459024e805cf1008ba0741'
  file: CometWithExtendedAssetList.sol
  lines:
  - 1176
  - 1178
  has: if (!hasPermission(src, operator)) revert Unauthorized();
  says: an allowed manager can withdraw the owner's collateral or base balance
  for:
  - what
- id: perm-gate-transfer
  source: '0x9cbb90af4cd1861edd459024e805cf1008ba0741'
  file: CometWithExtendedAssetList.sol
  lines:
  - 1046
  - 1048
  has: if (!hasPermission(src, operator)) revert Unauthorized();
  says: the same permission lets a manager transfer the owner's collateral or base balance
  for:
  - what
- id: no1271-ext
  bytecode: '0x0eb77e9afa9655118b14bfb6e72180e7d3b21ee2'
  has: 1626ba7e
  absent: true
  says: the extension code holds no ERC-1271 isValidSignature selector (a shifted build would count as present)
  for:
  - evidence-1
  - what
- id: no1271-ext-legacy
  bytecode: '0x0eb77e9afa9655118b14bfb6e72180e7d3b21ee2'
  has: 20c13b0b
  absent: true
  says: the extension code holds no legacy isValidSignature selector either
  for:
  - notes
- id: no1271-impl
  bytecode: '0x9cbb90af4cd1861edd459024e805cf1008ba0741'
  has: 1626ba7e
  absent: true
  says: the market's own code holds no ERC-1271 isValidSignature selector either
  for:
  - notes
- id: no1271-impl-legacy
  bytecode: '0x9cbb90af4cd1861edd459024e805cf1008ba0741'
  has: 20c13b0b
  absent: true
  says: the market's own code holds no legacy isValidSignature selector either
  for:
  - notes
- id: deposits-in
  source: '0x9cbb90af4cd1861edd459024e805cf1008ba0741'
  file: CometWithExtendedAssetList.sol
  lines:
  - 948
  - 949
  has: amount = doTransferIn(baseToken, from, amount);
  says: supplying base pulls the depositor's own tokens into the market
  for:
  - evidence-3
  - what
  - whose
- id: collateral-in
  source: '0x9cbb90af4cd1861edd459024e805cf1008ba0741'
  file: CometWithExtendedAssetList.sol
  lines:
  - 974
  - 991
  has: userCollateral[dst][asset].balance = dstCollateralNew;
  says: supplying collateral credits the depositor's own account in the market
  for:
  - what
  - whose
- id: supply-total
  call: '0x207158a267cbd2598bb3d611d8cbdee2709f2f8c'
  fn: totalSupply()(uint256)
  is: 21530634659777
  says: the market's total base-token balance outstanding, its depositors' positions
  for:
  - what
  - whose
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x207158a267cbd2598bb3d611d8cbdee2709f2f8c'
  is: 4582832978386
  says: the market's own balance of the base token
  for:
  - what
  - whose
- id: reserves
  call: '0x207158a267cbd2598bb3d611d8cbdee2709f2f8c'
  fn: getReserves()(int256)
  is: 56310500196
  says: the protocol's own reserves, far below the depositors' positions
  for:
  - what
  - whose
- id: name-onchain
  call: '0x207158a267cbd2598bb3d611d8cbdee2709f2f8c'
  fn: name()(string)
  is: Compound Institutional USDC
  says: the market's on-chain name
  for:
  - notes
- id: team
  source: '0x9cbb90af4cd1861edd459024e805cf1008ba0741'
  file: CometConfiguration.sol
  line: 6
  has: '@author Compound'
  says: the market's verified source names Compound as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-207158a2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-81, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ciUSDCv3, the Compound market with the extended asset list: the market proxy (TransparentUpgradeableProxy
    of the verified CometWithExtendedAssetList, 8,075,210 held across 5 priced tokens, whose users backed by the
    deposits, collateral, supply and reserves reads) delegatecalls the extension 0x0eb77e9a for every selector the
    main code lacks, and its allowBySig recovers the signer with plain ecrecover and requires it to equal the owner
    argument at the market''s own storage; no ERC-1271 selector (final, legacy, or the shifted OZ build) is in either
    contract. Live eth_calls at the block: a signature recovering to the named owner passes, one recovering elsewhere
    reverts BadSignatory(). The direct allow sets the same permission for the caller with no signature. A user whose
    account takes real code loses only the signed path, nothing is locked; an EIP-7702 delegation keeps it. A migration
    notice: PQ-19, INFORMATIONAL, liveness. The address already carries the confirmed PQ-1 card cometwithextendedassetlist-207158a2-allow-by-sig,
    the quantum-exposure side of the same function; this row is its EIP-8151 side. Refuter agreed on every part
    (10 source checks and live calls re-run); no corrections.'
- who: "reader-81"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: allowBySig runs at the market's own storage through the extension delegatecall, recovers the signer and requires it to equal the owner argument (live pass and BadSignatory revert at the block), no ERC-1271 selector exists in either contract, and the direct allow is the ungated path; the $38,075,210 held and whose users read from the tool's facts."
  claims: "1d806cf5bd5e2c5a4d93d32b1ee22d25e2ac9bdd06c6c2d702dcf3e336ffef7c"
related: [cometwithextendedassetlist-207158a2-allow-by-sig]
---

## What happens

This market holds depositors' collateral and base deposits. A user authorizes a manager to withdraw or transfer for them by a direct allow call or by an ECDSA signature (allowBySig). When the user's account takes real code, allowBySig stops; the direct call keeps working, so nothing is locked.

## Evidence

- [allowBySig](https://etherscan.io/address/0x0eb77e9afa9655118b14bfb6e72180e7d3b21ee2#code) recovers the signer and requires it to equal the owner argument; the extension code has no ERC-1271 check.
- [A call at the block](https://etherscan.io/address/0x207158a267cbd2598bb3d611d8cbdee2709f2f8c) whose signature recovers to another address reverts; one that recovers to the owner passes.
- [allow](https://etherscan.io/address/0x0eb77e9afa9655118b14bfb6e72180e7d3b21ee2#code) sets the same permission for the caller with no signature; supplying pulls depositors' tokens in.

## Reviewer notes

### Mechanism

The market proxy (a TransparentUpgradeableProxy) runs CometWithExtendedAssetList; its fallback (lines 1540-1548) delegatecalls the extension delegate for every selector the main code lacks, so the extension's code and the allowance state live at the market's own storage. allowBySig (the extension's lines 207-229) checks s and v, builds the EIP-712 digest from the market's on-chain name ("Compound Institutional USDC"), version "0", chain id and the market's address, recovers the signatory with ecrecover (line 223), requires it to equal the owner argument (line 225), consumes the owner's userNonce (226) and an unexpired signature (227), and sets isAllowed[owner][manager] (line 228). allow (lines 184-186) sets the same flag for msg.sender with no signature, and both write it through allowInternal (line 192). hasPermission (the core's line 91) gates withdrawFrom (line 1178) and transferFrom (line 1048) on that flag. Supplying pulls the depositor's tokens in (base at lines 948-949, collateral at 974-991). At the block the market holds about 21.53 million of base-token positions outstanding, a 4.58 million base-token balance and 56.3 thousand of protocol reserves, 38.1 million dollars across its priced tokens. The only recovery in the verified code of both contracts is line 223. A confirmed card on this same address (cometwithextendedassetlist-207158a2-allow-by-sig) covers the quantum-exposure side of the same function.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the extension's code holds neither the final isValidSignature selector nor the legacy one, and the market's own code holds neither either.
- Ruled out: a second signed path: the verified source of the market's implementation has no ecrecover and no other signed function, and the extension's only recovery is in allowBySig.
- Ruled out: a pause or owner switch on the signed path: allowBySig has no pause check and no admin; its guards are the nonce and the expiry only.
- Ruled out: an effect on accounts that only take an EIP-7702 delegation: the change still recovers a delegated account, so the signed path keeps working for them.
- Ruled out: the extension delegate as its own row: nothing calls it directly (its own row was removed for that); through the market's fallback it runs at the market's storage, so the card is here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: read again for #209: the market has run a new implementation, 0x17cf567a, since block 26,601,097. Its source is the same and only values fixed at deployment differ (the asset list); the extension that checks the signature is unchanged. The card stays as read at its block.
