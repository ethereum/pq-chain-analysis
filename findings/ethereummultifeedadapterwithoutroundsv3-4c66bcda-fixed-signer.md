---
id: ethereummultifeedadapterwithoutroundsv3-4c66bcda-fixed-signer
format: 2
title: Unused RedStone feed stops updating once three node keys take real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, readers of the feed lose the fresh price and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c66bcda57a812237729637f53ff91cf3aa4677d'
  name: EthereumMultiFeedAdapterWithoutRoundsV3
  project: redstone
  code: verified
  code_url: https://etherscan.io/address/0x4c66bcda57a812237729637f53ff91cf3aa4677d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before a third node account moves to real code, keep readers on an adapter that accepts the nodes' new keys.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4c66bcda57a812237729637f53ff91cf3aa4677d'
  file: contracts/__C7/@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol
  lines:
  - 27
  - 30
  has: signerAddress = ecrecover(signedHash, v, r, s);
  says: each package signer comes from ecrecover, and a zero result reverts
  for:
  - evidence-1
  - what
- id: index
  source: '0x4c66bcda57a812237729637f53ff91cf3aa4677d'
  file: contracts/__C7/@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol
  line: 242
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered signer must be an authorised node
  for:
  - evidence-1
  - what
- id: nodes
  source: '0x4c66bcda57a812237729637f53ff91cf3aa4677d'
  file: contracts/__C7/@redstone-finance/on-chain-relayer/contracts/price-feeds/data-services/MultiFeedAdapterWithoutRoundsPrimaryProd.sol
  lines:
  - 12
  - 23
  has: revert SignerNotAuthorised(signerAddress);
  says: the five node addresses are constants in the code; any other signer reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: thrsrc
  source: '0x4c66bcda57a812237729637f53ff91cf3aa4677d'
  file: contracts/__C7/@redstone-finance/on-chain-relayer/contracts/price-feeds/data-services/MultiFeedAdapterWithoutRoundsPrimaryProd.sol
  lines:
  - 8
  - 10
  has: return 3;
  says: three distinct node signatures are needed per value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: noproxy
  storage: '0x4c66bcda57a812237729637f53ff91cf3aa4677d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the address is not an EIP-1967 proxy, so its code cannot be swapped
  for:
  - action
  - justification
  - what
- id: author
  source: '0x4c66bcda57a812237729637f53ff91cf3aa4677d'
  file: contracts/__C7/@redstone-finance/on-chain-relayer/contracts/price-feeds/without-rounds/MultiFeedAdapterWithoutRounds.sol
  line: 12
  has: '@author The Redstone Oracles team'
  says: the code is RedStone's
  for:
  - notes
- id: price
  call: '0x4c66bcda57a812237729637f53ff91cf3aa4677d'
  fn: priceOfETH()(uint256)
  reverts_with: '0x4f319ffe'
  says: no ETH price is stored at the block
  for:
  - what
- id: logs0
  logs: '0x4c66bcda57a812237729637f53ff91cf3aa4677d'
  topic: '0xf36866d965ee70c8632ff558f5cf8d41ee9ca1d0d0bc7700786e57be60747390'
  from: 23138837
  to: 23140836
  count: 0
  says: no ValueUpdate in the 2,000 blocks after deployment
  for:
  - what
- id: logs1
  logs: '0x4c66bcda57a812237729637f53ff91cf3aa4677d'
  topic: '0xf36866d965ee70c8632ff558f5cf8d41ee9ca1d0d0bc7700786e57be60747390'
  from: 26437000
  to: 26438999
  count: 0
  says: no ValueUpdate in the last 2,000 blocks
  for:
  - what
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
- id: team-line
  source: "0x4c66bcda57a812237729637f53ff91cf3aa4677d"
  file: contracts/core/RedstoneConstants.sol
  line: 7
  has: "* @author The Redstone Oracles team"
  says: the verified source carries the Redstone Oracles team as its author
  for: [project]
- id: "who-sends"
  source: "0x4c66bcda57a812237729637f53ff91cf3aa4677d"
  file: "contracts/__C7/@redstone-finance/on-chain-relayer/contracts/price-feeds/without-rounds/MultiFeedAdapterWithoutRounds.sol"
  line: 68
  has: "function updateDataFeedsValuesPartial(bytes32[] memory dataFeedsIds) public {"
  says: "updateDataFeedsValuesPartial doesn't limit who sends it: any account can bring the signature"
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
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-4c66bcda, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedStone EthereumMultiFeedAdapterWithoutRoundsV3 (verified, not upgradeable): a price update
    is accepted only when three of five node keys fixed in the code sign it (ECDSA, SignatureLib), and no function
    replaces them; a package from a node account with real code reverts the update (lines 27-30). Migration notice
    PQ-17 INFORMATIONAL, re-rated from HIGH. Stays a candidate: this address stores no price and logged nothing
    in the windows read, and the live adapter proxy 0xd72a6ba4... has its own card, so whether anyone uses or reads
    it is an open question. Refuter agrees; no corrections.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: source lines: three-of-five node keys fixed in code, recovered with ECDSA, no setter or upgrade"
  claims: "c7675e566fc8ce45ecd962f4707c6bbb889907c9e77d519105e683327c20aea9"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: an update needs three of five constant nodes' signatures; the verified source carries the Redstone Oracles team as author, which backs the project"
  claims: "e2bb660e7667433862c7429f653f37776b378b77905a1b96714c9c04499e931a"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: RedStone adapter with five constant node keys, not a proxy; it never stored a price (logs, price check) and the reader search found none. All 16 checks ok; nothing locks."
  claims: "c71586056e6d467d8fe03ca26ebbb5cd734694168f0ed484c8b013e5f4da9f69"
related: []
---

## What happens

This RedStone price adapter stores prices only when three of five node keys fixed in its code sign with ECDSA; nothing can replace them. An update with a package from a node with real code reverts. Readers of the feed cannot make it vouch. It holds no ETH price and logged no recent update.

## Evidence

- [The adapter's code](https://etherscan.io/address/0x4c66bcda57a812237729637f53ff91cf3aa4677d#code) recovers each package signer with ecrecover and accepts only five constant node addresses, three per value.

## Reviewer notes

### Mechanism

updateDataFeedsValuesPartial parses RedStone data packages from calldata. SignatureLib.recoverSignerAddress (line 27) calls ecrecover, forwarding all gas, and reverts with InvalidSignature when it returns zero (lines 28-30), which is what EIP-8151 gives for a signer with real code. RedstoneConsumerBase line 242 passes the signer to getAuthorisedSignerIndex, which maps it to one of five constant node addresses and reverts otherwise (PrimaryProd lines 12-23); each value needs three distinct nodes (getUniqueSignersThreshold returns 3, lines 8-10). The address is not a proxy and has no owner or upgrade function, so the node list cannot change. V3 _validateBlockTimestamp skips updates from any sender that is not one of five constant updater addresses. The adapter was created at block 23,138,837 by 0x702edd1a (nonce 3); the same deployer's next contract, 0x0c6c7386, is the implementation behind RedStone's live adapter proxy 0xd72a6ba4, which has its own card. This address holds no ETH, BTC or USDC values. Amended text: readers of the feed need the key's signature and lose the fresh price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: breaks by itself under the gas change: ecrecover is called through Solidity and forwards all gas (SignatureLib line 27).
- Ruled out: an ERC-1271 or second path for a node with real code: none; the signer must be one of the five constants.
- Ruled out: the updater whitelist: it compares msg.sender, so an updater account with real code still sends.
- Ruled out: a proxy using this code: RedStone's adapter proxy 0xd72a6ba4 points to 0x0c6c7386 (different code) at blocks 23,138,837 to 26,438,999 sampled, and the deployer's nonce 0, 2 and 5 contracts have no EIP-1967 implementation slot.
- Ruled out: unused-implementation: the contract needs no initialization and the whitelisted updaters can call it directly, so the path stays open.
- Readers. Searched, none found: no transaction, call or static call reached this address in blocks 24,000,000 to 26,438,999 (execution traces of the archive), so nothing on chain reads prices here. It has logged nothing since deployment (Etherscan's log search): it never stored a price. Every contract's code and storage changes, blocks 14,000,000 to 26,700,000: none holds it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
- 2026-12-28: census reading: readers searched in the execution traces, none found (#6058 to #6061).
