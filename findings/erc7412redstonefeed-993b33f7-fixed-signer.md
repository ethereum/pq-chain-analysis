---
id: erc7412redstonefeed-993b33f7-fixed-signer
format: 2
title: RedStone feed stops updating if three of five fixed signers take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Once three of five signers have real code, updates stop and readers can''t make them vouch; nothing replaces them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x993b33f7bdd6b60fa3b09e4cf32c72868cce3c82'
  name: ERC7412RedstoneFeed
  code: verified
  code_url: https://etherscan.io/address/0x993b33f7bdd6b60fa3b09e4cf32c72868cce3c82#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new feed with RedStone's current signer keys before a third of the five listed signers takes real
  code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: signers
  source: '0x993b33f7bdd6b60fa3b09e4cf32c72868cce3c82'
  file: contracts/redstone-lib/ERC7412RedstoneFeed.sol
  lines:
  - 37
  - 47
  has: addrs[4] = 0x9c5AE89C4Af6aA32cE58588DBaF90d18a855B6de;
  says: five signer addresses are constants in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: lookup
  source: '0x993b33f7bdd6b60fa3b09e4cf32c72868cce3c82'
  file: contracts/redstone-lib/ERC7412RedstoneFeed.sol
  lines:
  - 49
  - 58
  has: revert SignerNotAuthorised(signerAddress);
  says: a recovered address outside the fixed list makes the update revert
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x993b33f7bdd6b60fa3b09e4cf32c72868cce3c82'
  file: contracts/redstone-lib/ERC7412RedstoneFeed.sol
  line: 34
  has: return 3;
  says: three distinct signers are required
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x993b33f7bdd6b60fa3b09e4cf32c72868cce3c82'
  file: contracts/redstone-lib/SinglePriceFeedAdapterV2.flatten.sol
  lines:
  - 1181
  - 1183
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: each data package's signer is recovered and looked up in the list
  for:
  - what
- id: ecrecover
  source: '0x993b33f7bdd6b60fa3b09e4cf32c72868cce3c82'
  file: contracts/redstone-lib/SinglePriceFeedAdapterV2.flatten.sol
  line: 973
  has: return ecrecover(signedHash, v, r, s);
  says: recovery is plain ecrecover with all gas
  for:
  - what
- id: quorum
  source: '0x993b33f7bdd6b60fa3b09e4cf32c72868cce3c82'
  file: contracts/redstone-lib/SinglePriceFeedAdapterV2.flatten.sol
  lines:
  - 1244
  - 1249
  has: revert InsufficientNumberOfUniqueSigners(
  says: fewer than three valid signers reverts the update
  for:
  - what
- id: anyone
  source: '0x993b33f7bdd6b60fa3b09e4cf32c72868cce3c82'
  file: contracts/redstone-lib/SinglePriceFeedAdapterV2.flatten.sol
  lines:
  - 1504
  - 1506
  has: By default, anyone can update data feed values
  says: any caller may submit an update
  for:
  - what
- id: fulfill
  source: '0x993b33f7bdd6b60fa3b09e4cf32c72868cce3c82'
  file: contracts/redstone-lib/ERC7412RedstoneFeed.sol
  lines:
  - 24
  - 27
  has: updateDataFeedsValues(feedIds, dataTimestamp);
  says: fulfillOracleQuery feeds signed data into the update
  for:
  - what
- id: service
  source: '0x993b33f7bdd6b60fa3b09e4cf32c72868cce3c82'
  file: contracts/redstone-lib/ERC7412RedstoneFeed.sol
  line: 30
  has: return "redstone-primary-prod";
  says: the feed takes data from RedStone's primary data service
  for:
  - action
- id: s0
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: signer 1 has no code
  for:
  - notes
- id: s1
  code: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: empty
  says: signer 2 has no code
  for:
  - notes
- id: s2
  code: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: empty
  says: signer 3 has no code
  for:
  - notes
- id: s3
  code: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: empty
  says: signer 4 has no code
  for:
  - notes
- id: s4
  code: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: empty
  says: signer 5 has no code
  for:
  - notes
- id: ts-zero
  call: '0x993b33f7bdd6b60fa3b09e4cf32c72868cce3c82'
  fn: getTimestampsFromLatestUpdate()(uint128,uint128)
  args: []
  is:
  - '0'
  - '0'
  says: no update has ever been stored
  for:
  - what
- id: who-sends
  source: '0x993b33f7bdd6b60fa3b09e4cf32c72868cce3c82'
  file: 'contracts/redstone-lib/ERC7412RedstoneFeed.sol'
  line: 24
  has: 'function fulfillOracleQuery(bytes calldata signedOffchainData) external payable {'
  says: 'any account can bring the signed data'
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
- who: r-993b33f7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC7412RedstoneFeed (verified): anyone can update it with RedStone data signed by 3 of 5 signer
    keys returned by a pure function (constants), recovered with ecrecover, no ERC-1271; a package from a migrated
    signer reverts the update, so three migrated signers stop it. Re-rated from MEDIUM to INFORMATIONAL PQ-17; never
    updated, holds 0 ETH. The refuter agreed and noted the ''never updated'' check read an unused slot; it is replaced
    by getTimestampsFromLatestUpdate() = (0, 0). Stays a candidate (who reads it).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Five pure constant signers and threshold 3 (ERC7412RedstoneFeed.sol:34-58), plain ecrecover, no setter or proxy; all node checks ok, no other card for this address."
  claims: "79220b7df10ede8cb6b96d001b70d189450ac0b91312a58cb38e3278241cd89a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: three of five signers with real code stop the feed (threshold and signers read from the chain), readers can't make them vouch, and nothing replaces them"
  claims: "24cdab8635cd2f66e1ed7f38ce2c90181b786a60e5818afcd7487f5068ad283d"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block; the readers record answers the closed question, and the signed path stays as the card says."
  claims: "274dbd7dafc877e7aedb65f86d2761320082641e567934e94dcc0b1ad187a438"
related: []
---

## What happens

Anyone can update this price feed with RedStone data signed by three of five signer keys fixed in its code. Each signer whose account takes real code stops counting; with three gone, updates revert. It has never been updated. Readers of the feed can't make the key vouch.

## Evidence

- [getAuthorisedSigners](https://etherscan.io/address/0x993b33f7bdd6b60fa3b09e4cf32c72868cce3c82#code) fixes five signers and getUniqueSignersThreshold returns 3; no function changes either.

## Reviewer notes

### Mechanism

fulfillOracleQuery (no caller check, requireAuthorisedUpdater is empty) calls updateDataFeedsValues, which parses the RedStone payload from calldata. For each data package, SignatureLib.recoverSignerAddress calls ecrecover (Solidity builtin, all gas) and getAuthorisedSignerIndex compares the result with five constants from getAuthorisedSigners, reverting SignerNotAuthorised otherwise. Values are counted per distinct signer; fewer than getUniqueSignersThreshold() = 3 reverts InsufficientNumberOfUniqueSigners. Signers and threshold are pure/constant code; the address is not a proxy. Under EIP-8151 a listed signer whose account has real code recovers to nothing, so its package reverts the update; RedStone payloads would have to omit it. Up to two such signers leave three valid ones. Under the amended EIP-8151 only the key's own code could vouch for its signature. Readers of the feed lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): none found. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the recovered address is only compared with the five constants (ERC7412RedstoneFeed.sol 49-58).
- Ruled out: a fixed gas amount: recovery uses the ecrecover builtin, which forwards all gas (flatten line 973).
- Ruled out: a setter or upgrade: signers and threshold are constants, and the address is no proxy (tool facts).
- Ruled out: whose money: the feed holds nothing, and the search found no contract that reads it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
- 2026-12-28: the question about its readers is answered by that search and closed (#6131).
