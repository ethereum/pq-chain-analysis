---
id: contract-377b9be0-rotate-signer-before-migrating
format: 2
title: Purchase validator key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Purchases stop if the validator account takes real code; a live operator can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e'
  code: bytecode
  code_url: https://etherscan.io/address/0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3cfe42b3a0df2fb97b18be7b884d9a4480def387'
value:
  usd: 14
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have an operator replace the validator key with setValidater before the validator's account moves to real
  code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the hash gets the Ethereum signed-message prefix before recovery
  for:
  - evidence-1
  - what
- id: hashenc
  bytecode: '0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e'
  has: 5b61090e33838334
  says: the signed function passes the caller, its arguments and the ETH paid (CALLER, CALLVALUE) to the signature
    check
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e'
  has: 5b9050600460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared (EQ) with the address in storage slot 4
  for:
  - evidence-1
  - justification
  - what
- id: validator
  storage: '0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e'
  slot: '0x4'
  is: '0x911fcdbd74d950ec8e3128ea7187db770ef86bd6'
  says: slot 4 holds the validator key at the block
  for:
  - what
- id: validator-code
  code: '0x911fcdbd74d950ec8e3128ea7187db770ef86bd6'
  is: empty
  says: the validator account has no code today
  for:
  - justification
- id: sim-ok
  call: '0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x16aa2b9800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000001936d5700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041d4ce588833422d2735980ea239ea11fb3b1d0730a870e46c59e07f75ad027640483b802347d0cc1c8102f9fd95a79b9313125cb414aae7df910b11a54dd9111d1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: 0x
  says: 'a purchase signed by a test key succeeds once slot 4 holds that key: the signer must equal the stored validator'
  for:
  - evidence-1
  - justification
  - what
- id: sim-bad
  call: '0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x16aa2b9800000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000001936d5700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000041d4ce588833422d2735980ea239ea11fb3b1d0730a870e46c59e07f75ad027640483b802347d0cc1c8102f9fd95a79b9313125cb414aae7df910b11a54dd9111d1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: invalid signature
  says: 'the same purchase reverts with the real validator in place: a signature from any other key is refused'
  for:
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e'
  has: 5b80600460006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff160217905550
  says: setValidater writes its argument into slot 4, the validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setop
  call: '0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e'
  from: '0x3cfe42b3a0df2fb97b18be7b884d9a4480def387'
  data: '0xc14e50ce0000000000000000000000001111111111111111111111111111111111111111'
  is: 0x
  says: setValidater succeeds when the operator calls it at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setop-bad
  call: '0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xc14e50ce0000000000000000000000001111111111111111111111111111111111111111'
  reverts_with: Must be operator
  says: anyone else is refused
  for:
  - action
  - evidence-2
- id: operator
  call: '0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e'
  fn: isOperator(address)(bool)
  args:
  - '0x3cfe42b3a0df2fb97b18be7b884d9a4480def387'
  is: true
  says: 0x3cfe42b3 is an operator at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: operator-live
  nonce: '0x3cfe42b3a0df2fb97b18be7b884d9a4480def387'
  is: 137
  says: the operator account has sent 137 transactions, so it is a live key
  for:
  - action
  - evidence-2
  - justification
- id: paused
  call: '0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e'
  fn: paused()(bool)
  is: false
  says: purchases are not paused at the block
  for:
  - justification
- id: used
  tx: '0x10a84d3a644d52937487dfd632aab0de22b6d874c738bbe7478927a7b29aa6b9'
  to: '0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e'
  ok: true
  says: a purchase transaction to this contract succeeded
  for:
  - evidence-3
- id: used-log
  logs: '0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e'
  topic: '0xaf7f1dbe8979c53886deafe3799c119571d7d220dcaf900aa781da07d8182e2c'
  from: 15351864
  to: 15351864
  count: 1
  says: that transaction emitted the purchase event, which follows a matching signature
  for:
  - evidence-3
- id: withdraw
  bytecode: '0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e'
  has: 5b3373ffffffffffffffffffffffffffffffffffffffff166108fc479081150290604051600060405180830381858888f1
  says: withdrawEther sends the whole balance (SELFBALANCE) to the caller
  for:
  - whose
- id: withdraw-ok
  call: '0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e'
  from: '0x3cfe42b3a0df2fb97b18be7b884d9a4480def387'
  data: '0x7362377b'
  is: 0x
  says: the operator, also a withdrawer, can withdraw the ETH at the block
  for:
  - whose
- id: withdraw-bad
  call: '0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e'
  from: '0x1111111111111111111111111111111111111111'
  data: '0x7362377b'
  reverts_with: Must be withdrawer
  says: others cannot withdraw
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e'
  is: 7800000000000000
  says: the contract holds 0.0078 ETH at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-377b9be0, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified sale contract that accepts a purchase only when the recovered signer equals one
    stored validator key (slot 4, an account with no code); each signature covers the buyer and a recent block,
    and there is no ERC-1271 path. A live operator replaces the key with setValidater. Re-rated LOW to INFORMATIONAL
    (PQ-17): the recovery gets all remaining gas, so nothing breaks unless the validator''s account takes real code.
    Bytecode evidence (a simulated purchase passes only once a test key replaces the validator), so the card stays
    a candidate; whose is operator since a withdrawer takes the ETH it holds. Author and refuter agree; no correction
    by the reader.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A purchase succeeds only when slot 4 holds its signer (sim-ok/sim-bad), the live operator's setValidater succeeds and others are refused, and paused() is false at the block"
  claims: "207ad41490dc2bba7c64e143e71a935875ab9401fb3a115aeca443d592c0b19f"
related: []
---

## What happens

A buyer pays ETH with a purchase that one stored validator key signed; the contract recovers the signer with ECDSA. If the validator's account takes real code, purchases fail until an operator sets a new key. An EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e#code) recovers the signer of the buyer, block, amount and ETH paid and compares it with the stored validator.
- Its [setValidater](https://etherscan.io/address/0x377b9be0ee53a31fc804a1e7aa4b5b8c2d5af45e#code) function stores a new validator; only an operator can call it, and one is a live account.
- [A purchase](https://etherscan.io/tx/0x10a84d3a644d52937487dfd632aab0de22b6d874c738bbe7478927a7b29aa6b9) with a validator signature succeeded and was logged.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0x16aa2b98 (bytes sig, uint256 blockNum, int64 amount), payable: it requires not paused, checks the block window (lastSignedBlock[caller] plus slot 6, and blockNum plus slot 7 against block.number), then hashes abi.encode(msg.sender, blockNum, amount, msg.value), applies the Ethereum signed-message prefix, recovers with the precompile (STATICCALL with all remaining gas, at 0x19fe) and compares the result with slot 4, the validator (0x1511-0x1561). On a match it stores blockNum in lastSignedBlock[caller] (slot 5 mapping) and emits BuyPrimeRight; otherwise it reverts with 'invalid signature'. setValidater (0x13b6) writes slot 4 after an operator check (role mapping at slot 2). The validator at the block is 0x911fcdbd74d950ec8e3128ea7187db770ef86bd6, an account with no code and nonce 0. Operator 0x3cfe42b3a0df2fb97b18be7b884d9a4480def387 has no code and nonce 137. A simulated purchase signed by a test key succeeds when slot 4 is overridden to that key and reverts 'invalid signature' without the override. The ETH the contract holds is withdrawn by withdrawEther, which sends the whole balance to a withdrawer (role mapping at slot 3).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile forwards GAS (0x19fd-0x19fe), so nothing breaks with nobody migrating.
- Ruled out: an ERC-1271 or code-size branch for a validator with code: the only STATICCALL in the code is the recovery, and the result is compared with slot 4 directly.
- Ruled out: a direct path: no other function records a purchase (lastSignedBlock is written only after the signature matches).
- Ruled out: path closed: the contract is not paused at the block, the validator is set, and a live operator can replace it.
- Ruled out: recent use: the dossier lists no calls in the 90 days to the block and recoveries up to block 15,351,864; no check here establishes whether it is still in use, so the card states neither.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
