---
id: ethereummergedadapterwithroundsspkccnavv1-9e37dbf4-signer-upgrade-only
format: 2
title: SPKCC NAV feed stops updating if three of its five signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if three of five signers move to real code; then only an upgrade replaces the fixed list.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e37dbf40fe5fe9320e45fe6b95b000aa05459a9'
  name: EthereumMergedAdapterWithRoundsSpkccNavV1
  code: verified
  code_url: https://etherscan.io/address/0x14449cc3185dec0421c3cb37074215f1aacb97f9#code
  proxy_of: '0x14449cc3185dec0421c3cb37074215f1aacb97f9'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Upgrade the adapter to a new signer list before three or more of its five signer accounts move to real code.
evidence_level: source
checks:
- id: name
  source: '0x14449cc3185dec0421c3cb37074215f1aacb97f9'
  file: contracts/ethereumSpkccNav/EthereumMergedAdapterWithRoundsSpkccNavV1.sol
  line: 8
  has: contract EthereumMergedAdapterWithRoundsSpkccNavV1 is MergedPriceFeedAdapterWithRoundsPrimaryProd
  says: the verified name of the code the proxy runs
  for:
  - notes
- id: feedid
  source: '0x14449cc3185dec0421c3cb37074215f1aacb97f9'
  file: contracts/ethereumSpkccNav/EthereumMergedAdapterWithRoundsSpkccNavV1.sol
  line: 17
  has: return bytes32("SPKCC_NAV");
  says: the feed it serves is SPKCC_NAV
  for:
  - what
- id: updaters
  source: '0x14449cc3185dec0421c3cb37074215f1aacb97f9'
  file: contracts/ethereumSpkccNav/EthereumMergedAdapterWithRoundsSpkccNavV1.sol
  lines:
  - 20
  - 29
  has: updater != MAIN_UPDATER_ADDRESS && updater != FALLBACK_UPDATER_ADDRESS && updater != MANUAL_UPDATER_ADDRESS
    && updater != GelatoAddress.ADDR && updater != OldGelatoAddress.ADDR ) { revert UpdaterNotAuthorised(updater);
  says: an update is accepted from five constant updater addresses and reverts for any other sender
  for:
  - what
- id: entry
  source: '0x14449cc3185dec0421c3cb37074215f1aacb97f9'
  file: '@redstone-finance/evm-adapters/contracts/core/RedstoneAdapterBase.sol'
  lines:
  - 93
  - 97
  has: function updateDataFeedsValues(uint256 dataPackagesTimestamp) public virtual { requireAuthorisedUpdater(msg.sender);
    _assertMinIntervalBetweenUpdatesPassed(); validateProposedDataPackagesTimestamp(dataPackagesTimestamp);
  says: the update entry checks the sender, the interval and the timestamp before it reads the signed data
  for:
  - what
- id: extract
  source: '0x14449cc3185dec0421c3cb37074215f1aacb97f9'
  file: '@redstone-finance/evm-adapters/contracts/core/RedstoneAdapterBase.sol'
  lines:
  - 102
  - 104
  has: uint256[] memory oracleValues = getOracleNumericValuesFromTxMsg(dataFeedsIdsArray); _validateAndUpdateDataFeedsValues(dataFeedsIdsArray,
    oracleValues);
  says: the values stored are the ones extracted from the signed data packages in the calldata
  for:
  - what
- id: interval
  source: '0x14449cc3185dec0421c3cb37074215f1aacb97f9'
  file: '@redstone-finance/evm-adapters/contracts/core/RedstoneAdapterBase.sol'
  line: 28
  has: uint256 internal constant MIN_INTERVAL_BETWEEN_UPDATES = 3 seconds;
  says: the minimum interval between updates is a constant, 3 seconds
  for:
  - what
- id: newer
  source: '0x14449cc3185dec0421c3cb37074215f1aacb97f9'
  file: '@redstone-finance/evm-adapters/contracts/core/RedstoneAdapterBase.sol'
  lines:
  - 220
  - 224
  has: if (dataPackagesTimestamp <= dataTimestampFromLatestUpdate) { revert DataTimestampShouldBeNewerThanBefore(
  says: the data timestamp must be newer than the one of the last update
  for:
  - what
- id: window
  source: '0x14449cc3185dec0421c3cb37074215f1aacb97f9'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneDefaultsLib.sol'
  lines:
  - 12
  - 13
  has: uint256 constant DEFAULT_MAX_DATA_TIMESTAMP_DELAY_SECONDS = 3 minutes; uint256 constant DEFAULT_MAX_DATA_TIMESTAMP_AHEAD_SECONDS
    = 1 minutes;
  says: data may be at most 3 minutes behind or 1 minute ahead of the block, both constants
  for:
  - what
- id: recover
  source: '0x14449cc3185dec0421c3cb37074215f1aacb97f9'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  line: 43
  has: signerAddress = ecrecover(signedHash, v, r, s);
  says: each data package's signer is recovered with ecrecover, with no gas amount given
  for:
  - justification
  - what
- id: lookup
  source: '0x14449cc3185dec0421c3cb37074215f1aacb97f9'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  lines:
  - 239
  - 243
  has: signerAddress = SignatureLib.recoverSignerAddress( signedHash, calldataNegativeOffset + SIG_BS ); signerIndex
    = getAuthorisedSignerIndex(signerAddress);
  says: the recovered address is looked up in the authorised signer list
  for:
  - what
- id: signers
  source: '0x14449cc3185dec0421c3cb37074215f1aacb97f9'
  file: '@redstone-finance/evm-adapters/contracts/price-feeds/data-services/MergedPriceFeedAdapterWithRoundsPrimaryProd.sol'
  lines:
  - 15
  - 19
  has: if (signerAddress == 0x8BB8F32Df04c8b654987DAaeD53D6B6091e3B774) { return 0; } else if (signerAddress ==
    0xdEB22f54738d54976C4c0fe5ce6d408E40d88499) { return 1; } else if (signerAddress == 0x51Ce04Be4b3E32572C4Ec9135221d0691Ba7d202)
    { return 2; } else if (signerAddress == 0xDD682daEC5A90dD295d14DA4b0bec9281017b5bE) { return 3; } else if (signerAddress
    == 0x9c5AE89C4Af6aA32cE58588DBaF90d18a855B6de) { return 4; }
  says: the signer list is five constant addresses compared with the recovered one
  for:
  - action
  - evidence-1
  - justification
  - what
- id: others
  source: '0x14449cc3185dec0421c3cb37074215f1aacb97f9'
  file: '@redstone-finance/evm-adapters/contracts/price-feeds/data-services/MergedPriceFeedAdapterWithRoundsPrimaryProd.sol'
  lines:
  - 20
  - 22
  has: else { revert SignerNotAuthorised(signerAddress); }
  says: any other recovered address reverts the update
  for:
  - evidence-1
  - what
- id: threshold
  source: '0x14449cc3185dec0421c3cb37074215f1aacb97f9'
  file: '@redstone-finance/evm-adapters/contracts/price-feeds/data-services/MergedPriceFeedAdapterWithRoundsPrimaryProd.sol'
  lines:
  - 8
  - 10
  has: function getUniqueSignersThreshold() public view virtual override returns (uint8) { return 3; }
  says: the number of distinct signers needed is the constant 3
  for:
  - action
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x14449cc3185dec0421c3cb37074215f1aacb97f9'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  lines:
  - 318
  - 321
  has: if (uniqueSignerCountForDataFeedIds[dataFeedIndex] < uniqueSignersThreshold) { revert InsufficientNumberOfUniqueSigners(
  says: fewer distinct authorised signers than the threshold reverts the update
  for:
  - evidence-1
  - what
- id: init
  source: '0x14449cc3185dec0421c3cb37074215f1aacb97f9'
  file: '@redstone-finance/evm-adapters/contracts/price-feeds/with-rounds/MergedPriceFeedAdapterWithRounds.sol'
  lines:
  - 16
  - 19
  has: function initialize() public virtual override(PriceFeedBase, PriceFeedsAdapterBase) initializer { // We don't
    have storage variables, but we keep this function
  says: initialize is empty, so no signer or updater is stored or set after deployment
  for:
  - what
- id: proxyup
  source: '0x9e37dbf40fe5fe9320e45fe6b95b000aa05459a9'
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  lines:
  - 89
  - 93
  has: if (msg.sender == _getAdmin()) { bytes memory ret; bytes4 selector = msg.sig; if (selector == ITransparentUpgradeableProxy.upgradeTo.selector)
    { ret = _dispatchUpgradeTo();
  says: the proxy runs upgradeTo only when its admin calls
  for:
  - action
  - evidence-2
  - what
- id: paupgrade
  source: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  lines:
  - 62
  - 64
  has: function upgrade(ITransparentUpgradeableProxy proxy, address implementation) public virtual onlyOwner { proxy.upgradeTo(implementation);
    }
  says: the ProxyAdmin's owner upgrades a proxy through upgrade
  for:
  - action
  - evidence-2
  - justification
  - what
- id: impl
  storage: '0x9e37dbf40fe5fe9320e45fe6b95b000aa05459a9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000014449cc3185dec0421c3cb37074215f1aacb97f9'
  says: the proxy runs the adapter implementation
  for:
  - evidence-1
  - what
- id: admin
  storage: '0x9e37dbf40fe5fe9320e45fe6b95b000aa05459a9'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000008223a6271d1e0bda019ee55d545d7b86eff1f573'
  says: the proxy's admin is the ProxyAdmin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paowner
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: owner()(address)
  is: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  says: the ProxyAdmin's owner, who can upgrade, is the contract 0x6906f3a0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safethr
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner answers getThreshold with 2, a multisig that needs two signatures
  for:
  - action
  - evidence-2
- id: round
  call: '0x9e37dbf40fe5fe9320e45fe6b95b000aa05459a9'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - 1244
  - 103034900
  - 1794932423
  - 1794932423
  - 1244
  says: the latest round is 1,244, stored at 1794932423, the day before the block's date
  for:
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9e37dbf4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: RedStone SPKCC_NAV feed proxy in use: updateDataFeedsValues accepts a value only when three of five
    signer addresses fixed in the implementation''s code sign it with ECDSA (no ERC-1271 path, no setter); all five
    have no code at the block and the feed has rounds. Moved from fixed-signer to signer-upgrade-only: the proxy
    is a transparent proxy whose ProxyAdmin is owned by a multisig with a threshold of two, so an upgrade can replace
    the list. PQ-17 INFORMATIONAL: upgrade to a new signer list before a signer''s account takes real code. No correction
    by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: updateDataFeedsValues needs three of five signer addresses fixed in the code, by ecrecover; no setter, no ERC-1271; the ProxyAdmin's owner can upgrade; stated live: rounds stored, signers without code"
  claims: "8c9d2b9fb6c2cf3304f085b980d62f0f2c8ee3216f6ed94164ba73f8b4e626b9"
related: []
---

## What happens

This SPKCC_NAV price feed stores a new value only when three of five signer addresses fixed in its code sign it with ECDSA. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Only a proxy upgrade changes the list. The feed is live; its latest round is 1,244.

## Evidence

- [getAuthorisedSignerIndex](https://etherscan.io/address/0x14449cc3185dec0421c3cb37074215f1aacb97f9#code) accepts only five fixed signer addresses, and three distinct ones must sign each update.
- The [proxy](https://etherscan.io/address/0x9e37dbf40fe5fe9320e45fe6b95b000aa05459a9#code) is upgraded by a ProxyAdmin whose owner is a multisig with a threshold of two.

## Reviewer notes

### Mechanism

updateDataFeedsValues (RedstoneAdapterBase.sol, lines 93-105) requires msg.sender to be one of five updater addresses fixed in the code (adapter lines 20-30), 3 seconds since the last update, and a data timestamp newer than the last one and at most 3 minutes behind or 1 minute ahead of the block. It then reads the signed data packages from the calldata. _extractDataPackage (RedstoneConsumerBase.sol, lines 239-243) recovers each package's signer with ecrecover (SignatureLib.sol, line 43) and passes it to getAuthorisedSignerIndex, which returns an index for five constant addresses and reverts for any other (MergedPriceFeedAdapterWithRoundsPrimaryProd.sol, lines 15-22). _getAggregatedValues reverts below three distinct signers (lines 318-321; the threshold is the constant 3). The median, if not zero, is stored as a new round. No signer or updater is stored: initialize is empty and no function sets either list. The proxy is an OpenZeppelin 4.8.3 TransparentUpgradeableProxy: only its admin's calls reach upgradeTo (lines 89-93). At the block its implementation slot holds 0x14449cc3 and its admin slot the ProxyAdmin 0x8223a627, whose owner 0x6906f3a0 answers getThreshold with 2. The latest round is 1,244, value 103034900, stored at 1794932423 (2026-11-17 UTC).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with real code: SignatureLib calls ecrecover directly (line 43), getAuthorisedSignerIndex compares the result with constants only, and the verified source has no isValidSignature.
- Ruled out: a setter for the signer list or the threshold: both are constants of the implementation; initialize is empty and the adapter stores no signer.
- Ruled out: a path that stores a value without signatures: updateDataFeedsValues is the only function of the verified source that writes a round.
- Ruled out: the updater list as the trusted key: it is compared with msg.sender, so an updater whose account takes real code still sends. It is five constants with no setter.
- Ruled out: a pause, cap, window or phase on the signed path: there is none; its guards are constants.
- Ruled out: a signature checked later: the packages are checked in the call that stores the value.
- Ruled out: a gas amount fixed in the code: Solidity's ecrecover forwards all gas; the dossier lists no replay for this address.
- Ruled out: an unset or already-migrated key: none of the five signer addresses has code at the block (s0 to s4).
- Ruled out: the implementation 0x14449cc3 as the address in use: a row of its own, settled as removed; this card is about the proxy alone.
- Ruled out: not read: the multisig's owners and version, and which contracts read this feed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
