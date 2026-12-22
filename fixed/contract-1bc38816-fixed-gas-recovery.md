---
id: contract-1bc38816-fixed-gas-recovery
format: 2
title: Fixed 3,000-gas signature check blocks this Oraclize lottery's draw forever
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is a constant in code that cannot be upgraded, so every proof check fails under the
  new price.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bc3881648ce54317bcda28e0fcddf97aaf6417b'
  code: bytecode
  code_url: https://etherscan.io/address/0x1bc3881648ce54317bcda28e0fcddf97aaf6417b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4a8b2aa05aa9697258383779206a77a942c6e6cc'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Redeploy with a recovery that passes enough gas; no function in this contract changes the 3,000 gas.
evidence_level: bytecode
checks:
- id: gas3000
  bytecode: '0x1bc3881648ce54317bcda28e0fcddf97aaf6417b'
  has: 60006001610bb8f1
  says: a CALL to precompile 1 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: oar
  bytecode: '0x1bc3881648ce54317bcda28e0fcddf97aaf6417b'
  has: 1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code holds the Oraclize resolver address
  for:
  - evidence-1
  - what
- id: cbsel
  selector: '0x1bc3881648ce54317bcda28e0fcddf97aaf6417b'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Oraclize callbacks with a proof
  for:
  - what
- id: cbguard
  call: '0x1bc3881648ce54317bcda28e0fcddf97aaf6417b'
  data: '0x38bbfa50000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: only the oracle's callback sender may call __callback
  for:
  - notes
- id: endtime
  call: '0x1bc3881648ce54317bcda28e0fcddf97aaf6417b'
  fn: getEndTime()(uint256)
  is: '1536443796'
  says: the round ended on 2018-09-08
  for:
  - notes
- id: entries
  call: '0x1bc3881648ce54317bcda28e0fcddf97aaf6417b'
  fn: getEntryCount()(uint256)
  is: '0'
  says: no entries
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1bc3881648ce54317bcda28e0fcddf97aaf6417b'
  is: '0'
  says: it holds no ETH
  for:
  - what
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: oracle sender nonce in 2021
  for:
  - what
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: oracle sender nonce in August 2021
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: nonce in January 2022
  for:
  - what
- id: n2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - what
- id: pc3000
  bytecode: '0x1bc3881648ce54317bcda28e0fcddf97aaf6417b'
  has: 60006001610bb8f1
  says: a CALL to precompile 1 with a constant 3,000 gas
  for:
  - action
- id: funding
  call: '0x1bc3881648ce54317bcda28e0fcddf97aaf6417b'
  fn: isFunding()(bool)
  is: 'true'
  says: the contract is still in its ticket-selling state
  for:
  - what
  - whose
- id: draws0
  call: '0x1bc3881648ce54317bcda28e0fcddf97aaf6417b'
  fn: getPreviousDraws()(uint256)
  is: '0'
  says: no draw has ever resolved
  for:
  - what
- id: ownerlive
  nonce: '0x4a8b2aa05aa9697258383779206a77a942c6e6cc'
  min: 748
  says: the owner is an EOA with 748 transactions
  for:
  - action
- id: implslot
  storage: '0x1bc3881648ce54317bcda28e0fcddf97aaf6417b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - notes

- id: adminslot
  storage: '0x1bc3881648ce54317bcda28e0fcddf97aaf6417b'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-1bc38816, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty; should state that no function changes the gas, so the owner can only stop the
    lottery and redeploy with a recovery that forwards enough gas; what-3: the round is not closed for good: buyTicket()
    at exactly 0.01 ETH and callOraclizeEndDraw() with >=0.01 ETH succeed at the block from any funded sender, so
    the card should say anyone can start a new round, which then could not resolve (the card was edited after this
    answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize lottery: the proof callback''s recovery is a CALL to precompile 0x01 with
    a constant 3,000 gas, the only recovery; the code holds the OAR address; no proxy, no DELEGATECALL. Re-rated
    MEDIUM -> CRITICAL PQ-14 (fixed gas, no update path). It still sells tickets (isFunding true) though no draw
    ever resolved; holds no ETH. Candidate: bytecode evidence and the #662 family question. Reader corrections from
    the refuter: what-3 no longer says the round ended (refuter''s isFunding and draw-count checks added), and an
    action (redeploy) was added.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constant 3,000-gas CALL to precompile 1 (60006001610bb8f1) in the proof callback; not a proxy and no update path; entries, balance and draws are 0 at the block"
  claims: "7a6d7078e0d4176047536c716d1a384c690b17b62b933ee8757ee57430d28299"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: gas3000 and pc3000 re-run: the bytecode's single CALL to precompile 1 carries a literal 3,000 gas (60006001610bb8f1), the callback is oracle-gated, and no proxy slot or upgrade selector can change it"
  claims: "4c60026393ede6f13ac3688429cc43cf7ba88d440a684c6d098af12e88d2c0a5"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the contract is still in its ticket-selling state, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "c2546e36c24e8664500424d6b4907185f5ce541011c0a9743514b47166eab2db"
related: []
---

## What happens

This lottery's Oraclize callback recovers its proof signature with a fixed 3,000 gas. At 6,100 gas that recovery fails for every signature, so no draw can resolve. It holds no ETH and has no entries but still sells tickets; no draw ever resolved, and the oracle's senders are silent since 2022.

## Evidence

- The [runtime code](https://etherscan.io/address/0x1bc3881648ce54317bcda28e0fcddf97aaf6417b#code) calls the recovery precompile with a constant 3,000 gas and holds the Oraclize resolver address.

## Reviewer notes

### Mechanism

Unverified code. The dispatcher has buyTicket, callOraclizeEndDraw and the Oraclize callbacks __callback(bytes32,string) and __callback(bytes32,string,bytes); the code holds the Oraclize resolver address 0x1d3b...06ed. The callback with a proof runs the Oraclize randomDS proof check, whose signature recovery is the byte sequence PUSH1 0, PUSH1 1, PUSH2 0x0bb8, CALL: a call to precompile 1 with 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, the call runs out of gas, the recovery returns nothing and the proof is rejected, so the draw never resolves. The contract is not a proxy and has no DELEGATECALL, so the constant cannot change. A callback from any other sender reverts. State at the block: end time 1536443796 (2018-09-08), but isFunding is still true and a ticket bought with 0.01 ETH does not revert (the refuter ran it by hand; a check cannot carry the value), zero entries, zero balance; buyTicket and callOraclizeEndDraw revert in calls at the block, even from the owner. The owner 0x4a8b...e6cc is a live EOA (nonce 748).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: no proxy slots, no DELEGATECALL, no upgrade selector; the 3,000 is an immediate in the code.
- Ruled out: a callback from an arbitrary sender: __callback from 0x...dead reverts.
- Ruled out: closed for good: not established; the owner is a live account and why buyTicket and callOraclizeEndDraw revert was not decoded from bytecode, and a fixed gas amount is rated whatever the dormancy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: confirmed at block 26,438,999 for #884: the single 3,000-gas CALL to precompile 1 (60006001610bb8f1) is the only recovery, no DELEGATECALL, the EIP-1967 implementation and admin slots are zero, and no function can change a PUSH2 literal; PQ-14 with no update path is CRITICAL whatever it holds.
- 2026-12-12: value.whose set to users and backed by the call showing ticket sales are still open (task #2225).
