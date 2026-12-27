---
id: otcwrapperv2-5feda534-unwind-permit-ecdsa-only
format: 2
title: Aevo's OTC options wrapper moves positions on users' ECDSA-only signatures
status: confirmed
severity: MEDIUM
justification: Forged user signatures sell option positions or act as any user; only an upgrade by its owner can fix it.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x5feda53467125c7789c30376f91082b1fcae4989"
  name: "OTCWrapperV2"
  project: ribbon-finance
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5feda53467125c7789c30376f91082b1fcae4989#code
  proxy_of: "0x1b4eca06140f257b81778b1c516d5c77e5072264"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xf8368119bb1073cf01b841848725d81b542a4c19"
value:
  usd: 968
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the wrapper to a forwarder and unwind permit that accept ERC-1271 or post-quantum signatures, or retire it.
evidence_level: source
checks:
- id: project
  ref: https://github.com/ribbon-finance/GammaProtocol-OTC/blob/d44231cdaaffdf71e3e9a9ff86c701a171dd54a0/test/upgrades/otcWrapperV2.ts#L18
  says: Ribbon's OTC repository names this address as the mainnet OTC wrapper
  for: [project]
- id: proxy-owner
  call: "0x5feda53467125c7789c30376f91082b1fcae4989"
  fn: proxyOwner()(address)
  is: "0xf8368119bb1073cf01b841848725d81b542a4c19"
  says: the proxy owner, who can upgrade, is 0xf8368119bb1073cf01b841848725d81b542a4c19
  for: [admin, upgradeable, evidence-3, justification]
- id: upgrade-fn
  source: "0x5feda53467125c7789c30376f91082b1fcae4989"
  file: OwnedUpgradeabilityProxy.sol
  line: 74
  has: "function upgradeTo(address _implementation) public onlyProxyOwner {"
  says: the proxy owner can replace the implementation
  for: [upgradeable, evidence-3, justification, action]
- id: owner-code
  code: "0xf8368119bb1073cf01b841848725d81b542a4c19"
  is: delegation
  says: the proxy owner is an account with an EIP-7702 delegation, a live key
  for: [notes]
- id: impl
  call: "0x5feda53467125c7789c30376f91082b1fcae4989"
  fn: implementation()(address)
  is: "0x1b4eca06140f257b81778b1c516d5c77e5072264"
  says: the proxy runs OTCWrapperV2
  for: [what, notes]
- id: unwind-module
  call: "0x5feda53467125c7789c30376f91082b1fcae4989"
  fn: UNWIND_PERMIT()(address)
  is: "0x0aa7889c6427fd8fc612e87579fdcd1a942ef234"
  says: the wrapper checks unwind permits with this module, fixed in the implementation
  for: [what, notes]
- id: unwind-wired
  call: "0x0aa7889c6427fd8fc612e87579fdcd1a942ef234"
  fn: currentOTCWrapper()(address)
  is: "0x5feda53467125c7789c30376f91082b1fcae4989"
  says: the module accepts calls from this wrapper
  for: [what, notes]
- id: unwind-recover
  source: "0x0aa7889c6427fd8fc612e87579fdcd1a942ef234"
  file: UnwindPermit.sol
  lines: [1252, 1253]
  has: "address signer = ECDSA.recover(hash, v, r, s); require(signer == owner, \"UnwindPermit: invalid signature\");"
  says: an unwind permit counts only if ECDSA recovers the account named in it
  for: [what, evidence-1, justification]
- id: unwind-call
  source: "0x1b4eca06140f257b81778b1c516d5c77e5072264"
  file: OTCWrapperV2.sol
  line: 3286
  has: "UNWIND_PERMIT.checkOrderPermit("
  says: sellRedeemRights checks the seller's unwind permit
  for: [what, evidence-1]
- id: unwind-buyer
  source: "0x1b4eca06140f257b81778b1c516d5c77e5072264"
  file: OTCWrapperV2.sol
  line: 3315
  has: "require(order.buyer == _sellerOrderSignature.acct"
  says: the permit's signer must be the order's buyer
  for: [what, notes]
- id: unwind-bid
  source: "0x1b4eca06140f257b81778b1c516d5c77e5072264"
  file: OTCWrapperV2.sol
  line: 3320
  has: "require(_sellerOrderSignature.bidValue > 0"
  says: any nonzero bid is enough
  for: [notes]
- id: unwind-buffer
  source: "0x1b4eca06140f257b81778b1c516d5c77e5072264"
  file: OTCWrapperV2.sol
  line: 3332
  has: "block.timestamp + unwindBufferDuration < order.expiry,"
  says: an unwind is possible only before the option's expiry, less a buffer
  for: [notes]
- id: unwind-move
  source: "0x1b4eca06140f257b81778b1c516d5c77e5072264"
  file: OTCWrapperV2.sol
  lines: [3351, 3354]
  has: "IERC20(order.oToken).safeTransferFrom(_sellerOrderSignature.acct, _bidderOrderSignature.acct, order.size);"
  says: the buyer's option tokens go to the bidder, who becomes the order's buyer
  for: [what, evidence-1]
- id: fwd-trusted
  call: "0x5feda53467125c7789c30376f91082b1fcae4989"
  fn: isTrustedForwarder(address)(bool)
  args: ["0x28bbbfd8217407f443d83227daee65e93b51ba6d"]
  is: true
  says: the wrapper trusts this forwarder to name the sender
  for: [what, evidence-2]
- id: fwd-sender
  source: "0x1b4eca06140f257b81778b1c516d5c77e5072264"
  file: OTCWrapperV2.sol
  line: 1148
  has: "sender := shr(96, calldataload(sub(calldatasize(), 20)))"
  says: for a call from the forwarder, the sender is the address the forwarder appends
  for: [what, evidence-2]
- id: fwd-recover
  source: "0x28bbbfd8217407f443d83227daee65e93b51ba6d"
  file: MinimalForwarder.sol
  lines: [43, 44]
  has: "return _nonces[req.from] == req.nonce && signer == req.from;"
  says: the forwarder relays a request when ECDSA recovers its sender
  for: [what, evidence-2, justification]
- id: mm-pull
  source: "0x1b4eca06140f257b81778b1c516d5c77e5072264"
  file: OTCWrapperV2.sol
  line: 2885
  has: "IERC20(_asset).safeTransferFrom(_signature.acct, address(this), _depositAmount);"
  says: executing an order pulls the market maker's collateral by allowance
  for: [notes]
- id: no1271-permit
  selector: "0x0aa7889c6427fd8fc612e87579fdcd1a942ef234"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the unwind permit module has no ERC-1271 path
  for: [evidence-1, notes]
- id: no1271-fwd
  selector: "0x28bbbfd8217407f443d83227daee65e93b51ba6d"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the forwarder has no ERC-1271 path
  for: [evidence-2, notes]
- id: nopause
  selector: "0x1b4eca06140f257b81778b1c516d5c77e5072264"
  fn: pause()
  absent: true
  says: the wrapper has no pause
  for: [notes]
- id: mm-listed
  call: "0x5feda53467125c7789c30376f91082b1fcae4989"
  fn: isWhitelistedMarketMaker(address)(bool)
  args: ["0x54c39a7fa0d8caa251bad55c7abefa43bc8ba749"]
  is: true
  says: the seller of the newest order is still a listed market maker
  for: [notes]
- id: weth-bounds
  call: "0x5feda53467125c7789c30376f91082b1fcae4989"
  fn: minMaxNotional(address)(uint256,uint256)
  args: ["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: [100000000000, 2500000000000]
  says: WETH orders between $100,000 and $2.5M notional can be placed
  for: [notes]
- id: oracle
  call: "0x5feda53467125c7789c30376f91082b1fcae4989"
  fn: oracle()(address)
  is: "0xc69c49bac000e6310aa055af5593e0ebf603332e"
  says: the wrapper's price oracle
  for: [notes]
- id: weth-price
  call: "0xc69c49bac000e6310aa055af5593e0ebf603332e"
  fn: getPrice(address)(uint256)
  args: ["0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"]
  is: 143190974742
  says: the oracle answers for WETH, so placeOrder's price read works
  for: [notes]
- id: latest
  call: "0x5feda53467125c7789c30376f91082b1fcae4989"
  fn: latestOrder()(uint256)
  is: 193
  says: 193 orders have been placed
  for: [notes]
- id: order-193
  call: "0x5feda53467125c7789c30376f91082b1fcae4989"
  fn: orders(uint256)(address,address,bool,uint256,uint256,uint256,uint256,address,address,uint256,address,uint256,uint256)
  args: ["193"]
  is: ["0x3832d2f059e55934220881f831be501d180671a7", "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", false, 12000000, 1703836800, 2402796303, 102796303500, "0x00785c534822928073063bfaebe6c5b3100ab06d", "0x54c39a7fa0d8caa251bad55c7abefa43bc8ba749", 73, "0xbc761e202d44edfad08d087cd04563ed13a2d705", 1701780263, 115000000000000]
  says: the newest order opened 2023-12-05 and expired 2023-12-29
  for: [notes]
- id: fees
  source: "0x1b4eca06140f257b81778b1c516d5c77e5072264"
  file: OTCWrapperV2.sol
  line: 3268
  has: "asset.safeTransfer(beneficiary, amountToClaim);"
  says: what the wrapper keeps is fees, which claimFees sends to the beneficiary
  for: [notes]
- id: approval-top
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: allowance(address,address)(uint256)
  args: ["0xd54f7ab07175d9effc4b72581517800b47ee7094", "0x5feda53467125c7789c30376f91082b1fcae4989"]
  is: 708683874
  says: "the approver with the most to lose allows the wrapper 708.68 USDC"
  for: [what, whose, notes]
- id: approval-top-balance
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xd54f7ab07175d9effc4b72581517800b47ee7094"]
  is: 605852395
  says: "that approver holds 605.85 USDC"
  for: [what, whose, notes]
- id: approvals
  ref: https://github.com/ethereum/pq-chain-analysis/blob/a37e3a89e086ed1f6e8113175e9b2183e1fc3282/option-venues/README.md
  says: "11 accounts could lose 968.46 USDC at the block; a new order was placed and filled on a fork, and took a buyer's approved USDC"
  for: [what, whose, notes]
sources:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unwind permit and relay forwarder recover by ECDSA alone; a new order still fills at the block and takes a buyer's approved USDC (968.46 left); the proxy owner can upgrade. MEDIUM."
  claims: "5318518dcee251814d15693b10d6c4559044e10a4629a6637749336d0a614a2f"
related:
- minimalforwarder-28bbbfd8-signed-shortcut-lost
---

## What happens

It sells OTC options. A buyer's ECDSA-signed unwind permit lets a listed market maker take the position for any nonzero bid, and a trusted forwarder lets an ECDSA-signed request act as any user. A quantum attacker who forges a user's key can sell that user's position or spend its approved funds.

## Evidence

- The [unwind permit module](https://etherscan.io/address/0x0aa7889c6427fd8fc612e87579fdcd1a942ef234#code) accepts a permit only if ECDSA recovers its owner; no ERC-1271 path.
- The wrapper trusts a [forwarder](https://etherscan.io/address/0x28bbbfd8217407f443d83227daee65e93b51ba6d#code) that relays a request when ECDSA recovers its sender.
- The [proxy](https://etherscan.io/address/0x5feda53467125c7789c30376f91082b1fcae4989#code) can be upgraded by its owner; the forwarder and the module are fixed in the implementation.

## Reviewer notes

### Mechanism

Path 1: sellRedeemRights (implementation lines 3280-3360) calls UnwindPermit.checkOrderPermit for the seller and the bidder; it recovers with ECDSA.recover and requires the owner named in the permit (module lines 1236-1254, per-owner nonce and deadline). The seller must be the order's buyer, the bid above 0, the caller a listed market maker who is the bidder, and the time before expiry less unwindBufferDuration. The buyer's option tokens then move to the bidder by allowance and the bidder becomes the buyer. Path 2: as ERC-2771 target the wrapper takes the forwarder's appended address as sender in every function; the forwarder recovers with ECDSA and requires req.from. A forged request can act as a listed market maker in executeOrder, whose deposit pulls that market maker's collateral by allowance (line 2885) against an order the forger placed. Both checks lack ERC-1271; the forwarder and module are immutables, so only an upgrade changes them. The module's keeper can repoint currentOTCWrapper, which closes only path 1.

### Checks

- Block 26,650,000: implementation 0x1b4e…2264; proxyOwner 0xf836…4c19 holds an EIP-7702 delegation (a live key); forwarder trusted; module wired to this proxy. No pause. A market maker is listed, WETH orders have notional bounds and an oracle price, so the paths are open. latestOrder 193; order 193 opened 2023-12-05, expired 2023-12-29. The wrapper also holds $103 of fees, the operator's, not counted in the value. The value is what 11 accounts still allow it and hold, 968.46 USDC. On a fork a new WETH or WBTC order was placed and filled with USDC collateral (32 of 32 runs), taking the buyer's 1,000 USDC. The third underlying, 0x3832d2f0, has no oracle price any more.
- Rating: (1) a CRQC sells users' positions or spends their approved funds, also for users who migrated; (2) fix: an upgrade by the proxy owner; (3) MEDIUM.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-17: filed for #3368, MEDIUM (exposure rubric, step 3: upgrade by the proxy owner).
- 2026-12-27: both open questions answered (executeOrder still runs; who still has approvals); value moved from the fees it holds to those approvals; confirmed.
