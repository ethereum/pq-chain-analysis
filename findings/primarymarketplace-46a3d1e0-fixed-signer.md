---
id: primarymarketplace-46a3d1e0-fixed-signer
format: 2
title: PrimaryMarketplace bid payments stop if the owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, winning bidders lose the item they bid for and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46a3d1e012c83f92722f67368073d810dac6b9d6'
  name: PrimaryMarketplace
  code: verified
  code_url: https://etherscan.io/address/0x46a3d1e012c83f92722f67368073d810dac6b9d6#code
  copies: 2
  family: '74d7cc42d0481b27c3edf2de75cc9367'
  upgradeable: 'no'
value:
  usd: 677
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Once the owner's account has real code, list no highest-bid auctions; hand items out with transferEdition
  instead.
evidence_level: source
checks:
- id: ctor
  source: '0x46a3d1e012c83f92722f67368073d810dac6b9d6'
  file: PrimaryMarketplace.sol
  line: 522
  has: owner = msg.sender;
  says: the owner is set in the constructor; no other function writes it
  for:
  - justification
  - what
- id: bid
  source: '0x46a3d1e012c83f92722f67368073d810dac6b9d6'
  file: PrimaryMarketplace.sol
  lines:
  - 547
  - 549
  has: require(verifiedSigner == owner, "NOT_AUTHORIZED");
  says: payForBid needs the owner's recovered signature on the price
  for:
  - evidence-1
  - justification
  - what
- id: wd
  source: '0x46a3d1e012c83f92722f67368073d810dac6b9d6'
  file: PrimaryMarketplace.sol
  lines:
  - 612
  - 616
  has: amount = address(this).balance;
  says: the owner withdraws the whole balance by a direct call
  for:
  - what
  - whose
- id: xfer
  source: '0x46a3d1e012c83f92722f67368073d810dac6b9d6'
  file: PrimaryMarketplace.sol
  lines:
  - 555
  - 560
  has: _safeTransfer(itemId, amount, receiver);
  says: the owner can hand out an item directly
  for:
  - action
  - what
- id: owner
  storage: '0x46a3d1e012c83f92722f67368073d810dac6b9d6'
  slot: '0x6'
  is: '0x0000000000000000000000004297cd9f411cf116251549abbdf5b5a52487b7cb'
  says: the owner is 0x4297...b7cb
  for:
  - action
  - whose
- id: cown
  code: '0x4297cd9f411cf116251549abbdf5b5a52487b7cb'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: ed5
  storage: '0x46a3d1e012c83f92722f67368073d810dac6b9d6'
  slot: '0x4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000005'
  says: five items exist; fetchEditions shows none is an auction
  for:
  - action
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x46a3d1e012c83f92722f67368073d810dac6b9d6'
  is: '375173747955283000'
  says: the contract holds 0.375 ETH
  for:
  - notes
- id: "who-sends"
  source: "0x46a3d1e012c83f92722f67368073d810dac6b9d6"
  file: "PrimaryMarketplace.sol"
  line: 548
  has: "address verifiedSigner = recoverSignerAddress(msg.sender, price, signature);"
  says: "payForBid acts for its sender: winning bidders send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: RefuterB37b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: payForBid cannot cancel an auction (burnToken ends an item); no auction is open at the
    block, so the action should be to list no highest-bid auction once the owner has code and sell by buyEdition
    or transferEdition (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Primary marketplace: payForBid needs the constructor-fixed owner''s ECDSA signature; no auction
    is open at the block; withdraw and transferEdition stay direct: liveness. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17. The refuter''s objection (payForBid cannot cancel; the action should avoid listing auctions) was applied
    by the reader.'
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 9 checks re-ran ok; payForBid is a refused act on the fixed owner's signature, no auction is open, and the owner's withdraw and transferEdition work directly: nothing behind the signature."
  claims: "05da4a6931799450893028b3440a0ebc30a2caa6130146ca4f5be2dfae3435e4"
related: []
---

## What happens

payForBid sells an auction item only at a price the fixed owner signed with ECDSA. If the owner's account takes real code, bid payments stop; withdraw and transferEdition still work directly. Winning bidders cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [payForBid](https://etherscan.io/address/0x46a3d1e012c83f92722f67368073d810dac6b9d6#code) recovers the signer of (buyer, price) and requires it to equal owner.

## Reviewer notes

### Mechanism

payForBid (PrimaryMarketplace.sol lines 542-553) requires the item to be a highest-bid auction, recovers the signer of keccak(buyer, price) with OpenZeppelin ECDSA.recover (lines 703-710) and requires it to equal owner, which only the constructor sets (line 522). The owner or a whitelisted creator can add auction items (addEdition, lines 563-596), so the path can be reopened. The owner withdraws the whole balance by direct call (withdraw, lines 612-624) and can hand any item out with transferEdition (lines 555-561). At the block the owner is 0x4297cd9f411cf116251549abbdf5b5a52487b7cb (no code), there are five items, none an auction, and the contract holds 0.375 ETH. Amended text: winning bidders need the key's signature and lose the item they bid for when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: recoverSignerAddress uses ECDSA.recover only (line 709).
- Ruled out: locked funds: the owner withdraws the whole balance by a direct call (lines 615-616).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
