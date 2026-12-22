---
id: insuranceauction-8758d6ed-rotate-signer-before-migrating
format: 2
title: Bidding in this auction stops if the bid manager's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the bid manager's account takes real code, and the guardian can rotate the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8758d6edf78a6cf888a3edcaa32fedada5501ec9'
  name: InsuranceAuction
  project: unitas-protocol
  code: verified
  code_url: https://etherscan.io/address/0x5da49071b082018dc226ae680c3939856f67b3fd#code
  proxy_of: '0x5da49071b082018dc226ae680c3939856f67b3fd'
  copies: 1
  upgradeable: 'yes'
  admin: '0x20bcc1e8afa02eabffdbd62f867cb5839c052b51'
value:
  usd: 8
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Grant the bid-manager role to a fresh key and revoke the old one before that key's account takes real code.
evidence_level: source
checks:
- source: '0x5da49071b082018dc226ae680c3939856f67b3fd'
  file: src/InsuranceAuction.sol
  lines:
  - 241
  - 242
  has: address signer = _hashTypedDataV4(verificationHash).recover(verificationSignature); if (!hasRole(BID_MANAGER_ROLE,
    signer)) revert SignatureInvalid();
  says: each bid's verification signature is recovered and must recover to an address holding the bid-manager role
  id: recover-bid
  for:
  - evidence-1
  - what
- source: '0x5da49071b082018dc226ae680c3939856f67b3fd'
  file: ECDSAUpgradeable.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover call, so no gas amount is fixed in the code
  id: ecdsa
  for:
  - evidence-1
  - what
- source: '0x5da49071b082018dc226ae680c3939856f67b3fd'
  file: src/InsuranceAuction.sol
  line: 114
  has: _setRoleAdmin(BID_MANAGER_ROLE, GUARDIAN_ROLE);
  says: the bid-manager role's admin role is the guardian role, so the guardian can replace the key
  id: role-admin
  for:
  - action
  - justification
  - what
- source: '0x5da49071b082018dc226ae680c3939856f67b3fd'
  file: AccessControlUpgradeable.sol
  line: 150
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: grantRole installs a new key and is callable by the role's admin role, the guardian
  id: grant-role
  for:
  - action
  - justification
  - what
- call: '0x8758d6edf78a6cf888a3edcaa32fedada5501ec9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xde3aa8abc4101a6f9b851339b9c495129fabcbc386ca251811e6e99e0f44046c'
  - '0x4d436afefaf7d8eb03aad45b6686b335527495d7'
  is: true
  says: the bid-manager role is held at the block by 0x4d436afefaf7d8eb03aad45b6686b335527495d7
  id: bidmanager-role
  for:
  - what
- code: '0x4d436afefaf7d8eb03aad45b6686b335527495d7'
  is: empty
  says: the bid-manager key is an externally owned account, which can take real code
  id: bidmanager-eoa
  for:
  - what
- call: '0x8758d6edf78a6cf888a3edcaa32fedada5501ec9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041'
  - '0x15ff9bfc233198983b5f884948fbf284c86dd896'
  is: true
  says: the guardian role is held at the block by 0x15ff9bfc233198983b5f884948fbf284c86dd896
  id: guardian-role
  for:
  - action
  - justification
  - what
- call: '0x8758d6edf78a6cf888a3edcaa32fedada5501ec9'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xde3aa8abc4101a6f9b851339b9c495129fabcbc386ca251811e6e99e0f44046c'
  is: '0x55435dd261a4b9b3364963f7738a7a662ad9c84396d64be3365284bb7f0a5041'
  says: on chain, the bid-manager role's admin role is the guardian role
  id: guardian-admin
  for:
  - action
- call: '0x15ff9bfc233198983b5f884948fbf284c86dd896'
  fn: getOwners()(address[])
  is:
  - '0x41406ef8bd58ca498cc91d6489d828b7f634aabe'
  - '0xe1b70f71ec6860a67d865b7f8daf7a00a5e46382'
  - '0xb7f39f5904a5d9b0ef79cf4fb0bf4ba3fa6062cc'
  says: the guardian contract has three owner accounts
  id: guardian-owners
  for:
  - notes
- call: '0x15ff9bfc233198983b5f884948fbf284c86dd896'
  fn: getThreshold()(uint256)
  is: 2
  says: the guardian multisig needs two of its three owners to act
  id: guardian-threshold
  for:
  - notes
- source: '0x5da49071b082018dc226ae680c3939856f67b3fd'
  file: src/InsuranceAuction.sol
  lines:
  - 288
  - 292
  has: function revealBids(uint256 auctionId, uint64 batchSequence, BidReveal[] calldata reveals, bytes calldata
    signatures) external whenNotPaused onlyRole(BID_MANAGER_ROLE) nonReentrant
  says: only an address holding the bid-manager role may reveal bids
  id: reveal
  for:
  - evidence-2
- source: '0x5da49071b082018dc226ae680c3939856f67b3fd'
  file: src/InsuranceAuction.sol
  line: 563
  has: if (sealedBidHash != reveal.sealedBidHash || bidder != _hashTypedDataV4(sealedBidHash).recover(signature))
    {
  says: each revealed bid must carry the bidder's own signature recovering to the stored bidder
  id: reveal-bidder
  for:
  - evidence-2
  - what
- source: '0x5da49071b082018dc226ae680c3939856f67b3fd'
  file: src/InsuranceAuction.sol
  line: 266
  has: function cancelBid(uint256 auctionId, uint64 bidId) external whenNotPaused nonReentrant {
  says: a bid can be cancelled by its bidder's direct call, which needs no signature and no role
  id: cancel
  for:
  - what
- source: '0x5da49071b082018dc226ae680c3939856f67b3fd'
  file: src/InsuranceAuction.sol
  lines:
  - 417
  - 419
  has: '} else if (auctionStatus == AuctionStatus.Created && block.timestamp > auction.revealDeadline) { bidStatusValid
    = bidStatus == BidStatus.Created || bidStatus == BidStatus.Won || bidStatus == BidStatus.Failed; refundedAll
    = true;'
  says: after the reveal deadline an unrevealed bid is refundable in full by the bidder's direct call
  id: refund
  for:
  - what
- source: '0x5da49071b082018dc226ae680c3939856f67b3fd'
  file: src/InsuranceAuction.sol
  line: 431
  has: IERC20(auction.bidToken).safeTransfer(bidder, bidAmount);
  says: refundBids pays the bid amount back to the bidder
  id: refund-transfer
  for:
  - what
- source: '0x5da49071b082018dc226ae680c3939856f67b3fd'
  file: src/InsuranceAuction.sol
  lines:
  - 448
  - 456
  has: function withdrawFee(uint256 amount) external onlyRole(AUCTION_FEE_WITHDRAWER_ROLE) whenNotPaused nonReentrant
    { uint256 fee = _fee; if (amount == 0 || amount > fee) revert AmountInvalid(); _setFee(fee - amount); address
    receiver = msg.sender; TokenUtils.transferNativeTokens(receiver, amount);
  says: the unclaimed fee is withdrawable only by the fee-withdrawer role, to that role's caller
  id: withdraw
  for:
  - whose
- call: '0x8758d6edf78a6cf888a3edcaa32fedada5501ec9'
  fn: getFee()(uint256)
  is: 4196960000000000
  says: the unclaimed auction fee, which is this address's whole ETH balance
  id: fee
  for:
  - whose
- call: '0x8758d6edf78a6cf888a3edcaa32fedada5501ec9'
  fn: getAuctionId()(uint256)
  is: 8
  says: eight auctions have been created
  id: auctions
  for:
  - evidence-3
- call: '0x8758d6edf78a6cf888a3edcaa32fedada5501ec9'
  fn: getTotalBidCount(uint256)(uint24)
  args:
  - 1
  is: 4
  says: the first auction's bid count is four
  id: bids-1
  for:
  - notes
- call: '0x8758d6edf78a6cf888a3edcaa32fedada5501ec9'
  fn: getTotalBidCount(uint256)(uint24)
  args:
  - 2
  is: 0
  says: auction 2's bid count is zero
  id: bids-2
  for:
  - notes
- call: '0x8758d6edf78a6cf888a3edcaa32fedada5501ec9'
  fn: getTotalBidCount(uint256)(uint24)
  args:
  - 3
  is: 0
  says: auction 3's bid count is zero
  id: bids-3
  for:
  - notes
- call: '0x8758d6edf78a6cf888a3edcaa32fedada5501ec9'
  fn: getTotalBidCount(uint256)(uint24)
  args:
  - 4
  is: 0
  says: auction 4's bid count is zero
  id: bids-4
  for:
  - notes
- call: '0x8758d6edf78a6cf888a3edcaa32fedada5501ec9'
  fn: getTotalBidCount(uint256)(uint24)
  args:
  - 5
  is: 0
  says: auction 5's bid count is zero
  id: bids-5
  for:
  - notes
- call: '0x8758d6edf78a6cf888a3edcaa32fedada5501ec9'
  fn: getTotalBidCount(uint256)(uint24)
  args:
  - 6
  is: 0
  says: auction 6's bid count is zero
  id: bids-6
  for:
  - notes
- call: '0x8758d6edf78a6cf888a3edcaa32fedada5501ec9'
  fn: getTotalBidCount(uint256)(uint24)
  args:
  - 7
  is: 0
  says: auction 7's bid count is zero
  id: bids-7
  for:
  - notes
- call: '0x8758d6edf78a6cf888a3edcaa32fedada5501ec9'
  fn: getTotalBidCount(uint256)(uint24)
  args:
  - 8
  is: 0
  says: auction 8's bid count is zero
  id: bids-8
  for:
  - evidence-3
- call: '0x8758d6edf78a6cf888a3edcaa32fedada5501ec9'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  id: paused
  for:
  - evidence-3
- call: '0x8758d6edf78a6cf888a3edcaa32fedada5501ec9'
  data: '0x78bd79350000000000000000000000000000000000000000000000000000000000000008'
  is: '0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000009e38ac88be80000000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000047b794add0000000000000000000000000000000000000000000000000000000066e72eb00000000000000000000000000000000000000000000000000000000066e7bb500000000000000000000000000000000000000000000000000000000066e7d06800000000000000000000000000000000000000000000000000000000000000320000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'the latest auction: status 1 (Created, never finished or cancelled), zero bid count, bidding window closed
    1726462800 (September 2024)'
  id: auction-8
  for:
  - evidence-3
- call: '0x8758d6edf78a6cf888a3edcaa32fedada5501ec9'
  data: '0x78bd79350000000000000000000000000000000000000000000000000000000000000001'
  is: '0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000003ba47397bf00000000000000000000000000000000000000000000000000000000000000f42400000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000006d4e026ca0000000000000000000000000000000000000000000000000000000066e291700000000000000000000000000000000000000000000000000000000066e31e100000000000000000000000000000000000000000000000000000000066e33328000000000000000000000000000000000000000000000000000000000000003200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000025a0eb4ad000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000e043da6172500000000000000000000000000000000000000000000000000000000000000000004'
  says: 'the first auction: status 3 (Finished), four bids, four revealed, so its four bids all went through the
    signed path'
  id: auction-1
  for:
  - notes
- call: '0x152d76f4384b4fe5df3d406c7d1b024d8231f48b'
  fn: isReserveRatioGreaterThanMaxReserveRatio()(bool)
  is: false
  says: the reserve-ratio guard createAuction checks first passes today
  id: reserve-ok
  for:
  - evidence-3
- call: '0x8758d6edf78a6cf888a3edcaa32fedada5501ec9'
  fn: getFloorPrice(address)(uint104)
  args:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: 1000000000000000000
  says: the USDT floor price is non-zero, as a new auction needs
  id: floorprice
  for:
  - evidence-3
- call: '0x48f02d92eda9d760c950786b720f9c208a9310a1'
  fn: getTokenType(address)(uint8)
  args:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: 1
  says: USDT holds token type 1 at the block
  id: tokentype
  for:
  - evidence-3
- source: '0x5da49071b082018dc226ae680c3939856f67b3fd'
  file: src/interfaces/ITokenManager.sol
  lines:
  - 9
  - 13
  has: Undefined, // 0 indicates not in the pool Asset, // Asset tokens for reserve, e.g., USDT
  says: token type 1 is Asset, the type a new auction's bid token needs
  id: enum-asset
  for:
  - notes
- logs: '0x8758d6edf78a6cf888a3edcaa32fedada5501ec9'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xde3aa8abc4101a6f9b851339b9c495129fabcbc386ca251811e6e99e0f44046c'
  from: 20717561
  to: 20717561
  count: 1
  has: 0000000000000000000000004d436afefaf7d8eb03aad45b6686b335527495d7
  says: the bid-manager role was granted to 0x4d436afefaf7d8eb03aad45b6686b335527495d7 when the proxy was initialized
    in block 20,717,561
  id: logs-grant
  for:
  - notes
- bytecode: '0x5da49071b082018dc226ae680c3939856f67b3fd'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is absent from the implementation's code
  id: erc1271
  for:
  - notes
- source: '0x5da49071b082018dc226ae680c3939856f67b3fd'
  file: src/interfaces/ITokenManager.sol
  line: 12
  has: Stable // Stable tokens of Unitas protocol, e.g., USD1, USD91
  says: the verified source names the Unitas protocol
  id: team-source
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8758d6ed, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unitas insurance-auction proxy over verified implementation 0x5da49071: every bid must carry
    an ECDSA signature recovering to the stored bid-manager key (a live EOA, the role''s only holder since deployment
    per the one grant log), which the guardian multisig (a live 2-of-3 Safe) can rotate. INFORMATIONAL PQ-17 notice,
    not LOW: if the bid-manager account takes real code, bidding reverts and a bidder that already took code cannot
    reveal its bid; cancelBid and refundBids refund without a signature (full-gas call, not a 2,300-gas transfer),
    so nothing locks. The signed paths are dormant but open: eight auctions exist, only the first drew bids, the
    contract is unpaused, and the guards for a new auction pass. project unitas-protocol from a verified-source
    line. Refuter agreed; no corrections.'
- who: "reader-48"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: createBid and reveal recover with plain ecrecover and require the bid-manager role (one EOA holder since deployment), the guardian Safe can rotate it, and refunds run without signatures so nothing locks"
  claims: "42303b65578ad9ffbdb6a353e3d7c75814af8b8a13905f5f98cbc2eb3c3386df"
related: []
---

## What happens

Every bid needs a signature that recovers to the stored bid-manager key. If that key's account takes real code, no new bid is possible until the guardian replaces it; an EIP-7702 delegation keeps working. A bidder that takes real code can no longer reveal its bid; direct calls still refund it.

## Evidence

- The [verified source](https://etherscan.io/address/0x5da49071b082018dc226ae680c3939856f67b3fd#code) recovers every bid's signature and requires the signer to hold the bid-manager role.
- The same [source](https://etherscan.io/address/0x5da49071b082018dc226ae680c3939856f67b3fd#code) lets only the bid manager reveal, and every revealed bid must carry the bidder's own signature.
- The [proxy](https://etherscan.io/address/0x8758d6edf78a6cf888a3edcaa32fedada5501ec9) is not paused; its latest auction closed in September 2024, unfinished, and a new auction's state guards pass.

## Reviewer notes

### Mechanism

createBid recovers the bidder's verification signature with a plain ecrecover call (ECDSAUpgradeable.recover, which reverts when ecrecover returns nothing) and requires the recovered address to hold BID_MANAGER_ROLE. The role is a stored set granted at initialization; its admin role is GUARDIAN_ROLE, held by a 2-of-3 multisig, so grantRole by that multisig installs a fresh key and revokeRole retires the old one. Under EIP-8151 an account that takes real code stops recovering (an EIP-7702 delegation still recovers), so every createBid reverts inside the recovery until the guardian rotates the key. revealBids is restricted to the bid-manager role, and each revealed bid must carry the bidder's own signature recovering to the stored bidder; if a bidder's account takes real code first, that recovery fails and the reveal batch reverts, but the bidder still gets its tokens back: cancelBid during the auction, refundBids with the fee after the reveal deadline, both direct calls. State at block 26,438,999: not paused; eight auctions created, all created; only the first (September 2024) drew bids, four, all revealed (auction-1), and the seven later ones have a zero bid count, so the signed paths last ran in September 2024. The state guards a new auction checks pass (reserve ratio below its cap, USDT floor price 1e18, USDT an asset token), so the auction manager can start the next auction. Its 0.00419696 ETH is the unclaimed auction fee, withdrawable only by the fee-withdrawer role.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not the rechecked-signature issue: each signature is checked in the call that uses it (a bid, a reveal); no party has already acted on one.
- Ruled out: No ERC-1271 fallback for an account with code: the final ERC-1271 selector is absent from the implementation's code (check erc1271), so the comparison runs on the raw recovery alone.
- Ruled out: No gas amount is fixed in the code: the recovery is a plain ecrecover call (check ecdsa), and the study lists no replay of a transaction of this contract.
- Ruled out: The bidder's reveal path is not a funds lock: cancelBid and refundBids are direct calls that need no signature (checks cancel, refund, refund-transfer).
- Ruled out: The implementation 0x5da49071b082018dc226ae680c3939856f67b3fd was dropped as locked implementation code; this card is the proxy that users call and that holds the state.
- Ruled out: The seven auctions after the first have a zero bid count, so the signed paths last ran in September 2024; the contract is not paused and a new auction can start (checks bids-1 to bids-8, paused, reserve-ok).
- Ruled out: A second way to resume bidding exists if the key is never rotated: the proxy's admin can upgrade the implementation; rotation by the guardian is the lighter fix.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
