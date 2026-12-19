---
id: contract-f802f5ef-rotate-signer-before-migrating
format: 2
title: WETH options vault must rotate its validator key before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Rounds stop opening once the validator's account takes real code; the owner can set a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  code: bytecode
  code_url: https://etherscan.io/address/0xf802f5ef19a0033c297a26649f2eb54e416a989c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1985
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new validator key with setValidator before the validator account moves to real code.
evidence_level: bytecode
checks:
- id: compare
  bytecode: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  has: 146119b35760405162461bcd60e51b815260206004820152601660248201527515985b1a59185d1bdc8810da1958dac811985a5b1959
  says: the recovered signer must equal the stored value, else the call reverts with 'Validator Check Failed'
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  has: 600b54604080516000815260208101
  says: the signed open path loads the validator from storage slot 11 next to the prefixed-hash ecrecover
  for:
  - evidence-1
  - what
- id: maker
  bytecode: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  has: 5b6009546000906001600160a01b031633146114a857
  says: the round-opening function first requires the caller to be the stored maker
  for:
  - what
- id: notmaker
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  data: '0x95ed1d27000000000000000000000000000000000000000000000000000000746a528800000000000000000000000000000000000000000000000000016345785d8a00000000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: NotDesignatedMaker
  says: another caller cannot open a round
  for:
  - what
- id: validator
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  fn: VALIDATOR()(address)
  args: []
  is: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  says: the validator key at the block
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  fn: OWNER()(address)
  args: []
  is: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  says: the owner is the same account as the validator
  for:
  - evidence-2
  - what
  - whose
- id: nocode
  code: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  is: empty
  says: the validator and owner account has no code at the block
  for:
  - evidence-2
  - what
- id: nonce
  nonce: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  min: 9000
  says: the validator and owner account has sent thousands of transactions
  for:
  - notes
- id: setter
  bytecode: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  has: 5b600a546001600160a01b0316331461096c5760405162461bcd60e51b81526004016108fb90613187565b600b80546001600160a01b0319166001600160a01b039290921691909117905556
  says: setValidator requires the caller to be the owner (slot 10) and writes the new key to the validator slot
    11
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setterok
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  data: '0x1327d3d8000000000000000000000000b8dd07ef9ed7090cce388d9d2772b1291265e72f'
  from: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  is: 0x
  says: the owner can call setValidator at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setterothers
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  data: '0x1327d3d8000000000000000000000000b8dd07ef9ed7090cce388d9d2772b1291265e72f'
  from: '0xb8dd07ef9ed7090cce388d9d2772b1291265e72f'
  reverts_with: Not Owner
  says: other callers are refused
  for:
  - evidence-2
  - what
- id: expiry
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  fn: expiry()(uint256)
  args: []
  is: '1633680000'
  says: the current round expired on 2021-10-08
  for:
  - what
- id: epoch
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  fn: epoch()(uint256)
  args: []
  is: '1'
  says: the vault is still in its first round
  for:
  - what
- id: stuck
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  data: '0x95ed1d27000000000000000000000000000000000000000000000000000000746a528800000000000000000000000000000000000000000000000000016345785d8a00000000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xb8dd07ef9ed7090cce388d9d2772b1291265e72f'
  reverts_with: Block not found
  says: at the block the maker's call to open a round reverts while settling the expired round from the price feed
  for:
  - what
- id: settleok
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  data: '0x0118320300000000000000000000000000000000000000000000000000000000b2d05e00'
  from: '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  is: 0x
  says: the owner can settle the expired round by hand at the block
  for:
  - what
- id: deposit
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  fn: queuedDeposit(address)(uint256)
  args:
  - '0x4a4c7c5549359b9fff0137bb3ec4d48c4aa79cc7'
  is: '1000000000000000000'
  says: the owner account deposited 1 WETH
  for:
  - whose
- id: total
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  fn: totalDeposit(uint256)(uint256)
  args:
  - '1'
  is: '1000000000000000000'
  says: the round's total deposit is that 1 WETH
  for:
  - whose
- id: premium
  call: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  fn: premiumPaid(uint256)(uint256)
  args:
  - '1'
  is: '100000000000000000'
  says: the maker paid a 0.1 WETH premium for round 1
  for:
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  is: '1100000000000000000'
  says: the vault holds 1.1 WETH
  for:
  - whose
- id: opentx
  tx: '0xa1424e5907b0f650f88912458f1210e5c84807872e0fc788d5fdd1e976428c2e'
  to: '0xf802f5ef19a0033c297a26649f2eb54e416a989c'
  ok: true
  says: the maker opened round 1 in October 2021 with a signed call that succeeded
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f802f5ef, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified WETH options vault. The maker opens a round only with terms the stored validator key
    (slot 11) signed, checked with ecrecover (all gas, no ERC-1271). The validator and the owner (slot 10) are the
    same account, 0x4a4c9cc7, with no code. setValidator is owner-only, and the owner can still call it directly
    after taking real code. The path is dormant: round 1 expired on 2021-10-08 and the maker''s open call reverts
    at the block, but the owner''s settleStrike_MM and setExpiry succeed in calls at the block, so the owner can
    reopen it. Re-rated LOW -> INFORMATIONAL PQ-17. The 1.1 WETH is the owner''s 1 WETH deposit plus the maker''s
    0.1 WETH premium (operator). Bytecode evidence, so a candidate. A second recovery (0x759947c9) checks a price
    signed by the slot-8 key 0xfceadafa, which no function writes: added as its own row, fixed-signer|0xf802f5ef.
    The refuter agreed. No corrections.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Checks compare/recover/setter/setterok/setterothers show the open path needs ecrecover == slot-11 validator, replaceable by owner setValidator (same codeless account); no other card for this address."
  claims: "8303a340ca41156cf92b55202a8730f04b42098a09af9a286969bf9e4378468c"
related: [contract-f802f5ef-fixed-signer]
---

## What happens

The maker opens option rounds of this WETH vault with terms the validator signs with ECDSA. If the validator's account takes real code, that check fails until the owner, the same account, sets a new key. Round 1 expired in October 2021 and awaits the owner's settlement.

## Evidence

- [The code](https://etherscan.io/address/0xf802f5ef19a0033c297a26649f2eb54e416a989c#code) checks the recovered signer against the stored validator and reverts with "Validator Check Failed".
- [setValidator](https://etherscan.io/address/0xf802f5ef19a0033c297a26649f2eb54e416a989c#code) is open to the owner and refuses others; the owner and the validator are one account without code.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0x95ed1d27 (uint256,uint256,uint256,bytes) requires msg.sender == slot 9 (the maker, 0xb8dd...e72f), settles an expired round (Chainlink lookup at 0x1a0b), requires no open round, rolls the epoch, then (when one of its amount arguments is non-zero, branch at 0x184e) hashes the terms with expiry and address(this), applies the Ethereum Signed Message prefix, calls ecrecover with all gas (GAS, STATICCALL at 0x1948) and requires the result to equal slot 11 (VALIDATOR), else 'Validator Check Failed'. setValidator (0x1327d3d8) requires msg.sender == slot 10 (OWNER) and writes slot 11. OWNER and VALIDATOR are both 0x4a4c...9cc7, an account with no code and nonce 9435, so the owner can rotate the key by a direct call even after migrating. At the block round 1 (expiry 2021-10-08) is unsettled: the maker's open call reverts with 'Block not found' from the feed lookup; the owner's settleStrike_MM (0x01183203) and setExpiry are owner-only and succeed in a call at the block, so the path is dormant, not closed. The 1.1 WETH is the owner's 1 WETH deposit plus the maker's 0.1 WETH premium.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size branch for the validator: none in the open path; the recovered address is compared with slot 11 directly.
- Ruled out: A fixed gas amount: both ecrecover calls forward all gas (GAS before STATICCALL at 0x10ad and 0x1948), so nothing breaks with nobody migrating.
- Ruled out: Path closed for good: the owner can settle the expired round (settleStrike_MM succeeds from the owner at the block) or reset the expiry, which reopens round opening.
- Ruled out: Second recovery (selector 0x759947c9): it checks a signed 'prices' message against slot 8, 0xfceadafab14d46e20144f48824d0c09b1a03f2bc, a key no runtime function writes; it only settles within 600 s of expiry. That is a separate fixed-key issue and not this row.
- Ruled out: Users' own exits (withdraw, initWithdraw, emergencyWithdraw) are direct calls without a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
