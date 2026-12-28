---
id: mergedadapterwithroundsweethv1-ddb6f90f-signer-upgrade-only
format: 2
title: RedStone weETH price feed refuses oracle keys moved to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Once four of five signers have real code, updates stop and readers can''t make them vouch; only an upgrade helps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xddb6f90ffb4d3257dd666b69178e5b3c5bf41136'
  name: MergedAdapterWithRoundsWeethV1
  code: verified
  code_url: https://etherscan.io/address/0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a#code
  proxy_of: '0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a'
  copies: 3
  family: 4a78aa9e82ed2b96b3de5263561012f1
  upgradeable: 'yes'
  admin: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 899
impact: liveness
unfixed: third-party
action: Upgrade the feed to a new signer list before any of its five oracle keys moves its account to real code.
evidence_level: executed
checks:
- id: feed-id
  call: '0xddb6f90ffb4d3257dd666b69178e5b3c5bf41136'
  fn: getDataFeedId()(bytes32)
  is: '0x7765455448000000000000000000000000000000000000000000000000000000'
  says: the feed is weETH
  for:
  - what
- id: update
  source: '0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a'
  file: '@redstone-finance/on-chain-relayer/contracts/core/RedstoneAdapterBase.sol'
  line: 102
  has: uint256[] memory oracleValues = getOracleNumericValuesFromTxMsg(dataFeedsIdsArray);
  says: an update takes its values from the signed packages in the calldata
  for:
  - what
- id: ecrecover
  source: '0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  line: 25
  has: return ecrecover(signedHash, v, r, s);
  says: each package signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a'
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
  source: '0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a'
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
- id: threshold
  call: '0xddb6f90ffb4d3257dd666b69178e5b3c5bf41136'
  fn: getUniqueSignersThreshold()(uint8)
  is: 2
  says: the feed requires two distinct signers
  for:
  - evidence-1
  - what
- id: quorum
  source: '0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  lines:
  - 299
  - 302
  has: revert InsufficientNumberOfUniqueSigners(
  says: fewer distinct signers than the threshold reverts the update
  for:
  - what
- id: revert0
  call: '0xddb6f90ffb4d3257dd666b69178e5b3c5bf41136'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x0000000000000000000000000000000000000000'
  reverts: true
  says: an empty recovery (zero address) is refused with a revert
  for:
  - evidence-1
  - what
- id: padmin
  storage: '0xddb6f90ffb4d3257dd666b69178e5b3c5bf41136'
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
  - what
- id: admin-impl
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: getProxyImplementation(address)(address)
  args:
  - '0xddb6f90ffb4d3257dd666b69178e5b3c5bf41136'
  is: '0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a'
  says: the admin contract manages this proxy
  for:
  - action
  - evidence-2
- id: admin-owner
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: owner()(address)
  is: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  says: the admin contract's owner, who can upgrade
  for:
  - action
  - evidence-2
  - justification
- id: safe-threshold
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a multisig needing two signatures
  for:
  - evidence-2
- id: safe-owners
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: getOwners()(address[])
  is:
  - '0xded99b7f82a3ddada95bc102f7d172e74d24a981'
  - '0xecad2ed2847e2b5474e95a74e84d9532f7cf66b1'
  - '0x52acd229e2550518400d3af420b80cfa843a5e6d'
  says: the multisig has three owners
  for:
  - evidence-2
- id: tx
  tx: '0xee073f5cac58f7b4804724d8d1ec4405ab17d59d3e90d97e7546412159cf1ef0'
  to: '0xddb6f90ffb4d3257dd666b69178e5b3c5bf41136'
  ok: true
  says: a real signed update to this feed succeeded
  for:
  - evidence-3
- id: round
  call: '0xddb6f90ffb4d3257dd666b69178e5b3c5bf41136'
  fn: latestRound()(uint80)
  is: 12763
  says: the feed has recorded 12,763 rounds
  for:
  - evidence-3
- id: replay-today
  replay: '0xee073f5cac58f7b4804724d8d1ec4405ab17d59d3e90d97e7546412159cf1ef0'
  run: today
  ok: true
  says: the replay reproduces the update today
  for:
  - evidence-3
  - justification
- id: replay-8151
  replay: '0xee073f5cac58f7b4804724d8d1ec4405ab17d59d3e90d97e7546412159cf1ef0'
  run: eip8151
  ok: true
  says: the update still succeeds under EIP-8151 with nobody migrating
  for:
  - evidence-3
  - justification
- id: replay-code
  replay: '0xee073f5cac58f7b4804724d8d1ec4405ab17d59d3e90d97e7546412159cf1ef0'
  run: eip8151_signer_code
  ok: false
  says: with real code at a signer the update reverts
  for:
  - evidence-3
  - what
- id: replay-delegated
  replay: '0xee073f5cac58f7b4804724d8d1ec4405ab17d59d3e90d97e7546412159cf1ef0'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer the update succeeds
  for:
  - what
- id: "who-sends"
  source: "0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a"
  file: "contracts/ethereumEtherfiWeeth/MergedAdapterWithRoundsWeethV1.sol"
  line: 20
  has: "function requireAuthorisedUpdater(address updater) public view override virtual {"
  says: "only the updater accounts named in the code send an update; the signing keys aren't asked"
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
reviews:
- who: r-ddb6f90f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Settled as before, after the refuter agreed; re-submitted for the rule that a team name carries
    a check: project dropped: no check names the team that runs this feed'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: claims settled: source shows ecrecover recovery and five hard-coded signers with no setter; node checks confirm proxy admin Safe 2-of-3 as only upgrade path; replays taken as stated"
  claims: "e90499d70a5af97e577fed3b9a00c09b8db9d3346d8f6cd8fe911e5b342a65f9"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Readers of the feed bring the key's signature and lose the fresh price; the who-sends check shows the sender; only an upgrade replaces the key; nothing of theirs is locked"
  claims: "716eec9f9902344178d789195ee571c27ed896369122a5aa57101508c1c70e37"
related: []
---

## What happens

RedStone's weETH price feed accepts a price only when two of five oracle keys set in its code sign it. Once fewer than two are left without real code, updates stop until the feed is upgraded. Readers of the feed can't make a key vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [verified code](https://etherscan.io/address/0x0c2c7ded01ccdfab16f04aff82af766b23d6be0a#code) recovers each signature with ecrecover, accepts five fixed addresses, reverts on any other, and needs two.
- The feed is a proxy of an [admin contract](https://etherscan.io/address/0x8223a6271d1e0bda019ee55d545d7b86eff1f573) owned by a [2-of-3 multisig](https://etherscan.io/address/0x6906f3a09bcc1b7cd3b0c8626724299618df4472), which can upgrade it.
- A [signed update](https://etherscan.io/tx/0xee073f5cac58f7b4804724d8d1ec4405ab17d59d3e90d97e7546412159cf1ef0) succeeded and still does under the change, but reverts when one of its signers has real code.

## Reviewer notes

### Mechanism

updateDataFeedsValues (RedstoneAdapterBase, line 93) checks the caller against five fixed updater addresses (MergedAdapterWithRoundsWeethV1, lines 20-30), then calls getOracleNumericValuesFromTxMsg (line 102). RedstoneConsumerBase recovers each data package's signer with SignatureLib.recoverSignerAddress (ecrecover with all gas, line 25) and calls getAuthorisedSignerIndex (lines 220-224). MergedPriceFeedAdapterWithRoundsPrimaryProd maps five hard-coded addresses to indexes 0-4 and reverts SignerNotAuthorised for any other address, the zero address included (call reverts with 0xec459bc0). _getAggregatedValues reverts unless two distinct signers sign the feed (threshold 2, lines 299-302). Under EIP-8151 a listed key with real code recovers to nothing, so a package it signs reverts the whole update; the relayer can drop that package and use two other keys, but with fewer than two plain keys no update passes. The list lives in the implementation's code; the only way to change it is ProxyAdmin 0x8223...f573 upgrading the proxy, and its owner is Safe 0x6906...4472 (2 of 3). The replay of tx 0xee07...f0 (from updater 0x517a...4c04, a plain account, straight to this feed) succeeds today and under EIP-8151 and with signer 0x51ce...d202 delegated, and reverts with code at that signer. The feed's last update is at 2026-11-18 01:25 UTC, round 12,763. Amended text: readers of the feed need the key's signature and lose the fresh price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). The updater accounts named in the code send the signed prices; they aren't the signers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: the row's root issue fixed-signer: the keys are constants in the implementation, but the proxy admin's owner can upgrade it, so the root issue is signer-upgrade-only.
- Ruled out: an ERC-1271 or code-size path for signers with code: none in the verified sources; SignatureLib line 25 is the only recovery.
- Ruled out: a setter for the signer list: getAuthorisedSignerIndex is pure code (lines 12-23); the only non-view functions are initialize and updateDataFeedsValues.
- Ruled out: a way to set the price without signatures: updateDataFeedsValues always runs the signed-package extraction (line 102).
- Ruled out: breaks by itself: the eip8151 replay run succeeds; ecrecover forwards all gas, the scanner reports no constant gas.
- Ruled out: key state: the five listed keys hold no code at the block (two read here, three in the dossier); presumed live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved back from fixed/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
