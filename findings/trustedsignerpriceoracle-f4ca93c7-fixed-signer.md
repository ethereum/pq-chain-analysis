---
id: trustedsignerpriceoracle-f4ca93c7-fixed-signer
format: 2
title: Gyroscope loses a signed price feed if Coinbase's signing key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer takes real code; the key is fixed, and those who post its prices cannot
  make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4ca93c70a00032856e6d942be2eb1cea54b4aa5'
  name: TrustedSignerPriceOracle
  code: verified
  code_url: https://etherscan.io/address/0xf4ca93c70a00032856e6d942be2eb1cea54b4aa5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Replace this source in the checked price oracle before the account of Coinbase's signing key takes real
  code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: imm
  source: '0xf4ca93c70a00032856e6d942be2eb1cea54b4aa5'
  file: TrustedSignerPriceOracle.sol
  line: 36
  has: address public immutable trustedPriceSigner;
  says: the signer is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: coinbase
  source: '0xf4ca93c70a00032856e6d942be2eb1cea54b4aa5'
  file: TrustedSignerPriceOracle.sol
  lines:
  - 33
  - 36
  has: This should be the Coinbase signing address in production deployments
  says: 'the source names the key: Coinbase''s signing address, 0xfCEAdAFa'
  for:
  - what
- id: post
  source: '0xf4ca93c70a00032856e6d942be2eb1cea54b4aa5'
  file: TrustedSignerPriceOracle.sol
  lines:
  - 75
  - 86
  has: function postPrice(bytes memory message, bytes memory signature) external {
  says: both posting functions check no caller
  for:
  - justification
  - what
- id: compare
  source: '0xf4ca93c70a00032856e6d942be2eb1cea54b4aa5'
  file: TrustedSignerPriceOracle.sol
  lines:
  - 88
  - 90
  has: require(signingAddress == trustedPriceSigner, Errors.INVALID_MESSAGE);
  says: a price needs a signature of the fixed key
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0xf4ca93c70a00032856e6d942be2eb1cea54b4aa5'
  file: TrustedSignerPriceOracle.sol
  lines:
  - 135
  - 136
  has: require(signer != address(0), Errors.INVALID_MESSAGE);
  says: an empty recovery is refused
  for:
  - what
- id: stale
  source: '0xf4ca93c70a00032856e6d942be2eb1cea54b4aa5'
  file: TrustedSignerPriceOracle.sol
  lines:
  - 63
  - 65
  has: require(signedPrice.timestamp + MAX_LAG >= block.timestamp, Errors.STALE_PRICE);
  says: with the guard on, a stale price reverts
  for:
  - what
- id: use
  source: '0x2a18f596283f9082fd88f82556d5f78e3c482411'
  file: CheckedPriceOracle.sol
  lines:
  - 375
  - 381
  has: try oracle.getPriceUSD(wethAddress) returns (uint256 price) {
  says: the checked oracle reads each listed source and skips one that reverts; it fails if none answers
  for:
  - evidence-2
  - what
- id: add
  source: '0x2a18f596283f9082fd88f82556d5f78e3c482411'
  file: CheckedPriceOracle.sol
  lines:
  - 93
  - 96
  has: function addETHPriceOracle(address oracleToAdd) external governanceOnly {
  says: governance adds a source
  for:
  - action
- id: rem
  source: '0x2a18f596283f9082fd88f82556d5f78e3c482411'
  file: CheckedPriceOracle.sol
  lines:
  - 98
  - 100
  has: function removeETHPriceOracle(
  says: governance removes one
  for:
  - action
- id: list
  call: '0x2a18f596283f9082fd88f82556d5f78e3c482411'
  fn: listETHPriceOracles()(address[])
  is:
  - '0xf4ca93c70a00032856e6d942be2eb1cea54b4aa5'
  - '0xe22188f5d6acc1dd951bd20f531624b690f9d9a0'
  says: the two ETH price sources at the block
  for:
  - evidence-2
  - what
- id: other
  call: '0xe22188f5d6acc1dd951bd20f531624b690f9d9a0'
  fn: getPriceUSD(address)(uint256)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: 1805829999999999927240
  says: the other source answers at the block
  for:
  - what
- id: root
  call: '0x46412cdec90b266629bf05188185e9fd109ec881'
  fn: batchPriceOracle()(address)
  is: '0x2a18f596283f9082fd88f82556d5f78e3c482411'
  says: Gyroscope's root price oracle reads the checked oracle
  for:
  - notes
- id: guard
  call: '0xf4ca93c70a00032856e6d942be2eb1cea54b4aa5'
  fn: preventStalePrice()(bool)
  is: true
  says: the stale-price guard is on
  for:
  - notes
- id: date
  call: '0xf4ca93c70a00032856e6d942be2eb1cea54b4aa5'
  fn: getLastUpdate(address)(uint256)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: 1701965580
  says: the last ETH price is dated 7 December 2023
  for:
  - evidence-3
  - what
- id: now
  call: '0xf4ca93c70a00032856e6d942be2eb1cea54b4aa5'
  fn: getPriceUSD(address)(uint256)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts: true
  says: reading the stale price reverts at the block
  for:
  - notes
- id: key
  call: '0xf4ca93c70a00032856e6d942be2eb1cea54b4aa5'
  fn: trustedPriceSigner()(address)
  is: '0xfceadafab14d46e20144f48824d0c09b1a03f2bc'
  says: the signer at the block
  for:
  - notes
- id: keycode
  code: '0xfceadafab14d46e20144f48824d0c09b1a03f2bc'
  is: empty
  says: the signer has no code
  for:
  - notes
- id: used
  tx: '0x61bb9a14d36e3cb6a59e524a00fcf1fe9bf5baba1cf6db54db189e14c27ad836'
  to: '0xf4ca93c70a00032856e6d942be2eb1cea54b4aa5'
  ok: true
  says: the last posting, in December 2023
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f4ca93c7, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: it starts with ''If'' instead of a verb and has the team wait until the key has moved;
    it should say what to do before, for example: ''Replace this source in the checked price oracle before Coinbase''s
    signing key moves to real code.'' (the card was edited after this answer)'
- who: reader-191, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter disagreed on the action''s wording only; corrected'
- who: "reader-191"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Refuter disagreed on the action's wording only; corrected"
  claims: "deaa6a13cde5d6dd58a20d50c23004e9db55dde49b8d27ef856828e62ea531ef"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _postPrice requires the recovered signer to equal the immutable trustedPriceSigner (lines 88-106, 55); no setter or proxy; the path is open and the checked oracle skips this source"
  claims: "677a89b4884d5648c3a108f5674ec58bb7898db7ac0854337d193afb5b50db0e"
related: []
---

## What happens

Gyroscope reads an ETH price here. Anyone can post one signed by a key fixed at deployment, Coinbase's. If that key's account takes real code, no price can be posted, and nobody who posts can make it vouch. The last price is of December 2023; Gyroscope skips a stale source and has another.

## Evidence

- [_postPrice](https://etherscan.io/address/0xf4ca93c70a00032856e6d942be2eb1cea54b4aa5#code) reverts unless the signature recovers to the immutable trustedPriceSigner.
- [Gyroscope's checked price oracle](https://etherscan.io/address/0x2a18f596283f9082fd88f82556d5f78e3c482411#code) lists this contract as one of two ETH price sources and skips one that reverts.
- [The last price](https://etherscan.io/tx/0x61bb9a14d36e3cb6a59e524a00fcf1fe9bf5baba1cf6db54db189e14c27ad836) was posted in December 2023.

## Reviewer notes

### Mechanism

postPrice and postPrices (TrustedSignerPriceOracle.sol lines 75-86) have no caller check. _postPrice (88-106) recovers the signer of the message in verifyMessage (128-138) and requires trustedPriceSigner (90), an immutable set in the constructor (55). An empty recovery is refused (136). The source names the key as Coinbase's signing address. Coinbase's account does not send the post; whoever does cannot make it vouch: third-party.

State: open. A new price needs only a fresh message of the signer; there is no pause. The last one posted is dated 7 December 2023, and the stale-price guard is on, so getPriceUSD reverts at the block. The checked price oracle 0x2a18f596 catches that and uses its other source, 0xe22188f5, so nothing stops today. It fails only if no source answers. Its governance can add and remove sources. Whether Coinbase still signs these messages is not known.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): Gyroscope's CheckedPriceOracle 0x2a18f596; it skips a stale source and has another. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: only the recovered address is compared.
- Ruled out: a setter or upgrade for the key: trustedPriceSigner is immutable; not a proxy.
- Ruled out: prices stopping for Gyroscope: the reader skips this source and has a second one that answers at the block.
- Ruled out: a signature relied on earlier and checked later: it is checked in the call that posts the price.
- Ruled out: a fixed gas amount: ecrecover is Solidity's built-in, which forwards all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: its readers named from a search; the rating stays (#6070).
