---
id: avalancheprodexample-16a892d9-fixed-signer
format: 2
title: RedStone example price reader fails once any node key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, readers of the feed lose the fresh price and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16a892d95350dc60cabed136070fc6fbefbb1b80'
  name: AvalancheProdExample
  code: verified
  code_url: https://etherscan.io/address/0x16a892d95350dc60cabed136070fc6fbefbb1b80#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before any of the five node accounts moves to real code, move readers to a consumer that accepts the nodes'
  new keys.
evidence_level: source
checks:
- id: ecdsa
  source: '0x16a892d95350dc60cabed136070fc6fbefbb1b80'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  line: 27
  has: signerAddress = ecrecover(signedHash, v, r, s);
  says: each package signer comes from ecrecover
  for:
  - evidence-1
  - what
- id: zero
  source: '0x16a892d95350dc60cabed136070fc6fbefbb1b80'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  lines:
  - 28
  - 30
  has: revert InvalidSignature(signedHash);
  says: a zero recovery reverts
  for:
  - what
- id: index
  source: '0x16a892d95350dc60cabed136070fc6fbefbb1b80'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  line: 242
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered signer must be an authorised node
  for:
  - what
- id: nodes
  source: '0x16a892d95350dc60cabed136070fc6fbefbb1b80'
  file: '@redstone-finance/evm-connector/contracts/data-services/AvalancheDataServiceConsumerBase.sol'
  lines:
  - 17
  - 32
  has: revert SignerNotAuthorised(signerAddress);
  says: the five node addresses are constants in the code; any other signer reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: thr
  source: '0x16a892d95350dc60cabed136070fc6fbefbb1b80'
  file: contracts/AvalancheProdExample.sol
  lines:
  - 10
  - 12
  has: return 5;
  says: five distinct node signatures are needed per value
  for:
  - action
  - evidence-1
  - justification
  - what
- id: thr-call
  call: '0x16a892d95350dc60cabed136070fc6fbefbb1b80'
  fn: getUniqueSignersThreshold()(uint8)
  is: '5'
  says: the threshold is five at the block
  for:
  - justification
  - what
- id: enough
  source: '0x16a892d95350dc60cabed136070fc6fbefbb1b80'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  lines:
  - 317
  - 320
  has: revert InsufficientNumberOfUniqueSigners(
  says: a feed signed by fewer distinct nodes than the threshold reverts
  for:
  - evidence-1
  - what
- id: getprice
  source: '0x16a892d95350dc60cabed136070fc6fbefbb1b80'
  file: contracts/AvalancheProdExample.sol
  lines:
  - 14
  - 22
  has: public override view returns (uint256[] memory)
  says: the two price functions are view functions reading the signed calldata
  for:
  - what
- id: noproxy
  storage: '0x16a892d95350dc60cabed136070fc6fbefbb1b80'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the address is not an EIP-1967 proxy, so its code cannot be swapped
  for:
  - action
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x16a892d95350dc60cabed136070fc6fbefbb1b80'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: n0
  code: '0x1ea62d73edf8ac05dfcea1a34b9796e937a29eff'
  is: empty
  says: node 0 has no code
  for:
  - justification
- id: n1
  code: '0x2c59617248994d12816ee1fa77ce0a64eeb456bf'
  is: empty
  says: node 1 has no code
  for:
  - justification
- id: n2
  code: '0x12470f7aba85c8b81d63137dd5925d6ee114952b'
  is: empty
  says: node 2 has no code
  for:
  - justification
- id: n3
  code: '0x109b4a318a4f5ddcbca6349b45f881b4137deafb'
  is: empty
  says: node 3 has no code
  for:
  - justification
- id: n4
  code: '0x83cba8c619fb629b81a65c2e67fe15cf3e3c9747'
  is: empty
  says: node 4 has no code
  for:
  - justification
- id: "who-sends"
  source: "0x16a892d95350dc60cabed136070fc6fbefbb1b80"
  file: "contracts/AvalancheProdExample.sol"
  line: 14
  has: "function getLatestPrice(bytes32 dataFeedId) public override view returns (uint256) {"
  says: "any account reads the price, with signed data it brings itself"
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-16a892d9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedStone AvalancheProdExample: price reads need all five node signatures, each recovered and
    matched against five addresses fixed in the code; no setter, no proxy, view functions only, 0 ETH. Re-rated
    MEDIUM to INFORMATIONAL, PQ-17: breaks only if a node key moves its own account to real code (a migration notice).
    Fix: the node keys stay without real code, or readers move to a new deployment. The card stays a candidate on
    whether anyone reads prices through it. Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: RedStone AvalancheProdExample: price reads need all five node signatures, each recovered and matched against five addresses fixed in the code; no setter, no proxy, view functions only, 0 ETH. Re-ra..."
  claims: "05960d8821364ed4c4ccdaa0e1ed404b7f0d6df24237ba3874e8c5348857c2d8"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: View-only RedStone example, five constant node keys, no proxy, holds 0 ETH. Reader search is named: none found by call traces and code/storage search. All 16 checks ok."
  claims: "1e8925b57df7ca32373abc7c8300df8f11c35971a9148ca1bbb182375cee60d1"
related: []
---

## What happens

This RedStone example returns prices from signed data in the call, and only when all five node keys fixed in its code sign with ECDSA. A package from a node with real code reverts the read. Readers of the feed cannot make it vouch. It has view functions only and holds nothing.

## Evidence

- [The contract's code](https://etherscan.io/address/0x16a892d95350dc60cabed136070fc6fbefbb1b80#code) recovers each package signer with ecrecover, accepts five constant node addresses and needs all five.

## Reviewer notes

### Mechanism

getLatestPrice and getLatestPricesForManyAssets (view) parse RedStone data packages appended to calldata. SignatureLib.recoverSignerAddress (line 27) calls ecrecover, forwarding all gas, and reverts with InvalidSignature when it returns zero (lines 28-30), which is what EIP-8151 gives for a signer with real code. RedstoneConsumerBase line 242 passes the signer to getAuthorisedSignerIndex, which maps it to one of five constant redstone-avalanche-prod node addresses and reverts otherwise (AvalancheDataServiceConsumerBase lines 17-32). AvalancheProdExample overrides the threshold to 5 (lines 10-12), and _getAggregatedValues reverts when fewer distinct signers signed a feed (lines 317-320), so one node account with real code stops every read. The address is not a proxy and has no owner or setter. The five node addresses have no code and have sent no transaction at the block. Amended text: readers of the feed need the key's signature and lose the fresh price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: breaks by itself under the gas change: ecrecover is called through Solidity and forwards all gas (SignatureLib line 27).
- Ruled out: an ERC-1271 or second path for a node with real code: none; the signer must be one of the five constants.
- Ruled out: funds at stake here: the contract has only view and pure functions and holds no ETH; the dossier lists no copies.
- Ruled out: unused-implementation: the contract is not a proxy implementation and needs no initialization; anyone can call its view functions.
- Readers. Searched, none found: no transaction, call or static call reached this address in blocks 24,000,000 to 26,438,999 (execution traces of the archive), so nothing on chain reads prices here. Every contract's code and storage changes, blocks 14,000,000 to 26,700,000: none holds it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: read again before the census: open questions answered or dropped where they change nothing.
- 2026-12-28: census reading: readers searched in the execution traces, none found (#6058 to #6061).
