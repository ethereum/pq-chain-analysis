---
id: redstonemainnetpriceprovider-7efc392f-fixed-signer
format: 2
title: Price feed stops updating if its fixed RedStone signers take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Once three of five signers have real code, updates stop and readers can''t make them vouch; nothing replaces them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7efc392f66af226903f8952dce674f15c24b560a'
  name: RedstoneMainnetPriceProvider
  code: verified
  code_url: https://etherscan.io/address/0x7efc392f66af226903f8952dce674f15c24b560a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new provider whose signers can be replaced, and point its readers there before the signer accounts
  take real code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: recover
  source: '0x7efc392f66af226903f8952dce674f15c24b560a'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  line: 25
  has: return ecrecover(signedHash, v, r, s);
  says: the data package signer is recovered with ecrecover
  for:
  - action
  - evidence-2
  - justification
  - what
- id: list
  source: '0x7efc392f66af226903f8952dce674f15c24b560a'
  file: '@redstone-finance/evm-connector/contracts/data-services/PrimaryProdDataServiceConsumerBase.sol'
  lines:
  - 16
  - 30
  has: revert SignerNotAuthorised(signerAddress);
  says: only five constant addresses are accepted as signers
  for:
  - action
  - evidence-1
  - justification
  - what
- id: threshold
  call: '0x7efc392f66af226903f8952dce674f15c24b560a'
  fn: getUniqueSignersThreshold()(uint8)
  args: []
  is: '3'
  says: three unique signers are required
  for:
  - what
- id: feedonly
  source: '0x7efc392f66af226903f8952dce674f15c24b560a'
  file: contracts/core/RedstonePriceProvider.sol
  line: 99
  has: function updateFeed(bytes32 feedId_, address[] memory tokens_) external override onlyGovernor {
  says: the governor can only change which tokens a feed prices
  for:
  - what
- id: update
  source: '0x7efc392f66af226903f8952dce674f15c24b560a'
  file: contracts/core/RedstonePriceProvider.sol
  lines:
  - 48
  - 51
  has: function updatePrice(bytes32[] memory dataFeedIds_) external {
  says: anyone can submit signed prices
  for:
  - evidence-2
- id: noprice-usdc
  call: '0x7efc392f66af226903f8952dce674f15c24b560a'
  fn: getPriceInUsd(address)(uint256,uint256)
  args:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  reverts_with: no-price
  says: no USDC price was ever stored
  for:
  - justification
  - what
- id: noprice-weth
  call: '0x7efc392f66af226903f8952dce674f15c24b560a'
  fn: getPriceInUsd(address)(uint256,uint256)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  reverts_with: no-price
  says: no WETH price was ever stored
  for:
  - justification
  - what
- id: who-sends
  source: '0x7efc392f66af226903f8952dce674f15c24b560a'
  file: 'contracts/core/RedstonePriceProvider.sol'
  line: 48
  has: 'function updatePrice(bytes32[] memory dataFeedIds_) external {'
  says: 'updatePrice does not test its sender: any account can send it with the signature'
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-7efc392f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: left empty; it should say signers are constants, so the only remedy is a new provider
    with a replaceable signer set (RedStone keeping its signer keys as EOAs avoids the failure) (the card was edited
    after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedstoneMainnetPriceProvider (Metronome, verified): prices are stored only with signatures from
    the five RedStone PrimaryProd signers fixed in getAuthorisedSignerIndex; no setter, not upgradeable. Re-rated
    MEDIUM -> INFORMATIONAL PQ-17 (migration notice: needs signers to move their accounts to code; no price ever
    stored). Candidate: which contract reads it. Reader correction from the refuter: action added (a new provider
    with replaceable signers).'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: updatePrice recovers signers with ecrecover (SignatureLib:25) against five constants (PrimaryProdDataServiceConsumerBase:16-30), threshold 3, no setter; no price stored"
  claims: "7efa312ae13a7b59710c9c8db50c76a28bbb916b625e6ccae35783b2dde5d213"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: three of five signers with real code stop the feed (threshold and signers read from the chain), readers can't make them vouch, and nothing replaces them"
  claims: "a012f3a4d117744c63a5a5d2a829f84f1e9e95e664baa196575539a20a420c1c"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block; the readers record answers the closed question, and the signed path stays as the card says."
  claims: "b8b47b5db6284c513178748bc7ad5e311b094470ba112447249afb9ba1547aff"
related: []
---

## What happens

The provider stores a price only when three of five fixed RedStone signers sign it with ECDSA. No function replaces them and the contract is not upgradeable. A signer with real code stops counting, and readers can't make it vouch. No price for its listed tokens has been stored yet.

## Evidence

- [getAuthorisedSignerIndex](https://etherscan.io/address/0x7efc392f66af226903f8952dce674f15c24b560a#code) accepts only five fixed addresses and reverts for any other.
- [updatePrice](https://etherscan.io/address/0x7efc392f66af226903f8952dce674f15c24b560a#code) recovers each data package signer with ecrecover.

## Reviewer notes

### Mechanism

updatePrice (RedstonePriceProvider.sol line 48, callable by anyone) calls _securelyExtractOracleValuesAndTimestampFromTxMsg. For each data package it recovers the signer with ecrecover (SignatureLib line 25, via RedstoneConsumerBase line 235) and maps it through getAuthorisedSignerIndex (PrimaryProdDataServiceConsumerBase lines 16-30), which compares it with five constants and reverts otherwise. Three unique signers are required per feed (getUniqueSignersThreshold returns 3). The governor can only change the feed-to-token map (updateFeed, line 99); there is no setter for signers and no proxy. getPriceInUsd reverts no-price for every listed token, so the cache was never written. Under the amended EIP-8151 only the key's own code could vouch for its signature. Readers of the feed lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): none found. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers: getAuthorisedSignerIndex only compares the recovered address with constants.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the gas it needs.
- Ruled out: a closed path: updatePrice has no access control, so anyone can submit signed packages at any time.
- Ruled out: signers already with code: all five have no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
- 2026-12-28: the question about its readers is answered by that search and closed (#6131).
