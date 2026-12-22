---
id: dodolimitorder-093b68bf-entry-by-own-signature-only
format: 2
title: DODO makers and RFQ takers lose fills if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The taker sends fillLimitOrder and an admin sends the RFQ match, so a maker or RFQ taker cannot vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x093b68bfe0859d3c857fc3529952897c30dd17eb'
  name: DODOLimitOrder
  code: verified
  code_url: https://etherscan.io/address/0x093b68bfe0859d3c857fc3529952897c30dd17eb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell makers and RFQ takers to have their orders filled before their account takes real code; a taker or
  admin sends the fill.
evidence_level: source
checks:
- id: fill
  source: '0x093b68bfe0859d3c857fc3529952897c30dd17eb'
  file: DODOLimitOrder.sol
  lines:
  - 618
  - 624
  has: function fillLimitOrder(
  says: fillLimitOrder is the limit-order fill entry point
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker
  source: '0x093b68bfe0859d3c857fc3529952897c30dd17eb'
  file: DODOLimitOrder.sol
  line: 630
  has: require(order.taker == msg.sender, "DLOP:PRIVATE_ORDER");
  says: only the order's taker can call fillLimitOrder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x093b68bfe0859d3c857fc3529952897c30dd17eb'
  file: DODOLimitOrder.sol
  line: 632
  has: require(ECDSA.recover(orderHash, signature) == order.maker, "DLOP:INVALID_SIGNATURE");
  says: the recovered signer must equal the maker
  for:
  - evidence-1
  - what
- id: pull
  source: '0x093b68bfe0859d3c857fc3529952897c30dd17eb'
  file: DODOLimitOrder.sol
  line: 646
  has: IDODOApproveProxy(_DODO_APPROVE_PROXY_).claimTokens(order.makerToken, order.maker, msg.sender, curMakerFillAmount);
  says: the fill pulls the maker's tokens from its wallet
  for:
  - evidence-3
  - what
- id: rfq
  source: '0x093b68bfe0859d3c857fc3529952897c30dd17eb'
  file: DODOLimitOrder.sol
  lines:
  - 664
  - 678
  has: require(isAdminListed[msg.sender], "ACCESS_DENIED");
  says: matchingRFQByPlatform can be sent only by an admin
  for:
  - evidence-2
  - what
- id: admin
  source: '0x093b68bfe0859d3c857fc3529952897c30dd17eb'
  file: DODOLimitOrder.sol
  line: 673
  has: require(isAdminListed[msg.sender], "ACCESS_DENIED");
  says: the RFQ match requires an admin caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rfq-rec
  source: '0x093b68bfe0859d3c857fc3529952897c30dd17eb'
  file: DODOLimitOrder.sol
  line: 678
  has: require(ECDSA.recover(orderHashForMaker, makerSignature) == order.maker, "DLOP:INVALID_MAKER_SIGNATURE");
  says: the RFQ match recovers the maker signature
  for:
  - evidence-2
  - what
- id: ecdsa
  source: '0x093b68bfe0859d3c857fc3529952897c30dd17eb'
  file: DODOLimitOrder.sol
  line: 319
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls ecrecover directly
  for:
  - evidence-1
  - evidence-2
  - evidence-3
  - what
- id: rfq-taker
  source: '0x093b68bfe0859d3c857fc3529952897c30dd17eb'
  file: DODOLimitOrder.sol
  line: 686
  has: require(ECDSA.recover(orderHashForTaker, takerSignature) == taker, "DLOP:INVALID_TAKER_SIGNATURE");
  says: matchingRFQByPlatform recovers the taker's signature and requires it to equal taker
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-093b68bf, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed / justification / what-3: no-vouch does not hold under the amended text: the maker is
    the signer who loses and whose account can vouch, and the taker (a maker-signed order field, so it can be a
    contract) or a contract admin can call the maker''s account before the check, so the signer''s code can run
    first and the vouch passes whoever sent the transaction; the card should drop unfixed (covered, for fixed/)
    or say why the maker''s code cannot run first (the lead''s 15:00 interim ruling on #20 (the card was edited
    after this answer)'
- who: reader-181, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DODOLimitOrder, verified source: makers sign limit orders filled by fillLimitOrder (requires order.taker
    == msg.sender and recovers the maker with ECDSA) or matched by an admin through matchingRFQByPlatform (isAdminListed,
    recovers the maker signature, sets order.taker = taker and recovers the taker signature). PQ-21 INFORMATIONAL,
    impact liveness, unfixed no-vouch: the taker or an admin sends the checking call, so a maker or RFQ taker whose
    account takes real code cannot vouch and loses fills; tokens stay in its wallet. Refuter objected (1) that no-vouch
    should be covered because a taker or contract admin could call the maker''s account first; the reader keeps
    no-vouch under the lead''s 15:00 interim ruling on #209/#4194 (the signer loses and someone else sends the checking
    call; the open-sender question is with the owner) and (2) that the RFQ path also checks the taker''s signature;
    reader agreed, named the RFQ taker in title/what/justification/action, added the rfq-taker check and updated
    the mechanism. Refuter''s answer kept as refute-before-edit.json.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fillLimitOrder requires order.taker as caller and recovers the maker; matchingRFQByPlatform is admin-only and recovers maker and taker signatures; checks pass."
  claims: "26a181836d8b524638e5f0c34843a3c836f2f14e5844bc268b68ea9d9ebcac0d"
related: []
---

## What happens

Makers sign limit orders filled by a taker or an admin. fillLimitOrder requires order.taker as caller and recovers the maker; the RFQ path requires an admin and recovers maker and taker signatures. A maker or RFQ taker with real code cannot vouch and loses fills; its tokens stay in its wallet.

## Evidence

- [fillLimitOrder](https://etherscan.io/address/0x093b68bfe0859d3c857fc3529952897c30dd17eb#code) requires order.taker == msg.sender and recovers the maker with ECDSA.
- [matchingRFQByPlatform](https://etherscan.io/address/0x093b68bfe0859d3c857fc3529952897c30dd17eb#code) is admin-only and recovers the maker and the taker signatures with ECDSA.
- [ECDSA.recover](https://etherscan.io/address/0x093b68bfe0859d3c857fc3529952897c30dd17eb#code) calls ecrecover; claimTokens pulls the maker's tokens from its wallet.

## Reviewer notes

### Mechanism

fillLimitOrder requires the order not fully filled, order.taker == msg.sender, ECDSA.recover(orderHash, signature) == order.maker and an unexpired order; it then pulls makerToken from order.maker to msg.sender through the approve proxy's claimTokens and takerToken from msg.sender to order.maker. matchingRFQByPlatform requires isAdminListed[msg.sender], recovers the maker signature (orderHashForMaker) to equal order.maker, requires order.taker == address(0), sets order.taker = taker, and recovers the taker signature (orderHashForTaker) to equal taker. ECDSA.recover calls ecrecover. A taker or an admin sends; a maker or RFQ taker whose account has real code cannot vouch in that transaction and the fill reverts while its tokens stay in its wallet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: ECDSA.recover calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct fill by the signer: fillLimitOrder requires order.taker == msg.sender and the maker signs as maker; matchingRFQByPlatform requires an admin.
- Ruled out: Signer tokens stay in its wallet and move only through claimTokens when the fill passes.
- Ruled out: State at the block: an unexpired, unfilled order is open to its taker or an admin.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
