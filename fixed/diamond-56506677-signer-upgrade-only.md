---
id: diamond-56506677-signer-upgrade-only
format: 2
title: A closed token sale would refuse its signer key once it moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'Dormant: the sale has ended, but the launchpad''s admins can reopen it with new code and must pick
  a usable key.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56506677d3182bb53bdfa15fb75883ba04f2b49b'
  name: Diamond
  code: verified
  code_url: https://etherscan.io/address/0x0c463fbecdcef78853059092df2daa824ba1c78c#code
  proxy_of: '0x0c463fbecdcef78853059092df2daa824ba1c78c'
  copies: 40
  family: '0x78cd7dc637c9f7b7033a108f56cb9097c214572153a6bb7456290302830fffe9'
  upgradeable: 'yes'
value:
  usd: 4
  basis: held
activity: {}
impact: liveness
action: Before reopening this sale or restoring the signer lookup, point it at a signer key whose account has no
  real code.
evidence_level: source
checks:
- id: facet-sig
  call: '0x56506677d3182bb53bdfa15fb75883ba04f2b49b'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xae0a4e50'
  is: '0x0c463fbecdcef78853059092df2daa824ba1c78c'
  says: the diamond routes checkSignature to LaunchPadProjectFacet
  for:
  - evidence-1
  - proxy_of
- id: facet-buy
  call: '0x56506677d3182bb53bdfa15fb75883ba04f2b49b'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x29d1313b'
  is: '0x0c463fbecdcef78853059092df2daa824ba1c78c'
  says: the diamond routes buyTokensWithSupercharger to LaunchPadProjectFacet
  for:
  - what
- id: sig-path
  source: '0x0c463fbecdcef78853059092df2daa824ba1c78c'
  file: contracts/launchpad/facets/LaunchPadProjectFacet.sol
  lines:
  - 111
  - 116
  has: address signer = ILaunchPadQuerier(ds.launchPadFactory).getSignerAddress();
  says: checkSignature asks the factory for the signer before recovering
  for:
  - action
  - evidence-1
  - what
- id: buy-gate
  source: '0x0c463fbecdcef78853059092df2daa824ba1c78c'
  file: contracts/launchpad/facets/LaunchPadProjectFacet.sol
  lines:
  - 41
  - 52
  has: whenSaleInProgress(getCurrentTier()) onlySupercharger nonReentrant
  says: the signed purchase is gated by the sale window
  for:
  - what
- id: window
  source: '0x0c463fbecdcef78853059092df2daa824ba1c78c'
  file: contracts/launchpad/facets/LaunchPadProjectFacet.sol
  lines:
  - 355
  - 364
  has: block.timestamp <= ds.launchPadInfo.startTimestamp.add(ds.launchPadInfo.duration)
  says: the window closes at start plus duration
  for:
  - what
- id: factory
  call: '0x56506677d3182bb53bdfa15fb75883ba04f2b49b'
  fn: getLaunchPadAddress()(address)
  is: '0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8'
  says: the diamond's stored factory
  for:
  - evidence-2
  - what
- id: no-getter
  call: '0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x1a296e02'
  is: '0x0000000000000000000000000000000000000000'
  says: the factory has no facet for getSignerAddress
  for:
  - evidence-2
  - justification
  - what
- id: sig-reverts
  call: '0x56506677d3182bb53bdfa15fb75883ba04f2b49b'
  fn: checkSignature(address,uint256,uint256,uint256,bytes)()
  args:
  - '0x4299a04862cbc95dd194c8bf0a5e3ac390d1fe95'
  - 1
  - 0
  - 1800000000
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: 'Diamond: Function does not exist'
  says: checkSignature through the diamond reverts at the factory call, before any recovery
  for:
  - evidence-2
  - what
- id: ended
  call: '0x56506677d3182bb53bdfa15fb75883ba04f2b49b'
  fn: extendDuration(uint256)()
  args:
  - 100000000
  from: '0x4299a04862cbc95dd194c8bf0a5e3ac390d1fe95'
  reverts_with: '0x6e6c8a650000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002b43616e6e6f7420657874656e64206475726174696f6e2061667465722073616c652068617320656e646564'
  says: 'the sale has ended and its owner cannot extend it (EXTEND_DURATION_ERROR: Cannot extend duration after
    sale has ended)'
  for:
  - justification
  - what
- id: extend-src
  source: '0xb14d4f953624bed7e6861b806a964e439115b889'
  file: contracts/launchpad/facets/LaunchPadProjectAdminFacet.sol
  lines:
  - 116
  - 121
  has: Cannot extend duration after sale has ended
  says: extendDuration only works before the end
  for:
  - what
- id: start-src
  source: '0xb14d4f953624bed7e6861b806a964e439115b889'
  file: contracts/launchpad/facets/LaunchPadProjectAdminFacet.sol
  line: 106
  has: function updateStartTimestamp(uint256 newStartTimestamp) external override beforeSaleStart
  says: updateStartTimestamp is gated by beforeSaleStart
  for:
  - what
- id: start-gate
  source: '0xb14d4f953624bed7e6861b806a964e439115b889'
  file: contracts/launchpad/facets/LaunchPadProjectAdminFacet.sol
  lines:
  - 218
  - 222
  has: require(block.timestamp < startTimestamp, "Sale has started");
  says: beforeSaleStart refuses once the sale has started
  for:
  - what
- id: diamond-owner
  storage: '0x56506677d3182bb53bdfa15fb75883ba04f2b49b'
  slot: '0xc8fcad8db84d3cc18b4c41d551ea0ee66dd599cde068d998e57d5e09332c1320'
  is: '0x000000000000000000000000b8d8701589ce9cecbcedc8dbdadff30e987ee0e8'
  says: this diamond's diamondCut owner is the factory contract
  for:
  - justification
  - upgradeable
  - what
- id: ecdsa
  source: '0x0c463fbecdcef78853059092df2daa824ba1c78c'
  file: contracts/launchpad/facets/LaunchPadProjectFacet.sol
  lines:
  - 261
  - 272
  has: return ecrecover(message, v, r, s);
  says: recoverSigner recovers the voucher's signer with ecrecover
  for:
  - evidence-1
  - what
- id: supercharger
  call: '0x56506677d3182bb53bdfa15fb75883ba04f2b49b'
  fn: isSuperchargerEnabled()(bool)
  is: true
  says: the signed early purchase is switched on
  for:
  - what
- id: factory-cut-facet
  call: '0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x1f931c1c'
  is: '0x52c48588b57cc89969df052a01e3e17e8701828b'
  says: the launchpad routes diamondCut to DiamondCutAdminFacet
  for:
  - evidence-3
  - what
- id: factory-cut
  source: '0x52c48588b57cc89969df052a01e3e17e8701828b'
  file: contracts/common/diamonds/facets/DiamondCutAdminFacet.sol
  lines:
  - 21
  - 27
  has: require(_hasRole(DEFAULT_ADMIN_ROLE, msg.sender) || msg.sender == address(this)
  says: the launchpad's diamondCut is open to holders of its admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-member
  call: '0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x2b9d5c7f2ead1a221d771fb6bb5e35df04d60ab0'
  says: a holder of the launchpad's admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: safe-threshold
  call: '0x2b9d5c7f2ead1a221d771fb6bb5e35df04d60ab0'
  fn: getThreshold()(uint256)
  is: 3
  says: that admin is a Safe that needs three signatures
  for:
  - evidence-3
  - what
- id: safe-owners
  call: '0x2b9d5c7f2ead1a221d771fb6bb5e35df04d60ab0'
  fn: getOwners()(address[])
  is:
  - '0xa1198aa72fbc54441585425c7beb8b266ddfb951'
  - '0xf86807f86fd668a7665be5e3c0495e67ab8d4cbf'
  - '0x9bd4923b9a0b21b8160b77cd008deee31157d9b1'
  - '0xa99c602037f8e85a44bbe88f3c0ee3af60345b9b'
  - '0x4db09171350be4f317a67223825abecc65482e32'
  says: the Safe has five owners
  for:
  - evidence-3
- id: safe-nonce
  call: '0x2b9d5c7f2ead1a221d771fb6bb5e35df04d60ab0'
  fn: nonce()(uint256)
  is: 1449
  says: 'the Safe has executed 1,449 transactions: it is in use'
  for:
  - evidence-3
- id: diamond-cut-facet
  call: '0x56506677d3182bb53bdfa15fb75883ba04f2b49b'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x1f931c1c'
  is: '0xe2e237da290076922067123b7823986005ab6f76'
  says: this sale routes diamondCut to DiamondCutFacet
  for:
  - upgradeable
  - what
- id: diamond-cut
  source: '0xe2e237da290076922067123b7823986005ab6f76'
  file: contracts/common/diamonds/facets/DiamondCutFacet.sol
  lines:
  - 22
  - 25
  has: LibDiamond.enforceIsContractOwner();
  says: this sale's diamondCut is open only to its owner, which is the launchpad
  for:
  - upgradeable
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x56506677d3182bb53bdfa15fb75883ba04f2b49b'
  is: 1000000
  says: the sale holds 1 USDT
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x56506677d3182bb53bdfa15fb75883ba04f2b49b'
  is: 1927294733474411
  says: the sale holds 0.0019 ETH
  for:
  - notes
- id: sold-token
  call: '0x3d8578f8b0282ccf04b9dcbafe3451d328cae61c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x56506677d3182bb53bdfa15fb75883ba04f2b49b'
  is: 1000000000000000000000
  says: the sale holds the 1,000 tokens it sold, for its buyers to claim
  for:
  - notes
- id: diamond-name
  source: '0x56506677d3182bb53bdfa15fb75883ba04f2b49b'
  file: contracts/common/diamonds/Diamond.sol
  line: 14
  has: contract Diamond {
  says: the verified code at this address is the Diamond contract
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-56506677-c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: name LaunchpadImplementation and the code link 0x9c1e6d46 are an empty ABI stub in the
    EIP-1967 slot that this diamond never runs; link LaunchPadProjectFacet 0x0c463fbe (or the Diamond source) instead;
    facts: upgradeable should be yes: the factory owns this diamond''s diamondCut and its admins can cut it, as
    the card itself says; whose: the soft cap is reached (1,000 of 500 sold), so the 1 USDT is the sale owner''s
    proceeds (operator); fill it or ask about the ETH; pattern/root issue: PQ-17 (the card was edited after this
    answer)'
- who: reader-125, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A launchpad sale run as an EIP-2535 diamond: early buys need a voucher that LaunchPadProjectFacet
    checks with ECDSA against a signer it asks the factory for. At block 26,438,999 the sale has ended and the factory
    no longer answers that lookup, so the path is shut; the factory''s admin Safes can cut new code into the factory
    and, as this diamond''s owner, into the diamond, which reopens it (patterns.md counts an upgrade). Only new
    code can restore or replace the signer, so the root issue moves to signer-upgrade-only: a dormant migration
    notice, INFORMATIONAL, PQ-17 (was LOW). Corrections on the card refuter''s objections: the header now names
    the verified Diamond contract at this address, links the facet that carries the signed path instead of the unused
    EIP-1967 stub, and reads upgradeable yes, each with a check. whose stays empty and the ETH''s origin stays a
    question, so the card is a candidate. The first draft''s removal failed its refuter and was redone.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSignature (LaunchPadProjectFacet.sol:111-116) compares ecrecover with the factory's signer; node confirms ended sale, missing getter and admin-cuttable factory"
  claims: "5af8b0a737839b06e2d9c081b8c50f4a6abb3bc2b24c2bc44e5c37a36438ea93"
related: []
---

## What happens

This sale lets buyers purchase early with a voucher the launchpad's signer key signs with ECDSA. The sale has ended and the launchpad no longer answers the signer lookup, so the voucher path is shut. Its admins can reopen it with new code; a signer that moved to real code would then be refused.

## Evidence

- [checkSignature](https://etherscan.io/address/0x0c463fbecdcef78853059092df2daa824ba1c78c#code) recovers the voucher's signer with ecrecover and requires the key the launchpad names.
- [The launchpad](https://etherscan.io/address/0xb8d8701589ce9cecbcedc8dbdadff30e987ee0e8) has no signer lookup at the block, so a voucher check reverts.
- [diamondCut](https://etherscan.io/address/0x52c48588b57cc89969df052a01e3e17e8701828b#code) on the launchpad is open to its admin role, held among others by a 3-of-5 Safe.

## Reviewer notes

### Mechanism

The address is an EIP-2535 diamond (its EIP-1967 slot points at a stub implementation for explorers). buyTokensWithSupercharger (LaunchPadProjectFacet 0x0c463fbe, lines 41-67) runs only while whenSaleInProgress holds (lines 355-365) and calls checkSignature (lines 111-117), which reads the signer from the launchpad factory 0xb8d87015 with getSignerAddress, recovers the voucher with ecrecover (recoverSigner, lines 261-272) and requires equality, with no ERC-1271 path. At the block the sale has ended (extendDuration reverts after the end, updateStartTimestamp only before the start), and the factory has no facet for getSignerAddress, so checkSignature reverts before any recovery. Reopening needs new code: the factory's diamondCut (DiamondCutAdminFacet lines 21-27) is open to DEFAULT_ADMIN_ROLE, held by Safe 0x2b9d5c7f (3 of 5, nonce 1449) among others, and this diamond's own diamondCut (DiamondCutFacet lines 22-25) is open to its LibDiamond owner, the factory. A cut of the factory can restore the signer lookup, and the factory can cut a facet into this diamond that moves the sale window. If the restored signer key then sits in an account with real code, EIP-8151 makes ecrecover return nothing for it and every voucher is refused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Closed for good (the previous draft's removal): the sale window and the signer lookup are shut at the block, but the factory's admin Safes can cut new facets into the factory, and the factory, as this diamond's owner, into this diamond; that reopens both.
- Ruled out: The factory's LibDiamond owner EOA 0xce6a1395 does not gate the factory's cut: DiamondCutAdminFacet checks DEFAULT_ADMIN_ROLE instead.
- Ruled out: An ERC-1271 path for a signer with code: checkSignature has none (lines 111-117).
- Ruled out: A gas amount fixed in code: recoverSigner calls ecrecover as a Solidity builtin with all gas (lines 261-272).
- Ruled out: Buyers' tokens: the 1,000 sold tokens are claimed through claimTokens, which needs no signature, so they do not depend on the voucher path.
- Ruled out: A stored key a function can replace: no factory facet at the block holds a signer setter (setSignerAddress 0x046dc166 is absent too), so only new code cut in by the factory's admins can restore or replace the signer.

### Questions

- Whose is the 0.0019 ETH this sale holds? Its 1 USDT matches what its two buyers paid (sale proceeds), but the ETH's origin needs the address's transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
