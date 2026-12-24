---
id: swivel-093e4d20-entry-by-own-signature-only
format: 2
title: Swivel makers lose order fills if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for makers with real code; the taker sends and loses the fill, so it calls the maker''s wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x093e4d20d9b2c3c8f68e8a20262d8fb8ebce08fa'
  name: Swivel
  code: verified
  code_url: https://etherscan.io/address/0x093e4d20d9b2c3c8f68e8a20262d8fb8ebce08fa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x173033758e8623fee7c612e2f251cea808127654'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell makers to fill or cancel their orders before their account takes real code; a taker sends initiate
  and exit.
evidence_level: source
checks:
- id: initiate
  source: '0x093e4d20d9b2c3c8f68e8a20262d8fb8ebce08fa'
  file: Swivel.sol
  line: 60
  has: function initiate(Hash.Order[] calldata o, uint256[] calldata a, Sig.Components[] calldata c) external returns
    (bool) {
  says: initiate is external with no caller gate; a taker calls it to fill signed orders
  for:
  - evidence-1
  - what
- id: valid
  source: '0x093e4d20d9b2c3c8f68e8a20262d8fb8ebce08fa'
  file: Swivel.sol
  lines:
  - 527
  - 534
  has: require(o.maker == Sig.recover(Hash.message(domain, hash), c), 'invalid signature');
  says: validOrderHash requires the recovered signer to equal the order's maker and rejects cancelled or expired
    orders
  for:
  - evidence-1
  - evidence-3
  - what
- id: maker
  source: '0x093e4d20d9b2c3c8f68e8a20262d8fb8ebce08fa'
  file: Swivel.sol
  line: 532
  has: require(o.maker == Sig.recover(Hash.message(domain, hash), c), 'invalid signature');
  says: the recovered signer must equal o.maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x093e4d20d9b2c3c8f68e8a20262d8fb8ebce08fa'
  file: Sig.sol
  line: 22
  has: return ecrecover(h, c.v, c.r, c.s);
  says: Sig.recover calls ecrecover directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pull
  source: '0x093e4d20d9b2c3c8f68e8a20262d8fb8ebce08fa'
  file: Swivel.sol
  line: 132
  has: Safe.transferFrom(uToken, o.maker, msg.sender, premiumFilled);
  says: the taker (msg.sender) receives the maker's premium, so the caller is the taker
  for:
  - evidence-2
- id: cancel
  source: '0x093e4d20d9b2c3c8f68e8a20262d8fb8ebce08fa'
  file: Swivel.sol
  line: 361
  has: require(msg.sender == o.maker, 'sender must be maker');
  says: cancel is the maker's own call and only cancels
  for:
  - notes
- id: "amended"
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
- who: r-093e4d20, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: no-vouch is false: the taker''s transaction can call the maker''s wallet first, whose
    code vouches for the order signature (the vouch holds for the transaction and passes any contract''s check,
    whoever sent it), and the maker is the one who loses and the one whose account vouches; the amended text covers
    this contract, so drop unfixed and the card belongs in fixed/.; what-3: ''The taker sends, so a maker whose
    account takes real code cannot vouch and its orders stop filling'' is false for th (the card was edited after
    this answer)'
- who: reader-181, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Swivel, verified source: makers sign orders; initiate and exit check validOrderHash, which requires
    ecrecover to equal o.maker (Swivel.sol 527-534, Sig.sol 22). The taker sends the fill; the maker''s funds stay
    in its wallet and cancel is the maker''s own call. PQ-21 INFORMATIONAL, impact liveness, unfixed no-vouch: the
    signer loses and someone else (the taker) sends the checking call, so under the lead''s 15:00 interim ruling
    on #209/#4194 the card stays in findings/ with no-vouch and a check naming who sends (initiate, pull); the coverage
    question is with the owner. The refuter objected that the taker''s transaction can call the maker''s wallet
    first and the card belongs in fixed/; the reader resolves the objection by that ruling (the same argument is
    the one the lead put to the owner; my ask to correct zerostock was withdrawn). Added the sender wording to the
    initiate and pull checks; the refuter''s answer is kept as refute-before-edit.json.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validOrderHash requires ecrecover to equal o.maker; the taker sends initiate/exit; cancel is the maker's own call; checks pass."
  claims: "d7c5fbeae35948e9d060df45e3f48cfb1ba1ded4aa30543c43c0dce046ac3e72"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the taker sends initiate or exit and loses the fill when the maker's signature fails, so it calls the maker's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. initiate has no caller gate; the taker sends and loses the fill if the maker's signature fails, so it can call the maker's wallet first: covered."
  claims: "23c27a9fdc321e0901fcaa67d958f766000fe751cbb3e379427bbf8c9089ead4"
related: []
---

## What happens

Makers sign orders that a taker fills through initiate or exit. validOrderHash requires the recovered address to equal the order's maker. The taker sends and loses the fill if that check fails, so it can call the maker's wallet first, which vouches.

## Evidence

- [initiate](https://etherscan.io/address/0x093e4d20d9b2c3c8f68e8a20262d8fb8ebce08fa#code) fills a maker's signed order and validOrderHash requires the signature to recover to the order's maker.
- [Sig.recover](https://etherscan.io/address/0x093e4d20d9b2c3c8f68e8a20262d8fb8ebce08fa#code) returns ecrecover; the order moves the maker's tokens from its own wallet by transferFrom.
- [validOrderHash](https://etherscan.io/address/0x093e4d20d9b2c3c8f68e8a20262d8fb8ebce08fa#code) rejects cancelled or expired orders, so a new order with a future expiry is open at the block.

## Reviewer notes

### Mechanism

initiate and exit loop the supplied orders and route each to an internal initiate or exit function, which first calls validOrderHash. validOrderHash requires the order not cancelled, its expiry at or after the block timestamp, and o.maker == Sig.recover(Hash.message(domain, hash), c). Sig.recover returns ecrecover(h, v, r, s). The taker is msg.sender and the order moves tokens between msg.sender and o.maker through transferFrom on their own wallets. A maker with real code recovers as no address and the fill reverts while its assets stay in its wallet. The taker loses that fill, so it can call the maker's wallet first, whose code vouches. cancel requires msg.sender == o.maker and only cancels.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: Sig.recover calls ecrecover directly; no contract-signature branch.
- Ruled out: A direct call to fill an order without the maker's signature: none; initiate and exit check the maker's signature in validOrderHash.
- Ruled out: Maker funds locked: the order moves tokens from the maker's own wallet by transferFrom; nothing is deposited here for the maker.
- Ruled out: State at the block: validOrderHash rejects cancelled and expired orders; a new order with a future expiry is open.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5000: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/: the taker sends initiate or exit and loses the fill when the maker's signature fails, so it calls the maker's wallet first.
