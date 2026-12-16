---
id: conditionaltokens-8233a82f-point-sum-collection-ids
format: 2
title: Market collateral can be redeemed twice once BN254 discrete logs fall
status: confirmed
severity: CRITICAL
justification: Pooled collateral pays twice once discrete logs fall; immutable, no admin, and holders cannot all move.
category: classical-exposure
pattern: PQ-30
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0x8233a82fa5515708d1ca9ece90821d213ec52e9d"
  name: "ConditionalTokens"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8233a82fa5515708d1ca9ece90821d213ec52e9d#code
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
  source: "0x8233a82fa5515708d1ca9ece90821d213ec52e9d"
  file: contracts/CTHelpers.sol
  line: 393
  has: "uint x1 = uint(keccak256(abi.encodePacked(conditionId, indexSet)));"
  says: "an outcome collection starts from a hash of the condition and the index set, taken as an x coordinate on the curve"
  for: [what, evidence-1]
- id: curve-prime
  source: "0x8233a82fa5515708d1ca9ece90821d213ec52e9d"
  file: contracts/CTHelpers.sol
  line: 14
  has: "uint constant P = 21888242871839275222246405745257275088696311157297823662689037894645226208583;"
  says: "the curve is BN254: its field prime"
  for: [what, evidence-1]
- id: point-sum
  source: "0x8233a82fa5515708d1ca9ece90821d213ec52e9d"
  file: contracts/CTHelpers.sol
  line: 415
  has: "(bool success, bytes memory ret) = address(6).staticcall(abi.encode(x1, y1, x2, y2));"
  says: "a nested collection's ID is the parent's point plus the new point, added by the ecAdd precompile"
  for: [what, evidence-1, notes]
- id: position-id
  source: "0x8233a82fa5515708d1ca9ece90821d213ec52e9d"
  file: contracts/CTHelpers.sol
  line: 430
  has: "return uint(keccak256(abi.encodePacked(collateralToken, collectionId)));"
  says: "the ERC-1155 token of a position depends only on the collateral and the collection ID, not on the path that built it"
  for: [what, evidence-2, notes]
- id: open-conditions
  source: "0x8233a82fa5515708d1ca9ece90821d213ec52e9d"
  file: contracts/ConditionalTokens.sol
  line: 65
  has: "function prepareCondition(address oracle, bytes32 questionId, uint outcomeSlotCount) external {"
  says: "anyone can prepare a condition and name itself its oracle, so an attacker chooses the parts it adds"
  for: [evidence-3, notes, justification]
- id: deposit
  source: "0x8233a82fa5515708d1ca9ece90821d213ec52e9d"
  file: contracts/ConditionalTokens.sol
  line: 135
  has: 'require(collateralToken.transferFrom(msg.sender, address(this), amount), "could not receive collateral tokens");'
  says: "splitting from collateral takes the deposit into this contract, which holds every market's collateral together"
  for: [what, notes, whose]
- id: payout
  source: "0x8233a82fa5515708d1ca9ece90821d213ec52e9d"
  file: contracts/ConditionalTokens.sol
  line: 249
  has: 'require(collateralToken.transfer(msg.sender, totalPayout), "could not transfer payout to message sender");'
  says: "redeeming pays out of the contract's own collateral balance"
  for: [what, evidence-2, justification, whose]
- id: no-owner
  call: "0x8233a82fa5515708d1ca9ece90821d213ec52e9d"
  fn: owner()(address)
  reverts: true
  says: "the contract has no owner function: nobody can change or pause it"
  for: [justification, action]
- id: no-impl-slot
  storage: "0x8233a82fa5515708d1ca9ece90821d213ec52e9d"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty: the address runs its own code, not a proxy's"
  for: [justification, action]
- id: no-admin-slot
  storage: "0x8233a82fa5515708d1ca9ece90821d213ec52e9d"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: "the EIP-1967 admin slot is empty: no proxy admin"
  for: [justification, action]
- id: no-upgrade
  selector: "0x8233a82fa5515708d1ca9ece90821d213ec52e9d"
  fn: upgradeTo(address)
  absent: true
  says: "the code has no upgradeTo function, so the ID scheme cannot be replaced in place"
  for: [justification, action]
- id: owl-held
  call: "0x1a5f9352af8af974bfc03399e3767df6370d82e4"
  fn: balanceOf(address)(uint256)
  args: ["0x8233a82fa5515708d1ca9ece90821d213ec52e9d"]
  is: "898571805311428078055"
  says: "the contract holds OWL, a token the price list does not cover, as market collateral"
  for: [what, whose, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Source shows hash-to-BN254, ecAdd sum and path-free position ids; open prepareCondition; no owner, empty 1967 slots, no upgradeTo; holds OWL collateral."
  claims: "a2f5fcd58ce8d0c74832096201baf150d52121a0005954fcb81c52cd1d5bfef7"
related: [conditionaltokens-c59b0e4d-point-sum-collection-ids]
---

## What happens

This contract pools the collateral of every market built on it, OWL among it. It names each outcome position by adding BN254 curve points. Whoever can take discrete logarithms on that curve can give two different positions one name and redeem a single deposit twice, out of everyone's collateral.

## Evidence

- [Lines 393 and 415 of its helper library](https://etherscan.io/address/0x8233a82fa5515708d1ca9ece90821d213ec52e9d#code) hash each outcome to a BN254 point and add it to the parent's point with the `ecAdd` precompile.
- [Line 430](https://etherscan.io/address/0x8233a82fa5515708d1ca9ece90821d213ec52e9d#code) makes the token depend only on that sum, and redemptions are paid from the contract's own collateral.
- [`prepareCondition`](https://etherscan.io/address/0x8233a82fa5515708d1ca9ece90821d213ec52e9d#code) is open to anyone, who becomes that condition's oracle.

## Reviewer notes

### Mechanism

Same code as Gnosis's mainnet Conditional Tokens (the related entry), deployed separately. `getCollectionId` maps `keccak256(conditionId, indexSet)` to a BN254 point and adds the parent collection's point with `ecAdd`; `getPositionId` hashes only the collateral and the resulting ID, so two nesting paths with equal point sums mint the same ERC-1155 token. With the discrete logarithms of many hashed points, a k-list search finds two chains of conditions the attacker prepares itself (it is their oracle) whose sums are equal; it splits one deposit down the first chain and redeems the shared token along the second, paid from the pooled collateral.

### Checks

- Source lines above, from the verified source (Blockscout, `contracts/CTHelpers.sol` and `contracts/ConditionalTokens.sol`).
- eth_getCode at block 26,638,000: 14,771 bytes; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone; no DELEGATECALL and no upgrade selector.
- owner() and admin() at the block: no answer. Value at the block: $0 in priced tokens.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26638000; judgment written from the verified source; same mechanism and rating as the Gnosis deployment.
- 2026-12-15: confirmed at block 26,638,000 by a second reader: EIP-1967 slots and upgradeTo checked absent for immutability, deposit and payout lines back whose, and an OWL balance check.
