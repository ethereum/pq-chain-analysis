---
id: mergedadapterwithoutroundsosethethv2-bf7d92af-fixed-signer
format: 2
title: RedStone osETH/ETH feed's five signer keys are fixed in its code
status: confirmed
severity: INFORMATIONAL
justification: 'Once four of five signers have real code, updates stop and readers can''t make them vouch; nothing replaces them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf7d92afdf01c8370e0b164338fdef105a7c8dbb'
  name: MergedAdapterWithoutRoundsOsethethV2
  code: verified
  code_url: https://etherscan.io/address/0xbf7d92afdf01c8370e0b164338fdef105a7c8dbb#code
  copies: 2
  family: 2c962fdfd3e571063c0057e49be41490
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new adapter with signer keys that stay plain accounts, and move this feed's readers to it.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: list
  source: '0xbf7d92afdf01c8370e0b164338fdef105a7c8dbb'
  file: '@redstone-finance/on-chain-relayer/contracts/price-feeds/data-services/MergedPriceFeedAdapterWithoutRoundsPrimaryProd.sol'
  lines:
  - 15
  - 21
  has: if (signerAddress == 0x8BB8F32Df04c8b654987DAaeD53D6B6091e3B774) { return 0; }
  says: five signer addresses are constants in the code; any other reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: threshold
  call: '0xbf7d92afdf01c8370e0b164338fdef105a7c8dbb'
  fn: getUniqueSignersThreshold()(uint8)
  is: '2'
  says: two distinct signers are required
  for:
  - evidence-1
  - justification
  - what
- id: enforce
  source: '0xbf7d92afdf01c8370e0b164338fdef105a7c8dbb'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  lines:
  - 296
  - 300
  has: if (uniqueSignerCountForDataFeedIds[dataFeedIndex] < uniqueSignersThreshold) {
  says: fewer than the threshold of signers reverts
  for:
  - what
- id: recover
  source: '0xbf7d92afdf01c8370e0b164338fdef105a7c8dbb'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  line: 25
  has: return ecrecover(signedHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - what
- id: feed
  call: '0xbf7d92afdf01c8370e0b164338fdef105a7c8dbb'
  fn: getDataFeedId()(bytes32)
  is: '0x6f734554482f4554480000000000000000000000000000000000000000000000'
  says: the feed is osETH/ETH
  for:
  - what
- id: noproxy
  selector: '0xbf7d92afdf01c8370e0b164338fdef105a7c8dbb'
  fn: upgradeTo(address)
  absent: true
  says: no upgrade function
  for:
  - action
  - justification
  - what
- id: updated
  call: '0xbf7d92afdf01c8370e0b164338fdef105a7c8dbb'
  fn: getBlockTimestampFromLatestUpdate()(uint256)
  is: '1705050071'
  says: last updated 2024-01-12
  for:
  - what
- id: s0
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: signer 0 has no code
  for:
  - notes
- id: s1
  code: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: empty
  says: signer 1 has no code
  for:
  - notes
- id: s2
  code: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: empty
  says: signer 2 has no code
  for:
  - notes
- id: s3
  code: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: empty
  says: signer 3 has no code
  for:
  - notes
- id: s4
  code: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: empty
  says: signer 4 has no code
  for:
  - notes
- id: who-sends
  source: '0xbf7d92afdf01c8370e0b164338fdef105a7c8dbb'
  file: 'contracts/ethereumStakewiseOsetheth/MergedAdapterWithoutRoundsOsethethV2.sol'
  line: 20
  has: 'function requireAuthorisedUpdater(address updater) public view override virtual {'
  says: 'only the updater accounts named in the code send an update; the signing keys are not asked'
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
- who: r-bf7d92af, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: latestRound() is a pure constant 1 and does not count updates; say ''It keeps only its
    latest value, last updated 2024-01-12'' instead of ''It holds one update''; action: left empty; it should say
    the signer and updater lists are constants and the contract cannot be upgraded, so the team can only deploy
    a new adapter and move its readers to it (the card was edited after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedStone osETH/ETH adapter (MergedAdapterWithoutRoundsOsethethV2; the row''s name was another
    adapter): values are stored only when 2 of 5 signers fixed as constants in code sign them, recovered by ecrecover
    with all gas; not a proxy, no setter. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice: needs signers
    to move their accounts to code; holds nothing). Candidate: whether anything still reads it (last update 2024-01-12).
    Reader corrections from the refuter: what-3 now says it keeps only its latest value, last updated 2024-01-12
    (latestRound() is a constant, its check removed); action added (deploy a new adapter and move its readers, backed
    by the fixed list and no upgrade path); dropped the ''who holds the keys'' question (whose stays empty).'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: five constant signers in getAuthorisedSignerIndex (MergedPriceFeedAdapterWithoutRoundsPrimaryProd.sol 15-21), threshold 2 on node, ecrecover only, no setter or upgrade"
  claims: "2259baa9d7a4537b1562d213a04dc2fb46edde0193524452420e3a1aa71ea16b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: four of five signers with real code stop the feed (threshold and signers read from the chain), readers can't make them vouch, and nothing replaces them"
  claims: "f4bb98ad2020a0589dc4137bc2c642ae3e69f533490322585c0112eb0ee96782"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block; the readers record answers the closed question, and the signed path stays as the card says."
  claims: "00d7a411292a784dabbc8817d39cb1875c24d9eef8343b1804fcbc0fcd099153"
related: []
---

## What happens

This RedStone adapter stores the osETH/ETH price only when two of five signers written into its code sign it. A signer with real code stops counting, the list cannot change, and readers can't make it vouch. It keeps only its latest value, last updated on 12 January 2024.

## Evidence

- [getAuthorisedSignerIndex](https://etherscan.io/address/0xbf7d92afdf01c8370e0b164338fdef105a7c8dbb#code) accepts five constant addresses and reverts for any other; the threshold is 2.

## Reviewer notes

### Mechanism

updateDataFeedsValues (RedstoneAdapterBase line 93) first requires msg.sender to be one of five updater constants, then reads signed data packages from calldata. For each package RedstoneConsumerBase (lines 220-224) recovers the signer with ecrecover (SignatureLib line 25, all gas forwarded) and maps it through getAuthorisedSignerIndex, whose five addresses are constants in MergedPriceFeedAdapterWithoutRoundsPrimaryProd (lines 15-19). Values are aggregated only when at least getUniqueSignersThreshold() = 2 distinct signers signed (lines 296-300). The contract is not a proxy and has no setter for the list, so a signer that gives its account real code can never count again. At the block all five signers have no code, latestRoundData reports round 1 with update time 1705050071 (2024-01-12). Under the amended EIP-8151 only the key's own code could vouch for its signature. Readers of the feed lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): the osETH price feed 0x66ac817f until block 22,723,861; that feed was upgraded to another source then. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the recovered address only goes through getAuthorisedSignerIndex (RedstoneConsumerBase line 224).
- Ruled out: a fixed gas amount: SignatureLib calls the ecrecover builtin, which forwards all gas.
- Ruled out: an upgrade or setter: the tool found no proxy slots, no DELEGATECALL and no upgrade selector; the signer list is pure code.
- Ruled out: signers already with code: all five have empty code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
- 2026-12-28: the question about its readers is answered by that search and closed (#6131).
