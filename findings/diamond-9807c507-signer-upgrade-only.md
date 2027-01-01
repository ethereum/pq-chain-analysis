---
id: diamond-9807c507-signer-upgrade-only
format: 2
title: Launchpad's early-buy signer must not move to real code if sales reopen
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the early purchase and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9807c507ee35d9796c4e2feac46556baada06a5e'
  name: Diamond
  project: tokenfi
  code: verified
  code_url: https://etherscan.io/address/0x9807c507ee35d9796c4e2feac46556baada06a5e#code
  copies: 40
  family: '0x78cd7dc637c9f7b7033a108f56cb9097c214572153a6bb7456290302830fffe9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep any signer restored to the factory off real code, or replace it through the factory's admins before
  it moves.
evidence_level: source
checks:
- id: recover
  source: '0xd8dfc44ba84940f7b09a4a7e058ebc4b8912c13e'
  file: contracts/launchpad/facets/LaunchPadProjectFacet.sol
  lines:
  - 109
  - 110
  has: require(signer == recoveredSigner
  says: the recovered address must equal the factory's signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xd8dfc44ba84940f7b09a4a7e058ebc4b8912c13e'
  file: contracts/launchpad/facets/LaunchPadProjectFacet.sol
  line: 260
  has: return ecrecover(message, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - notes
- id: signer-from-factory
  source: '0xd8dfc44ba84940f7b09a4a7e058ebc4b8912c13e'
  file: contracts/launchpad/facets/LaunchPadProjectFacet.sol
  line: 107
  has: address signer = ILaunchPadQuerier(ds.launchPadFactory).getSignerAddress();
  says: the signer is read from the factory on every check
  for:
  - evidence-1
  - justification
  - what
- id: sc-path
  source: '0xd8dfc44ba84940f7b09a4a7e058ebc4b8912c13e'
  file: contracts/launchpad/facets/LaunchPadProjectFacet.sol
  lines:
  - 61
  - 72
  has: checkSignature(msg.sender, input.tier, input.nonce, input.deadline, input.signature);
  says: buyTokensWithSupercharger checks the signature before recording the purchase
  for:
  - what
- id: window
  source: '0xd8dfc44ba84940f7b09a4a7e058ebc4b8912c13e'
  file: contracts/launchpad/facets/LaunchPadProjectFacet.sol
  lines:
  - 463
  - 473
  has: block.timestamp <= ds.launchPadInfo.startTimestamp.add(ds.launchPadInfo.duration)
  says: a signed buy needs the sale window to be open
  for:
  - what
- id: team
  source: '0xd8dfc44ba84940f7b09a4a7e058ebc4b8912c13e'
  file: contracts/launchpad/libraries/LaunchPadProjectStorage.sol
  line: 10
  has: tokenfi.launchpad.project.diamond.storage
  says: the verified source names TokenFi in its storage namespace
  for:
  - project
- id: routed
  call: '0x9807c507ee35d9796c4e2feac46556baada06a5e'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xae0a4e50'
  is: '0xd8dfc44ba84940f7b09a4a7e058ebc4b8912c13e'
  says: this diamond routes checkSignature to LaunchPadProjectFacet
  for:
  - notes
- id: factory
  call: '0x9807c507ee35d9796c4e2feac46556baada06a5e'
  fn: getLaunchPadAddress()(address)
  is: '0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8'
  says: the factory this diamond asks is 0xb8d87015
  for:
  - what
- id: start
  storage: '0x9807c507ee35d9796c4e2feac46556baada06a5e'
  slot: '0x5a29ad1a506b05f07cbe93f911ce91f34d9eb37681b56d5c73cdc5801be5a8b9'
  is: 1713841800
  says: the sale started at 1713841800 (2024-04-23)
  for:
  - what
- id: duration
  storage: '0x9807c507ee35d9796c4e2feac46556baada06a5e'
  slot: '0x5a29ad1a506b05f07cbe93f911ce91f34d9eb37681b56d5c73cdc5801be5a8ba'
  is: 1200
  says: the sale lasted 1,200 seconds, so it ended on 2024-04-23
  for:
  - what
- id: supercharger
  call: '0x9807c507ee35d9796c4e2feac46556baada06a5e'
  fn: isSuperchargerEnabled()(bool)
  is: true
  says: the early-buy feature is enabled
  for:
  - notes
- id: not-paused
  call: '0x9807c507ee35d9796c4e2feac46556baada06a5e'
  fn: paused()(bool)
  is: false
  says: the launchpad is not paused
  for:
  - notes
- id: factory-no-signer
  call: '0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8'
  fn: getSignerAddress()(address)
  reverts_with: 'Diamond: Function does not exist'
  says: the factory has no getSignerAddress at the block
  for:
  - evidence-2
  - justification
  - what
- id: checksig-reverts
  call: '0x9807c507ee35d9796c4e2feac46556baada06a5e'
  fn: checkSignature(address,uint256,uint256,uint256,bytes)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 0
  - 1
  - 0x
  reverts_with: 'Diamond: Function does not exist'
  says: checkSignature reverts at the factory call, before the recovery
  for:
  - evidence-2
  - what
- id: tier-reverts
  call: '0x9807c507ee35d9796c4e2feac46556baada06a5e'
  fn: getCurrentTier()(uint256)
  reverts_with: 'Diamond: Function does not exist'
  says: getCurrentTier, which the signed buy evaluates first, reverts too
  for:
  - what
- id: owner-factory
  storage: '0x9807c507ee35d9796c4e2feac46556baada06a5e'
  slot: '0xc8fcad8db84d3cc18b4c41d551ea0ee66dd599cde068d998e57d5e09332c1320'
  is: '0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8'
  says: the diamond's contract owner, who may cut facets, is the factory
  for:
  - what
- id: cut-owner
  source: '0xe2e237da290076922067123b7823986005ab6f76'
  file: contracts/common/diamonds/facets/DiamondCutFacet.sol
  lines:
  - 22
  - 23
  has: LibDiamond.enforceIsContractOwner();
  says: this diamond's diamondCut is open to its contract owner
  for:
  - what
- id: factory-cut
  source: '0x52c48588b57cc89969df052a01e3e17e8701828b'
  file: contracts/common/diamonds/facets/DiamondCutAdminFacet.sol
  lines:
  - 21
  - 26
  has: _hasRole(DEFAULT_ADMIN_ROLE, msg.sender)
  says: the factory's diamondCut, which can run any init call, is open to its admin role
  for:
  - action
  - justification
  - what
- id: factory-cut-routed
  call: '0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x1f931c1c'
  is: '0x52c48588b57cc89969df052a01e3e17e8701828b'
  says: the factory routes diamondCut to DiamondCutAdminFacet
  for:
  - notes
- id: admins-count
  call: '0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 4
  says: four accounts hold the factory's admin role
  for:
  - action
  - justification
- id: admin-0
  call: '0x2b9d5c7f2ead1a221d771fb6bb5e35df04d60ab0'
  fn: getThreshold()(uint256)
  is: 3
  says: admin 0x2b9d5c7f is a multisig needing three signatures
  for:
  - action
- id: admin-0-role
  call: '0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x2b9d5c7f2ead1a221d771fb6bb5e35df04d60ab0'
  says: first admin
  for:
  - notes
- id: admin-1-role
  call: '0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 1
  is: '0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8'
  says: 'second admin: the factory itself'
  for:
  - notes
- id: admin-2-role
  call: '0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 2
  is: '0xf5d492ffbec47db69333a6812bec227b6f670a86'
  says: third admin
  for:
  - notes
- id: admin-3-role
  call: '0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 3
  is: '0x39d2babdfa64557e151f2a0ca2e1067ff88718cf'
  says: fourth admin
  for:
  - notes
- id: admin-2
  call: '0xf5d492ffbec47db69333a6812bec227b6f670a86'
  fn: getThreshold()(uint256)
  is: 3
  says: admin 0xf5d492ff is a multisig needing three signatures
  for:
  - action
- id: admin-3
  call: '0x39d2babdfa64557e151f2a0ca2e1067ff88718cf'
  fn: getThreshold()(uint256)
  is: 3
  says: admin 0x39d2babd is a multisig needing three signatures
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9807c507ee35d9796c4e2feac46556baada06a5e'
  is: 0
  says: the diamond holds no ETH
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9807c507ee35d9796c4e2feac46556baada06a5e'
  is: 10000
  says: the diamond holds 0.01 of its payment token
  for:
  - notes
- id: copy-1
  call: '0xd68d705babe585d8ce88db76c4819afaa34bd9ec'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xae0a4e50'
  is: '0xd8dfc44ba84940f7b09a4a7e058ebc4b8912c13e'
  says: diamond 0xd68d705b runs the same checkSignature facet
  for:
  - notes
- id: copy-2
  call: '0xf831d9a37fd0a2005a2a8d56b8c5094171359475'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xae0a4e50'
  is: '0xd8dfc44ba84940f7b09a4a7e058ebc4b8912c13e'
  says: diamond 0xf831d9a3 runs the same checkSignature facet
  for:
  - notes
- id: copy-3
  call: '0xf44cc40ee66340dff779f6f9b6e99d61b133c9ff'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xae0a4e50'
  is: '0xd8dfc44ba84940f7b09a4a7e058ebc4b8912c13e'
  says: diamond 0xf44cc40e runs the same checkSignature facet
  for:
  - notes
- id: copy-1-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd68d705babe585d8ce88db76c4819afaa34bd9ec'
  is: 0
  says: copy 0xd68d705b holds no ETH
  for:
  - notes
- id: copy-2-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf831d9a37fd0a2005a2a8d56b8c5094171359475'
  is: 0
  says: copy 0xf831d9a3 holds no ETH
  for:
  - notes
- id: copy-3-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf44cc40ee66340dff779f6f9b6e99d61b133c9ff'
  is: 0
  says: copy 0xf44cc40e holds no ETH
  for:
  - notes
- id: "who-sends"
  source: "0xd8dfc44ba84940f7b09a4a7e058ebc4b8912c13e"
  file: "contracts/launchpad/facets/LaunchPadProjectFacet.sol"
  line: 72
  has: "checkSignature(msg.sender, input.tier, input.nonce, input.deadline, input.signature);"
  says: "buyTokensWithSupercharger acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9807c507, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signer-upgrade-only (PQ-17 INFORMATIONAL): launchpad diamond''s early buys take the signer
    from its factory, which has no getSignerAddress; dormant (sale ended 2024-04), reopened only by upgrade. Refuter
    agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signer check, the fix path, the dormancy stated and the rating rest on passing checks of the code and the node at the block."
  claims: "f60827964db9bc83ab843812912d699f8c8432b38b621810d3510636c5f2d4c7"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sale ended in April 2024 and the factory has no signer getter, so the path is shut; reopening needs two upgrades by its admins; no funds behind it; 36 checks ok."
  claims: "94269df8c92c7a3e914267f2a7794b268b267652f8aae062c4fa6dd34e19caaa"
related: []
---

## What happens

Early buys need a signature that recovers, by ECDSA, to a signer the launchpad asks its factory for. Shut today: the sale ended in April 2024 and the factory gives no signer, so signed buys revert. If restored, a signer whose account takes real code stops counting. Buyers cannot make it vouch.

## Evidence

- [checkSignature](https://etherscan.io/address/0xd8dfc44ba84940f7b09a4a7e058ebc4b8912c13e#code) asks the factory for the signer and requires the ECDSA-recovered address to match it.
- The [factory](https://etherscan.io/address/0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8) no longer has a getSignerAddress function, so the check reverts before any recovery.

## Reviewer notes

### Mechanism

The diamond delegates to LaunchPadProjectFacet. buyTokensWithSupercharger (lines 61-72) runs whenNotPaused (paused() false), whenSaleInProgress(getCurrentTier()), onlySupercharger (enabled), a deadline, a nonce, then checkSignature (lines 105-111): it calls getSignerAddress() on the factory stored in the diamond, recovers the signer of (wallet, tier, nonce, deadline) with ecrecover (line 260) and requires equality. At the block the factory diamond has no facet for getSignerAddress or getSuperChargerHeadstarts, so getCurrentTier and checkSignature both revert with 'Diamond: Function does not exist'. The sale window (start 1713841800, duration 1200 s) closed on 2024-04-23. Reopening needs two upgrades: a facet on the factory that returns a signer, and a cut on this diamond (whose owner is the factory) that moves the sale window. The factory's diamondCut is open to its DEFAULT_ADMIN_ROLE, held by four accounts: three multisig wallets with threshold 3 and the factory itself. Amended text: buyers need the key's signature and lose the early purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: checkSignature has none (lines 105-111, recoverSigner 249-261).
- Ruled out: a closed-for-good path: the factory's admins (three multisig wallets with threshold 3) can cut facets into the factory, and through it into this diamond, so the path is dormant, not closed.
- Ruled out: a setter for the signer at the block: the factory answers no getSignerAddress, so the signer can return only through a diamond cut, hence the upgrade-only root issue rather than a rotatable stored signer.
- Ruled out: holdings: 0 ETH and 0.01 USDT (one buyer's payment); other tokens were not enumerated, so the card does not say it holds nothing.
- Ruled out: copies: diamonds 0xd68d705babe585d8ce88db76c4819afaa34bd9ec, 0xf831d9a37fd0a2005a2a8d56b8c5094171359475 and 0xf44cc40ee66340dff779f6f9b6e99d61b133c9ff route checkSignature to the same facet and hold 0 ETH; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
