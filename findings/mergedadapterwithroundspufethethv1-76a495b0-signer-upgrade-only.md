---
id: mergedadapterwithroundspufethethv1-76a495b0-signer-upgrade-only
format: 2
title: "pufETH depositors on Venus are locked in if RedStone's keys take real code"
status: confirmed
severity: HIGH
justification: "Once four of five keys have real code, prices stop and Venus depositors can't withdraw until Venus names another source."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-12-29
block: 26739200
contract:
  address: '0x76a495b0bffb53ef3f0e94ef0763e03ce410835c'
  name: MergedAdapterWithRoundsPufethethV1
  project: redstone
  code: verified
  code_url: https://etherscan.io/address/0xa41107f9259bb835275eacaad8048307b80d7c00#code
  proxy_of: '0xa41107f9259bb835275eacaad8048307b80d7c00'
  copies: 3
  family: 124046a36acfb5987c9402e00b5bbea7
  upgradeable: 'yes'
  admin: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Upgrade both feeds to a new signer list before any of their five oracle keys moves its account to real code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: team
  source: '0xa41107f9259bb835275eacaad8048307b80d7c00'
  file: contracts/ethereumPufetheth/MergedAdapterWithRoundsPufethethV1.sol
  line: 5
  has: '@redstone-finance/on-chain-relayer'
  says: the adapter is built on RedStone's own on-chain relayer contracts
  for:
  - project
- id: feed-id
  source: '0xa41107f9259bb835275eacaad8048307b80d7c00'
  file: contracts/ethereumPufetheth/MergedAdapterWithRoundsPufethethV1.sol
  line: 17
  has: return bytes32("pufETH/ETH");
  says: the feed is pufETH/ETH
  for:
  - what
- id: update
  source: '0xa41107f9259bb835275eacaad8048307b80d7c00'
  file: '@redstone-finance/on-chain-relayer/contracts/core/RedstoneAdapterBase.sol'
  line: 102
  has: uint256[] memory oracleValues = getOracleNumericValuesFromTxMsg(dataFeedsIdsArray);
  says: an update takes its values from the signed packages in the calldata
  for:
  - what
- id: ecrecover
  source: '0xa41107f9259bb835275eacaad8048307b80d7c00'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  line: 25
  has: return ecrecover(signedHash, v, r, s);
  says: each package signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xa41107f9259bb835275eacaad8048307b80d7c00'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  lines:
  - 220
  - 224
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered address is looked up in the authorised signer list
  for:
  - evidence-1
  - what
- id: signers
  source: '0xa41107f9259bb835275eacaad8048307b80d7c00'
  file: '@redstone-finance/on-chain-relayer/contracts/price-feeds/data-services/MergedPriceFeedAdapterWithRoundsPrimaryProd.sol'
  lines:
  - 15
  - 22
  has: revert SignerNotAuthorised(signerAddress);
  says: five addresses fixed in the code are accepted; any other reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: threshold-src
  source: '0xa41107f9259bb835275eacaad8048307b80d7c00'
  file: '@redstone-finance/on-chain-relayer/contracts/price-feeds/data-services/MergedPriceFeedAdapterWithRoundsPrimaryProd.sol'
  lines:
  - 8
  - 10
  has: return 2;
  says: two distinct signers are required
  for:
  - what
- id: threshold
  call: '0x76a495b0bffb53ef3f0e94ef0763e03ce410835c'
  fn: getUniqueSignersThreshold()(uint8)
  is: 2
  says: the feed requires two distinct signers
  for:
  - evidence-1
  - what
- id: quorum
  source: '0xa41107f9259bb835275eacaad8048307b80d7c00'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  lines:
  - 299
  - 302
  has: revert InsufficientNumberOfUniqueSigners(
  says: fewer distinct signers than the threshold reverts the update
  for:
  - what
- id: revert0
  call: '0x76a495b0bffb53ef3f0e94ef0763e03ce410835c'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x0000000000000000000000000000000000000000'
  reverts: true
  says: an empty recovery (zero address) is refused with a revert
  for:
  - evidence-1
  - what
- id: padmin
  storage: '0x76a495b0bffb53ef3f0e94ef0763e03ce410835c'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000008223a6271d1e0bda019ee55d545d7b86eff1f573'
  says: the proxy's admin is 0x8223...f573
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-sel
  selector: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: upgrade(address,address)
  says: the admin contract has the upgrade function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-impl
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: getProxyImplementation(address)(address)
  args:
  - '0x76a495b0bffb53ef3f0e94ef0763e03ce410835c'
  is: '0xa41107f9259bb835275eacaad8048307b80d7c00'
  says: the admin contract manages this proxy
  for:
  - evidence-2
- id: admin-owner
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: owner()(address)
  is: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  says: the admin contract's owner, who can upgrade
  for:
  - action
  - evidence-2
- id: safe-threshold
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a multisig needing three signatures
  for:
  - evidence-2
- id: safe-owners
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: getOwners()(address[])
  is:
  - '0x2b8f4c75747a2bece2f5dc397f7d32236111a255'
  - '0xfcb24d67ec1fccdad04d0cc96448d9dfbb4a8281'
  - '0x73550f2de33ac440e1bb6ba0779035210d6f0637'
  - '0x0938e3f9947ab49769fbbd78b9a0fdff8ee17137'
  - '0x316a847aa20e24f2629a44eb33aba8b17ec4ccb9'
  says: the multisig has five owners
  for:
  - evidence-2
- id: tx
  tx: '0xf330135ba408f2a749a5ce3e11358d1d042597dc68c74fcadd5fef03caf946ce'
  to: '0x76a495b0bffb53ef3f0e94ef0763e03ce410835c'
  ok: true
  says: a real signed update to this feed succeeded
  for:
  - notes
- id: round
  call: '0x76a495b0bffb53ef3f0e94ef0763e03ce410835c'
  fn: latestRound()(uint80)
  is: '1269'
  says: the feed has recorded 1,269 rounds
  for:
  - notes
- id: e-impl
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: getProxyImplementation(address)(address)
  args:
  - '0x3b9c09bde7776c32c518e2e787412a9bbaa7685f'
  is: '0xf57ba29437c130e155ca4b65128630777638f05d'
  says: the same admin contract manages the ETH+/ETH feed proxy
  for:
  - action
  - evidence-2
  - what
- id: e-padmin
  storage: '0x3b9c09bde7776c32c518e2e787412a9bbaa7685f'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000008223a6271d1e0bda019ee55d545d7b86eff1f573'
  says: the ETH+/ETH feed proxy has the same admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: e-feed
  call: '0x3b9c09bde7776c32c518e2e787412a9bbaa7685f'
  fn: getDataFeedId()(bytes32)
  is: '0x4554482b2f455448000000000000000000000000000000000000000000000000'
  says: the copy is the ETH+/ETH feed
  for:
  - what
- id: e-threshold
  call: '0x3b9c09bde7776c32c518e2e787412a9bbaa7685f'
  fn: getUniqueSignersThreshold()(uint8)
  is: 2
  says: the ETH+/ETH feed requires two distinct signers
  for:
  - what
- id: e-keys
  call: '0x3b9c09bde7776c32c518e2e787412a9bbaa7685f'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x8BB8F32Df04c8b654987DAaeD53D6B6091e3B774'
  is: 0
  says: the ETH+/ETH feed accepts the first of the same five keys
  for:
  - justification
  - what
- id: e-k1
  call: '0x3b9c09bde7776c32c518e2e787412a9bbaa7685f'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0xdEB22f54738d54976C4c0fe5ce6d408E40d88499'
  is: 1
  says: second key
  for:
  - what
- id: e-k2
  call: '0x3b9c09bde7776c32c518e2e787412a9bbaa7685f'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x51Ce04Be4b3E32572C4Ec9135221d0691Ba7d202'
  is: 2
  says: third key
  for:
  - what
- id: e-k3
  call: '0x3b9c09bde7776c32c518e2e787412a9bbaa7685f'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0xDD682daEC5A90dD295d14DA4b0bec9281017b5bE'
  is: 3
  says: fourth key
  for:
  - what
- id: e-k4
  call: '0x3b9c09bde7776c32c518e2e787412a9bbaa7685f'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x9c5AE89C4Af6aA32cE58588DBaF90d18a855B6de'
  is: 4
  says: fifth key
  for:
  - what
- id: e-revert0
  call: '0x3b9c09bde7776c32c518e2e787412a9bbaa7685f'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x0000000000000000000000000000000000000000'
  reverts: true
  says: the ETH+/ETH feed refuses an empty recovery
  for:
  - what
- id: e-round
  call: '0x3b9c09bde7776c32c518e2e787412a9bbaa7685f'
  fn: latestRound()(uint80)
  is: 1532
  says: the ETH+/ETH feed has recorded 1,532 rounds
  for:
  - notes
- id: e-stale
  call: '0x3b9c09bde7776c32c518e2e787412a9bbaa7685f'
  fn: getBlockTimestampFromLatestUpdate()(uint256)
  is: 1782914723
  says: its last update is at 2026-07-01 14:05 UTC
  for:
  - notes
- id: dep1
  bytecode: '0xa076ef6d0f2e75957015abed2701d9cddf28fadd'
  has: 76a495b0bffb53ef3f0e94ef0763e03ce410835c
  says: this adapter holds the pufETH/ETH feed address in its code
  for:
  - what
- id: dep1-desc
  call: '0xa076ef6d0f2e75957015abed2701d9cddf28fadd'
  fn: description()(string)
  is: pufETH/USD Chainlink Price Feed Adapter
  says: it is a pufETH/USD price feed
  for:
  - what
- id: dep2
  bytecode: '0x617667e30c8c4ffa2d639815b306bb40f3d32d53'
  has: 76a495b0bffb53ef3f0e94ef0763e03ce410835c
  says: this feed holds the pufETH/ETH feed address in its code
  for:
  - what
- id: dep2-desc
  call: '0x617667e30c8c4ffa2d639815b306bb40f3d32d53'
  fn: description()(string)
  is: 'TermMax price feed: pufETH/USD'
  says: it is a pufETH/USD price feed
  for:
  - what
- id: "who-sends"
  source: "0xa41107f9259bb835275eacaad8048307b80d7c00"
  file: "@redstone-finance/on-chain-relayer/contracts/core/RedstoneAdapterBase.sol"
  line: 93
  has: "function updateDataFeedsValues(uint256 dataPackagesTimestamp) public virtual {"
  says: "updateDataFeedsValues takes any sender once 40 seconds have passed since the last update"
  for:
  - what
  - justification
  - notes
- id: venus-config
  call: "0x0fc8001b2c9ec90352a46093130e284de5889c86"
  fn: "tokenConfigs(address)(address,address,uint256)"
  args: ["0xd9a442856c234a39a81a089c06451ebaa4306a72"]
  is: ["0xd9a442856c234a39a81a089c06451ebaa4306a72", "0x76a495b0bffb53ef3f0e94ef0763e03ce410835c", 93600]
  at: 26726400
  says: "Venus's pufETH price comes from this feed and expires after 93,600 seconds"
  for: [what, justification, notes]
- id: venus-in
  call: "0xf522cd0360ef8c2ff48b648d53ea1717ec0f3ac3"
  fn: "checkMembership(address,address)(bool)"
  args: ["0x8149039014185155bb723bc8218d1a1b659c091f", "0xe0ee5ddebfe0abe0a4af50299d68b74cec31668e"]
  is: true
  at: 26726400
  says: "0x8149…091f has pufETH enabled as collateral on Venus"
  for: [what, notes]
- id: venus-fresh
  call: "0xe0ee5ddebfe0abe0a4af50299d68b74cec31668e"
  fn: "redeem(uint256)(uint256)"
  args: [997]
  from: "0x8149039014185155bb723bc8218d1a1b659c091f"
  override: {"0x76a495b0bffb53ef3f0e94ef0763e03ce410835c": {"code": "0x60015f52670e92596fd629000060205262000e10420380604052606052600160805260a05ff3"}}
  is: 0
  at: 26726400
  says: "with a one-hour-old price in the feed, this depositor redeems"
  for: [what, justification, notes]
- id: venus-stale
  call: "0xe0ee5ddebfe0abe0a4af50299d68b74cec31668e"
  fn: "redeem(uint256)(uint256)"
  args: [997]
  from: "0x8149039014185155bb723bc8218d1a1b659c091f"
  override: {"0x76a495b0bffb53ef3f0e94ef0763e03ce410835c": {"code": "0x60015f52670e92596fd6290000602052620186a0420380604052606052600160805260a05ff3"}}
  reverts_with: "invalid resilient oracle price"
  at: 26726400
  says: "with a price older than 93,600 seconds, the same redemption fails"
  for: [what, evidence-3, justification, notes]
- id: venus-exit
  call: "0xf522cd0360ef8c2ff48b648d53ea1717ec0f3ac3"
  fn: "exitMarket(address)(uint256)"
  args: ["0xe0ee5ddebfe0abe0a4af50299d68b74cec31668e"]
  from: "0x8149039014185155bb723bc8218d1a1b659c091f"
  override: {"0x76a495b0bffb53ef3f0e94ef0763e03ce410835c": {"code": "0x60015f52670e92596fd6290000602052620186a0420380604052606052600160805260a05ff3"}}
  reverts_with: "invalid resilient oracle price"
  at: 26726400
  says: "nor can the depositor stop using pufETH as collateral"
  for: [notes]
- id: venus-switch
  call: "0xd2ce3fb018805ef92b8c5976cb31f84b4e295f94"
  fn: "setTokenConfig((address,address[3],bool[3],bool))()"
  args: [["0xd9a442856c234a39a81a089c06451ebaa4306a72", ["0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11", "0x0000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000"], [true, false, false], false]]
  from: "0xd969e79406c35e80750aaae061d402aab9325714"
  is: []
  at: 26726400
  says: "Venus's timelock can name another price source for pufETH"
  for: [what, justification, notes]
- id: venus-switch-other
  call: "0xd2ce3fb018805ef92b8c5976cb31f84b4e295f94"
  fn: "setTokenConfig((address,address[3],bool[3],bool))"
  args: [["0xd9a442856c234a39a81a089c06451ebaa4306a72", ["0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11", "0x0000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000"], [true, false, false], false]]
  from: "0x5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a5a11"
  reverts: true
  at: 26726400
  says: "any other account is refused"
  for: [notes]
- id: venus-delay
  call: "0xd969e79406c35e80750aaae061d402aab9325714"
  fn: "delay()(uint256)"
  is: 172800
  at: 26726400
  says: "the timelock waits two days"
  for: [notes]
- id: stale-tests
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/stale-prices.md"
  says: "what each reader's users can do once the price is stale"
  for: [notes, justification]
- id: venus-admin
  call: "0xd969e79406c35e80750aaae061d402aab9325714"
  fn: "admin()(address)"
  is: "0xd70ffb56e4763078b8b814c0b48938f35d83be0c"
  at: 26726400
  says: "Venus's governance executor is the timelock's admin"
  for: [what, justification, notes]
- id: venus-vote
  call: "0xd70ffb56e4763078b8b814c0b48938f35d83be0c"
  fn: "srcChainId()(uint16)"
  is: 102
  at: 26726400
  says: "it takes proposals from BNB Chain, where Venus's token holders vote"
  for: [what, justification, notes]
- id: venus-runs
  source: "0xd70ffb56e4763078b8b814c0b48938f35d83be0c"
  file: "contracts/Cross-chain/OmnichainGovernanceExecutor.sol"
  lines: [202, 224]
  has: "timelock.executeTransaction("
  says: "anyone may execute a queued proposal, which runs through the timelock"
  for: [what, justification, notes]
- id: venus-executed
  logs: "0xd70ffb56e4763078b8b814c0b48938f35d83be0c"
  topic: "0x712ae1383f79ac853f8d882153778e0260ef8f03b504e2866e0593e04d2b291f"
  from: 26654358
  to: 26654358
  min: 1
  says: "it executed a proposal at block 26,654,358"
  for: [what, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-76a495b0, the row's refuter
  date: 2026-11-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Sent back after the wording-pass refuter found the card named only one of the row''s two live feeds.
    The redone card names RedStone''s pufETH/ETH and ETH+/ETH feeds (same five keys fixed in code, threshold 2,
    the same ProxyAdmin owned by a 2-of-3 Safe) and says pufETH/USD feeds read the pufETH/ETH one; the third proxy
    0x1bb8…144b has never updated. A fresh refuter agrees; sheet read by Claude. INFORMATIONAL.'
- who: "skylenet:T-01a2be8d-b1cb-7612-86fb-45628262da92, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks match the 2/5 feed threshold, proxy admin Safe and Venus stale-price lock and switch."
  claims: "bc617016a30a7898e987eb8fd949de32f6ad15408d9e7ff8e361e35129d7a71c"
- who: "skylenet:T-01a2c517-0eed-7570-be8f-9f7c6b926adc, DeepSeek"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run at block 26,739,200: five fixed keys and threshold 2 in verified source, admin Safe 3-of-5, Venus redeem and exit lock after 26h."
  claims: "cde64a59476e24bb14438934823dea83ebe0186ec924dcd1a082d9845394745b"
related: []
---

## What happens

Depositors who use pufETH as collateral on Venus can withdraw only while this RedStone feed is fresh. It takes a price only with ECDSA signatures from two of five keys set in its code. If four of them take real code, prices stop, and deposits wait until Venus names another source.

## Evidence

- The [verified code](https://etherscan.io/address/0xa41107f9259bb835275eacaad8048307b80d7c00#code) recovers each signature with ecrecover, accepts five fixed addresses, reverts on any other, and needs two.
- Both feeds are proxies of one [admin contract](https://etherscan.io/address/0x8223a6271d1e0bda019ee55d545d7b86eff1f573), owned by a [3-of-5 multisig](https://etherscan.io/address/0x6906f3a09bcc1b7cd3b0c8626724299618df4472), which can upgrade them.
- [Venus](https://etherscan.io/address/0xe0ee5ddebfe0abe0a4af50299d68b74cec31668e) refuses a depositor's redemption once the pufETH price is more than 26 hours old, even without a debt.

## Reviewer notes

### Mechanism

updateDataFeedsValues (RedstoneAdapterBase, line 93) checks the caller (MergedAdapterWithRoundsPufethethV1.requireAuthorisedUpdater: five fixed updaters, or anyone 40 s after the last update), then calls getOracleNumericValuesFromTxMsg (line 102). RedstoneConsumerBase._extractDataPackage recovers each data package's signer with SignatureLib.recoverSignerAddress (ecrecover, all gas, line 25) and calls getAuthorisedSignerIndex (lines 220-224). MergedPriceFeedAdapterWithRoundsPrimaryProd maps five hard-coded addresses to indexes 0-4 and reverts SignerNotAuthorised for any other address, including the zero address (call reverts with 0xec459bc0). _getAggregatedValues reverts unless two distinct signers sign the feed (threshold 2). Under EIP-8151 a listed key with real code recovers to nothing, so any package it signs reverts the whole update; the relayer can drop that package and use two other keys, but with fewer than two plain keys no update can pass. The list lives in the implementation's code; the only way to change it is ProxyAdmin 0x8223...f573 upgrading the proxy, and its owner is Safe 0x6906...4472 (3 of 5). Copies: 0x3b9c...685f is the ETH+/ETH feed (implementation 0xf57b...f05d, other code hash), same admin, threshold 2, same five keys (calls at the block). Amended text: readers of the feed need the key's signature and lose the fresh price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Readers (check `readers`): 21 contracts hold it. Aave's and Morpho's oracles (0x39abeda1, 0x7a5628d0) keep answering with the last price. Venus's oracle reverts after 26 hours, and a depositor who enabled pufETH as collateral can then neither redeem nor leave the market, even with no debt (`venus-stale`, `venus-exit`). Venus's timelock can switch, by a vote of XVS holders on BNB Chain that 0xd70ffb56 runs here (last at block 26,654,358): HIGH (the census on #6070).
- Header facts: this address alone, at block 26,739,200; 3 addresses run this code.
- Ruled out: a setter for the signer list: getAuthorisedSignerIndex is pure code (lines 12-23), no storage; no function writes signers.
- Ruled out: a way to set the price without signatures: the only writer is updateDataFeedsValues, which always runs the signed-package extraction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: rewritten from re-run checks.
- 2026-12-28: moved from fixed/ to triage/, third-party: the loser can't make the key vouch, no direct call replaces it (#6011).
- 2026-12-28: its readers named (#6070).
- 2026-12-28: INFORMATIONAL to HIGH: rated by its reader Venus, whose pufETH depositors can't withdraw once the price is stale and whose timelock can switch (the census on #6127, #6135).
- 2026-12-28: names who runs Venus's timelock.
- 2026-12-30: #6541: moved to block 26,739,200; owner Safe 3 of 5, was 2 of 3.
