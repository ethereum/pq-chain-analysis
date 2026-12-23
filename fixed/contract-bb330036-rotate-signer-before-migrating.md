---
id: contract-bb330036-rotate-signer-before-migrating
format: 2
title: Payment contract's signed payments stop if its operator key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the key's holder moves its account to real code; the owner can set a new one first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xbb330036b2b9ec10bb39dcb4bc1b33ab533bb2cd"
  name: BronSettlementVault
  project: bron
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbb330036b2b9ec10bb39dcb4bc1b33ab533bb2cd#code
  proxy_of: "0x657e8cb8052c744bff086e3ef44e6d1b2b6c90c7"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x158091d186a83658222da962709fb456810ded74"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new operator with setOperator before the current key's account takes real code.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0xbb330036b2b9ec10bb39dcb4bc1b33ab533bb2cd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000657e8cb8052c744bff086e3ef44e6d1b2b6c90c7'
  says: the EIP-1967 slot names the logic 0x657e8cb8
  for:
  - what
- id: signer
  call: '0xbb330036b2b9ec10bb39dcb4bc1b33ab533bb2cd'
  fn: operator()(address)
  is: '0xc75acbaa3a0de5fd1579aadf68e701a0bc03124a'
  says: the contract stores one operator, 0xc75a...124a
  for:
  - what
  - evidence-1
- id: signer-code
  code: '0xc75acbaa3a0de5fd1579aadf68e701a0bc03124a'
  is: empty
  says: that key's account has no code today
  for:
  - justification
- id: no-1271
  bytecode: '0x657e8cb8052c744bff086e3ef44e6d1b2b6c90c7'
  has: 631626ba7e
  absent: true
  says: the logic never calls isValidSignature, so the check is ECDSA only
  for:
  - what
  - evidence-1
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L5173
  says: the post-snapshot bytecode sweep found this contract comparing an ecrecover result with a stored address
  for:
  - what
  - evidence-1
- id: set-who
  call: '0xbb330036b2b9ec10bb39dcb4bc1b33ab533bb2cd'
  fn: setOperator(address)()
  args: &id001
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x158091d186a83658222da962709fb456810ded74'
  is: []
  says: the owner can replace the key with setOperator
  for:
  - justification
  - action
  - evidence-2
- id: set-other
  call: '0xbb330036b2b9ec10bb39dcb4bc1b33ab533bb2cd'
  fn: setOperator(address)()
  args: *id001
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused
  for:
  - action
  - evidence-2
- id: domain
  call: '0xbb330036b2b9ec10bb39dcb4bc1b33ab533bb2cd'
  data: '0x84b0196e'
  is: '0x0f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000bb330036b2b9ec10bb39dcb4bc1b33ab533bb2cd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000001342726f6e536574746c656d656e745661756c7400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000132000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: the contract's EIP-712 domain names it BronSettlementVault, version 2, chain 1, verifyingContract itself
  for:
  - name
  - project
  - notes
- id: pay-typehash
  bytecode: '0x657e8cb8052c744bff086e3ef44e6d1b2b6c90c7'
  has: 732e8d852922923c98aefd097cc37a845543d3849965902ddde5387bf8ceab02
  says: the logic carries the PAY_TYPEHASH constant
  for:
  - notes
- id: paid-map
  selector: '0x657e8cb8052c744bff086e3ef44e6d1b2b6c90c7'
  fn: paid(bytes32)
  says: the logic records paid payments in a paid(bytes32) map
  for:
  - notes
- id: upgrade-fn
  selector: '0x657e8cb8052c744bff086e3ef44e6d1b2b6c90c7'
  fn: upgradeToAndCall(address,bytes)
  says: the logic has an upgrade entry, upgradeToAndCall
  for:
  - upgradeable
- id: upgrade-gate
  call: '0xbb330036b2b9ec10bb39dcb4bc1b33ab533bb2cd'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x657e8cb8052c744bff086e3ef44e6d1b2b6c90c7'
  - 0x
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x118cdaa7'
  says: a stranger's upgrade call is refused
  for:
  - upgradeable
- id: upgrade-owner
  call: '0xbb330036b2b9ec10bb39dcb4bc1b33ab533bb2cd'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x657e8cb8052c744bff086e3ef44e6d1b2b6c90c7'
  - 0x
  from: '0x158091d186a83658222da962709fb456810ded74'
  is: []
  says: the owner's upgrade call completes
  for:
  - upgradeable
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
  note: "tools/verify_card.py, another model, from --prepare: EIP-712 domain read from the chain; payment shape and owner-gated upgrade backed; card matches."
  claims: "eb5039bae80dc6fadceedfb0b966365c016fe625e873c769555788243c456e87"
related: []
---

## What happens

This payment contract (with PAY_TYPEHASH and a paid map) trusts one stored operator key, recovered with ECDSA. If that key's account takes real code, the calls it signs stop until the owner sets another key. An EIP-7702 delegation keeps working.

## Evidence

- The [logic](https://etherscan.io/address/0x657e8cb8052c744bff086e3ef44e6d1b2b6c90c7#code) compares an ecrecover result with the stored operator 0xc75a...124a, with no ERC-1271 path.
- The owner 0x1580...ed74 can replace the key on the [contract](https://etherscan.io/address/0xbb330036b2b9ec10bb39dcb4bc1b33ab533bb2cd#code); others are refused.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified logic 0x657e8cb8. The bytecode sweep of #524 found an ecrecover result compared with a stored address; the stored key is operator (0xc75a...124a). The logic has no isValidSignature call. The operator signs EIP-712 payments: the logic carries PAY_TYPEHASH, records paid payments in a paid(bytes32) map, and its EIP-712 domain names it BronSettlementVault, version 2, chain 1, verifyingContract this proxy. The exact paying selector is not pinned from bytecode: the digest helper is not reachable statically. No signed transaction was found to trace in the 20,000 blocks before the block. The logic is upgradeable: upgradeToAndCall answers only the owner. Under EIP-8151 a key whose account has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 170 bytes
- EIP-1967 implementation slot at block 26,590,000: 0x657e8cb8052c744bff086e3ef44e6d1b2b6c90c7
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0x158091d186a83658222da962709fb456810ded74
- Sourcify/Blockscout for 0xbb330036b2b9ec10bb39dcb4bc1b33ab533bb2cd: verified, name ERC1155CollectionProxy
- Sourcify/Blockscout for 0x657e8cb8052c744bff086e3ef44e6d1b2b6c90c7: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: holds nothing priced; operator 0xc75a...124a has no code.
- upgradeToAndCall probes at block 26,590,000: a stranger's call reverts OwnableUnauthorizedAccount(0x...beef); the owner's call, re-targeting the present logic, completes.
- eth_call of the EIP-712 domain (0x84b0196e) at block 26,590,000: name BronSettlementVault, version 2, chainId 1, verifyingContract this proxy. The PAY_TYPEHASH constant and the paid(bytes32) selector are in the logic's code; the paying entry itself is not pinned (its digest helper is reached only dynamically).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode (task #558, row 159).
- 2026-12-10: confirmed on a second reading; read the EIP-712 payment shape and the owner-gated upgrade path from the chain and the bytecode, probed at block 26590000 (task #849).
