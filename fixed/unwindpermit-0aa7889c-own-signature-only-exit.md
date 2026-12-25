---
id: unwindpermit-0aa7889c-own-signature-only-exit
format: 2
title: Buyers whose accounts take real code cannot sell their OTC option position
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a buyer with real code; the bidder sends and loses the option it buys, so it calls that wallet first.'
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0aa7889c6427fd8fc612e87579fdcd1a942ef234'
  name: UnwindPermit
  project: ribbon-finance
  code: verified
  code_url: https://etherscan.io/address/0x0aa7889c6427fd8fc612e87579fdcd1a942ef234#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf8368119bb1073cf01b841848725d81b542a4c19'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Deploy a new permit module that asks buyers whose accounts take real code through ERC-1271, and upgrade
  the wrapper to use it.
evidence_level: source
checks:
- id: code
  code: '0x0aa7889c6427fd8fc612e87579fdcd1a942ef234'
  is: contract
  bytes: 3275
  says: the address runs 3,275 bytes of deployed code, not a proxy or delegation
  for:
  - notes
- id: caller
  source: '0x0aa7889c6427fd8fc612e87579fdcd1a942ef234'
  file: UnwindPermit.sol
  line: 1245
  has: 'require(msg.sender == currentOTCWrapper, "UnwindPermit: caller is not OTC Wrapper");'
  says: only the current OTC wrapper may call checkOrderPermit
  for:
  - what
- id: deadline
  source: '0x0aa7889c6427fd8fc612e87579fdcd1a942ef234'
  file: UnwindPermit.sol
  line: 1246
  has: 'require(block.timestamp <= deadline, "UnwindPermit: expired deadline");'
  says: a permit must not be past its deadline
  for:
  - notes
- id: nonce
  source: '0x0aa7889c6427fd8fc612e87579fdcd1a942ef234'
  file: UnwindPermit.sol
  line: 1248
  has: bytes32 structHash = keccak256(abi.encode(_PERMIT_TYPEHASH, owner, orderID, value, _useNonce(owner), deadline));
  says: the signed hash binds the owner, order, value, nonce and deadline
  for:
  - evidence-1
- id: recover
  source: '0x0aa7889c6427fd8fc612e87579fdcd1a942ef234'
  file: UnwindPermit.sol
  lines:
  - 1252
  - 1253
  has: 'address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, "UnwindPermit: invalid signature");'
  says: a permit counts only if ECDSA recovers the owner named in it
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x0aa7889c6427fd8fc612e87579fdcd1a942ef234'
  file: UnwindPermit.sol
  line: 635
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers through the ecrecover precompile
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x0aa7889c6427fd8fc612e87579fdcd1a942ef234'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the module has no ERC-1271 signature check
  for:
  - action
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x0aa7889c6427fd8fc612e87579fdcd1a942ef234'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is also absent from the code
  for:
  - evidence-1
- id: wrapper
  call: '0x0aa7889c6427fd8fc612e87579fdcd1a942ef234'
  fn: currentOTCWrapper()(address)
  is: '0x5feda53467125c7789c30376f91082b1fcae4989'
  says: the module accepts calls from the OTC wrapper at this address
  for:
  - what
- id: wired
  call: '0x5feda53467125c7789c30376f91082b1fcae4989'
  fn: UNWIND_PERMIT()(address)
  is: '0x0aa7889c6427fd8fc612e87579fdcd1a942ef234'
  says: the wrapper's fixed permit module is this address
  for:
  - what
- id: wrapper-call
  source: '0x1b4eca06140f257b81778b1c516d5c77e5072264'
  file: OTCWrapperV2.sol
  line: 3286
  has: UNWIND_PERMIT.checkOrderPermit(
  says: sellRedeemRights checks the seller's permit through this module
  for:
  - evidence-2
  - what
- id: seller
  source: '0x1b4eca06140f257b81778b1c516d5c77e5072264'
  file: OTCWrapperV2.sol
  line: 3315
  has: 'require(order.buyer == _sellerOrderSignature.acct, "OTCWrapper: seller has no right to sell");'
  says: the seller permit's account is the order's buyer
  for:
  - evidence-2
  - what
  - whose
- id: bidder-sends
  source: '0x1b4eca06140f257b81778b1c516d5c77e5072264'
  file: OTCWrapperV2.sol
  line: 3314
  has: 'require(_msgSender() == _bidderOrderSignature.acct, "OTCWrapper: sender is not bidder");'
  says: the bidder, not the order's buyer, sends sellRedeemRights
  for:
  - evidence-2
  - justification
  - what
- id: mm-whitelist
  source: '0x1b4eca06140f257b81778b1c516d5c77e5072264'
  file: OTCWrapperV2.sol
  line: 3339
  has: 'require(isWhitelistedMarketMaker[_msgSender()], "OTCWrapper: address not whitelisted market maker");'
  says: the bidder who sends must be a whitelisted market maker
  for:
  - evidence-2
  - what
- id: mm-live
  call: '0x5feda53467125c7789c30376f91082b1fcae4989'
  fn: isWhitelistedMarketMaker(address)(bool)
  args:
  - '0x54c39a7fa0d8caa251bad55c7abefa43bc8ba749'
  is: true
  says: a whitelisted market maker is live at the block
  for:
  - notes
- id: pays
  source: '0x1b4eca06140f257b81778b1c516d5c77e5072264'
  file: OTCWrapperV2.sol
  line: 3348
  has: IERC20(USDC).safeTransfer(order.buyer, _bidderOrderSignature.bidValue - orderFee);
  says: the bidder's payment goes to the order's buyer
  for:
  - evidence-2
  - what
  - whose
- id: moves
  source: '0x1b4eca06140f257b81778b1c516d5c77e5072264'
  file: OTCWrapperV2.sol
  line: 3351
  has: IERC20(order.oToken).safeTransferFrom(_sellerOrderSignature.acct, _bidderOrderSignature.acct, order.size);
  says: the buyer's option tokens move to the bidder
  for:
  - evidence-2
  - what
  - whose
- id: buffer
  source: '0x1b4eca06140f257b81778b1c516d5c77e5072264'
  file: OTCWrapperV2.sol
  lines:
  - 3331
  - 3334
  has: block.timestamp + unwindBufferDuration < order.expiry,
  says: an unwind is allowed only before the option's expiry, less a buffer
  for:
  - what
- id: redeem
  source: '0x1b4eca06140f257b81778b1c516d5c77e5072264'
  file: OTCWrapperV2.sol
  lines:
  - 3216
  - 3225
  has: 'require(order.buyer == _msgSender(), "OTCWrapper: sender is not the order buyer");'
  says: redeem is a direct call by the order's buyer
  for:
  - evidence-3
- id: redeem-pay
  source: '0x1b4eca06140f257b81778b1c516d5c77e5072264'
  file: OTCWrapperV2.sol
  lines:
  - 3237
  - 3249
  has: order.buyer, // address to transfer to
  says: redeem pays the redeemed option to the order's buyer
  for:
  - evidence-3
- id: set-wrapper
  source: '0x0aa7889c6427fd8fc612e87579fdcd1a942ef234'
  file: UnwindPermit.sol
  lines:
  - 1230
  - 1234
  has: 'require(msg.sender == keeper, "UnwindPermit: caller is not the keeper");'
  says: the keeper can repoint currentOTCWrapper and no one else
  for:
  - admin
- id: keeper
  call: '0x0aa7889c6427fd8fc612e87579fdcd1a942ef234'
  fn: keeper()(address)
  is: '0xf8368119bb1073cf01b841848725d81b542a4c19'
  says: the keeper is 0xF836..., the wrapper's owner
  for:
  - admin
- id: keeper-code
  code: '0xf8368119bb1073cf01b841848725d81b542a4c19'
  is: delegation
  says: the keeper account holds an EIP-7702 delegation, a live key
  for:
  - notes
- id: proxy-owner
  call: '0x5feda53467125c7789c30376f91082b1fcae4989'
  fn: proxyOwner()(address)
  is: '0xf8368119bb1073cf01b841848725d81b542a4c19'
  says: the wrapper proxy's owner is the same account, who can upgrade the wrapper
  for:
  - action
- id: upgrade
  source: '0x5feda53467125c7789c30376f91082b1fcae4989'
  file: OwnedUpgradeabilityProxy.sol
  line: 74
  has: function upgradeTo(address _implementation) public onlyProxyOwner {
  says: the wrapper proxy owner can replace the wrapper implementation
  for:
  - action
- id: unwind-immutable
  source: '0x1b4eca06140f257b81778b1c516d5c77e5072264'
  file: OTCWrapperV2.sol
  line: 2542
  has: UnwindPermitInterface public immutable UNWIND_PERMIT;
  says: the wrapper fixes the permit module in its implementation, so a new module needs an upgrade
  for:
  - action
- id: impl
  call: '0x5feda53467125c7789c30376f91082b1fcae4989'
  fn: implementation()(address)
  is: '0x1b4eca06140f257b81778b1c516d5c77e5072264'
  says: the wrapper runs OTCWrapperV2
  for:
  - notes
- id: latest
  call: '0x5feda53467125c7789c30376f91082b1fcae4989'
  fn: latestOrder()(uint256)
  is: 193
  says: the newest order is 193
  for:
  - notes
- id: order193-status
  call: '0x5feda53467125c7789c30376f91082b1fcae4989'
  fn: orderStatus(uint256)(uint8)
  args:
  - '193'
  is: 2
  says: order 193 succeeded
  for:
  - notes
- id: order193
  call: '0x5feda53467125c7789c30376f91082b1fcae4989'
  fn: orders(uint256)(address,address,bool,uint256,uint256,uint256,uint256,address,address,uint256,address,uint256,uint256)
  args:
  - '193'
  is:
  - '0x3832d2f059e55934220881f831be501d180671a7'
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - false
  - 12000000
  - 1703836800
  - 2402796303
  - 102796303500
  - '0x00785c534822928073063bfaebe6c5b3100ab06d'
  - '0x54c39a7fa0d8caa251bad55c7abefa43bc8ba749'
  - 73
  - '0xbc761e202d44edfad08d087cd04563ed13a2d705'
  - 1701780263
  - 115000000000000
  says: order 193 opened in 2023 and expired on 2023-12-29
  for:
  - notes
- id: minmax
  call: '0x5feda53467125c7789c30376f91082b1fcae4989'
  fn: minMaxNotional(address)(uint256,uint256)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is:
  - 100000000000
  - 2500000000000
  says: WETH orders between $100,000 and $2.5M notional are allowed
  for:
  - notes
- id: price
  call: '0xc69c49bac000e6310aa055af5593e0ebf603332e'
  fn: getPrice(address)(uint256)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: 180456000258
  says: the wrapper's oracle answers for WETH
  for:
  - notes
- id: place-order
  source: '0x1b4eca06140f257b81778b1c516d5c77e5072264'
  file: OTCWrapperV2.sol
  lines:
  - 2901
  - 2941
  has: _msgSender(),
  says: placeOrder creates a new order for the caller as buyer after size, notional and expiry checks
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - evidence-1
  - justification
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended text's vouch is written only by the account's own code, in the same transaction
  for:
  - justification
  - what
- id: team
  ref: https://github.com/ribbon-finance/GammaProtocol-OTC/blob/d44231cdaaffdf71e3e9a9ff86c701a171dd54a0/contracts/packages/unwind-permit/UnwindPermit.sol
  says: Ribbon's own repository holds the UnwindPermit source this address runs
  for:
  - project
- id: team-src
  source: '0x1b4eca06140f257b81778b1c516d5c77e5072264'
  file: OTCWrapperV2.sol
  line: 2370
  has: '@author Ribbon Team'
  says: the wrapper that calls this module is authored by Ribbon
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0aa7889c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-187, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as PQ-16 INFORMATIONAL migration notice with unfixed: no-vouch: Ribbon''s UnwindPermit checkOrderPermit
    requires ECDSA recovery to the owner named in the order permit; sellRedeemRights on the OTC wrapper is sent
    by a whitelisted market maker bidder and checks the buyer''s permit, so the buyer cannot vouch first and loses
    the unwind if its account takes real code. No ERC-1271 path; placeOrder can create new orders and a whitelisted
    market maker is live; redeem is a different act. Author and refuter agree; no reader correction. Card checked
    with verify_card.py.'
- who: "reader-187"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: checkOrderPermit recovers the named owner with ECDSA and has no ERC-1271 path; sellRedeemRights requires the bidder and a whitelisted market maker as sender and checks the buyer's permit; redeem is a different act; placeOrder can create new orders; unfixed no-vouch fits; no other card covers this contract."
  claims: "6a6ec8379bdc7be303d30ebf9442b17bddb62ab21752986c2bb28c51af8888c2"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the bidder sends the call and loses the option it buys when the buyer's signature fails, so it calls the buyer's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The bidder sends the call and loses the option it buys if the buyer's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "4181004f39c72299bbef61c0930f58f1350062d987cb24db8e9cf6252508d431"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bidder-sends, mm-whitelist, pays and moves show the sender loses the purchase when the buyer's signature fails, so it calls that wallet first: covered"
  claims: "4181004f39c72299bbef61c0930f58f1350062d987cb24db8e9cf6252508d431"
related: []
---

## What happens

This module checks the OTC wrapper's unwind permits: ECDSA must recover the named owner. The market maker who bids for the option sends sellRedeemRights and loses the purchase if that fails, so it can call the buyer's wallet first, which vouches.

## Evidence

- [UnwindPermit](https://etherscan.io/address/0x0aa7889c6427fd8fc612e87579fdcd1a942ef234#code) accepts a permit only when ECDSA recovers the owner named in it, over an EIP-712 hash with the owner's nonce; it has no ERC-1271 path.
- [sellRedeemRights](https://etherscan.io/address/0x1b4eca06140f257b81778b1c516d5c77e5072264#code) checks the order buyer's permit here, then pays that buyer and moves its option tokens to a whitelisted market maker bidder who sends the call.
- [redeem](https://etherscan.io/address/0x1b4eca06140f257b81778b1c516d5c77e5072264#code) lets the order's buyer redeem the option by a direct call, with no signature checked.

## Reviewer notes

### Mechanism

UnwindPermit (UnwindPermit.sol lines 1236-1254) is the permit module the OTC wrapper calls in sellRedeemRights (OTCWrapperV2.sol lines 3286, 3295). checkOrderPermit requires msg.sender == currentOTCWrapper (line 1245), checks the deadline (line 1246), hashes owner, orderID, value, nonce and deadline (line 1248; nonce incremented at lines 1267-1271), recovers with ECDSA.recover (line 1252; ecrecover at ECDSA.sol line 635) and requires signer == owner (line 1253). The wrapper requires _msgSender() == _bidderOrderSignature.acct (line 3314) and isWhitelistedMarketMaker[_msgSender()] (line 3339), requires order.buyer == _sellerOrderSignature.acct (line 3315), allows the unwind only before order.expiry less unwindBufferDuration (line 3332), pays order.buyer (line 3348) and moves the buyer's otokens to the bidder (line 3351). Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover and sellRedeemRights revert for that buyer. The bidder sends the call and loses the option it buys when the buyer's signature fails, so it can call the buyer's wallet first, whose code vouches. At the block currentOTCWrapper is 0x5feDa534..., the wrapper's UNWIND_PERMIT is this address, the keeper is 0xF8368119... (a live EIP-7702 delegation), latestOrder is 193 and order 193 expired in 2023; new orders can be placed and a whitelisted market maker is live.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the module has no isValidSignature selector (final or legacy); checkOrderPermit recovers with ECDSA only.
- Ruled out: a direct sale path: sellRedeemRights requires the sender to be the bidder and a whitelisted market maker (lines 3314, 3339); redeem (lines 3216-3254) redeems the option, not a sale.
- Ruled out: the buyer sending the call: the sender must be the bidder permit's account (line 3314); a buyer signing as its own bidder pays itself less the fee, so a sale needs another whitelisted market maker.
- Ruled out: a fixed gas amount at the recovery: ECDSA.recover calls ecrecover with no gas limit set (ECDSA.sol line 635).
- Ruled out: a proxy or upgrade here: the scaffold read no proxy slots and the code has no delegatecall; the keeper can only repoint currentOTCWrapper (lines 1230-1234).
- Ruled out: a closed path: latestOrder is 193 and order 193 expired in 2023, but placeOrder checks only size, notional and future expiry (lines 2901-2954), WETH bounds and an oracle price are set, and a whitelisted market maker is live, so new orders can be created and unwound.
- Ruled out: a sender-gas-limit failure or replay: the dossier lists no transactions or replays of this address.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
