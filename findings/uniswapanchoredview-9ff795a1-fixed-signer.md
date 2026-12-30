---
id: uniswapanchoredview-9ff795a1-fixed-signer
format: 2
title: Price feed stops updating if its fixed reporter takes real code
status: confirmed
severity: INFORMATIONAL
justification: Prices come only from the fixed reporter key; if that account takes real code, reporter prices stop
  updating.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ff795a1fb46f869b9158ef0579a613177d68b26'
  name: UniswapAnchoredView
  code: verified
  code_url: https://etherscan.io/address/0x9ff795a1fb46f869b9158ef0579a613177d68b26#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the reporter account free of real code, or deploy a new price feed with a new reporter, before the
  reporter migrates.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: reporter-getter
  call: '0x9ff795a1fb46f869b9158ef0579a613177d68b26'
  fn: reporter()(address)
  is: '0x1919c581373b161cf6a04a6da86b8f80c8e89093'
  says: the reporter is 0x1919c581
  for:
  - action
  - justification
  - what
- id: reporter-code
  code: '0x1919c581373b161cf6a04a6da86b8f80c8e89093'
  is: empty
  says: the reporter account has no code at the block
  for:
  - action
- id: price-data
  call: '0x9ff795a1fb46f869b9158ef0579a613177d68b26'
  fn: priceData()(address)
  is: '0x541200c72177366cc18b5903c1ee9f75a5cfa8d6'
  says: the price data store is 0x541200c7
  for:
  - evidence-2
- id: invalidated
  call: '0x9ff795a1fb46f869b9158ef0579a613177d68b26'
  fn: reporterInvalidated()(bool)
  is: false
  says: the reporter is not invalidated at the block
  for:
  - evidence-2
  - what
- id: immutable
  source: '0x9ff795a1fb46f869b9158ef0579a613177d68b26'
  file: UniswapAnchoredView.sol
  lines:
  - 657
  - 658
  has: address public immutable reporter;
  says: the reporter is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: constructor
  source: '0x9ff795a1fb46f869b9158ef0579a613177d68b26'
  file: UniswapAnchoredView.sol
  lines:
  - 720
  - 727
  has: reporter = reporter_;
  says: the constructor sets reporter once
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x9ff795a1fb46f869b9158ef0579a613177d68b26'
  file: UniswapAnchoredView.sol
  lines:
  - 987
  - 991
  has: return ecrecover(hash, v, r, s);
  says: signed messages are recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: put-internal
  source: '0x9ff795a1fb46f869b9158ef0579a613177d68b26'
  file: UniswapAnchoredView.sol
  lines:
  - 89
  - 97
  has: source != address(0)
  says: a recovery that returns zero stores no price data
  for:
  - what
- id: post-price
  source: '0x9ff795a1fb46f869b9158ef0579a613177d68b26'
  file: UniswapAnchoredView.sol
  lines:
  - 820
  - 825
  has: uint reporterPrice = priceData.getPrice(reporter, symbol);
  says: stored prices are read only for the reporter
  for:
  - justification
- id: invalidate
  source: '0x9ff795a1fb46f869b9158ef0579a613177d68b26'
  file: UniswapAnchoredView.sol
  lines:
  - 971
  - 976
  has: require(source(message, signature) == reporter, "invalidation message must come from the reporter");
  says: the anchor fallback needs the reporter's signature
  for:
  - justification
  - what
- id: no-setter
  selector: '0x9ff795a1fb46f869b9158ef0579a613177d68b26'
  fn: setReporter(address)
  absent: true
  says: the contract has no setReporter function
  for:
  - action
  - evidence-2
- id: no-1271
  selector: '0x9ff795a1fb46f869b9158ef0579a613177d68b26'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9ff795a1, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Verified UniswapAnchoredView 0x9ff795a1, not a proxy and not upgradeable. It stores its reporter
    0x1919c581 in an immutable set once in the constructor (lines 658, 726) with no setter; postPrices (804) passes
    messages to OpenPriceData.put (84), whose source() recovers with ecrecover (987-991), and putInternal (89-97)
    stores nothing when the recovered source is zero. postPriceInternal (820-841) reads priceData.getPrice(reporter,
    symbol) and only updates within anchor bounds; invalidateReporter (971-977) requires the reporter''s signature
    to set reporterInvalidated, the only anchor fallback. reporterInvalidated is false, value is 0, no owner/admin;
    reporter is an EOA with nonce 582 and no code. PQ-17 INFORMATIONAL migration notice, unfixed: third-party: callers
    submit signed price messages, the reporter key is fixed in code with no setter, and callers cannot make the
    reporter''s account vouch. Impact liveness: reporter prices stop updating and the fallback cannot be set; the
    contract holds nothing. Fix: keep the reporter account free of real code, or deploy a new feed. Refuter r-9ff795a1
    agreed with no objection; no correction. Draft written by the reader session (subagent quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm reporter 0x1919c581 is set once, price messages recover via ecrecover, and a zero recovery stops updates and the fallback; PQ-17 unfixed third-party fits."
  claims: "f975c7a96fcaacc4a7f424876229e1566eb9e1cdf79569a7fdf61675d4969279"
- who: "siriusthemaster:reader, Grok"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The reader search names Compound's Comptroller, last in August 2021, and the Comptroller's oracle() is 0x8cf42b08, not this feed."
  claims: "4451b7b8649b15e4ac4e34a2a928d3ae9e51492654b15f484678af2a71c0a2d3"
related: []
---

## What happens

UniswapAnchoredView reads prices from reporter 0x1919c581, set once at deployment, and recovers signed prices with ecrecover. If the reporter takes real code, ecrecover returns nothing: price updates stop, the invalidateReporter fallback cannot be set, and callers cannot make the reporter vouch.

## Evidence

- [UniswapAnchoredView.sol](https://etherscan.io/address/0x9ff795a1fb46f869b9158ef0579a613177d68b26#code) sets reporter once in its constructor and recovers signed messages with ecrecover.
- [The contract](https://etherscan.io/address/0x9ff795a1fb46f869b9158ef0579a613177d68b26#code) holds no funds, is not upgradeable, and has no setter for reporter; its priceData store is 0x541200c7.

## Reviewer notes

### Mechanism

UniswapAnchoredView stores its reporter in an immutable set in the constructor (lines 658, 726) and has no setter. postPrices (804) passes messages to OpenOraclePriceData.put (84), whose decodeMessage calls source (987-991): keccak256 of the message with the Ethereum signed-message prefix goes to ecrecover. putInternal (89-97) stores the datum only when the recovered source is not zero; postPriceInternal (820-841) reads priceData.getPrice(reporter, symbol) and stores it only within the anchor bounds. invalidateReporter (971-977) requires source(message, signature) == reporter to set reporterInvalidated, the only switch to the anchor fallback. The reporter is 0x1919c581 (EOA, nonce 582, no code), reporterInvalidated is false, value is 0 and the contract has no owner or admin.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): Compound's Comptroller, last in August 2021; it uses another price oracle now. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the verified source has no isValidSignature path; source() calls ecrecover directly.
- Ruled out: A reporter setter: reporter is immutable and assigned only in the constructor (lines 658, 726); no setter selector exists.
- Ruled out: An owner or admin fallback: no owner() or admin() answers and the contract is not upgradeable.
- Ruled out: Locked funds: the contract holds no ETH or priced tokens and no function releases value from it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: its readers named from a search; the rating stays (#6070).
