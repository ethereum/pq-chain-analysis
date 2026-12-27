---
id: conditionaltokens-7a2e8c2e-point-sum-collection-ids
format: 2
title: Market collateral can be redeemed twice once BN254 discrete logs fall
status: confirmed
severity: CRITICAL
justification: Pooled collateral pays twice once discrete logs fall; immutable, no admin, and holders cannot all move.
category: classical-exposure
pattern: PQ-30
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x7a2e8c2e5f161d4d9a08b139063688ab12a34bcd"
  name: "ConditionalTokens"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7a2e8c2e5f161d4d9a08b139063688ab12a34bcd#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Tell holders to redeem and move to a contract whose collection IDs are plain hashes; this one has no admin to change it.
evidence_level: source
checks:
- id: hash-to-point
  source: "0x7a2e8c2e5f161d4d9a08b139063688ab12a34bcd"
  file: CTHelpers.sol
  line: 393
  has: "uint x1 = uint(keccak256(abi.encodePacked(conditionId, indexSet)));"
  says: "an outcome collection starts from a hash of the condition and the index set, taken as an x coordinate on the curve"
  for: [what, evidence-1]
- id: curve-prime
  source: "0x7a2e8c2e5f161d4d9a08b139063688ab12a34bcd"
  file: CTHelpers.sol
  line: 14
  has: "uint constant P = 21888242871839275222246405745257275088696311157297823662689037894645226208583;"
  says: "the curve is BN254: its field prime"
  for: [what, evidence-1]
- id: point-sum
  source: "0x7a2e8c2e5f161d4d9a08b139063688ab12a34bcd"
  file: CTHelpers.sol
  line: 415
  has: "(bool success, bytes memory ret) = address(6).staticcall(abi.encode(x1, y1, x2, y2));"
  says: "a nested collection's ID is the parent's point plus the new point, added by the ecAdd precompile"
  for: [what, evidence-1, notes]
- id: position-id
  source: "0x7a2e8c2e5f161d4d9a08b139063688ab12a34bcd"
  file: CTHelpers.sol
  line: 430
  has: "return uint(keccak256(abi.encodePacked(collateralToken, collectionId)));"
  says: "the ERC-1155 token of a position depends only on the collateral and the collection ID, not on the path that built it"
  for: [what, evidence-2, notes]
- id: open-conditions
  source: "0x7a2e8c2e5f161d4d9a08b139063688ab12a34bcd"
  file: ConditionalTokens.sol
  line: 65
  has: "function prepareCondition(address oracle, bytes32 questionId, uint outcomeSlotCount) external {"
  says: "anyone can prepare a condition and name itself its oracle, so an attacker chooses the parts it adds"
  for: [evidence-3, notes, justification]
- id: deposit
  source: "0x7a2e8c2e5f161d4d9a08b139063688ab12a34bcd"
  file: ConditionalTokens.sol
  line: 135
  has: "require(collateralToken.transferFrom(msg.sender, address(this), amount), \"could not receive collateral tokens\");"
  says: "splitting from collateral takes the deposit into this contract, which holds every market's collateral together"
  for: [what, notes]
- id: payout
  source: "0x7a2e8c2e5f161d4d9a08b139063688ab12a34bcd"
  file: ConditionalTokens.sol
  line: 249
  has: "require(collateralToken.transfer(msg.sender, totalPayout), \"could not transfer payout to message sender\");"
  says: "redeeming pays out of the contract's own collateral balance"
  for: [what, evidence-2, justification]
- id: no-owner
  call: "0x7a2e8c2e5f161d4d9a08b139063688ab12a34bcd"
  fn: owner()(address)
  reverts: true
  says: "the contract has no owner function: nobody can change or pause it"
  for: [justification, action]
- id: f4-in-metadata
  bytecode: "0x7a2e8c2e5f161d4d9a08b139063688ab12a34bcd"
  has: "a165627a7a72305820b099f463ce369512efdb31408a20ae02e7bd30f77ce542a08400a1bfdb336db50029"
  says: "the code's only 0xf4 byte sits in the compiler's metadata hash at its end, not in the code: no DELEGATECALL"
  for: [upgradeable, notes]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: getCollectionId adds BN254 points with ecAdd, getPositionId hashes only collateral and ID; the f4 byte sits in metadata, no DELEGATECALL, no owner."
  claims: "ab1e14608ebc38be5af2febc7b10eee5cb65c928045fc7fe6a30ba1bea4182b5"
- who: "skylenet:T-01a2af0a-3cab-714c-83e1-be8b29d84128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getCollectionId hashes and adds BN254 points, getPositionId hashes only collateral and ID, the metadata byte is no DELEGATECALL, and the contract holds $0 with no owner."
  claims: "ab1e14608ebc38be5af2febc7b10eee5cb65c928045fc7fe6a30ba1bea4182b5"
related: [conditionaltokens-c59b0e4d-point-sum-collection-ids]
---

## What happens

This contract holds the collateral of every prediction market built on it. It names each outcome position by adding BN254 curve points. Whoever can take discrete logarithms on that curve can give two different positions one name and redeem a single deposit twice, out of everyone's collateral.

## Evidence

- [Lines 393 and 415 of its helper library](https://etherscan.io/address/0x7a2e8c2e5f161d4d9a08b139063688ab12a34bcd#code) hash each outcome to a BN254 point and add it to the parent's point with the `ecAdd` precompile.
- [Line 430](https://etherscan.io/address/0x7a2e8c2e5f161d4d9a08b139063688ab12a34bcd#code) makes the token depend only on that sum, and redemptions are paid from the contract's own collateral.
- [`prepareCondition`](https://etherscan.io/address/0x7a2e8c2e5f161d4d9a08b139063688ab12a34bcd#code) is open to anyone, who becomes that condition's oracle.

## Reviewer notes

### Mechanism

Same code as Gnosis's mainnet Conditional Tokens (the related entry), deployed separately. `getCollectionId` maps `keccak256(conditionId, indexSet)` to a BN254 point and adds the parent collection's point with `ecAdd`; `getPositionId` hashes only the collateral and the resulting ID, so two nesting paths with equal point sums mint the same ERC-1155 token. With the discrete logarithms of many hashed points, a k-list search finds two chains of conditions the attacker prepares itself (it is their oracle) whose sums are equal; it splits one deposit down the first chain and redeems the shared token along the second, paid from the pooled collateral.

### Checks

- Source lines above, from the verified source (Sourcify/Etherscan, `CTHelpers.sol` and `ConditionalTokens.sol`).
- eth_getCode at block 26,588,000: 16,005 bytes; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone. The scaffold saw a DELEGATECALL byte: it is inside the metadata hash at the end of the code (check `f4-in-metadata`), and the source has no `delegatecall`.
- owner() and admin() at the block: no answer. Value at the block: $0 in priced tokens.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000; judgment written from the verified source; same mechanism and rating as the Gnosis deployment; upgradeable set to no (metadata byte, check `f4-in-metadata`).
