---
id: ethereummultifeedadapterwithoutroundsv3-d72a6ba4-signer-upgrade-only
format: 2
title: RedStone feed stops updating once three of its five node keys take real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, readers of the feed lose the fresh price and can''t make it vouch.'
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
impact: liveness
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
  - action
  - justification
  - what
- id: paowner
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: owner()(address)
  is: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  says: the ProxyAdmin's owner is 0x6906f3a0
  for:
  - action
  - justification
- id: safethr
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: getThreshold()(uint256)
  is: 2
  says: that owner is a 2-of-3 Safe, which can upgrade the adapter
  for:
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
related: []
---

## What happens

This adapter stores prices only from data packages signed by three of five node keys fixed in its code. A node with real code stops counting; once three do, updates stop until an upgrade, and readers of the feed can't make a node vouch. An EIP-7702 delegation still counts.

## Evidence

- [The adapter's code](https://etherscan.io/address/0x0c6c73865429e1d87b7b817b95bb1f38f2136529#code) recovers each package signer with ecrecover and accepts only the five constant node addresses.

## Reviewer notes

### Mechanism

updateDataFeedsValuesPartial parses data packages from calldata; SignatureLib.recoverSignerAddress (line 27) recovers each signer with ecrecover, and getAuthorisedSignerIndex (PrimaryProd lines 12-23) maps it to one of five constant node addresses, reverting otherwise. A value needs three distinct signers (getUniqueSignersThreshold returns 3). The node list is compiled into the implementation; changing it needs an upgrade by the ProxyAdmin 0x8223a627, owned by a 2-of-3 Safe 0x6906f3a0. Amended text: readers of the feed need the key's signature and lose the fresh price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: breaks by itself (gas): ecrecover forwards all gas.
- Ruled out: the updater whitelist: it compares msg.sender, so an updater with real code still sends.

### Questions

- Which protocols read these feeds (whose service depends on them)? Needs the callers of the adapter.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
