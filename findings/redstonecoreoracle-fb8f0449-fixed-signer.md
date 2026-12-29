---
id: redstonecoreoracle-fb8f0449-fixed-signer
format: 2
title: NVDA price adapter stops updating if three RedStone signers take real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, readers of the oracle lose the fresh price and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb8f044995655fef33a49f3ff39ca33e5eefc14a'
  name: RedstoneCoreOracle
  project: euler
  code: verified
  code_url: https://etherscan.io/address/0xfb8f044995655fef33a49f3ff39ca33e5eefc14a#code
  copies: 5
  family: b639103ee66c8b71089ee96280b214d6
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new adapter with RedStone's current signer keys before three of these five keys move to real code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: author
  source: '0xfb8f044995655fef33a49f3ff39ca33e5eefc14a'
  file: dependencies/euler-price-oracle-1/src/adapter/redstone/RedstoneCoreOracle.sol
  lines:
  - 10
  - 14
  has: '@author Euler Labs'
  says: the adapter is written by Euler Labs and inherits RedStone's primary-prod consumer
  for:
  - action
  - project
  - what
- id: service
  source: '0xfb8f044995655fef33a49f3ff39ca33e5eefc14a'
  file: dependencies/euler-price-oracle-1/dependencies/@redstone-finance-evm-connector-0.8.0/contracts/data-services/PrimaryProdDataServiceConsumerBase.sol
  line: 9
  has: return "redstone-primary-prod";
  says: the signed data comes from RedStone's primary-prod data service
  for:
  - action
- id: signers
  source: '0xfb8f044995655fef33a49f3ff39ca33e5eefc14a'
  file: dependencies/euler-price-oracle-1/dependencies/@redstone-finance-evm-connector-0.8.0/contracts/data-services/PrimaryProdDataServiceConsumerBase.sol
  lines:
  - 16
  - 31
  has: revert SignerNotAuthorised(signerAddress);
  says: five signer addresses are constants in the code; any other recovered address reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: threshold
  call: '0xfb8f044995655fef33a49f3ff39ca33e5eefc14a'
  fn: getUniqueSignersThreshold()(uint8)
  is: '3'
  says: three distinct authorised signers are needed
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xfb8f044995655fef33a49f3ff39ca33e5eefc14a'
  file: dependencies/euler-price-oracle-1/dependencies/@redstone-finance-evm-connector-0.8.0/contracts/libs/SignatureLib.sol
  line: 27
  has: signerAddress = ecrecover(signedHash, v, r, s);
  says: each data package's signer is recovered with ecrecover only
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0xfb8f044995655fef33a49f3ff39ca33e5eefc14a'
  file: dependencies/euler-price-oracle-1/dependencies/@redstone-finance-evm-connector-0.8.0/contracts/core/RedstoneConsumerBase.sol
  lines:
  - 238
  - 242
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered address is mapped through the fixed list
  for:
  - evidence-1
  - what
- id: insufficient
  source: '0xfb8f044995655fef33a49f3ff39ca33e5eefc14a'
  file: dependencies/euler-price-oracle-1/dependencies/@redstone-finance-evm-connector-0.8.0/contracts/core/RedstoneConsumerBase.sol
  lines:
  - 317
  - 321
  has: revert InsufficientNumberOfUniqueSigners(
  says: the update reverts with fewer than the threshold of distinct signers
  for:
  - justification
  - what
- id: base
  call: '0xfb8f044995655fef33a49f3ff39ca33e5eefc14a'
  fn: base()(address)
  is: '0x2D1F7226Bd1F780AF6B9A49DCC0aE00E8Df4bDEE'
  says: the base asset
  for:
  - what
- id: basename
  call: '0x2d1f7226bd1f780af6b9a49dcc0ae00e8df4bdee'
  fn: name()(string)
  is: NVIDIA (Ondo Tokenized)
  says: the base asset is NVIDIA (Ondo Tokenized)
  for:
  - what
- id: quote
  call: '0xfb8f044995655fef33a49f3ff39ca33e5eefc14a'
  fn: quote()(address)
  is: '0x0000000000000000000000000000000000000348'
  says: the quote is USD (ISO 4217 code 840)
  for:
  - what
- id: cache
  call: '0xfb8f044995655fef33a49f3ff39ca33e5eefc14a'
  fn: cache()(uint208,uint48)
  is:
  - 0
  - 0
  says: no price and no timestamp have ever been stored
  for:
  - evidence-2
  - what
- id: stale
  source: '0xfb8f044995655fef33a49f3ff39ca33e5eefc14a'
  file: dependencies/euler-price-oracle-1/src/adapter/redstone/RedstoneCoreOracle.sol
  lines:
  - 121
  - 127
  has: revert Errors.PriceOracle_TooStale(priceStaleness, maxStaleness);
  says: quotes revert when the stored timestamp is older than maxStaleness
  for:
  - evidence-2
  - what
- id: update
  source: '0xfb8f044995655fef33a49f3ff39ca33e5eefc14a'
  file: dependencies/euler-price-oracle-1/src/adapter/redstone/RedstoneCoreOracle.sol
  line: 78
  has: function updatePrice(uint48 timestamp) external {
  says: anyone can post signed RedStone data through updatePrice
  for:
  - evidence-2
- id: s0
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: signer 0 has no code
  for:
  - justification
- id: s1
  code: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: empty
  says: signer 1 has no code
  for:
  - justification
- id: s2
  code: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: empty
  says: signer 2 has no code
  for:
  - justification
- id: s3
  code: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: empty
  says: signer 3 has no code
  for:
  - justification
- id: s4
  code: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: empty
  says: signer 4 has no code
  for:
  - justification
- id: "who-sends"
  source: "0xfb8f044995655fef33a49f3ff39ca33e5eefc14a"
  file: "dependencies/euler-price-oracle-1/src/adapter/redstone/RedstoneCoreOracle.sol"
  line: 78
  has: "function updatePrice(uint48 timestamp) external {"
  says: "updatePrice doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
- id: anchor-oracle
  call: "0x07307c7706ecffd2748353bbc661207cb3a3c1ee"
  fn: "anchorOracle()(address)"
  is: "0xfb8f044995655fef33a49f3ff39ca33e5eefc14a"
  at: 26726400
  says: "the one contract found that reads it: an oracle that uses it as its anchor"
  for: [notes, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-fb8f0449, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Settled as before, after the refuter agreed; re-submitted for the rule that a team name carries
    a check: project kept as euler with the source check naming Euler Labs as the adapter''s author'
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Five signer constants, threshold 3, ecrecover only, no setter; signers have no code; cache (0,0), so it never priced; the record names reader 0x07307c77, which relies on no stored price."
  claims: "cf6743c5f3142b807d964fb6982169d96962497e5348d8cecd7f25ff5a42f1b9"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Check anchor-oracle and the pinned record back the notes: oracle 0x07307c77 anchors on it, Euler's router names that oracle, no one of 927 factory vaults uses the router; a halt locks no funds."
  claims: "e449cfe669df3ebef74ce686e50c09b15a821ec8ab5f5713fddf9c9a43d12201"
related: []
---

## What happens

This Euler adapter prices NVIDIA (Ondo Tokenized) in USD from RedStone data that three of five signer keys fixed in its code must sign. If three of them move to real code, price updates fail. Readers of the oracle cannot make it vouch. It has never stored a price, so it gives none today.

## Evidence

- The [verified source](https://etherscan.io/address/0xfb8f044995655fef33a49f3ff39ca33e5eefc14a#code) recovers each package's signer with ECDSA, accepts only five fixed addresses and needs three of them.
- Its stored price and timestamp are zero, so [quotes](https://etherscan.io/address/0xfb8f044995655fef33a49f3ff39ca33e5eefc14a#readContract) revert as stale until someone posts signed data.

## Reviewer notes

### Mechanism

updatePrice (RedstoneCoreOracle.sol lines 78-103) calls getOracleNumericValueFromTxMsg, which walks the signed data packages appended to the calldata. For each package _extractDataPackage recovers the signer with Solidity's ecrecover (SignatureLib line 27) and maps it through getAuthorisedSignerIndex (PrimaryProdDataServiceConsumerBase lines 16-31), which accepts five constant addresses and reverts for any other. _getAggregatedValues reverts unless three distinct authorised signers signed the feed (threshold 3, lines 12-14). There is no setter and no proxy, so the signer list changes only by deploying a new adapter. _getQuote (lines 118-130) reverts when the cached timestamp is older than maxStaleness (300 s); at block 26,438,999 the cache is (0, 0), so the adapter has never stored a price and every quote reverts until someone calls updatePrice with a fresh signed payload, which anyone may do. Amended text: readers of the oracle need the key's signature and lose the fresh price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): the oracle 0x07307c77, which uses it as its anchor. Euler's router 0xc8570fa0 names that oracle for NVDAon, and none of the 927 vaults of Euler's factory uses the router. So a halt locks nobody's money: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for signers with code: recoverSignerAddress (SignatureLib lines 11-31) uses ecrecover only and getAuthorisedSignerIndex compares the result with constants.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the remaining gas.
- Ruled out: a key that is already a contract: the five signer addresses have no code and nonce 0 at the block.
- Ruled out: a path closed for good: updatePrice has no owner, pause or phase guard; anyone can post a fresh signed payload, so the dormant adapter can start pricing at any time.
- Ruled out: a lost price for already-stored data: no price was ever stored here, so nothing a migration would void is held.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
- 2026-12-28: its reader checked: no Euler vault uses the router that names it, so the rating stays; that it has never stored a price is no longer a reason (the census on #6127, #6135).
