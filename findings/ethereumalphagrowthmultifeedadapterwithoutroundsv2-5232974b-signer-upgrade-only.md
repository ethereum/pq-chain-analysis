---
id: ethereumalphagrowthmultifeedadapterwithoutroundsv2-5232974b-signer-upgrade-only
format: 2
title: RedStone adapter rejects node signatures once a node account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'Once three of five signers have real code, updates stop and readers can''t make them vouch; only an upgrade helps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5232974bcd5a3ffe41478736bb8b0e760130c800'
  name: EthereumAlphaGrowthMultiFeedAdapterWithoutRoundsV2
  project: redstone
  code: verified
  code_url: https://etherscan.io/address/0xf3b68c9f8ea997c60bf4f3a03b271c5ee02d985c#code
  proxy_of: '0xf3b68c9f8ea997c60bf4f3a03b271c5ee02d985c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 513
impact: liveness
unfixed: third-party
action: Upgrade the adapter to accept a node's new key before that node's account moves to real code.
evidence_level: executed
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: ecdsa
  source: '0xf3b68c9f8ea997c60bf4f3a03b271c5ee02d985c'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  line: 43
  has: signerAddress = ecrecover(signedHash, v, r, s);
  says: each data package's signer comes from ecrecover
  for:
  - evidence-1
  - what
- id: zero
  source: '0xf3b68c9f8ea997c60bf4f3a03b271c5ee02d985c'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  lines:
  - 44
  - 45
  has: revert InvalidSignature(signedHash);
  says: an empty recovery reverts the call
  for:
  - what
- id: index
  source: '0xf3b68c9f8ea997c60bf4f3a03b271c5ee02d985c'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  line: 243
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered signer must be an authorised node
  for:
  - evidence-1
  - what
- id: nodes
  source: '0xf3b68c9f8ea997c60bf4f3a03b271c5ee02d985c'
  file: '@redstone-finance/eth-contracts/contracts/price-feeds/data-services/MultiFeedAdapterWithoutRoundsPrimaryProd.sol'
  lines:
  - 15
  - 21
  has: revert SignerNotAuthorised(signerAddress);
  says: the five node addresses are constants in the code; any other signer reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: thrsrc
  source: '0xf3b68c9f8ea997c60bf4f3a03b271c5ee02d985c'
  file: '@redstone-finance/eth-contracts/contracts/price-feeds/data-services/MultiFeedAdapterWithoutRoundsPrimaryProd.sol'
  lines:
  - 7
  - 9
  has: return 3;
  says: three distinct node signatures are needed
  for:
  - what
- id: thr
  call: '0x5232974bcd5a3ffe41478736bb8b0e760130c800'
  fn: getUniqueSignersThreshold()(uint8)
  is: 3
  says: the threshold at the block is 3
  for:
  - what
- id: admin
  storage: '0x5232974bcd5a3ffe41478736bb8b0e760130c800'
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
  says: that owner is a Safe with threshold 2, which can upgrade the adapter
  for:
  - action
  - justification
- id: tx
  tx: '0x8f78dcf9f199a20ed06654097a5fefaec9f567589d6d21af65cc9bd8149a7212'
  to: '0x5232974bcd5a3ffe41478736bb8b0e760130c800'
  ok: true
  says: a real price update sent straight to the adapter succeeded
  for:
  - evidence-2
- id: today
  replay: '0x8f78dcf9f199a20ed06654097a5fefaec9f567589d6d21af65cc9bd8149a7212'
  run: today
  ok: true
  says: the update succeeds on today's rules
  for:
  - evidence-2
- id: fail
  replay: '0x8f78dcf9f199a20ed06654097a5fefaec9f567589d6d21af65cc9bd8149a7212'
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with real code at node 0xdeb22f54 the update reverts
  for:
  - evidence-2
  - what
- id: deleg
  replay: '0x8f78dcf9f199a20ed06654097a5fefaec9f567589d6d21af65cc9bd8149a7212'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at that node the update still succeeds
  for:
  - what
- id: team
  source: '0xf3b68c9f8ea997c60bf4f3a03b271c5ee02d985c'
  file: contracts/ethereumAlphaGrowthMultiFeed/EthereumAlphaGrowthMultiFeedAdapterWithoutRoundsV1.sol
  line: 12
  has: '@redstone-finance/eth-contracts'
  says: the adapter is built on RedStone's own price-feed contracts
  for:
  - project
- id: who-sends
  source: '0xf3b68c9f8ea997c60bf4f3a03b271c5ee02d985c'
  file: '@redstone-finance/eth-contracts/contracts/price-feeds/without-rounds/MultiFeedAdapterWithoutRounds.sol'
  line: 56
  has: 'function updateDataFeedsValuesPartial(bytes32[] memory dataFeedsIds) public {'
  says: 'updateDataFeedsValuesPartial does not test its sender: any account can send it with the signature'
  for:
  - what
  - justification
  - notes
- id: stale-tests
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/stale-prices.md"
  says: "what each reader's users can do once the price is stale"
  for: [notes, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5232974b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RedStone multi-feed adapter: accepts prices signed by 3 of 5 node keys fixed in code; only an upgrade
    by the ProxyAdmin''s owner, a live 2-of-3 Safe, replaces them. If a node''s account takes real code its packages
    revert the whole update (replay of a PAXG/USDT update reverts with code at node 0xdeb22f54). INFORMATIONAL PQ-17
    migration notice. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SignatureLib:43-45 reverts on a zero ecrecover; PrimaryProd:12-23 fixes five constant nodes, threshold 3; ProxyAdmin owner is a 2-of-3 Safe; the cited tx is signed by 0xdeb22f54"
  claims: "6fb2ed078dd2b4f798aaafb6a1193a5b99521cc122f6312e9cb343f63ffda8a6"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: three of five signers with real code stop the feed (threshold and signers read from the chain), readers can't make them vouch, and only an upgrade replaces them"
  claims: "383a90532007ef5fe8334fc181fefeffa1e3a34835bd285a3c3f26a1424219e0"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: ecrecover against five constant nodes, replays pass today and revert with code at a node; the named reader (Euler PAXG vaults) keeps redemptions open stale, so INFORMATIONAL holds."
  claims: "accf120646c85bbc626e407ae7c599e9fba391d1d52b7dcef8a4511044c9dd70"
related: []
---

## What happens

This adapter stores prices only from packages signed with ECDSA by three of five node keys fixed in its code; only an upgrade changes them. A package from a node with real code makes the update revert, and readers can't make it vouch; with three such nodes, prices stop.

## Evidence

- [The adapter's code](https://etherscan.io/address/0xf3b68c9f8ea997c60bf4f3a03b271c5ee02d985c#code) recovers each package signer with ecrecover and accepts only five constant node addresses.
- [A real PAXG/USDT update](https://etherscan.io/tx/0x8f78dcf9f199a20ed06654097a5fefaec9f567589d6d21af65cc9bd8149a7212) succeeds today and reverts when one of its signing nodes has real code.

## Reviewer notes

### Mechanism

updateDataFeedsValuesPartial (MultiFeedAdapterWithoutRounds line 56) extracts data packages from calldata. RedstoneConsumerBase line 239 recovers each package signer through SignatureLib.recoverSignerAddress, which calls ecrecover (line 43) and reverts InvalidSignature when it returns zero (lines 44-45). getAuthorisedSignerIndex (MultiFeedAdapterWithoutRoundsPrimaryProd lines 12-23) maps the signer to one of five constant node addresses and reverts otherwise. Each feed needs three distinct signers (getUniqueSignersThreshold returns 3). Under EIP-8151 a node with real code recovers as zero, so any package it signed reverts the whole update; the relayer can leave such packages out while three other nodes sign. The node list is compiled into the implementation 0xf3b68c9f; replacing it needs an upgrade by the ProxyAdmin 0x8223a627, whose owner is the 2-of-3 Safe 0x6906f3a0. The sender whitelist (_validateBlockTimestamp) compares msg.sender only. Under the amended EIP-8151 only the key's own code could vouch for its signature. Readers of the feed lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): two price feeds, 0xd308867e (PAXG) and 0xa908a8a0 (USDC/USDT); Euler's 14 vaults on the router 0x3643e210 read the first through 0xebe2a245. With the price a month old, their depositors without debt still redeem (simulated, check `stale-tests`); a borrower repays first. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for nodes with code: getAuthorisedSignerIndex only compares the recovered address with constants (lines 12-23), and the recovery reverts on a zero result.
- Ruled out: a setter for the node list or threshold: both are pure constants in the code; only an upgrade of the proxy changes them.
- Ruled out: breaks by itself: the eip8151 replay of the same transaction succeeds; ecrecover is called with all gas.
- Ruled out: the updater whitelist: it compares msg.sender, so an updater whose account has real code still sends updates.
- Ruled out: the replay bundles no other signed step: the transaction calls this adapter directly from updater 0xbecab300.
- Ruled out: all five node addresses have no code at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
