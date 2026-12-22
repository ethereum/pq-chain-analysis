---
id: contract-dd4def2f-rotate-signer-before-migrating
format: 2
title: Wanderer NFT's signed mints stop if its mint signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the key's holder moves its account to real code; the owner can upgrade the contract first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xdd4def2fac8ecdbe5a35fe21ae8cee9fb523fbfc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdd4def2fac8ecdbe5a35fe21ae8cee9fb523fbfc#code
  proxy_of: "0xafe0825f20394f3eeb3343bcb1ede68cbe631ab4"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xe8e01e71d18f838b13e8f6fa250ee0e4bed6b877"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Replace mint signer, by a setter or an upgrade, before the current key's account takes real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xdd4def2fac8ecdbe5a35fe21ae8cee9fb523fbfc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000afe0825f20394f3eeb3343bcb1ede68cbe631ab4'
  says: the EIP-1967 slot names the logic 0xafe0825f
  for:
  - what
- id: signer
  call: '0xdd4def2fac8ecdbe5a35fe21ae8cee9fb523fbfc'
  fn: getMintSigner()(address)
  is: '0xfc771005d93e67879c79db13f4f579e96c99ef27'
  says: the contract stores one mint signer, 0xfc77...ef27
  for:
  - what
  - evidence-1
- id: signer-code
  code: '0xfc771005d93e67879c79db13f4f579e96c99ef27'
  is: empty
  says: that key's account has no code today
  for:
  - justification
- id: no-1271
  bytecode: '0xafe0825f20394f3eeb3343bcb1ede68cbe631ab4'
  has: 631626ba7e
  absent: true
  says: the logic never calls isValidSignature, so the check is ECDSA only
  for:
  - what
  - evidence-1
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L5605
  says: the post-snapshot bytecode sweep found this contract comparing an ecrecover result with a stored address
  for:
  - what
  - evidence-1
- id: typehash-in-code
  bytecode: '0xafe0825f20394f3eeb3343bcb1ede68cbe631ab4'
  has: 34e12cc14460079f250e23542134413683f0514b2227c295f0849e646201d213
  says: the mint typehash is hashed in the signed mint path
  for:
  - what
  - evidence-1
  - evidence-2
- id: mint-arm
  bytecode: '0xafe0825f20394f3eeb3343bcb1ede68cbe631ab4'
  has: 6381abab3814
  says: selector 0x81abab38, the signed mint, is dispatched in the logic
  for:
  - what
  - evidence-1
- id: payment
  call: '0xdd4def2fac8ecdbe5a35fe21ae8cee9fb523fbfc'
  fn: getRequiredPayment()(uint256)
  is: '0x000000000000000000000000000000000000000000000000002386f26fc10000'
  says: the mint requires a payment of 0.01 ETH
  for:
  - what
  - evidence-1
  - evidence-2
- id: receiver
  call: '0xdd4def2fac8ecdbe5a35fe21ae8cee9fb523fbfc'
  fn: getPaymentReceiver()(address)
  is: '0xe8e01e71d18f838b13e8f6fa250ee0e4bed6b877'
  says: the payment goes to the owner 0xe8e0...b877
  for:
  - what
  - evidence-1
- id: upgrade-owner
  call: '0xdd4def2fac8ecdbe5a35fe21ae8cee9fb523fbfc'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0xafe0825f20394f3eeb3343bcb1ede68cbe631ab4'
  - 0x
  from: '0xe8e01e71d18f838b13e8f6fa250ee0e4bed6b877'
  is: []
  says: the owner can upgrade the logic
  for:
  - justification
  - action
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node reads at the block settle it: mint signer has no code, typehash, mint arm, 0.01 ETH payment and owner receiver are read back, and only the owner can upgrade."
  claims: "00cfa9bd5130b24a67360f6c95cb0a4ee7c1c50bfa6fe0fc930c4c164cfcf256"
related: []
---

## What happens

This Wanderer NFT contract trusts one stored mint signer key, recovered with ECDSA. If that key's account takes real code, the calls it signs stop until the owner replaces it. An EIP-7702 delegation keeps working.

## Evidence

- The [logic](https://etherscan.io/address/0xafe0825f20394f3eeb3343bcb1ede68cbe631ab4#code) compares an ecrecover result with the stored mint signer 0xfc77...ef27, with no ERC-1271 path.
- The signed [mint](https://etherscan.io/address/0xafe0825f20394f3eeb3343bcb1ede68cbe631ab4#code) hashes a mint typehash and takes a 0.01 ETH payment before minting; a wrong signer is refused.
- The owner 0xe8e0...b877 can upgrade the [contract](https://etherscan.io/address/0xdd4def2fac8ecdbe5a35fe21ae8cee9fb523fbfc#code).

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified logic 0xafe0825f. The bytecode sweep of #524 found an ecrecover result compared with a stored address; the stored key is mint signer (0xfc77...ef27). The signed entry is selector 0x81abab38 (five words: recipient, token id and other mint parameters, ending in a 65-byte signature). It checks the payment against getRequiredPayment(), consults an external check contract, hashes keccak256 of a struct with typehash 0x34e12cc1...01d213 over the EIP-712 domain (the domain typehash 0x8b73c3c6...400f is built inline), recovers with a literal ecrecover, and reverts with error 0x9a69144c unless the recovered address equals the stored mint signer. On success it marks the token minted and mints to the recipient, with the required ETH paid to getPaymentReceiver() (0xe8e0...b877, the same address as the owner). The logic has no isValidSignature call. No signed mint was found among live calls in the 20,000 blocks before the block. Under EIP-8151 a key whose account has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 170 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xafe0825f20394f3eeb3343bcb1ede68cbe631ab4
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0xe8e01e71d18f838b13e8f6fa250ee0e4bed6b877
- Sourcify/Blockscout for 0xdd4def2fac8ecdbe5a35fe21ae8cee9fb523fbfc: verified, name ERC1155CollectionProxy
- Sourcify/Blockscout for 0xafe0825f20394f3eeb3343bcb1ede68cbe631ab4: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: holds nothing priced; mint signer 0xfc77...ef27 has no code.
- getRequiredPayment() read on the proxy at block 26,590,000: 0.01 ETH; getPaymentReceiver(): 0xe8e01e71d18f838b13e8f6fa250ee0e4bed6b877 (the owner).
- Disassembly of the runtime bytecode: the dispatcher sends selector 0x81abab38 to the mint body, which hashes the mint typehash 0x34e12cc1...01d213 (once in the code) over the EIP-712 domain and recovers with a literal ecrecover before minting.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode (task #558, row 165).
- 2026-12-10: read the signed mint path from bytecode; confirmed by parithosh:01a25b36-9d47 (Zhipu (GLM)).
