---
id: contract-5f2c3323-fixed-gas-recovery
format: 2
title: 'LuckyStrike copy: fixed 3,000-gas recovery stops every jackpot draw for good'
status: confirmed
severity: CRITICAL
justification: The 3,000 gas given to the signature check is a constant in the code, and the contract has no proxy
  or upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  code: decompiled
  code_url: code/0x67668d9351f2b872d2fd22cb83f82ccb5244d7cd1769d1fbb452cde82e45a337.sol
  copies: 2
  family: f35f7b70d038850f0d0d149b26e00b7c
  upgradeable: 'no'
  admin: '0x0bbab60c495413c870f8cabf09436bee9fe3542f'
value:
  usd: 36
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  has: 60006001610bb8f1
  says: 'PUSH1 0, PUSH1 1 (the precompile), PUSH2 3000, CALL: the recovery gets a constant 3,000 gas'
  for:
  - evidence-1
  - justification
  - what
- id: evfail
  bytecode: '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  has: cc23abb90dcb2ae81381211f0cbfe02a81c2508b5c57408fe1714e3401122901
  says: the callback's failure branch emits OraclizeRandomValueVerificationWasFailed
  for:
  - what
- id: evresult
  bytecode: '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  has: cede46e600614331f8d4e36044c53664530bd26f0822e563c532fb3716c5d871
  says: the success branch emits JackpotResult when it assigns a pool to a winner
  for:
  - what
- id: evwithdraw
  bytecode: '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  has: 027c49b687bf6cdb82d475100c95ef7ee881ffeeef7201dcdb63b7209be03404
  says: a winner withdraws an assigned prize (JackpotWithdrawal)
  for:
  - what
- id: no-proxy
  storage: '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - what
- id: no-upgrade
  selector: '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  is: '20000000000000000'
  says: the contract holds 0.02 ETH
  for:
  - whose
- id: tickets
  call: '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  fn: ticketsTotal()(uint256)
  is: 1
  says: only the opening ticket the admin bought at init exists
  for:
  - whose
- id: bets
  call: '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  fn: betCounter()(uint256)
  is: 0
  says: no bet was ever placed
  for:
  - evidence-2
  - what
  - whose
- id: king
  call: '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  fn: kingOfTheHill()(address)
  is: '0x18559fec3da99c730b60c4dcd59151d76e9ce932'
  says: the opening ticket's holder is the admin
  for:
  - whose
- id: admin
  storage: '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  slot: '0x6'
  is: '0x18559fec3da99c730b60c4dcd59151d76e9ce932'
  says: the admin that ran init, an account with nonce 970
  for:
  - whose
- id: s1
  call: '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  fn: sum(uint8)(uint256)
  args:
  - 1
  is: 0
  says: daily jackpot pool is empty
  for:
  - evidence-2
  - what
  - whose
- id: s2
  call: '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  fn: sum(uint8)(uint256)
  args:
  - 2
  is: 0
  says: weekly jackpot pool is empty
  for:
  - evidence-2
  - what
  - whose
- id: s3
  call: '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  fn: sum(uint8)(uint256)
  args:
  - 3
  is: 0
  says: monthly jackpot pool is empty
  for:
  - evidence-2
  - what
  - whose
- id: s4
  call: '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  fn: sum(uint8)(uint256)
  args:
  - 4
  is: 0
  says: yearly jackpot pool is empty
  for:
  - evidence-2
  - what
  - whose
- id: s5
  call: '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  fn: sum(uint8)(uint256)
  args:
  - 5
  is: 0
  says: income bucket is empty
  for:
  - whose
- id: s6
  call: '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  fn: sum(uint8)(uint256)
  args:
  - 6
  is: 0
  says: marketing bucket is empty
  for:
  - whose
- id: s7
  call: '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  fn: sum(uint8)(uint256)
  args:
  - 7
  is: 0
  says: affiliate rewards bucket is empty
  for:
  - whose
- id: s8
  call: '0x5f2c33230c668325374f36fdc520e8c23bc75ef5'
  fn: sum(uint8)(uint256)
  args:
  - 8
  is: 0
  says: players' bets bucket is empty
  for:
  - whose
- id: o1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Oraclize sender nonce in 2021
  for:
  - evidence-3
- id: o1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - evidence-3
- id: o2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: second sender in August 2021
  for:
  - evidence-3
- id: o2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: second sender in January 2022
  for:
  - evidence-3
- id: o2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged since January 2022
  for:
  - evidence-3
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-5f2c3323, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: the study lead (2026-12-01): the card now also says Provable''s two known callback senders are silent since
    early 2022 (REFUTER.md rule), backed by the sender nonce checks; nothing else changed. CRITICAL PQ-14 kept.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0x4976: CALL(3000, 0x01) in the proof check; no SELFDESTRUCT or DELEGATECALL; node checks hold (betCounter 0, sums 0)"
  claims: "3ad1bac6ba6753981dc9696963a99f46d1801298ef47b10c8fda0a2d7d834779"
related: []
---

## What happens

This LuckyStrike copy's jackpot callback checks its Oraclize proof with a 3,000-gas recovery. Under EIP-8151 every proof fails; no bet yet, so nothing is locked today. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- The [runtime code](https://etherscan.io/address/0x5f2c33230c668325374f36fdc520e8c23bc75ef5#code) calls the precompile with a constant 3,000 gas (PUSH2 0x0bb8).
- At the block, [the contract](https://etherscan.io/address/0x5f2c33230c668325374f36fdc520e8c23bc75ef5#code) has no bets and all its pools are zero.
- [The Oraclize callback sender](https://etherscan.io/address/0x26588a9301b0428d95e6fc3a5024fce8bec12d51) has sent nothing since January 2022.

## Reviewer notes

### Mechanism

Unverified code, judged from the bytecode and the decompiler. The Oraclize helper calls the ecrecover precompile with PUSH1 0x00, PUSH1 0x01, PUSH2 0x0bb8, CALL: a constant 3,000 gas, once in the runtime. Under EIP-8151 a recovery costs up to 6,100 gas, so the call fails, the Ledger proof never verifies, and the callbacks (0x38bbfa50 and 0x27dc297e) take the failure branch: they emit OraclizeRandomValueVerificationWasFailed and clear the running flag. Only the success branch moves a jackpot pool (sum[1..4]) to the drawn winner's prize, which the winner then withdraws with 0xd3f19d5d (JackpotWithdrawal); getReward pays affiliate rewards, withdrawFromMarketingFund the marketing bucket, payIncome the income bucket to the tokens contract. At block 26,438,999 the contract was initialized (ticketsTotal 1, the operator's opening ticket of 0.02 ETH) but no bet was ever placed (betCounter 0), every sum bucket is zero and the balance is 0.02 ETH. So nothing is locked today; any jackpot share of a future bet would stay in its pool for good. There is no proxy slot and no upgrade or self-destruct function; the owner can change only the oracle's callback gas and the allocation rates.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a path paying a jackpot pool without the proof: the callbacks' failure branch only emits an event and clears the running flag (decompiled); the prize withdrawal 0xd3f19d5d pays only a prize the success branch assigned, and no prize is assigned at the block (all pools zero).
- Ruled out: an update path for the gas: no EIP-1967 slot, no upgradeTo; the owner's 0xafddbbc9 sets only oraclizeCallbackGas.
- Ruled out: the 0.02 ETH as players' money: ticketsTotal is 1 (the admin's init ticket, kingOfTheHill is the admin) and betCounter is 0; it sits in no bucket, so no function pays it out, with or without EIP-8151.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so this card covers it.
- Ruled out: the path is dormant, not closed for good: the Provable connector's admin can register a callback sender again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
