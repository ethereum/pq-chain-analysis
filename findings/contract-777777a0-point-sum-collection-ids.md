---
id: contract-777777a0-point-sum-collection-ids
format: 2
title: Predict.finance positions can share one ID once BN254 logs fall
status: confirmed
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
  whose: operator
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
  for: [what, notes, whose]
- id: usdc-held
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0x777777a0699a86556e74bb97c2f5e68256245e1d"]
  is: "3000000"
  says: "the contract holds USDC at the block"
  for: [what, notes, whose]
- id: owner-weth-in
  logs: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000006b242f724b57efde6a4a658e63fb2bd435cb2535", "0x000000000000000000000000777777a0699a86556e74bb97c2f5e68256245e1d"]
  from: 20655707
  to: 20655713
  count: 3
  says: "in blocks 20,655,707 to 20,655,713 the owner sent WETH to the contract three times"
  for: [notes, whose]
- id: owner-usdc-in
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000006b242f724b57efde6a4a658e63fb2bd435cb2535", "0x000000000000000000000000777777a0699a86556e74bb97c2f5e68256245e1d"]
  from: 20655707
  to: 20655713
  count: 3
  says: "in the same blocks the owner sent USDC to the contract three times"
  for: [notes, whose]
- id: dep-1
  tx: "0x262e2faf8e02a275ee77d2d4eec164489af7de0e9e805313cdfe9fe6b7f84df2"
  to: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  ok: true
  says: "the owner's split in block 20,655,707 succeeded, depositing 0.01 WETH"
  for: [whose]
- id: dep-2
  tx: "0x0d179a578aa2669aab35bbef4df279bb53d80a87a777a2dc1e8cf74d006f957f"
  to: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  ok: true
  says: "the owner's split in block 20,655,708 succeeded, depositing 0.01 WETH"
  for: [whose]
- id: dep-3
  tx: "0xbab7dd59849e270d4336cee704085ed6ac09f5bd6263236d8819f36d9e9ab36a"
  to: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  ok: true
  says: "the owner's split in block 20,655,709 succeeded, depositing 0.01 WETH"
  for: [whose]
- id: dep-4
  tx: "0x0ac223ae51e1ef60a057b5522e358a0596f021f8e7aa1ae11f3ef7fc91d232ba"
  to: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  ok: true
  says: "the owner's split in block 20,655,710 succeeded, depositing 1 USDC"
  for: [whose]
- id: dep-5
  tx: "0xdb2d29c22ce633a729d1bb74285bb4bd2217dcf86b1a87e8ea91f5692f0718ad"
  to: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  ok: true
  says: "the owner's split in block 20,655,712 succeeded, depositing 1 USDC"
  for: [whose]
- id: dep-6
  tx: "0x1ec063fb4e1b6d6a0c6b1e66adbc7f3a874c16fbc35951a038a338f771849b19"
  to: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  ok: true
  says: "the owner's split in block 20,655,713 succeeded, depositing 1 USDC"
  for: [whose]
- id: mints
  logs: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  topic: "0xc3d58168c5ae7397731d063d5bbf3d657854427343f4c083240f7aacaa2d0f62"
  topics: ["0x0000000000000000000000006b242f724b57efde6a4a658e63fb2bd435cb2535", "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000006b242f724b57efde6a4a658e63fb2bd435cb2535"]
  from: 20655707
  to: 20655713
  count: 12
  says: "the owner's six splits minted twelve positions, all to the owner"
  for: [whose]
- id: pos-1
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: balanceOf(address,uint256)(uint256)
  args: ["0x6b242f724b57efde6a4a658e63fb2bd435cb2535", "13924398453536000003178245136376016842652085147328502453221817133566076068292"]
  is: "1"
  says: "the owner still holds position 1 of the twelve"
  for: [whose]
- id: sup-1
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: totalSupply(uint256)(uint256)
  args: ["13924398453536000003178245136376016842652085147328502453221817133566076068292"]
  is: "1"
  says: "nobody else holds position 1"
  for: [whose]
- id: pos-2
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: balanceOf(address,uint256)(uint256)
  args: ["0x6b242f724b57efde6a4a658e63fb2bd435cb2535", "42796813147850942160173273481828750761308273028701519139973523715732074738568"]
  is: "1"
  says: "the owner still holds position 2 of the twelve"
  for: [whose]
- id: sup-2
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: totalSupply(uint256)(uint256)
  args: ["42796813147850942160173273481828750761308273028701519139973523715732074738568"]
  is: "1"
  says: "nobody else holds position 2"
  for: [whose]
- id: pos-3
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: balanceOf(address,uint256)(uint256)
  args: ["0x6b242f724b57efde6a4a658e63fb2bd435cb2535", "57135734033396815823736519788121203551404548413513891776894222020886487808643"]
  is: "1"
  says: "the owner still holds position 3 of the twelve"
  for: [whose]
- id: sup-3
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: totalSupply(uint256)(uint256)
  args: ["57135734033396815823736519788121203551404548413513891776894222020886487808643"]
  is: "1"
  says: "nobody else holds position 3"
  for: [whose]
- id: pos-4
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: balanceOf(address,uint256)(uint256)
  args: ["0x6b242f724b57efde6a4a658e63fb2bd435cb2535", "70764860092367464646038266109517540147810128117995335661462761559080849920865"]
  is: "1"
  says: "the owner still holds position 4 of the twelve"
  for: [whose]
- id: sup-4
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: totalSupply(uint256)(uint256)
  args: ["70764860092367464646038266109517540147810128117995335661462761559080849920865"]
  is: "1"
  says: "nobody else holds position 4"
  for: [whose]
- id: pos-5
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: balanceOf(address,uint256)(uint256)
  args: ["0x6b242f724b57efde6a4a658e63fb2bd435cb2535", "38705061789940698349134983955906206294924463501919914141390474739478392928116"]
  is: "1"
  says: "the owner still holds position 5 of the twelve"
  for: [whose]
- id: sup-5
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: totalSupply(uint256)(uint256)
  args: ["38705061789940698349134983955906206294924463501919914141390474739478392928116"]
  is: "1"
  says: "nobody else holds position 5"
  for: [whose]
- id: pos-6
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: balanceOf(address,uint256)(uint256)
  args: ["0x6b242f724b57efde6a4a658e63fb2bd435cb2535", "39508131857831903468605695350912284268065035027446152680421007853292223552327"]
  is: "1"
  says: "the owner still holds position 6 of the twelve"
  for: [whose]
- id: sup-6
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: totalSupply(uint256)(uint256)
  args: ["39508131857831903468605695350912284268065035027446152680421007853292223552327"]
  is: "1"
  says: "nobody else holds position 6"
  for: [whose]
- id: pos-7
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: balanceOf(address,uint256)(uint256)
  args: ["0x6b242f724b57efde6a4a658e63fb2bd435cb2535", "114221765919525667232955226602436601442475412650360798485034475136253033717561"]
  is: "1"
  says: "the owner still holds position 7 of the twelve"
  for: [whose]
- id: sup-7
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: totalSupply(uint256)(uint256)
  args: ["114221765919525667232955226602436601442475412650360798485034475136253033717561"]
  is: "1"
  says: "nobody else holds position 7"
  for: [whose]
- id: pos-8
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: balanceOf(address,uint256)(uint256)
  args: ["0x6b242f724b57efde6a4a658e63fb2bd435cb2535", "25724078416359071146145161369140326307226835670008857664295743605138144078284"]
  is: "1"
  says: "the owner still holds position 8 of the twelve"
  for: [whose]
- id: sup-8
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: totalSupply(uint256)(uint256)
  args: ["25724078416359071146145161369140326307226835670008857664295743605138144078284"]
  is: "1"
  says: "nobody else holds position 8"
  for: [whose]
- id: pos-9
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: balanceOf(address,uint256)(uint256)
  args: ["0x6b242f724b57efde6a4a658e63fb2bd435cb2535", "77444899158804323028180236203578283120049849584953698832697961500969000024956"]
  is: "1"
  says: "the owner still holds position 9 of the twelve"
  for: [whose]
- id: sup-9
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: totalSupply(uint256)(uint256)
  args: ["77444899158804323028180236203578283120049849584953698832697961500969000024956"]
  is: "1"
  says: "nobody else holds position 9"
  for: [whose]
- id: pos-10
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: balanceOf(address,uint256)(uint256)
  args: ["0x6b242f724b57efde6a4a658e63fb2bd435cb2535", "9754235160100716091473718935934605455309096030114587646956465138973167708348"]
  is: "1"
  says: "the owner still holds position 10 of the twelve"
  for: [whose]
- id: sup-10
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: totalSupply(uint256)(uint256)
  args: ["9754235160100716091473718935934605455309096030114587646956465138973167708348"]
  is: "1"
  says: "nobody else holds position 10"
  for: [whose]
- id: pos-11
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: balanceOf(address,uint256)(uint256)
  args: ["0x6b242f724b57efde6a4a658e63fb2bd435cb2535", "8190288280062501601637962365409721292783214905856836535553964115240764602567"]
  is: "1"
  says: "the owner still holds position 11 of the twelve"
  for: [whose]
- id: sup-11
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: totalSupply(uint256)(uint256)
  args: ["8190288280062501601637962365409721292783214905856836535553964115240764602567"]
  is: "1"
  says: "nobody else holds position 11"
  for: [whose]
- id: pos-12
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: balanceOf(address,uint256)(uint256)
  args: ["0x6b242f724b57efde6a4a658e63fb2bd435cb2535", "8611144689916395037458249445813279896856391456938378031469823922152706770822"]
  is: "1"
  says: "the owner still holds position 12 of the twelve"
  for: [whose]
- id: sup-12
  call: "0x777777a0699a86556e74bb97c2f5e68256245e1d"
  fn: totalSupply(uint256)(uint256)
  args: ["8611144689916395037458249445813279896856391456938378031469823922152706770822"]
  is: "1"
  says: "nobody else holds position 12"
  for: [whose]
sources:
- who: "skylenet:T-01a27b6e-b17b-771d-9f67-589638c8d5bb"
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Point-sum IDs: collection-id, nested-id(-swapped), position-id; oracle gate: create-gated, setter-owner-only; whose operator: owner deposits equal balances, owner holds all 12 positions"
  claims: "e44744b0b72ab0d8534a4368bf9e01af3df83c5b7d1982e552da444118cdefcd"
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

- Bytecode at block 26,638,000: 22,995 bytes; proxy slots empty; not a clone; no DELEGATECALL or upgrade selector; owner() is 0x6b242f72...; value $45 in priced tokens.
- `getCollectionId` returns 0x4ad84e9455a54b73698ceeb1445d5de7b998fd4a33c2f298813ffc6e54948414; `getPositionId` returns 0x8ccf9f37... for collateral 0x...1234, collection ID 0x4ad84e..., offset 0; name() returns "Predict.finance Conditional Token".
- Allowlist getter 0x18ad0795 returns 1 for 0x2df051ed11e6545e4dde6e91aeb8c88088349168 and 0 for 0x...1234; condition creation 0x32e8d519 from 0x...1234 reverts 0x82b42900; setter 0x3b0086e6 from 0x...1234 reverts "Ownable: caller is not the owner"; owner nonce at the block is at least 1.
- Disassembly: 0x27e1c9d3 calls internal code that emits PayoutRedemption (topic 0x0a08cb21...) and encodes ERC-20 transfer(address,uint256) (0xa9059cbb); bytecode holds both constants.
- Nested IDs in both orders equal an offline BN254 point sum.
- Whose: the owner's six splits (dep-, owner-weth-in, owner-usdc-in) put in 0.03 WETH and 3 USDC, exactly what it holds, and minted twelve positions the owner still holds alone (pos-, sup-): operator. A gateway scan over its life from creation (block 20,650,067) found no other WETH or USDC coming in; not a re-run check, to stay in the gate's budget.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26638000; mechanism read from the runtime bytecode; same point-sum ID scheme as Predict.finance's carded deployment (related).
- 2026-12-15: second reader added nested-ID, balance and deposit checks; whose emptied, open question.
- 2026-12-16: #3009 (parithosh:01a25a43-beea): full-life WETH and USDC inflows and the twelve positions read; whose operator.
