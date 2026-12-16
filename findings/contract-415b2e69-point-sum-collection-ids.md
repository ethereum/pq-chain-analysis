---
id: contract-415b2e69-point-sum-collection-ids
format: 2
title: Positions can share one ID once BN254 discrete logs fall
status: confirmed
severity: CRITICAL
justification: Point-sum position IDs with open conditions and no admin; the same issue as the carded Conditional Tokens.
category: classical-exposure
pattern: PQ-30
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0x415b2e69a96318887de5259c1bdb0b237fb3b2e2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x415b2e69a96318887de5259c1bdb0b237fb3b2e2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Tell holders to redeem and move to a contract whose collection IDs are plain hashes; this one has no admin to change it.
evidence_level: bytecode
checks:
- id: curve-prime
  bytecode: "0x415b2e69a96318887de5259c1bdb0b237fb3b2e2"
  has: "30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47"
  says: "the code holds the BN254 field prime, so its arithmetic is on that curve"
  for: [what, evidence-1]
- id: ecadd-encode
  bytecode: "0x415b2e69a96318887de5259c1bdb0b237fb3b2e2"
  has: "60066001600160a01b0316888786866040516020018085815260200184815260200183815260200182815260200194505050505060405160208183030381529060405260405180828051906020"
  says: "the code encodes four words and staticcalls address 6, the ecAdd precompile"
  for: [what, evidence-1, notes]
- id: collection-id
  call: "0x415b2e69a96318887de5259c1bdb0b237fb3b2e2"
  data: "0x856296f7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  is: "0x4ad84e9455a54b73698ceeb1445d5de7b998fd4a33c2f298813ffc6e54948414"
  says: "getCollectionId of condition 1, index set 1 returns the same BN254 point sum as Gnosis's Conditional Tokens"
  for: [what, evidence-1, notes]
- id: get-collection-id
  selector: "0x415b2e69a96318887de5259c1bdb0b237fb3b2e2"
  fn: getCollectionId(bytes32,bytes32,uint256)
  says: "the contract exposes the point-sum collection-ID function"
  for: [evidence-2, notes]
- id: get-position-id
  selector: "0x415b2e69a96318887de5259c1bdb0b237fb3b2e2"
  fn: getPositionId(address,bytes32)
  says: "the contract exposes the position-ID function that hashes collateral and collection ID"
  for: [evidence-2, notes]
- id: split
  selector: "0x415b2e69a96318887de5259c1bdb0b237fb3b2e2"
  fn: splitPosition(address,bytes32,bytes32,uint256[],uint256)
  says: "the contract exposes the position split function"
  for: [evidence-2, notes]
- id: merge
  selector: "0x415b2e69a96318887de5259c1bdb0b237fb3b2e2"
  fn: mergePositions(address,bytes32,bytes32,uint256[],uint256)
  says: "the contract exposes the position merge function"
  for: [evidence-2, notes]
- id: redeem
  selector: "0x415b2e69a96318887de5259c1bdb0b237fb3b2e2"
  fn: redeemPositions(address,bytes32,bytes32,uint256[])
  says: "the contract exposes the position redemption function"
  for: [evidence-2, notes]
- id: open-conditions
  call: "0x415b2e69a96318887de5259c1bdb0b237fb3b2e2"
  from: "0x0000000000000000000000000000000000001234"
  data: "0xd96ee754000000000000000000000000000000000000000000000000000000000000123478bb8c5ce7e1368011680bf69c028fbe4e3b2ddd25f09e6cec174cc323b134530000000000000000000000000000000000000000000000000000000000000002"
  is: "0x"
  says: "prepareCondition succeeds from an arbitrary account, so anyone can prepare a condition"
  for: [evidence-3, notes, justification]
- id: no-owner
  call: "0x415b2e69a96318887de5259c1bdb0b237fb3b2e2"
  fn: owner()(address)
  reverts: true
  says: "the contract has no owner function: nobody can change or pause it"
  for: [evidence-3, justification, action]
- id: nested-id
  call: "0x415b2e69a96318887de5259c1bdb0b237fb3b2e2"
  data: "0x856296f74ad84e9455a54b73698ceeb1445d5de7b998fd4a33c2f298813ffc6e5494841400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002"
  is: "0x0091e6078e0d8098dc624934a93c6d0a8d6ccf5181454fee5b65c2478b1ed1ea"
  says: "a nested collection ID matches an offline BN254 point sum of its two parts, so the code adds curve points"
  for: [what, evidence-1, notes]
- id: nested-id-swapped
  call: "0x415b2e69a96318887de5259c1bdb0b237fb3b2e2"
  data: "0x856296f706cef8ba56f6db235d4b2c581a722f9d7fe653f6e7dfa380802dda1784eea7ff00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0091e6078e0d8098dc624934a93c6d0a8d6ccf5181454fee5b65c2478b1ed1ea"
  says: "adding the same two parts in the other order gives the same ID: the ID is a sum, not a path"
  for: [what, evidence-1, notes]
- id: no-impl-slot
  storage: "0x415b2e69a96318887de5259c1bdb0b237fb3b2e2"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty: the address runs its own code, not a proxy's"
  for: [justification, action]
- id: no-admin-slot
  storage: "0x415b2e69a96318887de5259c1bdb0b237fb3b2e2"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: "the EIP-1967 admin slot is empty: no proxy admin"
  for: [justification, action]
- id: no-upgrade
  selector: "0x415b2e69a96318887de5259c1bdb0b237fb3b2e2"
  fn: upgradeTo(address)
  absent: true
  says: "the code has no upgradeTo function, so the ID scheme cannot be replaced in place"
  for: [justification, action]
sources:
- who: "skylenet:T-01a27b6e-b17b-771d-9f67-589638c8d5bb"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Nested getCollectionId calls in both orders equal an offline BN254 point sum; CTF selectors present; open prepareCondition; no owner, empty 1967 slots, no upgradeTo."
  claims: "c2344ef43b7515014588a9ac8aebcd167e9dc88f006be64f4403ef30fe2b0dbf"
related: [conditionaltokens-c59b0e4d-point-sum-collection-ids, conditionaltokens-7a2e8c2e-point-sum-collection-ids, conditionaltokens-51949a17-point-sum-collection-ids, conditionaltokens-e915126e-point-sum-collection-ids]
---

## What happens

This contract implements the Conditional Tokens interface and names outcome positions by adding BN254 curve points. Anyone can prepare a condition. Whoever can take discrete logarithms on the curve can give two different positions one name and redeem a deposit twice.

## Evidence

- Its [code](https://etherscan.io/address/0x415b2e69a96318887de5259c1bdb0b237fb3b2e2#code) holds the BN254 field prime and its `getCollectionId` returns the same point sum as Gnosis's Conditional Tokens.
- Its [`getPositionId`, `splitPosition`, `mergePositions` and `redeemPositions`](https://etherscan.io/address/0x415b2e69a96318887de5259c1bdb0b237fb3b2e2#code) selectors match Conditional Tokens' interface.
- [`prepareCondition`](https://etherscan.io/address/0x415b2e69a96318887de5259c1bdb0b237fb3b2e2#code) succeeds from an arbitrary account, and the contract has no owner function.

## Reviewer notes

### Mechanism

Unverified code, read from its runtime bytecode. `getCollectionId` (selector 0x856296f7) returns the same BN254 point sum as Gnosis's Conditional Tokens for condition 1 and index set 1, and the code holds the BN254 field prime and the four-word encode before the `ecAdd` staticcall to address 6. Its selectors match Conditional Tokens' position, split, merge and redeem functions. `prepareCondition` succeeds from an arbitrary account, so an attacker can prepare the conditions it needs and choose their oracles. A position token depends only on the collateral and the point-sum collection ID, so two nesting paths with equal sums share one ERC-1155 token; with the discrete logarithms of many hashed points, two prepared chains with equal sums split one deposit into a shared token and redeem it along both paths out of the pooled collateral.

### Checks

- Bytecode at block 26,638,000: 15,103 bytes; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone; no DELEGATECALL opcode and no upgrade selector; owner() and admin() no answer; value $0.
- `getCollectionId`, `getPositionId`, `splitPosition`, `mergePositions` and `redeemPositions` selectors are present; `prepareCondition` succeeds from an arbitrary account.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26638000; mechanism read from the runtime bytecode; same mechanism and rating as the Gnosis deployment.
- 2026-12-15: confirmed at block 26,638,000 by a second reader: nested collection IDs in both orders match an offline BN254 point sum; EIP-1967 slots and upgradeTo checked absent; whose left empty ($0, no source).
