---
id: primaryprodexample-f8325847-fixed-signer
format: 2
title: RedStone example reader fails if a fixed signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Once one of its five signers has real code, reads fail and readers can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf8325847c7c80e51449d3a7b4a83d3ddeca05abf'
  name: PrimaryProdExample
  code: verified
  code_url: https://etherscan.io/address/0xf8325847c7c80e51449d3a7b4a83d3ddeca05abf#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the five primary-prod signer keys in accounts without real code, or move readers to a consumer with
  a new list.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: ecrecover
  source: '0xf8325847c7c80e51449d3a7b4a83d3ddeca05abf'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  line: 27
  has: signerAddress = ecrecover(signedHash, v, r, s);
  says: each data package's signer is recovered with ecrecover
  for:
  - what
- id: lookup
  source: '0xf8325847c7c80e51449d3a7b4a83d3ddeca05abf'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  line: 242
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered address is looked up in the authorised list
  for:
  - what
- id: list
  source: '0xf8325847c7c80e51449d3a7b4a83d3ddeca05abf'
  file: '@redstone-finance/evm-connector/contracts/data-services/PrimaryProdDataServiceConsumerBase.sol'
  lines:
  - 19
  - 31
  has: revert SignerNotAuthorised(signerAddress);
  says: five constant signer addresses; any other reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0xf8325847c7c80e51449d3a7b4a83d3ddeca05abf'
  file: contracts/PrimaryProdExample.sol
  lines:
  - 10
  - 12
  has: return 5;
  says: this contract requires five distinct signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: count
  source: '0xf8325847c7c80e51449d3a7b4a83d3ddeca05abf'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  lines:
  - 317
  - 320
  has: revert InsufficientNumberOfUniqueSigners(
  says: a read reverts when fewer distinct signers than the threshold signed
  for:
  - evidence-2
  - justification
  - what
- id: s0
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: signer 0 has no code at the block
  for:
  - justification
- id: s1
  code: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: empty
  says: signer 1 has no code at the block
  for:
  - justification
- id: s2
  code: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: empty
  says: signer 2 has no code at the block
  for:
  - justification
- id: s3
  code: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: empty
  says: signer 3 has no code at the block
  for:
  - justification
- id: s4
  code: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: empty
  says: signer 4 has no code at the block
  for:
  - justification
- id: who-sends
  source: '0xf8325847c7c80e51449d3a7b4a83d3ddeca05abf'
  file: 'contracts/PrimaryProdExample.sol'
  line: 14
  has: 'function getLatestPrice(bytes32 dataFeedId) public override view returns (uint256) {'
  says: 'any reader calls it with the signed data in the call'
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
- who: r-f8325847, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedStone PrimaryProdExample (verified): its view getLatestPrice needs all five signers, whose
    addresses are fixed in the code with no setter. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice: one
    signer moving to code stops every read; none has code; holds nothing). Candidate: whether anyone relies on it
    (no transactions, view-only). Refuter agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover (SignatureLib:27) feeds getAuthorisedSignerIndex, five constant signers (PrimaryProdDataServiceConsumerBase:19-31), and the threshold is 5 (PrimaryProdExample:11); no signer has code"
  claims: "45d09d69c3fca016bae7064baae0b6e7d999ad14f4a4c485713b5de7291651e8"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: readers of the feed need the key's signature and lose the fresh price; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "af6a5f938d666b5677c1c22ceb081cd992cb0d82f5698f5726a3b3ab560ed921"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block; the readers record answers the closed question, and the signed path stays as the card says."
  claims: "70532dcc543eccf8a979602787136d6324851de6419695ced64ab6a5767613fa"
related: []
---

## What happens

This view contract returns a price only when five distinct signers from a list in its code sign it with ECDSA. If one of them moves its account to real code, its signature no longer recovers and reads fail. Readers of the feed can't make the key vouch; an EIP-7702 delegation still works.

## Evidence

- [getAuthorisedSignerIndex](https://etherscan.io/address/0xf8325847c7c80e51449d3a7b4a83d3ddeca05abf#code) accepts five addresses fixed in the code and reverts for any other.
- [getUniqueSignersThreshold](https://etherscan.io/address/0xf8325847c7c80e51449d3a7b4a83d3ddeca05abf#code) returns 5, so all five listed signers must sign.

## Reviewer notes

### Mechanism

getLatestPrice and getLatestPricesForManyAssets call the RedStone connector, which reads signed data packages from the calldata. Each package's signature is recovered with ecrecover (SignatureLib, line 27; a zero result reverts), and the recovered address is passed to getAuthorisedSignerIndex (RedstoneConsumerBase line 242), which compares it with five constant addresses and reverts for any other (PrimaryProdDataServiceConsumerBase lines 19-31). _getAggregatedValues reverts unless the count of distinct signers reaches getUniqueSignersThreshold, which PrimaryProdExample overrides to 5 (line 11). No function changes the list or the threshold. At block 26,438,999 the five signer accounts hold no code and have sent no transaction. Under the amended EIP-8151 only the key's own code could vouch for its signature. Readers of the feed lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): none found. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the connector recovers with ecrecover only (SignatureLib line 27).
- Ruled out: a setter for the signer list or threshold: both are constant returns in code; the tool found no proxy and no upgrade path.
- Ruled out: a signer already with code: all five signer addresses have empty code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
- 2026-12-28: the question about its readers is answered by that search and closed (#6131).
