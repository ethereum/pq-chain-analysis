---
id: cometwithextendedassetlist-c3d688b6-signed-shortcut-lost
format: 2
title: cUSDCv3 users whose accounts take real code lose signed manager approval
status: confirmed
severity: INFORMATIONAL
justification: A user loses only the signed way, and only by moving its account to real code; the direct allow call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3d688b66703497daa19211eedff47f25384cdc3'
  name: CometWithExtendedAssetList
  code: verified
  code_url: https://etherscan.io/address/0x0b07565a8ef48170e15918b251ebd95109b23255#code
  proxy_of: '0x0b07565a8ef48170e15918b251ebd95109b23255'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1ec63b5883c3481134fd50d5daebc83ecd2e8779'
value:
  usd: 581753527
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users that allowBySig stops once their account takes real code; a direct allow call keeps working.
evidence_level: source
checks:
- id: symbol
  call: '0xc3d688b66703497daa19211eedff47f25384cdc3'
  fn: symbol()(string)
  is: cUSDCv3
  says: the market's token symbol is cUSDCv3
  for:
  - what
- id: delegate
  call: '0xc3d688b66703497daa19211eedff47f25384cdc3'
  fn: extensionDelegate()(address)
  is: '0xA70a0227028aD005F4Fc9376a82cd1462e3AAedC'
  says: the market's extension is 0xa70a0227
  for:
  - evidence-1
  - what
- id: fallback
  source: '0x0b07565a8ef48170e15918b251ebd95109b23255'
  file: contracts/CometWithExtendedAssetList.sol
  lines:
  - 1242
  - 1246
  has: delegatecall(gas(), delegate, 0, calldatasize(), 0, 0)
  says: calls the market does not define go to the extension by delegatecall
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa70a0227028ad005f4fc9376a82cd1462e3aaedc'
  file: contracts/CometExt.sol
  line: 201
  has: address signatory = ecrecover(digest, v, r, s);
  says: allowBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa70a0227028ad005f4fc9376a82cd1462e3aaedc'
  file: contracts/CometExt.sol
  lines:
  - 203
  - 206
  has: if (owner != signatory) revert BadSignatory();
  says: the recovered address must be the owner before the approval is set
  for:
  - evidence-1
  - justification
  - what
- id: allow
  source: '0xa70a0227028ad005f4fc9376a82cd1462e3aaedc'
  file: contracts/CometExt.sol
  lines:
  - 162
  - 163
  has: allowInternal(msg.sender, manager, isAllowed_);
  says: allow sets the caller's own manager approval with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permission
  source: '0x0b07565a8ef48170e15918b251ebd95109b23255'
  file: contracts/CometCore.sol
  line: 73
  has: return owner == manager || isAllowed[owner][manager];
  says: an allowed manager acts for the owner
  for:
  - what
- id: no-1271-ext
  bytecode: '0xa70a0227028ad005f4fc9376a82cd1462e3aaedc'
  has: 1626ba7e
  absent: true
  says: the extension holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy-ext
  bytecode: '0xa70a0227028ad005f4fc9376a82cd1462e3aaedc'
  has: 20c13b0b
  absent: true
  says: the extension holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-impl
  bytecode: '0x0b07565a8ef48170e15918b251ebd95109b23255'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: supply
  source: '0x0b07565a8ef48170e15918b251ebd95109b23255'
  file: contracts/CometWithExtendedAssetList.sol
  lines:
  - 708
  - 709
  has: return supplyInternal(msg.sender, msg.sender, msg.sender, asset, amount);
  says: users supply assets to the market and are credited for them
  for:
  - whose
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc3d688b66703497daa19211eedff47f25384cdc3'
  is: '43099839970741'
  says: the market holds the USDC its users supplied
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c3d688b6, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Compound cUSDCv3 market: allowBySig (CometExt lines 201-206, reached by the fallback) checks
    only ECDSA, no ERC-1271; direct allow stays open. Migration notice: INFORMATIONAL (PQ-19). Refuter agreed; whose
    (users) backed. The row''s note named a retired implementation; the card describes the one in use.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "51823352b21f464850d102c1c6ee1ac335d83028f1c51a5848d7f88f9d7467b7"
related: []
---

## What happens

The Compound III USDC market (cUSDCv3) lets a user name a manager over its balances with an ECDSA-signed allowBySig or with a direct allow call. A user whose account takes real code can no longer use allowBySig; an EIP-7702 delegation keeps working.

## Evidence

- [allowBySig](https://etherscan.io/address/0xa70a0227028ad005f4fc9376a82cd1462e3aaedc#code), reached through the market's extension, recovers the signer with ECDSA and requires it to be the owner; it never asks the account.
- [allow](https://etherscan.io/address/0xa70a0227028ad005f4fc9376a82cd1462e3aaedc#code) sets the caller's own manager approval without a signature.

## Reviewer notes

### Mechanism

The proxy runs CometWithExtendedAssetList; its fallback (lines 1242-1246) delegate-calls the immutable extensionDelegate, which reads 0xa70a0227 at the block. There, allowBySig (CometExt.sol, lines 185-207) recovers the signer with ecrecover (line 201), requires it to equal owner (line 203), checks nonce and expiry, then sets isAllowed[owner][manager]. hasPermission (CometCore.sol line 73) lets an allowed manager transfer or withdraw for the owner. allow (CometExt.sol lines 162-163) and approve set the caller's own flag with no signature. Under EIP-8151 the recovery returns no address for an account with real code, so allowBySig reverts for it; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the extension's or the implementation's code, and allowBySig has no other branch (lines 195-206).
- Ruled out: a rated issue: allowBySig sets only the signer's own approval at once; no other party holds a signature that is checked later, and the recovery gets all gas.
- Ruled out: not in use: the market holds 43,099,839.97 USDC of its users and has a nonzero cUSDCv3 supply at the block.
- Ruled out: wrong code: the row's note names a retired implementation 0xb5dcf271; at the block the proxy points at 0x0b07565a, whose extension 0xa70a0227 holds the allowBySig selector 0xbb24d994 and allow 0x110496e5.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
