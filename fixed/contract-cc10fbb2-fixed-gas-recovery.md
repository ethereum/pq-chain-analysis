---
id: contract-cc10fbb2-fixed-gas-recovery
format: 2
title: Oracle-driven contract's signature check fails for everyone under EIP-8151
status: candidate
severity: CRITICAL
justification: Its signature check gets a fixed 3,000 gas, below the new price, and the code has no upgrade path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc10fbb2e52615ea1e1cab7928257f05f1e641db'
  code: bytecode
  code_url: https://etherscan.io/address/0xcc10fbb2e52615ea1e1cab7928257f05f1e641db#code
  copies: 1
  upgradeable: 'no'
  admin: '0x590df15d31dcd0261dce944dcdd6f87336b0609e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xcc10fbb2e52615ea1e1cab7928257f05f1e641db'
  has: 60006001610bb8f1
  says: the code calls the recovery precompile at address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: callback
  selector: '0xcc10fbb2e52615ea1e1cab7928257f05f1e641db'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes oracle callbacks that carry a proof
  for:
  - what
- id: no-proxy
  storage: '0xcc10fbb2e52615ea1e1cab7928257f05f1e641db'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0xcc10fbb2e52615ea1e1cab7928257f05f1e641db'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcc10fbb2e52615ea1e1cab7928257f05f1e641db'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: oraclize-1
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: one known oracle callback sender has sent nothing since before block 12,000,000
  for:
  - what
- id: oraclize-2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: the other known sender's count in January 2022
  for:
  - what
- id: oraclize-2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the other known sender has sent nothing since January 2022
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
- who: r-cc10fbb2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize game: its own code calls the recovery precompile with a constant 3,000 gas,
    no upgrade path, and the owner sets only game settings, payouts and the owner: re-rated from MEDIUM to CRITICAL
    PQ-14. Holds 0 ETH; the oracle has sent nothing since January 2022. Stays a candidate (bytecode only, with its
    questions). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: fixed-gas check finds PUSH2 0x0bb8 CALL to precompile 1 in the code; no proxy slot, no upgradeTo, zero balance and the sender nonces all read as the card states"
  claims: "0c1dbce176dd714d6e3ab9352828d22d984051be11127c2cd9595ee13841e972"
related: []
---

## What happens

The contract takes oracle callbacks and checks a signature by calling the recovery precompile with a fixed 3,000 gas. Under EIP-8151 a recovery costs more, so this check fails for every signature. It holds no ETH, and the oracle's known callback senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0xcc10fbb2e52615ea1e1cab7928257f05f1e641db#code) calls the precompile at address 1 with a constant 3,000 gas.

## Reviewer notes

### Mechanism

Unverified bytecode. At 0x4eaa: PUSH1 0x20 DUP2 PUSH1 0x80 DUP4 PUSH1 0x00 PUSH1 0x01 PUSH2 0x0bb8 CALL, then the success flag and the 32-byte output are returned to the caller: the shape of the Oraclize library's safer_ecrecover, used by its randomDS proof verification. The code has __callback(bytes32,string) and __callback(bytes32,string,bytes) selectors and owner(); no DELEGATECALL, no SELFDESTRUCT, no EIP-1967 slot, no upgradeTo. Under EIP-8151 a recovery needs more than 3,000 gas, so the call fails for every signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or upgrade path: EIP-1967 implementation slot empty, no upgradeTo selector, no DELEGATECALL opcode in the disassembly.
- Ruled out: an EIP-1271 or gas-forwarding fallback around this call site: the only CALL to address 1 is the 3,000-gas one at 0x4ead.

### Questions

- Which function reaches the 3,000-gas recovery (presumably the randomDS proof check in __callback), and what the contract does when it fails, is read only from bytecode; a decompiled or verified source would settle it.
- Owner 0x590df15d31dcd0261dce944dcdd6f87336b0609e is an account without code (nonce 3); whether it can withdraw or retire anything is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
