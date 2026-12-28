---
id: mergedadapterwithoutroundssfrxethethv1-8183e211-signer-upgrade-only
format: 2
title: sfrxETH/ETH price feed stops updating if its signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Once four of five signers have real code, updates stop and readers can''t make them vouch; only an upgrade helps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8183e2117916a494457dc6107769a6fb786f3ea4'
  name: MergedAdapterWithoutRoundsSfrxethethV1
  code: verified
  code_url: https://etherscan.io/address/0xab60b9a76c5e92aafb05d927166cbd4786c1f406#code
  proxy_of: '0xab60b9a76c5e92aafb05d927166cbd4786c1f406'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6bc42f8ee8cd9bea7d5cff0934ce73ecd2c11e99'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade the adapter to a new signer list before any of its five fixed signer accounts moves to real code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: recover
  source: '0xab60b9a76c5e92aafb05d927166cbd4786c1f406'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  lines:
  - 220
  - 224
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: each data package's signer is recovered and looked up in the authorised list
  for:
  - evidence-1
  - justification
  - what
- id: signers
  source: '0xab60b9a76c5e92aafb05d927166cbd4786c1f406'
  file: '@redstone-finance/on-chain-relayer/contracts/price-feeds/data-services/MergedPriceFeedAdapterWithoutRoundsPrimaryProd.sol'
  lines:
  - 15
  - 21
  has: revert SignerNotAuthorised(signerAddress);
  says: five signer addresses are constants in the code; any other address reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0xab60b9a76c5e92aafb05d927166cbd4786c1f406'
  file: '@redstone-finance/on-chain-relayer/contracts/price-feeds/data-services/MergedPriceFeedAdapterWithoutRoundsPrimaryProd.sol'
  lines:
  - 8
  - 10
  has: return 2;
  says: two distinct signers are required
  for:
  - evidence-1
  - what
- id: feedid
  call: '0x8183e2117916a494457dc6107769a6fb786f3ea4'
  fn: getDataFeedId()(bytes32)
  is: '0x736672784554482f455448000000000000000000000000000000000000000000'
  says: the feed id is sfrxETH/ETH
  for:
  - what
- id: impl
  storage: '0x8183e2117916a494457dc6107769a6fb786f3ea4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000ab60b9a76c5e92aafb05d927166cbd4786c1f406'
  says: the proxy runs the adapter 0xab60...f406
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-slot
  storage: '0x8183e2117916a494457dc6107769a6fb786f3ea4'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000006bc42f8ee8cd9bea7d5cff0934ce73ecd2c11e99'
  says: the proxy's admin is the ProxyAdmin 0x6bc4...1e99
  for:
  - evidence-2
- id: upgrade-fn
  source: '0x8183e2117916a494457dc6107769a6fb786f3ea4'
  file: '@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol'
  line: 62
  has: function upgrade(ITransparentUpgradeableProxy proxy, address implementation) public virtual onlyOwner {
  says: the ProxyAdmin's owner can upgrade the proxy
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pa-owner
  call: '0x6bc42f8ee8cd9bea7d5cff0934ce73ecd2c11e99'
  fn: owner()(address)
  is: '0x6906F3a09BCc1b7cd3b0C8626724299618dF4472'
  says: the ProxyAdmin is owned by the Safe 0x6906...4472
  for:
  - action
  - evidence-2
  - justification
- id: safe-threshold
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: getThreshold()(uint256)
  is: '2'
  says: the Safe needs two of its owners
  for:
  - evidence-2
- id: never-updated
  call: '0x8183e2117916a494457dc6107769a6fb786f3ea4'
  fn: getBlockTimestampFromLatestUpdate()(uint256)
  is: '0'
  says: no update has ever been stored
  for:
  - what
- id: no-value
  call: '0x8183e2117916a494457dc6107769a6fb786f3ea4'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  reverts: true
  says: reading the price reverts because no value is stored
  for:
  - what
- id: who-sends
  source: '0xab60b9a76c5e92aafb05d927166cbd4786c1f406'
  file: 'contracts/ethereumSfrxetheth/MergedAdapterWithoutRoundsSfrxethethV1.sol'
  line: 24
  has: 'function requireAuthorisedUpdater('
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
- who: r-8183e211, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy running RedStone adapter 0xab60b9a7 (MergedAdapterWithoutRoundsSfrxethethV1): updates need
    2 of 5 signers written into the adapter, replaceable only by an upgrade through a ProxyAdmin owned by a 2-of-3
    Safe. PQ-17 notice, INFORMATIONAL from LOW. Never stored a price; RedStone''s published sfrxETH/ETH feed is
    0xdd60c541. The old row''s name RswethethV2 did not match the code. Refuter agrees.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the proxy runs adapter 0xab60b9a7 with five constant signers, two required; ProxyAdmin owned by a 2-of-3 Safe can upgrade"
  claims: "e358c83a6b4480bd5c4c9af44b882bae99781ae29cb08678a3c64140550892e2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: four of five signers with real code stop the feed (threshold and signers read from the chain), readers can't make them vouch, and only an upgrade replaces them"
  claims: "7ad663fb62ec575c4066af21ca3b81626b2595692ece0afe160eda4e7737d8b9"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sfrxETH/ETH adapter never stored a price (timestamp 0, latestRoundData reverts); record names the search, none found; live 2-of-3 Safe can upgrade; 12 checks ok, header facts match."
  claims: "a8ba67cfd12ef11fa0c66b22b92e166042e13a790e4ec52c8ab0b7725ed329dd"
related: []
---

## What happens

This sfrxETH/ETH price feed stores a price only when at least two of five signer addresses fixed in its code sign it with ECDSA. A signer with real code stops counting until an upgrade, and readers of the feed can't make it vouch. The feed has never stored a price.

## Evidence

- The [adapter's verified source](https://etherscan.io/address/0xab60b9a76c5e92aafb05d927166cbd4786c1f406#code) recovers each data package's signer with ecrecover and accepts only five fixed addresses, two needed.
- The [proxy](https://etherscan.io/address/0x8183e2117916a494457dc6107769a6fb786f3ea4#code) runs that adapter; its ProxyAdmin, owned by a 2-of-3 Safe, can upgrade it.

## Reviewer notes

### Mechanism

updateDataFeedsValues (RedstoneAdapterBase.sol line 93) checks the updater, then getOracleNumericValuesFromTxMsg extracts the signed data packages; for each one RedstoneConsumerBase (lines 220-224) recovers the signer with SignatureLib.recoverSignerAddress, a plain ecrecover forwarding all gas (SignatureLib.sol line 25), and looks it up with getAuthorisedSignerIndex. MergedPriceFeedAdapterWithoutRoundsPrimaryProd (lines 12-22) compares the address with five constants and reverts SignerNotAuthorised for any other; getUniqueSignersThreshold returns 2. Under EIP-8151 a signer whose account has real code recovers as nothing, so its package makes the whole update revert; the relayer can drop such packages while two of the five remain. The list sits in the implementation's code; the proxy is an OpenZeppelin TransparentUpgradeableProxy whose ProxyAdmin 0x6bc4...1e99 (upgrade, line 62 of ProxyAdmin.sol, onlyOwner) is owned by Safe 0x6906...4472, threshold 2 of 3. At the block the feed has never been updated: getBlockTimestampFromLatestUpdate is 0 and latestRoundData reverts DataFeedValueCannotBeZero. Under the amended EIP-8151 only the key's own code could vouch for its signature. Readers of the feed lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): none found. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: getAuthorisedSignerIndex only compares the recovered address with five constants (PrimaryProd lines 15-21).
- Ruled out: a fixed gas amount: recoverSignerAddress uses Solidity's ecrecover, which forwards all gas (SignatureLib.sol line 25).
- Ruled out: signers already contracts: the five signer addresses have no code at the block and getAuthorisedSignerIndex returns 0 to 4 for them.
- Ruled out: a way to set the price without signatures: updateDataFeedsValues is the only writer, and the 40-second open-updater rule in requireAuthorisedUpdater still requires the signed packages.
- Ruled out: an unused implementation: this is the proxy, initialized (slot 0 is 1), not the implementation 0xab60...f406.
- Ruled out: RedStone's published sfrxETH/ETH feed on Ethereum is 0xdd60c54115c19e0c6360ad4762b88bb8076d50a8, another proxy with another implementation; this address has never stored a price, and nothing in the dossier shows who reads it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
