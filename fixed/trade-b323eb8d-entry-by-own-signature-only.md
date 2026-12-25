---
id: trade-b323eb8d-entry-by-own-signature-only
format: 2
title: Traders whose accounts take real code cannot settle orders here
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a signer with real code; the other trader sends and loses the trade, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2'
  name: Trade
  code: verified
  code_url: https://etherscan.io/address/0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0de5e3c9d6761eda5d9dee09fe49e889ad3dbeb9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell traders to finish signed trades here before moving their accounts to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: getsigner
  source: '0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2'
  file: Trade.sol
  line: 372
  has: return ecrecover(keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hash)), sign.v, sign.r, sign.s);
  says: getSigner recovers with ecrecover over the eth-signed hash
  for:
  - action
  - evidence-1
  - what
- id: seller
  source: '0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2'
  file: Trade.sol
  line: 377
  has: require(seller == getSigner(hash, sign), "seller sign verification failed");
  says: verifySellerSign requires the recovered signer to equal the seller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: buyer
  source: '0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2'
  file: Trade.sol
  line: 382
  has: require(buyer == getSigner(hash, sign), "buyer sign verification failed");
  says: verifyBuyerSign requires the recovered signer to equal the buyer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-sign
  source: '0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2'
  file: Trade.sol
  line: 388
  has: require(_owner == getSigner(hash, sign), "Owner sign verification failed");
  says: verifyOwnerSign requires the collection owner's signature
  for:
  - what
- id: buy
  source: '0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2'
  file: Trade.sol
  line: 480
  has: function buyAsset(Order memory order, Sign memory sign) public returns(bool) {
  says: buyAsset is public and the buyer sends it
  for:
  - evidence-2
  - justification
  - what
- id: buy-seller
  source: '0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2'
  file: Trade.sol
  line: 483
  has: verifySellerSign(order.seller, order.tokenId, order.unitPrice, order.erc20Address, order.nftAddress, sign);
  says: buyAsset checks the seller's signature
  for:
  - notes
- id: buy-caller
  source: '0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2'
  file: Trade.sol
  line: 484
  has: order.buyer = msg.sender;
  says: buyAsset sets the caller as the buyer
  for:
  - evidence-2
- id: bid
  source: '0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2'
  file: Trade.sol
  line: 490
  has: function executeBid(Order memory order, Sign memory sign) public returns(bool) {
  says: executeBid is public and the seller sends it
  for:
  - evidence-2
  - justification
  - what
- id: bid-buyer
  source: '0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2'
  file: Trade.sol
  line: 492
  has: verifyBuyerSign(order.buyer, order.tokenId, order.amount, order.erc20Address, order.nftAddress, order.qty,
    sign);
  says: executeBid checks the buyer's signature
  for:
  - notes
- id: bid-caller
  source: '0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2'
  file: Trade.sol
  line: 493
  has: order.seller = msg.sender;
  says: executeBid sets the caller as the seller
  for:
  - evidence-2
- id: mint-buy
  source: '0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2'
  file: Trade.sol
  line: 456
  has: function mintAndBuyAsset(Order memory order, Sign memory ownerSign, Sign memory sign) public returns(bool){
  says: mintAndBuyAsset is public and the buyer sends it
  for:
  - what
- id: mint-bid
  source: '0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2'
  file: Trade.sol
  line: 468
  has: function mintAndExecuteBid(Order memory order, Sign memory ownerSign, Sign memory sign) public returns(bool){
  says: mintAndExecuteBid is public and the seller sends it
  for:
  - what
- id: trade
  source: '0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2'
  file: Trade.sol
  line: 432
  has: transferProxy.erc721safeTransferFrom(IERC721(order.nftAddress), order.seller, order.buyer, order.tokenId);
  says: tradeAsset moves the NFT from the seller to the buyer
  for:
  - evidence-3
- id: no-1271
  selector: '0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
- id: no-1271-legacy
  selector: '0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
  - evidence-1
- id: code
  code: '0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2'
  is: contract
  bytes: 7203
  says: the address runs its verified code directly, with no proxy
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 66 recoveries on this code, the last at block 14,814,906
  for:
  - notes
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b323eb8d, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Trade 0xb323eb8d: buyAsset (Trade.sol 480-488) and mintAndBuyAsset (456-466) are public and the buyer
    sends them; executeBid (490-497) and mintAndExecuteBid (468-478) are public and the seller sends them. Each
    checks verifySellerSign (483, 460; 375-378, require at 377) or verifyBuyerSign (492, 472; 380-383, require at
    382) against getSigner (371-373, ecrecover at 372); the mint paths also check verifyOwnerSign against the collection''s
    contractOwner (459, 471, 385-389). The functions set the caller as the counterparty (484, 493) and tradeAsset
    (424-454) moves the NFT and payment through the transfer proxy. PQ-21 entry-by-own-signature-only, migration
    notice, INFORMATIONAL, liveness: a seller, buyer or collection owner whose account takes real code cannot settle
    a trade; the counterparty sends the call and the signer''s account is never called before the check, so the
    signer cannot vouch; unfixed: no-vouch (lead ruling #4197). No ERC-1271 path; contract holds 0 ETH. Refuter
    r-b323eb8d agreed; draft and refute written in the reader session (subagent quota unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by source checks at the block: buyAsset, executeBid and the mint paths recover the seller, buyer or collection owner with ecrecover and require the order's trader, set the caller as the counterparty, move the NFT and payment, and there is no ERC-1271 path."
  claims: "8433118cedf5536cbd7546c751f7eb5c4840de14f8065d885e7fdadd7e7cb196"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the other trader sends the call and loses the trade when the signer's signature fails, so it calls the signer's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The other trader sends the call and loses the trade if the signer's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "18f06cba7b6334334c8bf9823af7fdee1b4686460e38b4bafd3f2c898080422d"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy-caller and bid-caller show the counterparty sends each fill and loses the trade when the other's signature fails: covered"
  claims: "18f06cba7b6334334c8bf9823af7fdee1b4686460e38b4bafd3f2c898080422d"
related: []
---

## What happens

buyAsset and mintAndBuyAsset settle a seller's signed order, executeBid and mintAndExecuteBid a buyer's; ecrecover must return the signer. The other trader sends the call and loses the trade if that signature fails, so it can call the signer's wallet first, which vouches.

## Evidence

- [Trade.sol](https://etherscan.io/address/0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2#code) recovers the seller in buyAsset and the buyer in executeBid with ecrecover and requires it to equal the order's trader; no ERC-1271 path.
- [buyAsset](https://etherscan.io/address/0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2#code) and executeBid are public and set the caller as the counterparty, so the signer is not the caller.
- [tradeAsset](https://etherscan.io/address/0xb323eb8d7c5c2fdb1e1408f75c8a20efed5764c2#code) moves the NFT and payment between the two parties through the transfer proxy.

## Reviewer notes

### Mechanism

Trade.sol: buyAsset (480-488) is public; the buyer sends it and it checks verifySellerSign(order.seller, ...) (483, 375-378), which requires seller == getSigner(hash, sign) (377); getSigner (371-373) calls ecrecover over the eth-signed hash (372). executeBid (490-497) is public; the seller sends it and checks verifyBuyerSign(order.buyer, ...) (492, 380-383), which requires buyer == getSigner(hash, sign) (382). mintAndBuyAsset (456-466) and mintAndExecuteBid (468-478) do the same and also check verifyOwnerSign (459, 471, 385-389), which requires the collection's contractOwner() signature. buyAsset sets order.buyer = msg.sender (484) and executeBid sets order.seller = msg.sender (493); tradeAsset (424-454) then moves the NFT (432-441) and the payment (443-449) through the transfer proxy. Neither ERC-1271 selector is in the runtime code, so an empty recovery does not equal a nonzero trader and the require reverts. The other trader sends the call and loses the trade when the signer's signature fails, so it can call the signer's wallet first, whose code vouches. The contract holds 0 ETH at the block. The census records 66 recoveries on this code, the last at block 14,814,906.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for traders with real code: the runtime code has neither isValidSignature selector and getSigner recovers with ecrecover only.
- Ruled out: a direct call for the signed trade: buyAsset, executeBid, mintAndBuyAsset and mintAndExecuteBid are the functions that settle an order and all need the signer's signature (483, 492, 460, 472).
- Ruled out: the signer is the caller: buyAsset sets msg.sender as the buyer (484) and executeBid sets msg.sender as the seller (493), so the signer is the other party.
- Ruled out: the signer is called first: the functions check the signatures before tradeAsset (432-449) and never call the signer's account.
- Ruled out: a fixed or tight gas amount: ecrecover is called with all remaining gas (372).
- Ruled out: a closed path: the contract is not a proxy and the census records 66 recoveries, the last at block 14,814,906.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
