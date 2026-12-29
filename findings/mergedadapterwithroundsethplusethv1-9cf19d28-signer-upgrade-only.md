---
id: mergedadapterwithroundsethplusethv1-9cf19d28-signer-upgrade-only
format: 2
title: ETH+/ETH feed refuses its data signers once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Once four of five signers have real code, updates stop and readers can''t make them vouch; only an upgrade helps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9cf19d284862a66378c304acacb0e857ebc3f856'
  name: MergedAdapterWithRoundsEthplusethV1
  code: verified
  code_url: https://etherscan.io/address/0x767619674cc4758cf64bf19de46964dac8fb7b11#code
  proxy_of: '0x767619674cc4758cf64bf19de46964dac8fb7b11'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade the adapter to replace any of the five signer keys whose holder will move that account to real code,
  before it does.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: feedid
  call: '0x9cf19d284862a66378c304acacb0e857ebc3f856'
  fn: getDataFeedId()(bytes32)
  is: '0x4554482b2f455448000000000000000000000000000000000000000000000000'
  says: the feed's data feed id is ETH+/ETH
  for:
  - what
- id: entry
  source: '0x767619674cc4758cf64bf19de46964dac8fb7b11'
  file: '@redstone-finance/on-chain-relayer/contracts/core/RedstoneAdapterBase.sol'
  lines:
  - 93
  - 105
  has: uint256[] memory oracleValues = getOracleNumericValuesFromTxMsg(dataFeedsIdsArray);
  says: updateDataFeedsValues takes the values from the signed payload and stores them
  for:
  - what
- id: recover
  source: '0x767619674cc4758cf64bf19de46964dac8fb7b11'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  line: 25
  has: return ecrecover(signedHash, v, r, s);
  says: each data package's signer is recovered with ecrecover, with all gas
  for:
  - evidence-1
  - justification
  - what
- id: index
  source: '0x767619674cc4758cf64bf19de46964dac8fb7b11'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  lines:
  - 220
  - 224
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered address is passed to getAuthorisedSignerIndex
  for:
  - evidence-1
  - what
- id: signers
  source: '0x767619674cc4758cf64bf19de46964dac8fb7b11'
  file: '@redstone-finance/on-chain-relayer/contracts/price-feeds/data-services/MergedPriceFeedAdapterWithRoundsPrimaryProd.sol'
  lines:
  - 12
  - 23
  has: else if (signerAddress == 0x9c5AE89C4Af6aA32cE58588DBaF90d18a855B6de) { return 4; } else { revert SignerNotAuthorised(signerAddress);
    }
  says: five signer addresses are constants in the code; any other recovered address reverts
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x9cf19d284862a66378c304acacb0e857ebc3f856'
  fn: getUniqueSignersThreshold()(uint8)
  is: 2
  says: two distinct signers are needed
  for:
  - evidence-1
  - what
- id: need2
  source: '0x767619674cc4758cf64bf19de46964dac8fb7b11'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  lines:
  - 299
  - 303
  has: revert InsufficientNumberOfUniqueSigners(
  says: the update reverts when fewer distinct signers than the threshold gave the value
  for:
  - evidence-1
  - what
- id: impl
  storage: '0x9cf19d284862a66378c304acacb0e857ebc3f856'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x767619674cc4758cf64bf19de46964dac8fb7b11'
  says: the proxy runs the implementation 0x7676…7b11
  for:
  - evidence-2
  - justification
- id: padmin
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: getProxyAdmin(address)(address)
  args:
  - '0x9cf19d284862a66378c304acacb0e857ebc3f856'
  is: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  says: 0x8223…f573 is a ProxyAdmin and the admin of this proxy
  for:
  - action
  - evidence-2
  - justification
- id: upgrade
  source: '0x9cf19d284862a66378c304acacb0e857ebc3f856'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  lines:
  - 62
  - 64
  has: function upgrade(ITransparentUpgradeableProxy proxy, address implementation) public virtual onlyOwner { proxy.upgradeTo(implementation);
  says: the ProxyAdmin's owner can upgrade the proxy
  for:
  - action
  - evidence-2
  - justification
- id: powner
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: owner()(address)
  is: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  says: the ProxyAdmin is owned by 0x6906…4472
  for:
  - action
  - evidence-2
  - justification
- id: safe
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe with threshold 2
  for:
  - action
  - evidence-2
- id: safeowners
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: getOwners()(address[])
  is:
  - '0xded99b7f82a3ddada95bc102f7d172e74d24a981'
  - '0xecad2ed2847e2b5474e95a74e84d9532f7cf66b1'
  - '0x52acd229e2550518400d3af420b80cfa843a5e6d'
  says: the Safe has three owners
  for:
  - notes
- id: round0
  call: '0x9cf19d284862a66378c304acacb0e857ebc3f856'
  fn: getLatestRoundId()(uint256)
  is: 0
  says: no round has been stored
  for:
  - evidence-3
  - what
- id: stamps0
  call: '0x9cf19d284862a66378c304acacb0e857ebc3f856'
  fn: getTimestampsFromLatestUpdate()(uint128,uint128)
  is:
  - 0
  - 0
  says: no update has been made
  for:
  - evidence-3
  - what
- id: noprice
  call: '0x9cf19d284862a66378c304acacb0e857ebc3f856'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  reverts_with: '0x0565ce2a4554482b2f455448'
  says: reading the latest price reverts with DataFeedValueCannotBeZero for ETH+/ETH
  for:
  - evidence-3
  - what
- id: init
  storage: '0x9cf19d284862a66378c304acacb0e857ebc3f856'
  slot: '0x0'
  is: 1
  says: the proxy was initialized
  for:
  - notes
- id: updater
  source: '0x767619674cc4758cf64bf19de46964dac8fb7b11'
  file: contracts/ethereumEthpluseth/MergedAdapterWithRoundsEthplusethV1.sol
  lines:
  - 20
  - 30
  has: revert UpdaterNotAuthorised(updater);
  says: only five fixed updater addresses may send an update
  for:
  - notes
- id: mainupd
  nonce: '0x8172dbf1280be6ba0cc7c2e5c7848c33422e93ac'
  is: 1428
  says: the main updater is an account in use
  for:
  - notes
- id: s0
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: signer 0 holds no code
  for:
  - notes
- id: s1
  code: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: empty
  says: signer 1 holds no code
  for:
  - notes
- id: s2
  code: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: empty
  says: signer 2 holds no code
  for:
  - notes
- id: s3
  code: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: empty
  says: signer 3 holds no code
  for:
  - notes
- id: s4
  code: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: empty
  says: signer 4 holds no code
  for:
  - notes
- id: who-sends
  source: '0x767619674cc4758cf64bf19de46964dac8fb7b11'
  file: 'contracts/ethereumEthpluseth/MergedAdapterWithRoundsEthplusethV1.sol'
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9cf19d28, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedStone ETH+/ETH merged adapter proxy: a price is stored only with ECDSA signatures from two
    distinct signers of five fixed in the code, with no ERC-1271 path; only an upgrade by the 2-of-3 Safe that owns
    the ProxyAdmin can replace them. Re-rated from LOW to INFORMATIONAL PQ-17 on the same root issue: updates fail
    only if signer accounts take real code. The feed has never stored a price (dormant, not closed). The refuter
    agreed; whose stays unset because its readers are not established.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signers are five constants checked after ecrecover with threshold 2 (PrimaryProd.sol:12-23, SignatureLib.sol:25); only the Safe-owned ProxyAdmin upgrade replaces them; round 0 confirmed"
  claims: "d3d648cbd7389e2ce2a07281834fefaba01c91cc2f4873fba51f4c0d3ed5e870"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: four of five signers with real code stop the feed (threshold and signers read from the chain), readers can't make them vouch, and only an upgrade replaces them"
  claims: "d0894e1f2b134452670ff03a874af95666b6bda3f8692f6920426f7a957c2846"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Named search (calls, code, storage writes) found no reader and the feed never stored a price; admin upgrade by a 2-of-3 Safe; checks ok; claims hold as a candidate"
  claims: "dc04ccb3f60bca5fd9859909be7c173b42cd53e8556f1df7e952a7b1e27e16c7"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The pinned readers record says none found, and the feed has never stored a price (round 0, reverts), so nothing relies on it and a halt locks no funds; INFORMATIONAL holds."
  claims: "96760504fcc543f0086630fba602053184d989dbc7866fc2e6a5945997c7840a"
related: []
---

## What happens

This ETH+/ETH price feed stores a new price only from ECDSA-signed data of two of the five signer keys fixed in its code. Data signed by a key with real code is refused, so updates stop once four of the five have it. No price has been stored yet. Readers of the feed can't make the key vouch.

## Evidence

- The [verified code](https://etherscan.io/address/0x767619674cc4758cf64bf19de46964dac8fb7b11#code) accepts five signer addresses written in its code, reverts on any other, and needs two of them.
- The [proxy admin](https://etherscan.io/address/0x8223a6271d1e0bda019ee55d545d7b86eff1f573), owned by a 2-of-3 Safe, can upgrade the adapter; nothing else changes the signer list.
- The [feed](https://etherscan.io/address/0x9cf19d284862a66378c304acacb0e857ebc3f856) has no round yet: its latest round is 0 and reading the latest price reverts.

## Reviewer notes

### Mechanism

updateDataFeedsValues (RedstoneAdapterBase, lines 93-105) first requires msg.sender to be one of five updater addresses fixed in MergedAdapterWithRoundsEthplusethV1 (lines 20-30), then reads the signed payload appended to the calldata. For each data package, _extractDataPackage (RedstoneConsumerBase, lines 216-224) recovers the signer with ecrecover (SignatureLib, line 25, all gas forwarded) and calls getAuthorisedSignerIndex, which returns an index for five signer addresses written as constants in MergedPriceFeedAdapterWithRoundsPrimaryProd (lines 12-23) and reverts with SignerNotAuthorised for any other address, the zero address included. _getAggregatedValues (lines 291-309) reverts unless two distinct signers (getUniqueSignersThreshold, 2) gave the ETH+/ETH value; the median is then stored as a new round. Under EIP-8151 a signer whose account has real code recovers to nothing, so any package from it reverts the whole update; the updater can still submit packages from two other signers. The signer list has no setter and the implementation keeps no state for it: only an upgrade of the proxy, through the ProxyAdmin owned by a 2-of-3 Safe, replaces it. Under the amended EIP-8151 only the key's own code could vouch for its signature. Readers of the feed lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): none found. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with code: getAuthorisedSignerIndex compares the recovered address with constants and reverts otherwise (PrimaryProd lines 12-23).
- Ruled out: a key already unusable: the five signer addresses hold no code at the block.
- Ruled out: a closed path: the feed was initialized (slot 0 is 1) but never updated (round 0); its main updater 0x8172…93ac is an account with 1,428 transactions at the block, and the admin can upgrade, so updates can start at any time.
- Ruled out: an unused implementation: this address is the proxy users read, not the implementation 0x7676…7b11.
- Ruled out: the five updater addresses are checked against msg.sender, not recovered from a signature, so they are outside this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
