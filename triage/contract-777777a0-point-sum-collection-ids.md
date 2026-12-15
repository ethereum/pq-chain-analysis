---
id: contract-777777a0-point-sum-collection-ids
format: 2
title: Predict.finance positions can share one ID once BN254 logs fall
status: candidate
severity: MEDIUM
justification: Colliding IDs redeem collateral twice; only owner-allowed oracles make conditions, so the owner's key decides.
category: classical-exposure
pattern: PQ-30
study:
as_of: 2026-12-15
block: 26638000
contract:
  address: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  name:
  project: predict-finance
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x777777a0699a86556e74bb97c2f5e68256245e1d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6b242f724b57efde6a4a658e63fb2bd435cb2535"
value:
  usd: 45
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep the oracle allowlist to trusted contracts, move the owner to a post-quantum account, and plan a hash-ID successor.
evidence_level: bytecode
checks:
- id: curve-prime
  bytecode: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  has: "30644e72e131a029b85045b68181585d97816a916871ca8d3c208c16d87cfd47"
  says: "the code holds the BN254 field prime, so its arithmetic is on that curve"
  for: [what, evidence-1]
- id: collection-id
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  data: "0x856296f7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  is: "0x4ad84e9455a54b73698ceeb1445d5de7b998fd4a33c2f298813ffc6e54948414"
  says: "getCollectionId of condition 1, index set 1 returns the same BN254 point sum as Gnosis's Conditional Tokens"
  for: [what, evidence-1, notes]
- id: position-id
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  data: "0x9fa2ecaa00000000000000000000000000000000000000000000000000000000000012344ad84e9455a54b73698ceeb1445d5de7b998fd4a33c2f298813ffc6e549484140000000000000000000000000000000000000000000000000000000000000000"
  is: "0x8ccf9f3715ef64c9898b7cf1e58e946272e1cb1b650c9e6f8e454e4c27c70050"
  says: "getPositionId hashes only the collateral, collection ID and offset, so one point sum names one token"
  for: [what, evidence-2, notes]
- id: payout-event
  bytecode: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  has: "0a08cb211912764bd7bca959fb0795e1fdf98de2cb5240a733a34c4c692f1a88"
  says: "the code holds the PayoutRedemption event topic, so it emits collateral payout events"
  for: [what, evidence-2, notes]
- id: payout-selector
  bytecode: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  has: "6327e1c9d3"
  says: "the code has selector 0x27e1c9d3, the function whose body emits PayoutRedemption"
  for: [what, evidence-2, notes]
- id: erc20-transfer
  bytecode: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  has: "a9059cbb"
  says: "the code holds the ERC-20 transfer selector used to pay collateral out"
  for: [what, evidence-2, notes]
- id: report-payouts
  selector: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: reportPayouts(bytes32,uint256[])
  says: "the contract exposes reportPayouts, through which an oracle records payouts"
  for: [evidence-2, notes]
- id: name
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: name()(string)
  is: "Predict.finance Conditional Token"
  says: "the token names Predict.finance, so the team to act is Predict.finance"
  for: [project, notes]
- id: owner
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: owner()(address)
  is: "0x6b242f724b57efde6a4a658e63fb2bd435cb2535"
  says: "the owner that controls the allowlist is 0x6b242f724b57efde6a4a658e63fb2bd435cb2535"
  for: [justification, action, admin, notes]
- id: allowed-oracle
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  data: "0x18ad07950000000000000000000000002df051ed11e6545e4dde6e91aeb8c88088349168"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the allowlist getter returns 1 for oracle 0x2df051ed11e6545e4dde6e91aeb8c88088349168"
  for: [evidence-3, notes]
- id: random-not-allowed
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  data: "0x18ad07950000000000000000000000000000000000000000000000000000000000001234"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the allowlist getter returns 0 for an arbitrary account"
  for: [evidence-3, notes]
- id: create-gated
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  from: "0x0000000000000000000000000000000000001234"
  data: "0x32e8d519000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x82b42900"
  says: "condition creation from an arbitrary account reverts with Unauthorized (0x82b42900)"
  for: [evidence-3, notes, justification]
- id: setter-owner-only
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  from: "0x0000000000000000000000000000000000001234"
  data: "0x3b0086e600000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000001"
  reverts_with: "Ownable: caller is not the owner"
  says: "only the owner can change the oracle allowlist through selector 0x3b0086e6"
  for: [evidence-3, action, justification]
- id: owner-live
  nonce: "0x6b242f724b57efde6a4a658e63fb2bd435cb2535"
  min: 1
  says: "the owner account has sent transactions and is presumed live"
  for: [justification, notes]
- id: no-proxy
  storage: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: "the EIP-1967 implementation slot is empty"
  for: [action, notes]
- id: nested-id
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  data: "0x856296f74ad84e9455a54b73698ceeb1445d5de7b998fd4a33c2f298813ffc6e5494841400000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002"
  is: "0x0091e6078e0d8098dc624934a93c6d0a8d6ccf5181454fee5b65c2478b1ed1ea"
  says: "a nested collection ID matches an offline BN254 point sum of its two parts, so the code adds curve points"
  for: [what, evidence-1, notes]
- id: nested-id-swapped
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  data: "0x856296f706cef8ba56f6db235d4b2c581a722f9d7fe653f6e7dfa380802dda1784eea7ff00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  is: "0x0091e6078e0d8098dc624934a93c6d0a8d6ccf5181454fee5b65c2478b1ed1ea"
  says: "adding the same two parts in the other order gives the same ID: the ID is a sum, not a path"
  for: [what, evidence-1, notes]
- id: weth-held
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: balanceOf(address)(uint256)
  args: ["0x777777a0699a86556e74bb97c2f5e68256245e1d"]
  is: "30000000000000000"
  says: "the contract holds WETH at the block"
  for: [what, notes]
- id: usdc-held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x777777a0699a86556e74bb97c2f5e68256245e1d"]
  is: "3000000"
  says: "the contract holds USDC at the block"
  for: [what, notes]
- id: owner-weth-in
  logs: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000006b242f724b57efde6a4a658e63fb2bd435cb2535", "0x000000000000000000000000777777a0699a86556e74bb97c2f5e68256245e1d"]
  from: 20655707
  to: 20655713
  count: 3
  says: "in blocks 20,655,707 to 20,655,713 the owner sent WETH to the contract three times"
  for: [notes]
- id: owner-usdc-in
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000006b242f724b57efde6a4a658e63fb2bd435cb2535", "0x000000000000000000000000777777a0699a86556e74bb97c2f5e68256245e1d"]
  from: 20655707
  to: 20655713
  count: 3
  says: "in the same blocks the owner sent USDC to the contract three times"
  for: [notes]
sources:
- who: "skylenet:T-01a27b6e-b17b-771d-9f67-589638c8d5bb"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews: []
related: [predictfinanceconditionaltoken-77777777-point-sum-collection-ids]
---

## What happens

This Conditional Tokens contract holds WETH and USDC and names outcome positions by adding BN254 points. Whoever takes discrete logarithms and controls conditions can give two positions one name and redeem a deposit twice. Only owner-allowed oracles create conditions.

## Evidence

- Its [code](https://etherscan.io/address/0x777777a0699a86556e74bb97c2f5e68256245e1d#code) holds the BN254 field prime, and `getCollectionId` returns the same point sum as Gnosis's Conditional Tokens.
- [`getPositionId`](https://etherscan.io/address/0x777777a0699a86556e74bb97c2f5e68256245e1d#code) returns the hash of only the collateral, collection ID and offset, and the code contains the `PayoutRedemption` event and ERC-20 transfer selector.
- Only an [owner-allowed oracle](https://etherscan.io/address/0x777777a0699a86556e74bb97c2f5e68256245e1d#code) may create conditions: the allowlist getter returns 1 for one oracle and 0 for an arbitrary account, a random caller's create call reverts, and the setter is owner-only.

## Reviewer notes

### Mechanism

Unverified code, read from its runtime bytecode. `getCollectionId` (selector 0x856296f7) returns the same BN254 point sum as Gnosis's Conditional Tokens for condition 1 and index set 1, and the code holds the BN254 field prime. `getPositionId` (selector 0x9fa2ecaa) returns `keccak256(abi.encodePacked(collateralToken, collectionId, decimalOffset))`, so the ERC-1155 token depends only on the collateral and the point-sum collection ID. Selector 0x27e1c9d3 enters internal code that emits event topic 0x0a08cb21... (`PayoutRedemption`) and encodes ERC-20 `transfer(address,uint256)` to pay collateral to the caller. Condition creation (selector 0x32e8d519) checks slot 7 for `msg.sender` and reverts with `Unauthorized` (0x82b42900) otherwise; the owner sets the allowlist through 0x3b0086e6 (onlyOwner). With discrete logarithms of many hashed points, two chains of conditions an attacker gets an allowed oracle to prepare with equal point sums mint one token; redeeming along both paths pays twice from the shared collateral. Rated MEDIUM: only the owner and its allowed oracles can prepare conditions, so moving their accounts to post-quantum keys stops the attack; the ID scheme cannot change (no proxy).

### Checks

- Bytecode at block 26,638,000: 22,995 bytes; EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone; no DELEGATECALL opcode and no upgrade selector; owner() is 0x6b242f724b57efde6a4a658e63fb2bd435cb2535; value $45 in priced tokens.
- `getCollectionId` returns 0x4ad84e9455a54b73698ceeb1445d5de7b998fd4a33c2f298813ffc6e54948414; `getPositionId` returns 0x8ccf9f3715ef64c9898b7cf1e58e946272e1cb1b650c9e6f8e454e4c27c70050 for collateral 0x...1234, collection ID 0x4ad84e..., offset 0; name() returns "Predict.finance Conditional Token".
- Allowlist getter 0x18ad0795 returns 1 for 0x2df051ed11e6545e4dde6e91aeb8c88088349168 and 0 for 0x...1234; condition creation 0x32e8d519 from 0x...1234 reverts 0x82b42900; setter 0x3b0086e6 from 0x...1234 reverts "Ownable: caller is not the owner"; owner nonce at the block is at least 1.
- Disassembly: 0x27e1c9d3 calls internal code that emits PayoutRedemption topic 0x0a08cb211912764bd7bca959fb0795e1fdf98de2cb5240a733a34c4c692f1a88 and encodes ERC-20 transfer(address,uint256) (0xa9059cbb); bytecode holds both constants.
- Nested IDs in both orders equal an offline BN254 point sum. Holds 0.03 WETH and 3 USDC; the owner sent three of each in blocks 20,655,707-20,655,713.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26638000; mechanism read from the runtime bytecode; same point-sum ID scheme as Predict.finance's carded deployment (related).
- 2026-12-15: second reader added nested-ID, balance and deposit checks; whose emptied, open question.

### Questions

- whose: is all it holds the owner's own (operator)? Checks cover only the owner's deposits in blocks 20,655,707-20,655,713.
