---
id: ethereummultifeedadapterwithoutroundsv3-d72a6ba4-signer-upgrade-only
format: 2
title: "Loan markets freeze if three RedStone nodes' accounts take real code"
status: confirmed
severity: HIGH
justification: "30 hours after updates stop, lending markets that read it lose their price; only RedStone's upgrade prevents it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd72a6ba4a87ddb33e801b3f1c7750b2d0911fc6c'
  name: EthereumMultiFeedAdapterWithoutRoundsV3
  project: redstone
  code: verified
  code_url: https://etherscan.io/address/0x0c6c73865429e1d87b7b817b95bb1f38f2136529#code
  proxy_of: '0x0c6c73865429e1d87b7b817b95bb1f38f2136529'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Before a third node account moves to real code, upgrade the adapter through RedStone's Safe to accept the
  nodes' new keys.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0c6c73865429e1d87b7b817b95bb1f38f2136529'
  file: contracts/__C7/@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol
  line: 27
  has: signerAddress = ecrecover(signedHash, v, r, s);
  says: each data package's signer comes from ecrecover
  for:
  - evidence-1
  - what
- id: index
  source: '0x0c6c73865429e1d87b7b817b95bb1f38f2136529'
  file: contracts/__C7/@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol
  line: 242
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered signer must be an authorised node
  for:
  - evidence-1
  - what
- id: nodes
  source: '0x0c6c73865429e1d87b7b817b95bb1f38f2136529'
  file: contracts/__C7/@redstone-finance/on-chain-relayer/contracts/price-feeds/data-services/MultiFeedAdapterWithoutRoundsPrimaryProd.sol
  lines:
  - 15
  - 21
  has: revert SignerNotAuthorised(signerAddress);
  says: the five node addresses are constants in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: thrsrc
  source: '0x0c6c73865429e1d87b7b817b95bb1f38f2136529'
  file: contracts/__C7/@redstone-finance/on-chain-relayer/contracts/price-feeds/data-services/MultiFeedAdapterWithoutRoundsPrimaryProd.sol
  lines:
  - 8
  - 10
  has: return 3;
  says: three distinct node signatures are needed
  for:
  - action
  - what
- id: thr
  call: '0xd72a6ba4a87ddb33e801b3f1c7750b2d0911fc6c'
  fn: getUniqueSignersThreshold()(uint8)
  is: 3
  says: the threshold at the block is 3
  for:
  - what
- id: price
  call: '0xd72a6ba4a87ddb33e801b3f1c7750b2d0911fc6c'
  fn: priceOfETH()(uint256)
  is: '1805269541220000000000'
  says: the adapter serves an ETH price at the block
  for:
  - what
- id: admin
  storage: '0xd72a6ba4a87ddb33e801b3f1c7750b2d0911fc6c'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000008223a6271d1e0bda019ee55d545d7b86eff1f573'
  says: the proxy's admin is the ProxyAdmin 0x8223a627
  for:
  - evidence-3
  - action
  - justification
  - what
- id: paowner
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: owner()(address)
  is: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  says: the ProxyAdmin's owner is 0x6906f3a0
  for:
  - evidence-3
  - action
  - justification
- id: safethr
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: getThreshold()(uint256)
  is: 2
  says: that owner is a 2-of-3 Safe, which can upgrade the adapter
  for:
  - evidence-3
  - action
  - justification
- id: n0
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: node 0 has no code
  for:
  - what
- id: n1
  code: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: empty
  says: node 1 has no code
  for:
  - what
- id: n2
  code: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: empty
  says: node 2 has no code
  for:
  - what
- id: n3
  code: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: empty
  says: node 3 has no code
  for:
  - what
- id: n4
  code: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: empty
  says: node 4 has no code
  for:
  - what
- id: "who-sends"
  source: "0x0c6c73865429e1d87b7b817b95bb1f38f2136529"
  file: "contracts/__C7/@redstone-finance/on-chain-relayer/contracts/price-feeds/without-rounds/MultiFeedAdapterWithoutRounds.sol"
  line: 68
  has: "function updateDataFeedsValuesPartial(bytes32[] memory dataFeedsIds) public {"
  says: "updateDataFeedsValuesPartial doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
- id: project
  source: '0x0c6c73865429e1d87b7b817b95bb1f38f2136529'
  file: contracts/__C7/@redstone-finance/evm-connector/contracts/core/RedstoneConstants.sol
  line: 7
  has: '@author The Redstone Oracles team'
  says: the verified source names the Redstone Oracles team as its author
  for:
  - project
- id: stale-limit
  source: "0x0c6c73865429e1d87b7b817b95bb1f38f2136529"
  file: "contracts/__C7/@redstone-finance/on-chain-relayer/contracts/price-feeds/without-rounds/MultiFeedAdapterWithoutRounds.sol"
  line: 179
  has: "return lastValue > 0 && lastBlockTimestamp + MAX_DATA_STALENESS > block.timestamp;"
  says: "a read reverts once the last update is older than 30 hours"
  for:
  - what
  - evidence-1
  - justification
- id: morpho-market
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "idToMarketParams(bytes32)(address,address,address,address,uint256)"
  args:
  - "0x4fa31e3f8ba345227d44e1cf48559eea53a90dd5311dc006984c060f2f311d96"
  is:
  - "0x8292bb45bf1ee4d140127049757c2e0ff06317ed"
  - "0xce6170ea245dc8d1f275a710a062b70f125f0110"
  - "0x5ac03061500e0c97862a466a38a7e87fac4ac39d"
  - "0x870ac11d48b15db9a138cf899d20f13f79ba00bc"
  - 770000000000000000
  says: "a Morpho market takes its price from the oracle 0x5ac0...c39d"
  for:
  - what
  - evidence-2
  - justification
- id: morpho-borrowed
  call: "0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb"
  fn: "market(bytes32)(uint128,uint128,uint128,uint128,uint128,uint128)"
  args:
  - "0x4fa31e3f8ba345227d44e1cf48559eea53a90dd5311dc006984c060f2f311d96"
  is:
  - 8566046789564966733443689
  - 8432057609447702049685728404527
  - 7128330142355746612894957
  - 7002062471688584535482402247968
  - 1794967775
  - 0
  says: "at the block 8.57 million RLUSD is lent in it and 7.13 million borrowed"
  for:
  - what
  - justification
  - notes
- id: oracle-feed
  call: "0x5ac03061500e0c97862a466a38a7e87fac4ac39d"
  fn: "BASE_FEED_1()(address)"
  is: "0x64775db2ac856843e1f900f6249687d6d803b22d"
  says: "that oracle reads the feed 0x6477...b22d"
  for:
  - evidence-2
- id: feed-adapter
  call: "0x64775db2ac856843e1f900f6249687d6d803b22d"
  fn: "getPriceFeedAdapter()(address)"
  is: "0xd72a6ba4a87ddb33e801b3f1c7750b2d0911fc6c"
  says: "that feed reads this adapter"
  for:
  - evidence-2
- id: price-29h
  call: "0x5ac03061500e0c97862a466a38a7e87fac4ac39d"
  data: "0xa035b1fe"
  override:
    '0xd72a6ba4a87ddb33e801b3f1c7750b2d0911fc6c':
      stateDiff:
        '0xa43ef371608815ac2527a2d7a78df9f0e38699b92b47d652acdd0bfb1cff1db1': '0x0000000000000000000000000000000005d1b89d00006afb77b701a1ec7ce310'
  is: "0x000000000000000000000000ab056e7da3c49aa375dc12fc3fdad9e3b2129918"
  says: "with the last update set 29 hours back the oracle still gives a price"
  for:
  - what
  - justification
- id: price-31h
  call: "0x5ac03061500e0c97862a466a38a7e87fac4ac39d"
  data: "0xa035b1fe"
  override:
    '0xd72a6ba4a87ddb33e801b3f1c7750b2d0911fc6c':
      stateDiff:
        '0xa43ef371608815ac2527a2d7a78df9f0e38699b92b47d652acdd0bfb1cff1db1': '0x0000000000000000000000000000000005d1b89d00006afb5b9701a1ec7ce310'
  reverts_with: "0x4f319ffe"
  says: "with the last update set 31 hours back the oracle reverts"
  for:
  - what
  - evidence-1
  - justification
- id: safe-owners
  call: "0x6906f3a09bcc1b7cd3b0c8626724299618df4472"
  fn: "getOwners()(address[])"
  is: ["0xded99b7f82a3ddada95bc102f7d172e74d24a981", "0xecad2ed2847e2b5474e95a74e84d9532f7cf66b1", "0x52acd229e2550518400d3af420b80cfa843a5e6d"]
  says: "the Safe's three owners"
  for: [evidence-3, action, justification, notes]
- id: safe-owner-1
  code: "0xded99b7f82a3ddada95bc102f7d172e74d24a981"
  is: "empty"
  says: "this owner is a plain account with no code"
  for: [action, justification, notes]
- id: safe-owner-2
  code: "0xecad2ed2847e2b5474e95a74e84d9532f7cf66b1"
  is: "empty"
  says: "this owner is a plain account with no code"
  for: [action, justification, notes]
- id: safe-owner-3
  code: "0x52acd229e2550518400d3af420b80cfa843a5e6d"
  is: "empty"
  says: "this owner is a plain account with no code"
  for: [action, justification, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d72a6ba4, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedStone feed stops updating once three of its five node keys take real code. This adapter stores
    prices only from data packages signed with ECDSA by three of five node keys fixed in its code; only an upgrade
    changes them. A node whose account takes real code stops counting (an EIP-7702 delegation still counts). Once
    three have real code, the prices stop updating. Before a third node account moves to real code, upgrade the
    adapter through RedStone''s Safe to accept the INFORMATIONAL PQ-17 (candidate), re-rated from the old unrated
    entry. Refuter agreed.'
- who: "skylenet:T-01a2bf91-99cb-70cb-8be2-5f00e3de5956, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Nodes/threshold/ECDSA, 29h/31h stale price, Morpho market/oracle chain and 2-of-3 Safe ProxyAdmin upgrade settle the freeze."
  claims: "f0944c7316bcb0a179be58f3c041eb59983fccf4f1d468380a6b2365bd3b2885"
related: []
---

## What happens

This adapter stores prices only from data signed by three of five node keys fixed in its code. If three take real code, updates stop and reads revert after 30 hours. Morpho markets priced by it then freeze: borrowers can't take collateral out and nobody can liquidate until RedStone upgrades it.

## Evidence

- A price needs [three of five](https://etherscan.io/address/0x0c6c73865429e1d87b7b817b95bb1f38f2136529#code) node addresses written in the code; reads revert once the last update is 30 hours old.
- A [Morpho market](https://etherscan.io/address/0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb) uses the oracle [0x5ac0...c39d](https://etherscan.io/address/0x5ac03061500e0c97862a466a38a7e87fac4ac39d#code), which reads this adapter through a RedStone price feed.
- RedStone's [Safe](https://etherscan.io/address/0x6906f3a09bcc1b7cd3b0c8626724299618df4472) can upgrade the adapter.

## Reviewer notes

### Mechanism

updateDataFeedsValuesPartial parses data packages from calldata; SignatureLib.recoverSignerAddress (line 27) recovers each signer with ecrecover, and getAuthorisedSignerIndex (PrimaryProd lines 12-23) maps it to one of five constant node addresses, reverting otherwise. A value needs three distinct signers (getUniqueSignersThreshold returns 3). The node list is compiled into the implementation; changing it needs an upgrade by the ProxyAdmin 0x8223a627, owned by a 2-of-3 Safe 0x6906f3a0. Amended text: borrowers and lenders lose access and can't make a node vouch; no direct call replaces a node: unfixed third-party (patterns.md PQ-17). Rated HIGH: others' funds are stuck until RedStone's live Safe upgrades the adapter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: breaks by itself (gas): ecrecover forwards all gas.
- Ruled out: the updater whitelist: it compares msg.sender, so an updater with real code still sends.
- Who relies on it: from block 26,380,000 to the block, 30 RedStone feeds read it (execution traces). Behind them are Morpho oracles and other lending contracts; one is checked here: FXRP against RLUSD, with 7.13 million RLUSD borrowed.
- A Morpho market's oracle is fixed when the market is made, so its users can't switch to another.
- Who can upgrade: the 2-of-3 Safe's owners are three accounts without code that have sent 71, 65 and 18 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: rewritten from re-run checks.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: re-rated from INFORMATIONAL to HIGH: its readers were found, among them live Morpho markets.
- 2026-12-28: the Safe's owners were read (#6034).
- 2026-12-29: the third Evidence line now names the checks that back it (#6034).
- 2026-12-30: the Safe that can upgrade the adapter needs 3 of 5 signatures since block 26,657,230; at the card's block it needed 2 of 3. The finding is unchanged (#6541).
