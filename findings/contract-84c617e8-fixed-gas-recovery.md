---
id: contract-84c617e8-fixed-gas-recovery
format: 2
title: 'Fuel v1 rollup: a prover who leaves the signer cold voids honest blocks'
status: candidate
severity: CRITICAL
justification: The fraud prover gains from a failed recovery and leaves the signer cold, so the fixed 3,000 gas fails for
  good.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x84c617e83d37e784727e61671a00685e624581cb'
  code: bytecode
  code_url: https://etherscan.io/address/0x84c617e83d37e784727e61671a00685e624581cb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
unfixed: third-party
action: Commit no block of signed transactions within 93,046 blocks (about 13 days) before EIP-8151 activates, or
  after; the code cannot change.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x84c617e83d37e784727e61671a00685e624581cb'
  has: 8260a052602060a0608085866001610bb8f15060a051
  says: the routine clears the output word, calls address 1 with a constant 3,000 gas (PUSH2 0bb8), pops success
    and reads the word
  for:
  - action
  - evidence-1
  - justification
  - what
- id: null-fraud
  bytecode: '0x84c617e83d37e784727e61671a00685e624581cb'
  has: 612a09565b6148aa87609683151561338356
  says: a caller of the recovery routine passes 'result is not zero' with error code 0x96 to the fraud assertion
    at 0x3383
  for:
  - what
- id: fraud-pay
  bytecode: '0x84c617e83d37e784727e61671a00685e624581cb'
  has: 33600061343f600285610b67565b611103565b505000
  says: the fraud path transfers to the caller an amount divided by 2, then stops
  for:
  - justification
  - what
- id: price
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'the amended EIP-8151: a recovery costs 2,800 gas, plus 200 for a warm signer (3,000) or 3,100 for a cold one (5,900)'
  for:
  - justification
  - what
- id: prove-fn
  selector: '0x84c617e83d37e784727e61671a00685e624581cb'
  fn: proveInvalidWitness(bytes)
  says: the deployed code has the proveInvalidWitness(bytes) entry
  for:
  - what
- id: no-proxy
  storage: '0x84c617e83d37e784727e61671a00685e624581cb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - evidence-1
  - justification
- id: no-upgrade
  selector: '0x84c617e83d37e784727e61671a00685e624581cb'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-1
  - justification
- id: bond
  call: '0x84c617e83d37e784727e61671a00685e624581cb'
  fn: BOND_SIZE()(uint256)
  is: '500000000000000000'
  says: a block's bond is 0.5 ETH
  for:
  - what
- id: delay
  call: '0x84c617e83d37e784727e61671a00685e624581cb'
  fn: FINALIZATION_DELAY()(uint256)
  is: 93046
  says: a block becomes final 93,046 blocks after it is committed
  for:
  - action
- id: tip
  call: '0x84c617e83d37e784727e61671a00685e624581cb'
  fn: blockTip()(uint256)
  is: 0
  says: the rollup's tip is block 0 at the block read
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x84c617e83d37e784727e61671a00685e624581cb'
  is: 0
  says: the contract holds no ETH at the block read
  for:
  - evidence-2
  - what
- id: operator
  call: '0x84c617e83d37e784727e61671a00685e624581cb'
  fn: operator()(address)
  is: '0xf87ac6f711854af3073efe9d4a3e0809876d61c8'
  says: the rollup's operator is 0xf87ac6f711854af3073efe9d4a3e0809876d61c8
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
  pattern: PQ-14
reviews:
- who: r-84c617e8, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: An unverified copy of the Fuel v1 rollup (same runtime code as the filed Fuel cards, its own operator
    and state): it recovers witness signatures with a constant 3,000 gas, drops the success flag and reads a cleared
    word on failure, and its fraud proof counts a zero signer as fraud, paying the caller half the block''s 0.5
    ETH bond. Under EIP-8151 any block not yet final could be proved invalid. Kept as PQ-14 CRITICAL (fixed gas,
    no proxy, no upgrade); a candidate on bytecode evidence with one question left (deployment and commit history,
    which needs logs). Idle at the block: tip 0, no ETH; the operator is a live contract. The refuter agreed with
    every part; no correction.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node at 26438999: the code has the fixed 3,000-gas ecrecover call, the zero-signer fraud assertion, the half-bond payout and proveInvalidWitness; no proxy slot or upgradeTo; reads match"
  claims: "528d8564f55b050494abc9d11c4bffbffa74ce8f5eef271cd7c19d9c211ea39b"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: null-fraud and fraud-pay bytecode checks show a zero signer is fraud paying the caller half the bond; the prover sends and gains, the bonded producer loses"
  claims: "658301149a1ce828e081b2bfa582491aaa6bfe78f70c1468ee12c15e3de57ea0"
related: []
---

## What happens

This Fuel v1 rollup gives each recovery a fixed 3,000 gas and counts a zero signer as fraud. The fraud prover takes half the block's 0.5 ETH bond, so it leaves the signer cold (5,900 gas); a block not yet final could be proved invalid. It is idle.

## Evidence

- The [deployed code](https://etherscan.io/address/0x84c617e83d37e784727e61671a00685e624581cb#code) calls address 1 with a constant 3,000 gas and drops the success flag; it has no proxy slot or upgrade function.
- At the [block read](https://etherscan.io/address/0x84c617e83d37e784727e61671a00685e624581cb#readContract) its block tip is 0, it holds no ETH, and its operator is 0xf87ac6f711854af3073efe9d4a3e0809876d61c8.

## Reviewer notes

### Mechanism

Unverified code. The witness routine at 0x2a09 switches on the witness type; for a Signature witness it stores the transaction hash, v, r and s at memory 0-127, clears the word at 0xa0, runs CALL(3000, 0x01, 0, 0, 128, 0xa0, 32) at 0x2a74, pops the success flag and returns mload(0xa0). Under the amended EIP-8151 a recovery costs 5,900 gas while the signer is cold and 3,000 once the fraud prover warms it, which it does not; so the call fails and the routine returns zero. Its caller at 0x489c passes the result to the fraud assertion at 0x3383 with code 0x96 and the condition result != 0, so a zero signer is fraud. When that assertion fails it checks the block is not yet final, moves the tip back (slot 6), clears the commitment and transfers to CALLER half (DIV by 2 via 0x0b67) of the bond, then stops. proveInvalidWitness(bytes) and commitBlock are in the dispatcher; there is no upgrade selector, no DELEGATECALL, and the EIP-1967 slot is empty, so 3,000 is a code literal with no update path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a handled failure: the success flag is popped and a zero result counts as fraud; nothing retries with more gas.
- Ruled out: an update path: the EIP-1967 implementation slot is empty, the code has no upgradeTo selector and no DELEGATECALL; 3,000 is a literal in the code.
- Ruled out: not in use as such: this is a standalone deployment, not an implementation behind a proxy; it is idle (blockTip() is 0, BOND_SIZE() 0.5 ETH, 0 ETH held) but its operator contract, or any account after the submission window, can commit blocks again.
- Ruled out: the same card as 0x6880f6fd960d1581c2730a451a22eed1081cfd72 (Fuel's v1 mainnet bridge): the runtime is byte-identical in length and differs only in the embedded operator address (0xf87ac6f7... here, 0xfa99...e39c there); this card is about this address and its own state.
- Ruled out: a replay: none exists for this address; the effect is read from the bytecode, not executed.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): the fixed 3,000 passes only if the sender warms the signer. The fraud prover sends the proof and gains from a failed recovery, so it leaves the signer cold.

### Questions

- Who deployed this copy and whether it ever committed a block: the deployment and commit history needs logs or traces.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
