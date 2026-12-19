---
id: contract-a68a8ed8-fixed-gas-recovery
format: 2
title: Random-number consumer's fixed 3,000-gas recovery rejects every proof
status: candidate
severity: CRITICAL
justification: The 3,000 gas is a constant in code that is no proxy and has no owner or setting to change it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa68a8ed8d7ed0589cc2dc1a4aae45a0ba3022522'
  code: bytecode
  code_url: https://etherscan.io/address/0xa68a8ed8d7ed0589cc2dc1a4aae45a0ba3022522#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0xa68a8ed8d7ed0589cc2dc1a4aae45a0ba3022522'
  has: 6001610bb8f1
  says: a CALL to address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: cb
  selector: '0xa68a8ed8d7ed0589cc2dc1a4aae45a0ba3022522'
  fn: __callback(bytes32,string,bytes)
  says: the oracle callback with a proof
  for:
  - what
- id: update
  selector: '0xa68a8ed8d7ed0589cc2dc1a4aae45a0ba3022522'
  fn: update()
  says: the function that sends a random-number query
  for:
  - what
- id: noupgrade
  selector: '0xa68a8ed8d7ed0589cc2dc1a4aae45a0ba3022522'
  fn: upgradeTo(address)
  absent: true
  says: no upgrade function
  for:
  - justification
- id: noowner
  selector: '0xa68a8ed8d7ed0589cc2dc1a4aae45a0ba3022522'
  fn: owner()
  absent: true
  says: no owner getter
  for:
  - justification
- id: no-proxy
  storage: '0xa68a8ed8d7ed0589cc2dc1a4aae45a0ba3022522'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa68a8ed8d7ed0589cc2dc1a4aae45a0ba3022522'
  is: '0'
  says: ETH held at the block
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: first known sender's count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: second known sender's count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: count at block 13,000,000
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: unchanged since block 14,000,000 (2022-01-13)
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
- who: r-a68a8ed8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Provable random-number consumer: its one call to the recovery precompile is in the
    proof check with a constant 3,000 gas; only two callbacks and update(), no owner, setter or proxy, so nothing
    settles without the proof or changes the gas: re-rated from MEDIUM to CRITICAL PQ-14. Holds 0 ETH, takes no
    deposits. Stays a candidate (bytecode only, with its question). The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode has PUSH1 1, PUSH2 0x0bb8, CALL (6001610bb8f1): a constant 3,000-gas ecrecover; no proxy slot, owner or upgrade selector; 0 ETH; sender nonces match."
  claims: "13f381cce97ec2cdac6d51382c9cad47571efa1485f2950fc94cf0af17ea2d86"
related: []
---

## What happens

This unverified contract asks Provable for random numbers and checks the oracle's proof in its callback, giving ecrecover a fixed 3,000 gas; under EIP-8151 that call fails, so no proof passes. It holds no ETH. Provable's two known callback senders have sent nothing since early 2022.

## Evidence

- The [bytecode](https://etherscan.io/address/0xa68a8ed8d7ed0589cc2dc1a4aae45a0ba3022522#code) calls the recovery precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompilation. Selectors: update() (0xa2e62045, payable, sends a Provable query through resolver 0x1d3b...06ed stored in slot 0) and the two callbacks __callback(bytes32,string) 0x27dc297e and __callback(bytes32,string,bytes) 0x38bbfa50, which require msg.sender to be the connector's cbAddress. The proof path, as in Provable's randomDS helper, verifies the Ledger proof's signatures by a CALL to address 1 with gas pushed as the constant 0x0bb8 (bytes 6001610bb8f1). Under EIP-8151 a recovery costs up to 6,100 gas, the call fails, the proof fails and no random number is emitted. There is no DELEGATECALL, no upgrade selector, no owner() and no withdraw or selfdestruct selector, so nothing changes the gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: no proxy slot, no upgrade or owner selector in the code.
- Ruled out: funds at stake: the address holds 0 ETH at the block and the code has no withdraw path.
- Ruled out: a callback path closed for good: the connector's admin can register a callback sender again, so it is dormant, not closed.

### Questions

- Did anyone use this contract? Its own nonce is 1 and the study tables have no calls; the reader may check its logs (newRandomNumber events).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
