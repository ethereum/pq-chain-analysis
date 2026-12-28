---
id: allowlistoffchainmanaged-0f4648d9-fixed-signer
format: 2
title: Allow-listed auction bids stop if the list signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, bidders lose the bid and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f4648d997e486ce06577d6ee2fecbca84b834f4'
  name: AllowListOffChainManaged
  code: verified
  code_url: https://etherscan.io/address/0x0f4648d997e486ce06577d6ee2fecbca84b834f4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep each allow-list signing key free of real code until every auction naming it is settled; name a new
  key in later auctions.
evidence_level: source
checks:
- id: recover
  source: '0x0f4648d997e486ce06577d6ee2fecbca84b834f4'
  file: contracts/allowListExamples/AllowListOffChainManaged.sol
  lines:
  - 68
  - 69
  has: ecrecover(
  says: isAllowedBy recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x0f4648d997e486ce06577d6ee2fecbca84b834f4'
  file: contracts/allowListExamples/AllowListOffChainManaged.sol
  line: 79
  has: if (abi.decode(allowListData, (address)) == signer) {
  says: the recovered address must equal the signer stored in the auction's access data
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x0f4648d997e486ce06577d6ee2fecbca84b834f4'
  file: contracts/EasyAuction.sol
  lines:
  - 277
  - 283
  has: '"user not allowed to place order"'
  says: a bid reverts unless the allow-list manager returns the magic value
  for:
  - justification
  - what
- id: store
  source: '0x0f4648d997e486ce06577d6ee2fecbca84b834f4'
  file: contracts/EasyAuction.sol
  line: 211
  has: auctionAccessData[auctionCounter] = accessManagerContractData;
  says: the signer data is stored when the auction starts
  for:
  - action
  - evidence-3
  - what
- id: start
  source: '0x0f4648d997e486ce06577d6ee2fecbca84b834f4'
  file: contracts/EasyAuction.sol
  lines:
  - 162
  - 164
  has: ) public returns (uint256) {
  says: initiateAuction, which takes the allow-list contract and data, is public
  for:
  - action
  - evidence-3
- id: phase
  source: '0x0f4648d997e486ce06577d6ee2fecbca84b834f4'
  file: contracts/EasyAuction.sol
  line: 24
  has: block.timestamp < auctionData[auctionId].auctionEndDate,
  says: bids are taken only before the auction's end date
  for:
  - notes
- id: cancel
  source: '0x0f4648d997e486ce06577d6ee2fecbca84b834f4'
  file: contracts/EasyAuction.sol
  lines:
  - 342
  - 345
  has: atStageOrderPlacementAndCancelation(auctionId)
  says: cancelling an order is gated only by the cancellation window, not by the allow list
  for:
  - justification
- id: mgr547
  call: '0x0b7ffc1f4ad541a4ed16b40d8c37f0929158d101'
  fn: auctionAccessManager(uint256)(address)
  args:
  - '547'
  is: '0x0f4648d997e486ce06577d6ee2fecbca84b834f4'
  says: auction 547 of the auction contract uses this contract as its allow list
  for:
  - evidence-2
- id: data547
  call: '0x0b7ffc1f4ad541a4ed16b40d8c37f0929158d101'
  fn: auctionAccessData(uint256)(bytes)
  args:
  - '547'
  is: '0x00000000000000000000000019b11e2866f74e3049207fa34fe044a53011dbda'
  says: auction 547's allow-list signer
  for:
  - evidence-2
- id: end547
  call: '0x0b7ffc1f4ad541a4ed16b40d8c37f0929158d101'
  fn: auctionData(uint256)(address,address,uint256,uint256,bytes32,uint256,uint256,bytes32,bytes32,uint96,bool,bool,uint256,uint256)
  args:
  - '547'
  is:
  - '0x00381e775c3bebd800b4c31c70c3b9ed06aec962'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '1706302800'
  - '1706349600'
  - '0x000000000000337900000000002386f26fc100000000003635c9adc5dea00000'
  - '10000000000000000'
  - '0'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  - false
  - true
  - '0'
  - '15000000000000000'
  says: auction 547's bidding ended at 1706349600 (2024-01-27); its clearing price order is 0 (not settled) and
    isAtomicClosureAllowed is true
  for:
  - evidence-2
- id: signercode
  code: '0x19b11e2866f74e3049207fa34fe044a53011dbda'
  is: delegation
  says: auction 547's signer holds an EIP-7702 delegation, not real code, so its signatures still recover
  target: '0x8332a5c2f00ab7e20c53210be2192aea7bdc77f0'
  for:
  - notes
- id: atomic
  source: '0x0f4648d997e486ce06577d6ee2fecbca84b834f4'
  file: contracts/EasyAuction.sol
  lines:
  - 419
  - 423
  has: auctionData[auctionId].isAtomicClosureAllowed,
  says: settleAuctionAtomically runs in the solution-submission phase when atomic closure is allowed
  for:
  - evidence-2
- id: atomicplace
  source: '0x0f4648d997e486ce06577d6ee2fecbca84b834f4'
  file: contracts/EasyAuction.sol
  lines:
  - 439
  - 447
  has: _placeSellOrders(
  says: settleAuctionAtomically places one order through _placeSellOrders, which asks the allow list, then settles
  for:
  - action
  - evidence-2
- id: stage
  source: '0x0f4648d997e486ce06577d6ee2fecbca84b834f4'
  file: contracts/EasyAuction.sol
  line: 44
  has: auctionData[auctionId].clearingPriceOrder == bytes32(0),
  says: the solution-submission phase lasts after the end date until a clearing price is set
  for:
  - action
  - evidence-2
- id: clear
  source: '0x0f4648d997e486ce06577d6ee2fecbca84b834f4'
  file: contracts/EasyAuction.sol
  line: 560
  has: auctionAccessManager[auctionId] = address(0);
  says: settlement removes the auction's allow list
  for:
  - action
- id: "who-sends"
  source: "0x0f4648d997e486ce06577d6ee2fecbca84b834f4"
  file: "contracts/EasyAuction.sol"
  line: 229
  has: "function placeSellOrders("
  says: "placeSellOrders doesn't limit who sends it: any account can bring the signature"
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
  pattern: PQ-19
reviews:
- who: r-0f4648d9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: AllowListOffChainManaged: bids pass only with a signature from the signer an auction stored at its
    start, which nothing can replace while it runs, and no bidder can do it by a plain call: fixed-signer (PQ-17),
    INFORMATIONAL, not a signed shortcut. Auction 547 is unsettled with atomic closure, so the path is live. Refuter
    disagreed on the state; corrected; a fresh refuter agreed.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isAllowedBy compares ecrecover with the auction's stored signer; auction 547 reads unsettled with atomic closure; initiateAuction open to anyone"
  claims: "4fa64e7f93755f04b3b555add49135fa733a49caf2548b461dcf0c7938add939"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isAllowedBy recovers with ecrecover and compares to the auction-stored signer (lines 68-79), no ERC-1271; auction 547 unsettled with atomic closure, signer delegated; bidders lose, unfixed third-party"
  claims: "a4d79e54b2bf35c96f17bcc430166f7cbe120059ed71e637c775f73fdc57dfc4"
related: []
---

## What happens

This contract tells the auction contract whether a bidder may bid: it recovers an ECDSA signature and compares it with the signer stored when that auction started. If that signer's account takes real code, nobody can bid in that auction. Bidders cannot make it vouch; a 7702 delegation still works.

## Evidence

- [isAllowedBy](https://etherscan.io/address/0x0f4648d997e486ce06577d6ee2fecbca84b834f4#code) recovers the signer with ecrecover and accepts only the address the auction stored; it has no ERC-1271 path.
- [Auction 547](https://etherscan.io/address/0x0b7ffc1f4ad541a4ed16b40d8c37f0929158d101#readContract) uses this contract and is unsettled with atomic closure on, so one signed bid can still settle it.
- [initiateAuction](https://etherscan.io/address/0x0b7ffc1f4ad541a4ed16b40d8c37f0929158d101#code) is open to anyone, so a new auction can name this contract and any signer.

## Reviewer notes

### Mechanism

placeSellOrders and placeSellOrdersOnBehalf (EasyAuction.sol 229-264) run only while block.timestamp < auctionEndDate (22-28). _placeSellOrders (275-284) calls isAllowed on the auction's stored allow-list manager when it is set. isAllowed (AllowListOffChainManaged.sol 49-55) passes msg.sender as the allower; isAllowedBy (57-84) recovers an EIP-191 signature over (domainSeparator, user, auctionId) with ecrecover and compares it with the address decoded from auctionAccessData(auctionId) of the calling auction contract. That data is written only by initiateAuction (210-211) and deleted at settlement (560-561); nothing replaces it during an auction. A signer with real code makes ecrecover return nothing, so isAllowedBy returns 0 and the bid reverts. Cancelling (342-345), settling and claiming do not consult the allow list. After the end date, settleAuctionAtomically (413-447) still places one order through _placeSellOrders while the auction is unsettled and atomic closure is allowed. State at the block: auction 547 names this contract and a signer holding an EIP-7702 delegation; its bidding ended but it is unsettled with atomic closure allowed, so the signed path is live until someone settles it, and anyone can open it again with a new auction. Amended text: bidders need the key's signature and lose the bid when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-19 (the row's claim): the signed act is the allow-list signer's approval of a bidder; neither the signer nor the bidder can grant it by a direct call, so there is no direct twin.
- Ruled out: PQ-15: a bidder holding an allow-list signature has given nothing up before bidding; existing orders can still be cancelled and claimed without the allow list.
- Ruled out: ERC-1271: isAllowedBy has no code check and no isValidSignature call (lines 57-84).
- Ruled out: A setter for a running auction's signer: auctionAccessData is written only at lines 211 and 561 of EasyAuction.sol.
- Ruled out: Refuter (accepted): auction 547 is not over; its atomic settlement still takes one allow-listed order, so the state is live and the key must stay free of real code until settlement.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
