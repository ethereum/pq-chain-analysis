---
id: contract-c0dbe066-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code can no longer place orders here
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a maker who moves its own account to real code; its ETH then leaves only by a 2,300-gas
  transfer.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  code: bytecode
  code_url: https://etherscan.io/address/0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6fef8825df5d0cf7b072e5036f5fdcbd4a22ef21'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: 'Withdraw ETH before moving an account to real code, unless the new code accepts a 2,300-gas transfer: withdraw
  sends that.'
evidence_level: executed
checks:
- id: fill-signed
  call: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  data: '0x0a19b14a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000002fc4908e8dd1a72d0f32fc143132e151e31fae5c0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000001c9c38000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001a642f0e3c3af545e7acbd38b07251b3990914f1000000000000000000000000000000000000000000000000000000000000001bebc3effa1761e708ba3514bff961554fdfe679ddcaaec7100b0d2219c7de6e1c0046ce0491c1562860795d4b0edd86bc2b71bb508f67fada4ca4914d96b2adf2000000000000000000000000000000000000000000000000000000e8d4a51000'
  from: '0x829de56984c3bd3c89d348afd3d71a990c8b5e99'
  override:
    '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3':
      stateDiff:
        '0x10bb5e2e40710ab593d75cfce0c5e277755c11aa4ff3ffc295d29cf2ae7bfc1a': '0x0000000000000000000000000000000000000000000000008ac7230489e80000'
  is: 0x
  says: 'a fill of an order the maker signed succeeds, sent by a taker that signs nothing (override: maker credited
    10 TEST)'
  for:
  - evidence-1
  - justification
  - what
- id: fill-wrong-sig
  call: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  data: '0x0a19b14a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000002fc4908e8dd1a72d0f32fc143132e151e31fae5c0000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000001c9c38000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001a642f0e3c3af545e7acbd38b07251b3990914f1000000000000000000000000000000000000000000000000000000000000001cebc3effa1761e708ba3514bff961554fdfe679ddcaaec7100b0d2219c7de6e1c0046ce0491c1562860795d4b0edd86bc2b71bb508f67fada4ca4914d96b2adf2000000000000000000000000000000000000000000000000000000e8d4a51000'
  from: '0x829de56984c3bd3c89d348afd3d71a990c8b5e99'
  override:
    '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3':
      stateDiff:
        '0x10bb5e2e40710ab593d75cfce0c5e277755c11aa4ff3ffc295d29cf2ae7bfc1a': '0x0000000000000000000000000000000000000000000000008ac7230489e80000'
  reverts: true
  says: the same fill with v flipped, so the signature recovers to another address, reverts
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  has: 20c13b0b
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: no-onchain-order
  selector: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  absent: true
  says: there is no function to post an order on chain
  for:
  - justification
  - what
- id: withdraw-eth
  call: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000000417bce6c800'
  from: '0x829de56984c3bd3c89d348afd3d71a990c8b5e99'
  is: 0x
  says: withdraw pays the fee account its 4.5e12 wei balance by direct call, with no signature
  for:
  - evidence-2
- id: withdraw-eth-2300
  call: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000000417bce6c800'
  from: '0x829de56984c3bd3c89d348afd3d71a990c8b5e99'
  override:
    '0x829de56984c3bd3c89d348afd3d71a990c8b5e99':
      code: '0x600160005500'
  reverts: true
  says: the same withdraw reverts when the receiver's code needs more than 2,300 gas (an SSTORE), so ETH leaves
    by a 2,300-gas transfer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw-token
  call: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  data: '0x9e281a980000000000000000000000002fc4908e8dd1a72d0f32fc143132e151e31fae5c0000000000000000000000000000000000000000000000056bc75e2d63100000'
  from: '0xf85c9300494be3759eadbe00d4708ac170da8548'
  is: 0x
  says: withdrawToken pays a depositor its 100 TEST by direct call, with no signature
  for:
  - evidence-2
- id: withdraw-token-code
  call: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  data: '0x9e281a980000000000000000000000002fc4908e8dd1a72d0f32fc143132e151e31fae5c0000000000000000000000000000000000000000000000056bc75e2d63100000'
  from: '0xf85c9300494be3759eadbe00d4708ac170da8548'
  override:
    '0xf85c9300494be3759eadbe00d4708ac170da8548':
      code: '0x600160005500'
  is: 0x
  says: withdrawToken still pays a depositor whose account has real code
  for:
  - what
- id: gas-forwarded
  bytecode: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  has: 61646e5a03f1
  says: the calls are made with all gas left minus 25,710 (PUSH2 0x646e GAS SUB CALL), not a fixed amount
  for:
  - notes
- id: held-test
  call: '0x2fc4908e8dd1a72d0f32fc143132e151e31fae5c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  is: '1200000000000000000000'
  says: the contract holds 1,200 TEST
  for:
  - notes
- id: test-symbol
  call: '0x2fc4908e8dd1a72d0f32fc143132e151e31fae5c'
  fn: symbol()(string)
  is: TEST
  says: the token's symbol is TEST
  for:
  - notes
- id: dep-f85c
  call: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x2fc4908e8dd1a72d0f32fc143132e151e31fae5c'
  - '0xf85c9300494be3759eadbe00d4708ac170da8548'
  is: '100000000000000000000'
  says: one depositor is credited 100 TEST
  for:
  - notes
- id: dep-62ac
  call: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x2fc4908e8dd1a72d0f32fc143132e151e31fae5c'
  - '0x62ac600e108d48e18de0edcf7889687088cf74fc'
  is: '1100000000000000000000'
  says: another depositor is credited 1,100 TEST
  for:
  - notes
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  is: '4500000000000'
  says: the contract holds 4.5e12 wei
  for:
  - notes
- id: fee-account
  call: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  fn: feeAccount()(address)
  is: '0x829de56984c3bd3c89d348afd3d71a990c8b5e99'
  says: the fee account is 0x829d...5e99
  for:
  - notes
- id: dep-fee
  call: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x829de56984c3bd3c89d348afd3d71a990c8b5e99'
  is: '4500000000000'
  says: the fee account is credited the 4.5e12 wei the contract holds
  for:
  - notes
- id: owner
  call: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  fn: owner()(address)
  is: '0x6fef8825df5d0cf7b072e5036f5fdcbd4a22ef21'
  says: the owner
  for:
  - notes
- id: owner-eoa
  code: '0x6fef8825df5d0cf7b072e5036f5fdcbd4a22ef21'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: no-pause
  selector: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  fn: pause()
  absent: true
  says: no pause function
  for:
  - notes
- id: no-deprecate
  selector: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  fn: deprecate(bool,address)
  absent: true
  says: no deprecate function
  for:
  - notes
- id: tracker-zero
  call: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  fn: tradeTracker()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no trade tracker is called
  for:
  - notes
- id: stipend-call
  bytecode: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  has: 6108fc0290839051600060405180830381858888f1
  says: 'the ETH payment is a CALL with gas 2,300 times iszero(value): a transfer'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw-eth-ok-cheap-code
  call: '0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000000417bce6c800'
  from: '0x829de56984c3bd3c89d348afd3d71a990c8b5e99'
  override:
    '0x829de56984c3bd3c89d348afd3d71a990c8b5e99':
      code: '0x00'
  is: 0x
  says: withdraw pays an account whose code accepts 2,300 gas
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c0dbe066, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: PQ-21, not PQ-19: no function places an order on chain, so a maker has no direct call
    for the act it loses; ''taking orders'' is the taker''s act (as WeiDex and Ethen were filed).; impact: funds-locked,
    not liveness: a migrated maker''s only ETH exit is withdraw''s 2,300-gas transfer, which reverts to code needing
    more; What happens should say ETH locks unless the new code accepts a 2,300-gas transfer.; justification and
    what-3: ''withdrawing stays open'' holds for tokens only, not ETH, for an (the card was edited after this answer)'
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to entry-by-own-signature-only, PQ-21 INFORMATIONAL, after the refuter''s objections: no on-chain
    order path, and a migrated maker''s ETH leaves only by a 2,300-gas transfer (funds-locked).'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade fills only an order its maker signed (fill-signed passes, fill-wrong-sig reverts at the block), no order() or ERC-1271 path; withdraw pays ETH by a 2,300-gas CALL"
  claims: "73a71bf8671b7773e696ab1ffdb833ecb19830872821cf25715fd517f8618ed6"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the fee account sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; the taker of a signed order calls the maker's wallet first, whose code vouches for the order signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the fee account sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "73a71bf8671b7773e696ab1ffdb833ecb19830872821cf25715fd517f8618ed6"
related: []
---

## What happens

This exchange fills an order only if its maker signed it with ECDSA; nothing places one on chain. A maker whose account takes real code can no longer place orders; an EIP-7702 delegation still works. Tokens leave by withdrawToken; ETH by a 2,300-gas transfer, locked unless the new code accepts one.

## Evidence

- [trade](https://etherscan.io/address/0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3#code) fills a simulated order signed by its maker and reverts when the signature recovers to another address.
- [withdraw and withdrawToken](https://etherscan.io/address/0xc0dbe0666070f18e4ecfbed7bb2cfeefa4857ce3#code) pay the caller its own balance with no signature; ETH goes by a 2,300-gas transfer.

## Reviewer notes

### Mechanism

Unverified code; judged from its bytecode and from simulated calls at the block. trade recovers the order hash with the eth_sign prefix and needs the recovered address to equal the maker argument: a fill signed by a fresh key succeeds with only its TEST balance credited by override, and the same fill with a wrong v reverts. The taker is the caller and signs nothing. No function posts an order on chain, and no ERC-1271 selector is in the code, so a maker with real code cannot place an order at all. withdraw pays ETH by a CALL with the 2,300-gas stipend and reverts on failure: it pays the fee account when its code is cheap and reverts once that code writes storage. withdrawToken pays the caller its tokens, also when it has code. The contract holds 1,200 TEST, credited 100 and 1,100 to two depositors, and 4.5e12 wei credited to the fee account. The owner has no code; the code has no pause or deprecate function; the trade tracker is unset.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the three calls of this shape pass all gas left minus 25,710.
- Ruled out: an ERC-1271 path for makers with code: neither the final nor the legacy selector is in the code.
- Ruled out: a direct path for the maker: no on-chain order function, so this is an entry notice rather than a lost shortcut.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
