---
id: auctionmanager-3216fb01-platform-signer
format: 2
title: Highlight's AuctionManager takes bids on one forgeable platform key's terms
status: confirmed
severity: MEDIUM
justification: A forged platform key bids under the reserve and stretches auctions at will; only an upgrade changes the scheme.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-16
block: 26640000
contract:
  address: "0x3216fb0105f64cc375e2f431d1a6d00a1a955559"
  name: "AuctionManager"
  project: highlight
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3216fb0105f64cc375e2f431d1a6d00a1a955559#code
  proxy_of: "0x3623b747558fd041f0ba5452fc360028de4c3797"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe637e568e1e12a45528aa4069fe200e4276c8ae5"
value:
  usd: 2
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade AuctionManager to verify bid claims with a post-quantum scheme; another ECDSA executor key does not help.
evidence_level: executed
checks:
- id: recover
  source: "0x3623b747558fd041f0ba5452fc360028de4c3797"
  file: contracts/auction/AuctionManager.sol
  line: 652
  has: "return _hashTypedDataV4(keccak256(_claimABIEncoded(claim))).recover(signature);"
  says: a bid claim's signer is recovered with ECDSA over the EIP-712 hash
  for: [what, evidence-1]
- id: check
  source: "0x3623b747558fd041f0ba5452fc360028de4c3797"
  file: contracts/auction/AuctionManager.sol
  line: 671
  has: "require(_isPlatformExecutor(signer), \"Claim signer not executor\");"
  says: the recovered signer must be a platform executor
  for: [what, evidence-1, justification]
- id: reserve-from-claim
  source: "0x3623b747558fd041f0ba5452fc360028de4c3797"
  file: contracts/auction/AuctionManager.sol
  lines: [672, 675]
  has: "claim.bidPrice >= claim.reservePrice"
  says: the reserve a first bid must meet is the one in the signed claim
  for: [what, justification, notes]
- id: buffer-from-claim
  source: "0x3623b747558fd041f0ba5452fc360028de4c3797"
  file: contracts/auction/AuctionManager.sol
  lines: [262, 266]
  has: "auction.endTime = block.timestamp.add(claim.buffer);"
  says: a bid moves the auction's end to now plus the buffer in the signed claim
  for: [what, justification, notes]
- id: pay-bid
  source: "0x3623b747558fd041f0ba5452fc360028de4c3797"
  file: contracts/auction/AuctionManager.sol
  line: 553
  has: "require(msg.value >= claim.bidPrice, \"Invalid native gas token payment\");"
  says: the bidder pays the bid price the claim names
  for: [notes]
- id: executors
  call: "0x3216fb0105f64cc375e2f431d1a6d00a1a955559"
  fn: platformExecutors()(address[])
  is: ["0x308c9392223c1e283de54558e99344437ff623d2"]
  says: the executor set holds one account at the block
  for: [what, evidence-2, notes]
- id: executor-key
  code: "0x308c9392223c1e283de54558e99344437ff623d2"
  is: empty
  says: the executor is a key with no code
  for: [what, evidence-2, justification]
- id: executor-signed
  nonce: "0x308c9392223c1e283de54558e99344437ff623d2"
  min: 1
  says: the executor key has sent a transaction, so its public key is on chain
  for: [evidence-2, notes]
- id: forged-claim-accepted
  call: "0x3216fb0105f64cc375e2f431d1a6d00a1a955559"
  data: "0xfe1da5143661323933366161663363343262646132343531306232300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b49d20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000041d2ebfcac1e9f226c58ba0beb9cdd79228f59da3a6001af69946647c12e1e92667118d80fd340189d7c04789b04a9ef16a6fb0b04cd9c8457f4b26cb3e18f3c9c1b00000000000000000000000000000000000000000000000000000000000000"
  override:
    "0x3216fb0105f64cc375e2f431d1a6d00a1a955559":
      stateDiff:
        "0x1ba0a898728b763897e8038d7f8e07704791d09f765f4fbaec1bd54ba9aa1a7d": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: with a test key in the executor set, verifyClaim accepts its zero-price, zero-reserve claim
  for: [what, notes]
- id: forged-claim-refused
  call: "0x3216fb0105f64cc375e2f431d1a6d00a1a955559"
  data: "0xfe1da5143661323933366161663363343262646132343531306232300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b49d20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000041d2ebfcac1e9f226c58ba0beb9cdd79228f59da3a6001af69946647c12e1e92667118d80fd340189d7c04789b04a9ef16a6fb0b04cd9c8457f4b26cb3e18f3c9c1b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "Claim signer not executor"
  says: with real state the same claim is refused because the test key is not an executor
  for: [what, evidence-3, notes]
- id: forged-bid
  call: "0x3216fb0105f64cc375e2f431d1a6d00a1a955559"
  data: "0x786c58ae3661323933366161663363343262646132343531306232300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b49d20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000041d2ebfcac1e9f226c58ba0beb9cdd79228f59da3a6001af69946647c12e1e92667118d80fd340189d7c04789b04a9ef16a6fb0b04cd9c8457f4b26cb3e18f3c9c1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override:
    "0x3216fb0105f64cc375e2f431d1a6d00a1a955559":
      stateDiff:
        "0x1ba0a898728b763897e8038d7f8e07704791d09f765f4fbaec1bd54ba9aa1a7d": "0x0000000000000000000000000000000000000000000000000000000000000001"
        "0x72ec1cd4a8d491a458f924d2f2ef2f73ab86a299facd32e6f869931ee6716a0c": "0x000000000000000000000000000000000000000000000000000000006b4c3e00"
  is: "0x"
  says: with the test key trusted and the auction's end moved later, a forged first bid of zero ETH succeeds
  for: [what, evidence-3, notes]
- id: bid-expired
  call: "0x3216fb0105f64cc375e2f431d1a6d00a1a955559"
  data: "0x786c58ae3661323933366161663363343262646132343531306232300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b49d20000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000041d2ebfcac1e9f226c58ba0beb9cdd79228f59da3a6001af69946647c12e1e92667118d80fd340189d7c04789b04a9ef16a6fb0b04cd9c8457f4b26cb3e18f3c9c1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  override:
    "0x3216fb0105f64cc375e2f431d1a6d00a1a955559":
      stateDiff:
        "0x1ba0a898728b763897e8038d7f8e07704791d09f765f4fbaec1bd54ba9aa1a7d": "0x0000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "Auction expired"
  says: at its real end time the tested auction takes no bid, forged or not
  for: [notes]
- id: tested-auction
  call: "0x3216fb0105f64cc375e2f431d1a6d00a1a955559"
  data: "0xd1add5cc3661323933366161663363343262646132343531306232300000000000000000"
  is: "0x0000000000000000000000007737b8904246b81169641aaf613e15d053e26cfb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c9a420e7586d5efedaa1289f31635aa7de3fe910000000000000000000000000c9a420e7586d5efedaa1289f31635aa7de3fe910000000000000000000000000000000000000000000000000000000006a3bab900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000c"
  says: the tested auction is live on chain with no bid and an end time of 1,782,295,440
  for: [notes]
- id: tested-auction-created
  logs: "0x3216fb0105f64cc375e2f431d1a6d00a1a955559"
  topic: "0xc0f62773798a2ec429dfa963237b4bd66b86e98216edfc09ae708f416cd7fe60"
  from: 25286332
  to: 25286332
  count: 1
  has: "3661323933366161663363343262646132343531306232300000000000000000"
  says: the tested auction was created at block 25,286,332
  for: [evidence-3, notes]
- id: tested-auction-tx
  tx: "0xdf8eb4cb6f366c232459c7e13806b93b9c943cd6a6ee27cd406562bd4d1316cd"
  to: "0x7737b8904246b81169641aaf613e15d053e26cfb"
  ok: true
  says: the collection's transaction that created the tested auction succeeded
  for: [evidence-3]
- id: held
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: getEthBalance(address)(uint256)
  args: ["0x3216fb0105f64cc375e2f431d1a6d00a1a955559"]
  is: 1100000000000000
  says: AuctionManager holds 0.0011 ETH at the block
  for: [whose, notes]
- id: platform-cut
  source: "0x3623b747558fd041f0ba5452fc360028de4c3797"
  file: contracts/auction/AuctionManager.sol
  lines: [343, 355]
  has: "uint256 platformCut = highestBidderData.amount.mul(_platformCutBPS).div(10000);"
  says: fulfillAuction pays a winning bid's payment recipient all but the platform's cut, and the platform its cut
  for: [whose, notes]
- id: platform-cut-bps
  source: "0x3623b747558fd041f0ba5452fc360028de4c3797"
  file: contracts/auction/AuctionManager.sol
  line: 159
  has: "_platformCutBPS = 500;"
  says: the platform's cut is 500 basis points, 5% of a winning bid
  for: [whose, notes]
- id: create-auction
  source: "0x3623b747558fd041f0ba5452fc360028de4c3797"
  file: contracts/auction/AuctionManager.sol
  lines: [122, 126]
  has: "auction.collection == msg.sender || IOwnable(auction.collection).owner() == msg.sender,"
  says: a collection or its owner creates auctions, so the signed path opens with each new auction
  for: [notes]
- id: add-executor
  source: "0x3623b747558fd041f0ba5452fc360028de4c3797"
  file: contracts/auction/AuctionManager.sol
  line: 173
  has: "function addPlatformExecutor(address _executor) external onlyOwner {"
  says: the owner can add executor addresses, still checked with ECDSA
  for: [justification, action, notes]
- id: remove-executor
  source: "0x3623b747558fd041f0ba5452fc360028de4c3797"
  file: contracts/auction/AuctionManager.sol
  line: 183
  has: "function deprecatePlatformExecutor(address _executor) external onlyOwner {"
  says: the owner can remove executor addresses
  for: [notes]
- id: upgrade
  source: "0x3623b747558fd041f0ba5452fc360028de4c3797"
  file: contracts/auction/AuctionManager.sol
  line: 531
  has: "function _authorizeUpgrade(address) internal override onlyOwner {}"
  says: the owner can upgrade the implementation
  for: [justification, action, notes]
- id: owner
  call: "0x3216fb0105f64cc375e2f431d1a6d00a1a955559"
  fn: owner()(address)
  is: "0xe637e568e1e12a45528aa4069fe200e4276c8ae5"
  says: the owner is the Highlight Safe
  for: [justification, action, notes]
- id: owner-threshold
  call: "0xe637e568e1e12a45528aa4069fe200e4276c8ae5"
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs two signatures
  for: [notes]
- id: team
  ref: "https://github.com/highlightxyz/hl-evm-contracts/blob/1141c57475e37ab1ab1bf05948d070ad2df1736f/protocol-addresses.json#L7"
  says: Highlight's repository lists this address as its Ethereum AuctionManager
  for: [project]
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bid claims recovered with ECDSA and checked against a one-key executor set; no auction live for bids at the block (110 auctions on 91 collections: 86 expired LIVE_ON_CHAIN, 24 FULFILLED); 0.0011 ETH held are three expired auctions' winning bids, 95% to payment recipients and 5% to the platform, whose mixed; owner Safe threshold 2 can upgrade."
  claims: "d440ed75da29ce2bb9becbeaa2fafee9a4fb2512ff06f5b9a3fd341cc2daf9b3"
related:
- auctionmanager-3216fb01-rotate-signer-before-migrating
---
## What happens

Highlight's AuctionManager runs English auctions where every bid needs a claim signed by the platform's one executor key, checked with ECDSA. The claim sets the reserve and how far a bid pushes the end. A quantum attacker with the key bids below the reserve, even zero, and stretches auctions.

## Evidence

- [bid](https://etherscan.io/address/0x3623b747558fd041f0ba5452fc360028de4c3797#code) recovers the claim signer with ECDSA (line 652) and requires a platform executor (line 671); reserve and buffer come from the claim.
- The executor set holds one account, [a key with no code](https://etherscan.io/address/0x308c9392223c1e283de54558e99344437ff623d2) that has sent a transaction, so its public key is known.
- With a test key trusted and the end of an [auction](https://etherscan.io/tx/0xdf8eb4cb6f366c232459c7e13806b93b9c943cd6a6ee27cd406562bd4d1316cd) moved later, a zero-ETH first bid signed by that key succeeds; real state refuses it.

## Reviewer notes

### Mechanism

bid (line 250) recovers the EIP-712 claim signer (line 652) and requires it in the executor set (line 671). The claim sets the reserve a first bid must meet (lines 672-675), the buffer that moves the end to now plus that amount (lines 262-266), the minimum increment and the per-account cap; the bidder pays the claimed bid price (line 553) and the previous bid is refunded. A forger wins tokens below the reserve or pushes an auction's end out at will, so the seller loses the sale. The path is open wherever an auction is live; a collection or its owner creates auctions (lines 122-126). No auction is live for bids at the block: the 110 auctions the explorer's log index names, on 91 collections, were read at the block, and the 86 still marked LIVE_ON_CHAIN have all ended (the latest end is 1,782,295,440, before the block's 1,797,389,387); 24 are FULFILLED and none cancelled. Three expired auctions still hold a bidder's bid (0.001, 0.0001 and 0 ETH), summing to the 0.0011 ETH the contract holds (held); fulfillAuction splits a winning bid 95% to the auction's payment recipient and 5% to the platform (platform-cut, platform-cut-bps): mixed. The executor set holds one key with no code that has sent a transaction. addPlatformExecutor and deprecatePlatformExecutor (lines 173, 183) change which addresses are trusted, still under ECDSA; the scheme changes by an upgrade (_authorizeUpgrade onlyOwner, line 531) by the owner, a Safe with threshold 2: a fix by upgrade, MEDIUM.

### Checks

- Signed-path test at the block on the auction created at block 25,286,332 (live on chain, no bid, ended at 1,782,295,440): with the executor set's index slot for a test key set to 1, verifyClaim accepts a zero-price, zero-reserve claim signed by the test key, and bid reverts "Auction expired". With the auction's end time slot also set later, the forged first bid of 0 ETH succeeds and mints the edition into escrow. With real state the claim reverts "Claim signer not executor".
- All 110 auctions of the explorer's log index of EnglishAuctionCreated (91 collections; last created at block 25,286,332) read with getFullAuctionData at the block: 86 LIVE_ON_CHAIN and all past their end time (latest end 1,782,295,440), 24 FULFILLED, none cancelled. Three expired ones have a bidder and a bid (0.001, 0.0001 and 0 ETH), summing to the 0.0011 ETH the contract holds (held); fulfillAuction pays 95% to the payment recipient and 5% to the platform (platform-cut, platform-cut-bps).
- Owner and Safe threshold read through calls; the deployment list in Highlight's repository names this address.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3246.
- 2026-12-17: confirmed for #3273 (DeepSeek): whose mixed (0.0011 ETH of three expired auctions' bids, 95% to payment recipients and 5% to the platform); no auction live for bids at the block; 110 auctions on 91 collections.
