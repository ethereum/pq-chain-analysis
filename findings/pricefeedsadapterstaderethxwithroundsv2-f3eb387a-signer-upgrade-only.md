---
id: pricefeedsadapterstaderethxwithroundsv2-f3eb387a-signer-upgrade-only
format: 2
title: ETHx round-based price adapter stops if its signers' accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Once four of five signers have real code, updates stop and readers can''t make them vouch; only an upgrade helps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3eb387ac1317fbc7e2efd82214ee1e148f0fe00'
  name: PriceFeedsAdapterStaderEthxWithRoundsV2
  code: verified
  code_url: https://etherscan.io/address/0x2a9e09ede0e569223f05737f846b51591a04e5cf#code
  proxy_of: '0x2a9e09ede0e569223f05737f846b51591a04e5cf'
  copies: 2
  family: bf8fb9bb8e8552a691cb70f98cfac87c
  upgradeable: 'yes'
  admin: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the adapter to new signer addresses before any of its five signer keys' accounts moves to real code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: ecdsa
  source: '0x2a9e09ede0e569223f05737f846b51591a04e5cf'
  file: contracts/__C0/@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol
  line: 25
  has: return ecrecover(signedHash, v, r, s);
  says: the signer of each data package is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: index
  source: '0x2a9e09ede0e569223f05737f846b51591a04e5cf'
  file: contracts/__C0/@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol
  lines:
  - 208
  - 212
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered address must be an authorised signer, else the call reverts
  for:
  - evidence-1
  - what
- id: signers
  source: '0x2a9e09ede0e569223f05737f846b51591a04e5cf'
  file: contracts/staderEthx/PriceFeedsAdapterStaderEthxWithRounds.sol
  lines:
  - 41
  - 44
  has: revert SignerNotAuthorised(signerAddress);
  says: five signer addresses are written in the code; any other address reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fixed-in-code
  bytecode: '0x2a9e09ede0e569223f05737f846b51591a04e5cf'
  has: 738bb8f32df04c8b654987daaed53d6b6091e3b774
  says: the first signer address is pushed as a constant in the implementation's runtime code, not read from storage
  for:
  - action
  - evidence-2
  - what
- id: threshold
  call: '0xf3eb387ac1317fbc7e2efd82214ee1e148f0fe00'
  fn: getUniqueSignersThreshold()(uint8)
  is: 2
  says: two distinct signers are required
  for:
  - evidence-1
  - what
- id: quorum
  source: '0x2a9e09ede0e569223f05737f846b51591a04e5cf'
  file: contracts/__C0/@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol
  lines:
  - 287
  - 290
  has: revert InsufficientNumberOfUniqueSigners(
  says: the update reverts with fewer than the threshold of distinct signers
  for:
  - evidence-1
  - what
- id: zero-refused
  call: '0xf3eb387ac1317fbc7e2efd82214ee1e148f0fe00'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x0000000000000000000000000000000000000000'
  reverts_with: '0xec459bc0'
  says: the zero address, what a failed recovery gives, is refused with SignerNotAuthorised
  for:
  - what
- id: feed-id
  call: '0xf3eb387ac1317fbc7e2efd82214ee1e148f0fe00'
  fn: getDataFeedIds()(bytes32[])
  is:
  - '0x4554487800000000000000000000000000000000000000000000000000000000'
  says: the adapter serves one feed, ETHx
  for:
  - what
- id: upgrade-fn
  selector: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: upgrade(address,address)
  says: the proxy admin has an upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: admin-of-proxy
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: getProxyImplementation(address)(address)
  args:
  - '0xf3eb387ac1317fbc7e2efd82214ee1e148f0fe00'
  is: '0x2a9e09ede0e569223f05737f846b51591a04e5cf'
  says: this proxy admin manages the adapter proxy and reports its current implementation
  for:
  - action
  - evidence-2
- id: admin-owner
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: owner()(address)
  is: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  says: the owner of the proxy admin, who can upgrade
  for:
  - action
  - evidence-2
- id: safe-threshold
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs two of its owners
  for:
  - evidence-2
  - justification
- id: safe-owners
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: getOwners()(address[])
  is:
  - '0xded99b7f82a3ddada95bc102f7d172e74d24a981'
  - '0xecad2ed2847e2b5474e95a74e84d9532f7cf66b1'
  - '0x52acd229e2550518400d3af420b80cfa843a5e6d'
  says: the Safe has three owners
  for:
  - evidence-2
- id: last-update
  call: '0xf3eb387ac1317fbc7e2efd82214ee1e148f0fe00'
  fn: getTimestampsFromLatestUpdate()(uint128,uint128)
  is:
  - 1706545460000
  - 1706545499
  says: the last update was at block time 1,706,545,499, 2024-01-29 16:24 UTC
  for:
  - evidence-3
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the pinned block is at 2026-11-18, almost three years after the last update
  for:
  - evidence-3
  - what
- id: updater
  source: '0x2a9e09ede0e569223f05737f846b51591a04e5cf'
  file: contracts/staderEthx/PriceFeedsAdapterStaderEthxWithRoundsV2.sol
  lines:
  - 13
  - 23
  has: revert UpdaterNotAuthorised(updater);
  says: updates are accepted only from five updater addresses, compared with msg.sender; no flag or pause closes
    them
  for:
  - what
- id: main-updater-nonce
  nonce: '0x378ab7b007b0cf1af7e10b78f3287d6f2bb4955f'
  min: 5683
  says: the main updater key has sent transactions and is live
  for:
  - what
- id: signer0-code
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: signer 0 has no code at the block
  for:
  - notes
- id: signer1-code
  code: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: empty
  says: signer 1 has no code at the block
  for:
  - notes
- id: signer2-code
  code: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: empty
  says: signer 2 has no code at the block
  for:
  - notes
- id: signer3-code
  code: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: empty
  says: signer 3 has no code at the block
  for:
  - notes
- id: signer4-code
  code: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: empty
  says: signer 4 has no code at the block
  for:
  - notes
- id: who-sends
  source: '0x2a9e09ede0e569223f05737f846b51591a04e5cf'
  file: 'contracts/staderEthx/PriceFeedsAdapterStaderEthxWithRoundsV2.sol'
  line: 13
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f3eb387a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PriceFeedsAdapterStaderEthxWithRoundsV2 proxy (verified): updates need 2 of 5 signers written as
    constants in the code, no setter, no ERC-1271; only a ProxyAdmin upgrade (owner a 2-of-3 Safe, 69 txs) replaces
    them. Dormant since 2024-01-29 but not closed (live updaters, no pause). The old row named the wrong code (SwellWithRoundsV5).
    Who reads the feed is not established. PQ-17, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PriceFeedsAdapterStaderEthxWithRoundsV2 proxy (verified): updates need 2 of 5 signers written as constants in the code, no setter, no ERC-1271; only a ProxyAdmin upgrade (owner a 2-of-3 Safe, 69 tx..."
  claims: "0cb3b2c48d6834de80118728bd1d485c0efde852e1d80d58aae1ce87f72cb888"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: four of five signers with real code stop the feed (threshold and signers read from the chain), readers can't make them vouch, and only an upgrade replaces them"
  claims: "c23ef249400f13d85419eaf570a6024373b380ad54f066f4d120e1af1aaf8109"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Readers are three price feeds that hold nothing; updates stopped 2024-01-29, so a key's move changes nothing for any reader; Safe-owned ProxyAdmin; checks ok"
  claims: "643b33329bd6059bdc38221a40ccde485d9a05e96f66fb8630646ba2ed175598"
related: []
---

## What happens

This adapter stores ETHx prices in rounds; an update needs ECDSA signatures from two of five signer keys fixed in its code. Below two signers without real code, updates stop until an upgrade, and readers can't make a key vouch. It is dormant since 2024-01-29; its updaters can resume it.

## Evidence

- [The adapter's code](https://etherscan.io/address/0x2a9e09ede0e569223f05737f846b51591a04e5cf#code) recovers each signature with ECDSA, accepts five fixed signer addresses and needs two distinct ones.
- The signer list changes only with new code, which the [proxy admin](https://etherscan.io/address/0x8223a6271d1e0bda019ee55d545d7b86eff1f573), owned by a 2-of-3 Safe, can install.
- The [adapter](https://etherscan.io/address/0xf3eb387ac1317fbc7e2efd82214ee1e148f0fe00#readProxyContract) last stored a price on 2024-01-29.

## Reviewer notes

### Mechanism

updateDataFeedsValues (RedstoneAdapterBase, lines 66-78) first requires msg.sender to be one of five updater addresses fixed in the code (PriceFeedsAdapterStaderEthxWithRoundsV2, lines 13-23), then checks the timestamps and calls getOracleNumericValuesFromTxMsg. For each signed data package, _extractDataPackage (RedstoneConsumerBase, lines 208-212) recovers the signer with ecrecover (SignatureLib, line 25) and asks getAuthorisedSignerIndex, which returns an index for five constant addresses (PriceFeedsAdapterStaderEthxWithRounds, lines 34-45) and reverts for any other, the zero address included. _getAggregatedValues (lines 286-291) reverts unless getUniqueSignersThreshold() = 2 distinct signers gave an ETHx value; the median is stored as a new round. The signers are code, not storage (a PUSH20 in the implementation's bytecode), so only an upgrade of the transparent proxy changes them: ProxyAdmin 0x8223...f573 has upgrade(address,address) and is owned by Safe 0x6906...4472, threshold 2 of 3. The last update was at block time 1,706,545,499 (2024-01-29), round 2,208; the pinned block is at 1,794,969,479 (2026-11-18). Nothing in the code closes the feed: the main updater 0x378a...955f has sent 5,683 transactions and could resume it with fresh packages. Readers of the feed can't make the key vouch and the contract never calls it: third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): three price feeds: 0x5a74cef7, 0x123a29f3 and 0x9ac25252. The feed keeps its last price, and its updates had already stopped, so a key's move changes nothing for a reader. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a setter for the signers or the threshold (a live key that could rotate them): both are view functions returning constants (PriceFeedsAdapterStaderEthxWithRounds lines 18-20, 34-45), so the root issue is signer-upgrade-only, not rotate-signer-before-migrating.
- Ruled out: the updater gate: it compares msg.sender with constants (V2 lines 13-23), no signature, so an updater with real code is not refused by the change.
- Ruled out: the signers' state: all five have no code and nonce 0 at the block, so none is refused today.
- Ruled out: the earlier row named the code PriceFeedsAdapterSwellWithRoundsV5; at the block this proxy runs PriceFeedsAdapterStaderEthxWithRoundsV2 (ProxyAdmin getProxyImplementation), with one feed, ETHx; this card describes that code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
