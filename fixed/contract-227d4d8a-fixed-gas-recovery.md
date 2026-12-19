---
id: contract-227d4d8a-fixed-gas-recovery
format: 2
title: Oracle lottery draws can never settle once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Its random-number proof check gets a fixed 3,000 gas, which fails under the new price; the code cannot
  change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x227d4d8a46f97b47101dd445148e3ebf6660fede'
  code: bytecode
  code_url: https://etherscan.io/address/0x227d4d8a46f97b47101dd445148e3ebf6660fede#code
  copies: 1
  upgradeable: 'no'
  admin: '0x67decb8b210254841fa74b51a0367cbcaf168589'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire this lottery and sell no more tickets before EIP-8151 activates; its code cannot be changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x227d4d8a46f97b47101dd445148e3ebf6660fede'
  has: 6001610bb8f1
  says: the signature recovery is called with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: callback
  selector: '0x227d4d8a46f97b47101dd445148e3ebf6660fede'
  fn: __callback(bytes32,string,bytes)
  says: the contract receives the oracle's result with a proof
  for:
  - what
- id: buy
  selector: '0x227d4d8a46f97b47101dd445148e3ebf6660fede'
  fn: buyTicket(uint256)
  says: players buy tickets
  for:
  - what
- id: no-proxy
  storage: '0x227d4d8a46f97b47101dd445148e3ebf6660fede'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0x227d4d8a46f97b47101dd445148e3ebf6660fede'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-1
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x227d4d8a46f97b47101dd445148e3ebf6660fede'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: oar1-old
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the oracle's first sender stood at this count at block 12,000,000
  for:
  - what
- id: oar1
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: and has sent nothing since
  for:
  - what
- id: oar2-old
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: the oracle's second sender stood at this count in January 2022
  for:
  - what
- id: oar2
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: and has sent nothing since
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-227d4d8a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified ticket lottery: its only constant 3,000-gas recovery is the signature check in the
    oracle''s random-number proof; a failed check logs a failure and pays no winner; only the oracle''s callback
    address calls the callbacks, and no upgrade or setting changes the oracle, the check or the gas (the owner can
    only start a draw or takeAll): re-rated from MEDIUM to CRITICAL PQ-14. Holds 0 ETH; the oracle has sent nothing
    since January 2022. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode has PUSH1 0x01 PUSH2 0x0bb8 CALL (fixed 3,000-gas ecrecover) with __callback; no proxy slot or upgradeTo; balance 0 and oracle nonces unchanged, as stated."
  claims: "11601acedcc951baf2a68a13507577c8fe00690be0ec6919010811bf74bf6b99"
related: []
---

## What happens

This ticket lottery draws its winner from an oracle's random number, whose proof it checks with a signature recovery given a fixed 3,000 gas. Under EIP-8151 that recovery fails, so no draw settles. The oracle's known senders have sent nothing since January 2022; the contract holds no ETH.

## Evidence

- The [deployed code](https://etherscan.io/address/0x227d4d8a46f97b47101dd445148e3ebf6660fede#code) calls the recovery with a constant 3,000 gas and has no upgrade function.

## Reviewer notes

### Mechanism

Unverified code. The oracle callback __callback(bytes32,string,bytes) (0x38bbfa50) runs the Oraclize random-DS proof verification before picking a winner; inside, the safer_ecrecover routine calls precompile 0x01 with a constant 3,000 gas (bytecode PUSH1 0x01 PUSH2 0x0bb8 CALL). Under EIP-8151 the recovery costs more, the call fails, the proof is rejected (the code emits LedgerFailed) and no winner is paid. No proxy slot, no DELEGATECALL, no upgrade function, no setter for the gas or the verifier. owner() is an EOA (nonce 501) that can withdraw the whole balance with takeAll (0xde3bcb97); the balance is 0 at the block. ticketsBought() and ticketPool() both read 25.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an owner setting that settles a draw without the proof: the decompiled owner functions are takeAll (withdraw) and 0xcbc9023c (request a random number); neither resolves a round
- Ruled out: an upgrade path: no EIP-1967 slot, no upgradeTo selector

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
