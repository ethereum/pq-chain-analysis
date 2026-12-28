---
id: swap-eb8cab2f-signed-bid-ecdsa-only
format: 2
title: Ribbon's Swap takes bidders' approved tokens on ECDSA-only bid signatures
status: confirmed
severity: MEDIUM
justification: A forged bid takes a bidder's approved tokens; only an upgrade by the admin multisig can change the check.
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xeb8cab2f4663247db8eafb556f498c861bb4e161"
  name: "Swap"
  project: ribbon-finance
  label:
  code: verified
  code_url: https://etherscan.io/address/0xeb8cab2f4663247db8eafb556f498c861bb4e161#code
  proxy_of: "0xa37e332ce625429b1978c33eb2f583c469b44b08"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x223d59fa315d7693df4238d1a5748c964e615923"
value:
  usd: 111987
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade Swap to verify bids with ERC-1271 or a post-quantum scheme, or retire it and ask bidders to revoke approvals.
evidence_level: source
checks:
- id: project
  ref: https://github.com/ribbon-finance/ribbon-v2/blob/9a7c788f123cf1e82b207b1ddbcddcab14727019/constants/constants.ts#L417-L419
  says: Ribbon's own repository lists this address as its mainnet Swap contract
  for: [project]
- id: impl
  storage: "0xeb8cab2f4663247db8eafb556f498c861bb4e161"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0xa37e332ce625429b1978c33eb2f583c469b44b08"
  says: the proxy runs the Swap implementation
  for: [what, notes]
- id: recover
  source: "0xa37e332ce625429b1978c33eb2f583c469b44b08"
  file: contracts/utils/Swap.sol
  line: 520
  has: "ecrecover("
  says: _getSignatory recovers a bid's signer with the bare ecrecover precompile
  for: [what, evidence-1, justification]
- id: match
  source: "0xa37e332ce625429b1978c33eb2f583c469b44b08"
  file: contracts/utils/Swap.sol
  lines: [421, 425]
  has: "require(signatory != address(0), \"SIGNATURE_INVALID\"); if (bid.signerWallet != signatory) { require(authorized[bid.signerWallet] == signatory, \"UNAUTHORIZED\"); }"
  says: the signer must be the bidder named in the bid or the delegate that bidder authorised
  for: [what, evidence-1, notes]
- id: pull
  source: "0xa37e332ce625429b1978c33eb2f583c469b44b08"
  file: contracts/utils/Swap.sol
  lines: [472, 476]
  has: "IERC20(details.biddingToken).safeTransferFrom( bid.signerWallet, details.seller, bid.sellAmount - feeAmount );"
  says: a settled bid pulls the bidder's bidding token to the offer's seller
  for: [what, evidence-1, justification]
- id: open-offer
  source: "0xa37e332ce625429b1978c33eb2f583c469b44b08"
  file: contracts/utils/Swap.sol
  line: 138
  has: ") external override returns (uint256 swapId) {"
  says: createOffer has no access modifier, so anyone can open an offer with a token of their choice
  for: [what, notes]
- id: seller-settles
  source: "0xa37e332ce625429b1978c33eb2f583c469b44b08"
  file: contracts/utils/Swap.sol
  line: 203
  has: "seller == msg.sender,"
  says: settleOffer needs only the offer's seller as caller
  for: [what, notes]
- id: no1271
  selector: "0xa37e332ce625429b1978c33eb2f583c469b44b08"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never calls ERC-1271, so there is no path for account code
  for: [evidence-2, notes]
- id: nopause
  selector: "0xa37e332ce625429b1978c33eb2f583c469b44b08"
  fn: pause()
  absent: true
  says: the implementation has no pause
  for: [notes]
- id: upgrade
  selector: "0xeb8cab2f4663247db8eafb556f498c861bb4e161"
  fn: upgradeTo(address)
  says: the proxy has an upgrade function
  for: [evidence-2, justification, action]
- id: admin
  storage: "0xeb8cab2f4663247db8eafb556f498c861bb4e161"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x223d59fa315d7693df4238d1a5748c964e615923"
  says: the proxy's admin is 0x223d59fa315d7693df4238d1a5748c964e615923
  for: [evidence-2, justification]
- id: admin-code
  code: "0x223d59fa315d7693df4238d1a5748c964e615923"
  is: contract
  bytes: 170
  says: the admin is a 170-byte Safe proxy
  for: [evidence-2, justification]
- id: admin-threshold
  call: "0x223d59fa315d7693df4238d1a5748c964e615923"
  fn: getThreshold()(uint256)
  is: 2
  says: the admin Safe needs 2 owner signatures
  for: [evidence-2, justification]
- id: admin-owners
  call: "0x223d59fa315d7693df4238d1a5748c964e615923"
  fn: getOwners()(address[])
  is: ["0xaadc76c6e4abeeb52d764443357f6e75db28f0e1", "0xc1b42c1e79518eb05e566c3c41facd6bbfebe544", "0xbadd9e32a93221183a7f72d1b001e2d23ee7e905"]
  says: the admin Safe has three owners
  for: [notes]
- id: owner
  call: "0xeb8cab2f4663247db8eafb556f498c861bb4e161"
  fn: owner()(address)
  is: "0x77da011d5314d80be59e939c2f7ec2f702e1dcc4"
  says: the contract owner, who sets only fees and price feeds
  for: [notes]
- id: offers
  call: "0xeb8cab2f4663247db8eafb556f498c861bb4e161"
  fn: offersCounter()(uint256)
  is: 985
  says: 985 offers have been opened on this contract
  for: [notes]
- id: approval-top
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: allowance(address,address)(uint256)
  args: ["0x9b2430d6da522422091be37cc7b60f73822f5b9b", "0xeb8cab2f4663247db8eafb556f498c861bb4e161"]
  is: 115792089237316195423570985008687907853269984665640564039457584007888035501471
  says: "the largest approver has an all but unlimited USDC allowance to Swap"
  for: [what, whose, notes]
- id: approval-top-balance
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x9b2430d6da522422091be37cc7b60f73822f5b9b"]
  is: 34601361636
  says: "that approver holds 34,601.36 USDC"
  for: [what, whose, notes]
- id: approvals
  ref: https://github.com/ethereum/pq-chain-analysis/blob/a37e3a89e086ed1f6e8113175e9b2183e1fc3282/option-venues/README.md
  says: "36 accounts could lose 59,842 USDC, 16.26 WETH, 0.317 WBTC, 151.9 AAVE, 0.199 rETH and 3.1 UNI to forged bids at the block"
  for: [whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: A forged bid takes a bidder's approved tokens and anyone can open the offer; 36 approvers can lose about $112,000 in seven tokens; the admin Safe can upgrade. MEDIUM."
  claims: "6acd998a4bce51b3f9092f443494fd5607d288a9543e02bf6029e8b38872e463"
related: []
---

## What happens

Ribbon's vaults sold their weekly options here. A bid counts if its ECDSA signature recovers to the bidder, and settling it pulls the bidder's approved tokens. Anyone can open an offer, so a quantum attacker who forges a bidder's key can sell that bidder a worthless token for everything approved.

## Evidence

- Lines 421-476 of the [verified Swap](https://etherscan.io/address/0xa37e332ce625429b1978c33eb2f583c469b44b08#code): `ecrecover` must give the bidder or its delegate, then the bidder's tokens move to the seller.
- No ERC-1271 path; the [proxy](https://etherscan.io/address/0xeb8cab2f4663247db8eafb556f498c861bb4e161#code) can be upgraded by a 2-of-3 Safe.

## Reviewer notes

### Mechanism

createOffer (lines 132-187) is open to anyone: the caller becomes the seller of any token it holds and approves, and a price feed is required only when the token answers isPut() true. settleOffer (194-240) needs only the seller as caller and runs _swap (412-488) on each bid: _getSignatory (518-541) recovers the EIP-712 Bid with bare ecrecover, which must be nonzero and equal bid.signerWallet or authorized[bid.signerWallet], set by the bidder itself (247-251). Then the seller's token goes to the bidder and the bidder's bidding token, up to its allowance, goes to the seller (and a referral fee to the referrer). Guards: a per-signatory nonce bitmap (the forger picks a fresh nonce), the chain id, and the minimum size and price chosen by the offer's creator, i.e. the forger. No pause, no expiry on bids. The signed path is live at the block.

### Checks

- Block 26,650,000: implementation slot 0xa37e…4b08, whose verified contracts/utils/Swap.sol is identical to ribbon-v2 at commit 9a7c788f. Admin slot 0x223d…5923, a Safe with threshold 2 and three owners. owner() 0x77da…dcc4 can only set fees (111-118) and price feeds (609-615). offersCounter 985. It holds nothing itself. The value is what a forged bid can take at the block, in seven main tokens: the smaller of allowance and balance over 36 accounts, 59,842.01 USDC, 16.2553 WETH, 0.3172 WBTC, 151.92 AAVE, 0.1989 rETH and 3.10 UNI. The bidders' allowances in 978 other tokens, mostly option tokens, were not read.
- Rating, exposure table: (1) a CRQC takes approved bidders' tokens, including bidders who moved to post-quantum accounts; post-quantum accounts cannot bid. (2) The fix is an upgrade by the admin Safe. (3) MEDIUM.
- Ruled out: an ERC-1271 path and a pause (selectors absent from the implementation).

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-17: filed for #3368, MEDIUM (exposure rubric, step 3: upgrade by the admin Safe).
- 2026-12-27: the open question answered (who still has approvals, and how much); value moved from what the contract holds to those approvals; confirmed.
