---
id: contract-21031603-fixed-signer
format: 2
title: 'Users'' deposited MSV locks if the contract''s admin keys take real code'
status: confirmed
severity: CRITICAL
justification: 'If the admin keys take real code, users can''t withdraw MSV they sent in; nothing adds an admin or makes one vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21031603e69468f439a83f5c4eb893c03c3f866e'
  code: decompiled
  code_url: code/0x6c08f0f7bc9e2c6f712e388cfe74de8d11e63abc11642bc46fa25042c298cbc6.sol
  copies: 2
  family: '3bca2a42d32ec7edad16a63bf6f9af57'
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Pay users out before both admin keys'' accounts take real code, or move to a contract whose signers can be replaced.'
evidence_level: bytecode
checks:
- id: disp
  bytecode: '0x21031603e69468f439a83f5c4eb893c03c3f866e'
  has: 60e01c806343931e7a1461005c57806358855f36146100a05780635a4ea53f14610179578063f7e54c991461023e578063fe55892d14610282575b600080fd
  says: the dispatcher matches exactly five selectors and reverts on any other
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-redeem
  selector: '0x21031603e69468f439a83f5c4eb893c03c3f866e'
  fn: redeemOrder(uint256,uint256,uint256,bytes)
  says: redeemOrder is a function of this code
  for:
  - evidence-1
- id: sel-withdraw
  selector: '0x21031603e69468f439a83f5c4eb893c03c3f866e'
  fn: withdraw(uint256,uint256,uint256,bytes)
  says: withdraw is a function of this code
  for:
  - evidence-1
- id: redeemtype
  bytecode: '0x21031603e69468f439a83f5c4eb893c03c3f866e'
  has: 52656465656d4f726465722875696e74323536206f7264657269642c616464726573732072656465656d416464726573732c75696e743235362072656465656d416d6f756e742c75696e7432353620636865636b416d6f756e7429
  says: the code holds the signed RedeemOrder(orderid, redeemAddress, redeemAmount, checkAmount) type
  for:
  - what
- id: withdrawtype
  bytecode: '0x21031603e69468f439a83f5c4eb893c03c3f866e'
  has: 57697468647261774f726465722875696e74323536206f7264657269642c61646472657373207769746864726177416464726573732c75696e74323536207769746864726177416d6f756e742c75696e74323536206665657329
  says: the code holds the signed WithdrawOrder(orderid, withdrawAddress, withdrawAmount, fees) type
  for:
  - what
- id: adm
  bytecode: '0x21031603e69468f439a83f5c4eb893c03c3f866e'
  has: '60011515600460006001'
  says: after splitting the signature the code prepares a lookup in mapping slot 4 (the admin flags) and a call
    to precompile 1, ecrecover
  for:
  - evidence-2
  - justification
  - what
- id: sigrev
  bytecode: '0x21031603e69468f439a83f5c4eb893c03c3f866e'
  has: 496e76616c6964205369676e617475726521
  says: a recovered address without the admin flag reverts with Invalid Signature!
  for:
  - evidence-2
  - justification
  - what
- id: gas
  bytecode: '0x21031603e69468f439a83f5c4eb893c03c3f866e'
  has: 6020604051602081039080840390855afa15
  says: the recovery STATICCALL forwards all remaining gas
  for:
  - evidence-2
- id: no1271
  bytecode: '0x21031603e69468f439a83f5c4eb893c03c3f866e'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - evidence-2
  - what
- id: no1271legacy
  bytecode: '0x21031603e69468f439a83f5c4eb893c03c3f866e'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-2
  - what
- id: adminonly
  bytecode: '0x21031603e69468f439a83f5c4eb893c03c3f866e'
  has: 600460003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff16151514
  says: the direct functions check the caller's own flag in the admin mapping (slot 4)
  for:
  - evidence-1
- id: tok
  storage: '0x21031603e69468f439a83f5c4eb893c03c3f866e'
  slot: '0x0'
  is: '0x0000000000000000000000003d3ab800d105fbd2f97102675a412da3dc934357'
  says: slot 0 holds the token the signed orders pay out
  for:
  - evidence-3
- id: tokcode
  code: '0x3d3ab800d105fbd2f97102675a412da3dc934357'
  is: contract
  says: the token at slot 0 is a contract, so the payout calls can run
  for:
  - evidence-3
- id: bal
  call: '0x3d3ab800d105fbd2f97102675a412da3dc934357'
  fn: balanceOf(address)(uint256)
  args:
  - '0x21031603e69468f439a83f5c4eb893c03c3f866e'
  is: '20127521980980170000000000'
  says: the contract holds a nonzero balance of the token it pays out
  for:
  - evidence-3
- id: adm1
  storage: '0x21031603e69468f439a83f5c4eb893c03c3f866e'
  slot: '0x43959fa4cd6d40df7b9168c6f2af1609aaedd80b3b6ae307151bef4d00237c7e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x5dce36491529fd23d8f2b976158743582530df39 is flagged as admin
  for:
  - action
  - evidence-3
  - justification
  - what
- id: adm3
  storage: '0x21031603e69468f439a83f5c4eb893c03c3f866e'
  slot: '0xd0914a6e9305ee5db9dad9d2cfb53e35388dcbf5a92422a1b7f8c147d77488cb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x9f641a78e1bdcf81f1aa34bd35e214cfb779e1d6 is flagged as admin
  for:
  - evidence-3
  - justification
  - what
- id: code1
  code: '0x5dce36491529fd23d8f2b976158743582530df39'
  is: empty
  says: 0x5dce36491529fd23d8f2b976158743582530df39, a flagged admin, has no code
  for:
  - action
  - evidence-3
- id: "who-sends"
  tx: "0xec6cf9e6d5af2c409d9f2cab02bd2eda960c19e6941631172051d14bd222e89f"
  to: "0x21031603e69468f439a83f5c4eb893c03c3f866e"
  ok: true
  says: "a user, not an admin, sent this signed withdrawal"
  for:
  - what
  - justification
  - notes
- id: "user-in"
  logs: "0x3d3ab800d105fbd2f97102675a412da3dc934357"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 10607227
  to: 10607227
  has: "21031603e69468f439a83f5c4eb893c03c3f866e"
  says: "users transferred MSV into the contract at block 10,607,227"
  for:
  - notes
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-21031603, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from rotate-signer-before-migrating (LOW) to fixed-signer, INFORMATIONAL PQ-17 (candidate):
    Admin keys that sign payouts cannot be replaced before moving to real code. No function adds or replaces an
    admin. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show 5 selectors, ecrecover gated on slot-4 admin flag, no ERC-1271, two flagged admins, token balance; runtime's only SSTOREs write slot 0 and slot-3 mapping, so no admin writer"
  claims: "733961a868b2536cd56b9f2aacc57ada0ec71dd0665206f9a4848dbd4954c740"
- who: "skylenet:T-01a2bd7a-e8a0-70eb-9fba-4af11aa7fb49, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: five selectors, admin-flag recovery, storage slots, two flagged admins, token balance and signed withdrawal tx checked; fixed admins, unfixed fits."
  claims: "3a9bd87762776f04d42d8a9e9f3c1b9389c3dab1e955c518056506e82597eb09"
related: []
---

## What happens

Users send MSV tokens into this contract and take them out only with an order signed by a key flagged as admin. Two keys are flagged, and no function adds one. If both accounts take real code, users can't withdraw and can't make a key vouch. An admin can move the tokens, but only all at once.

## Evidence

- [Bytecode](https://etherscan.io/address/0x21031603e69468f439a83f5c4eb893c03c3f866e#code): five functions, a token setter, two signed payouts, a burn and an admin transfer; none adds an admin.
- [Bytecode](https://etherscan.io/address/0x21031603e69468f439a83f5c4eb893c03c3f866e#code): each order's signer must be a flagged admin, else it reverts; no ERC-1271 call.
- [Contract](https://etherscan.io/address/0x21031603e69468f439a83f5c4eb893c03c3f866e): at the block two admins are flagged, one has no real code, and it holds its payout token: payouts can run.

## Reviewer notes

### Mechanism

Dispatcher (runtime 0x1d-0x5b) has five selectors: setMSVToken 0x43931e7a, redeemOrder 0x58855f36, burnOrder 0x5a4ea53f, assetTransfer 0xf7e54c99, withdraw 0xfe55892d; else revert. redeemOrder and withdraw build an EIP-712 hash of RedeemOrder/WithdrawOrder (orderid, caller, amounts), call precompile 1 with all gas (0x0702, 0x0f5d) and require the recovered address to have flag 1 in mapping slot 4 ('Invalid Signature!'), then transfer the token at slot 0 and mark the order in mapping slot 3. The runtime has three SSTOREs: slot 0 (setMSVToken, admin-only, 0x0460) and the order mapping (0x08ea, 0x123f). Mapping slot 4 has no runtime writer; at the block 0x5dce3649... and 0x9f641a78... are flagged. Admin-only direct calls: setMSVToken, burnOrder (token burn) and assetTransfer (sends the whole token balance to an address). Who loses: users who sent MSV in, at least 987 accounts. assetTransfer, the admin's direct call, sends the whole balance to one address, so it can't pay users what each is owed. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated CRITICAL: others' funds would lock for good, and no update path exists.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b is in the runtime.
- Ruled out: fixed gas: the recovery call forwards all gas (GAS before STATICCALL).
- Ruled out: a direct twin: assetTransfer is an admin's transfer of the whole balance, not a user's redeem or withdraw of an ordered amount.
- Ruled out: a later re-check of a held signature: each order is checked in the call that pays it.
- Ruled out: an unused implementation: admins and token are set in this address's own storage (reads).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to CRITICAL: someone other than the signer loses and can't make it vouch (#6011).
