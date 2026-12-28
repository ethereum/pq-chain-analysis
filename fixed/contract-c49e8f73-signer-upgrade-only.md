---
id: contract-c49e8f73-signer-upgrade-only
format: 2
title: CIAN sDAI strategy accepts prices signed only by five keys fixed in its code
status: candidate
severity: INFORMATIONAL
justification: Works until one of the five signers moves its account to real code; only an upgrade of the proxy
  can replace a signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba'
  project: cian
  label: 'deployed by CIAN: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba#code
  proxy_of: '0xde7480c5fee782411d6cb4119a7b2dbd9af84352'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbc8adfac2bd3ea38c0742bf893c59248d5e2ac51'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Upgrade the strategy to new signer addresses before any of the five signing keys moves its account to real
  code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xde7480c5fee782411d6cb4119a7b2dbd9af84352'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: notauth
  bytecode: '0xde7480c5fee782411d6cb4119a7b2dbd9af84352'
  has: 6303b1166f
  says: a recovered address outside the list reverts with error 0x03b1166f
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xde7480c5fee782411d6cb4119a7b2dbd9af84352'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path
  for:
  - what
- id: impl
  storage: '0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000de7480c5fee782411d6cb4119a7b2dbd9af84352'
  says: the proxy runs this implementation
  for:
  - notes
- id: admin
  storage: '0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000bc8adfac2bd3ea38c0742bf893c59248d5e2ac51'
  says: the proxy's admin is this contract
  for:
  - action
  - justification
- id: paowner
  call: '0xbc8adfac2bd3ea38c0742bf893c59248d5e2ac51'
  fn: owner()(address)
  is: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  says: the admin contract's owner, who can upgrade the proxy
  for:
  - action
  - justification
- id: ownercode
  nonce: '0x8fa9aa69a6e94c1cd49fbf214c833b2911d02553'
  is: 1815
  says: the upgrade key is a live account that has sent 1,815 transactions
  for:
  - action
- id: expired
  call: '0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba'
  data: '0x3b151f15'
  reverts_with: Expired price!
  says: the signed price the contract reads has expired at the block
  for:
  - what
- id: empty
  call: '0xaef75578010a9a41ad385fc02b5aa7156f9216bb'
  fn: totalSupply()(uint256)
  is: '0'
  says: the pool this strategy serves has no shares at the block
  for:
  - what
  - whose
- id: vault
  call: '0xc49e8f73689225a644c8744e7be0f1ec4e82d0ba'
  data: '0xfbfa77cf'
  is: '0x000000000000000000000000aef75578010a9a41ad385fc02b5aa7156f9216bb'
  says: the strategy names this pool as its vault
  for:
  - whose
- id: team
  call: '0xaef75578010a9a41ad385fc02b5aa7156f9216bb'
  fn: name()(string)
  is: CIAN sDAI strategy pool
  says: the pool names CIAN
  for:
  - project
- id: s1
  bytecode: '0xde7480c5fee782411d6cb4119a7b2dbd9af84352'
  has: 738bb8f32df04c8b654987daaed53d6b6091e3b774
  says: signer 0x8bb8f32df04c8b654987daaed53d6b6091e3b774 is fixed in the code and compared with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: n1
  nonce: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: 0
  says: signer 0x8bb8f32df04c8b654987daaed53d6b6091e3b774 has never sent a transaction
  for:
  - notes
- id: s2
  bytecode: '0xde7480c5fee782411d6cb4119a7b2dbd9af84352'
  has: 73deb22f54738d54976c4c0fe5ce6d408e40d88499
  says: signer 0xdeb22f54738d54976c4c0fe5ce6d408e40d88499 is fixed in the code and compared with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: n2
  nonce: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: 0
  says: signer 0xdeb22f54738d54976c4c0fe5ce6d408e40d88499 has never sent a transaction
  for:
  - notes
- id: s3
  bytecode: '0xde7480c5fee782411d6cb4119a7b2dbd9af84352'
  has: 7351ce04be4b3e32572c4ec9135221d0691ba7d202
  says: signer 0x51ce04be4b3e32572c4ec9135221d0691ba7d202 is fixed in the code and compared with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: n3
  nonce: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: 0
  says: signer 0x51ce04be4b3e32572c4ec9135221d0691ba7d202 has never sent a transaction
  for:
  - notes
- id: s4
  bytecode: '0xde7480c5fee782411d6cb4119a7b2dbd9af84352'
  has: 73dd682daec5a90dd295d14da4b0bec9281017b5be
  says: signer 0xdd682daec5a90dd295d14da4b0bec9281017b5be is fixed in the code and compared with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: n4
  nonce: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: 0
  says: signer 0xdd682daec5a90dd295d14da4b0bec9281017b5be has never sent a transaction
  for:
  - notes
- id: s5
  bytecode: '0xde7480c5fee782411d6cb4119a7b2dbd9af84352'
  has: 739c5ae89c4af6aa32ce58588dbaf90d18a855b6de
  says: signer 0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de is fixed in the code and compared with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: n5
  nonce: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: 0
  says: signer 0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de has never sent a transaction
  for:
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
- who: r-c49e8f73, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Proxy to an unverified implementation (0xde7480c5…): a price update needs a signature recovering
    to one of five addresses fixed in the implementation''s code (none has code; all gas forwarded; no ERC-1271);
    only a proxy upgrade by the ProxyAdmin''s owner (a live account) replaces them. Moved fixed-signer MEDIUM ->
    signer-upgrade-only INFORMATIONAL PQ-17 (migration notice; the signers attest prices, no direct call does that).
    Dormant: price expired, the CIAN sDAI strategy pool has no shares. Candidate: who holds the five keys. Refuter
    agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: five PUSH20 signers compared after ecrecover (bytecode checks s1-s5), no 1271 or setter; only proxy upgrade by admin owner can replace them"
  claims: "ceb427259fd75d6e86884a132250d97c0d89b3a10f8cdb2164c3247dc63e6c1c"
related: []
---

## What happens

The strategy reads signed prices and accepts a signature only when the recovered address is one of five addresses fixed in its code. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. At the block its price has expired and its pool holds no shares.

## Evidence

- The [implementation](https://etherscan.io/address/0xde7480c5fee782411d6cb4119a7b2dbd9af84352#code) recovers each price signature and maps it to one of five fixed signer addresses.

## Reviewer notes

### Mechanism

Unverified implementation. A routine slices a 65-byte signature from the signed price data (with a 6-byte timestamp), calls the ecrecover precompile with all remaining gas, then a lookup compares the recovered address with five PUSH20 constants (0x8bb8f32d..., 0xdeb22f54..., 0x51ce04be..., 0xdd682dae..., 0x9c5ae89c...) and returns index 0-4, else reverts with error 0x03b1166f. No storage holds the signer list and no setter exists; the proxy admin (owned by a contract) can replace the implementation. The five signers have no code and nonce 0. Other PUSH20 constants: 0x2e757604..., 0x308861a4..., 0x8105f69d..., 0xeeee...eeee, 0xeeee...eeed, 0x35fa1647..., 0xc13e21b6..., 0x78f897f0..., 0xcd5fe23c... (weETH), 0x6b175474... (DAI), 0x7d5706f6..., plus the string bytes 'settleProfit: spent!'; none is compared with a recovered address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the ecrecover call forwards GAS, so the recovery is not fixed-gas.
- Ruled out: an ERC-1271 path for a signer with code: the isValidSignature selector is absent.
- Ruled out: a fixed-signer row: the signers can be replaced by a proxy upgrade, so the issue is upgrade-only.

### Questions

- Who holds the five signing keys (they look like an oracle's data signers, but nothing on chain names them)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
