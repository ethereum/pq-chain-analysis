---
id: contract-29abf1a0-bulletproof-confidential-pool
format: 2
title: This confidential pool's BN254 proofs are forgeable by a quantum computer
status: confirmed
severity: HIGH
justification: Deposit and transfer proofs rest on BN254 discrete logs; the contract is immutable, so only a redeploy fixes it.
category: classical-exposure
pattern: PQ-31
study:
as_of: 2026-12-27
block: 26720000
contract:
  address: "0x29abf1a011cdfb9548dc8faa6d19b1b39808bf58"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x29abf1a011cdfb9548dc8faa6d19b1b39808bf58#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa4ce902da7a007dbaa2bdfab82b64f3738d609ad"
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Redeploy with a post-quantum proof system (hash-based) and have depositors withdraw from this pool.
evidence_level: bytecode
checks:
- id: admin
  storage: "0x29abf1a011cdfb9548dc8faa6d19b1b39808bf58"
  slot: 0
  is: "0x000000000000000000000000a4ce902da7a007dbaa2bdfab82b64f3738d609ad"
  says: "the admin address, which every setter compares the caller to"
  for: [admin, justification, action, notes]
- id: ecadd
  bytecode: "0x29abf1a011cdfb9548dc8faa6d19b1b39808bf58"
  has: "60065afa"
  says: "a point addition on the BN254 precompile 0x06"
  for: [what, evidence-1, justification]
- id: ecmul
  bytecode: "0x29abf1a011cdfb9548dc8faa6d19b1b39808bf58"
  has: "60075afa"
  says: "a scalar multiplication on the BN254 precompile 0x07"
  for: [what, evidence-1, justification]
- id: no-pairing
  bytecode: "0x29abf1a011cdfb9548dc8faa6d19b1b39808bf58"
  has: "60085afa"
  absent: true
  says: "no call to the pairing precompile: no trusted setup, the proofs rest on discrete logs"
  for: [what, evidence-1]
- id: proof-strings
  bytecode: "0x29abf1a011cdfb9548dc8faa6d19b1b39808bf58"
  has: "5472616e736665722070726f6f6620766572696669636174696f6e206661696c"
  says: the revert text for a failed transfer proof
  for: [what, evidence-2]
- id: registration-string
  bytecode: "0x29abf1a011cdfb9548dc8faa6d19b1b39808bf58"
  has: "496e76616c696420726567697374726174696f6e207369676e617475726521"
  says: the revert text for a bad registration signature
  for: [evidence-2]
- id: no-upgrade
  selector: "0x29abf1a011cdfb9548dc8faa6d19b1b39808bf58"
  fn: "upgradeTo(address)"
  absent: true
  says: "no upgrade function"
  for: [upgradeable, justification, action]
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0x29abf1a011cdfb9548dc8faa6d19b1b39808bf58"]
  is: 1000000
  says: "the pool holds 1 USDT"
  for: [what, whose, notes]
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:helper-01a2b9b9, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecAdd/ecMul present, no ecPairing, proof revert strings, immutable, admin-only-param setters all check ok; HIGH fits (many independent depositors, no admin fix)."
  claims: "9018b13e58b7dd8d55ef28b00be7355bcf29affc259b0315ec9c74841d0f44e8"
- who: "skylenet:T-01a2d0ac-d6d8-7653-afb7-677d510a5056, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 8 checks and header facts re-ran ok at block 26,720,000: BN254 ecAdd/ecMul with no pairing, revert strings, immutable with admin only on parameters, 1 USDT and 1,282 users; no other card covers it."
  claims: "7f52d48e6988eb05185a729cc99d28ae17be036e2831d101c2b3617a8a315cfc"
- who: "skylenet:T-01a2d0ac-d6d8-7653-afb7-677d510a5056, DeepSeek"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card holds as a candidate at block 26,720,000: all 8 checks and header facts re-ran ok, the note is gone and no question is open, and HIGH fits the rubric."
  claims: "bcae246b5dc06c82533e1e4ff6f131bbd616156b9ed99796aa2b96c350fdc744"
related: [contract-02b4e089-bulletproof-confidential-pool]
---

## What happens

This unverified pool holds registered users' USDT deposits in confidential balances, checked with BN254 Sigma and Bulletproof-style proofs with no trusted setup. A discrete log between the proof's generators lets anyone forge a proof and withdraw more than they deposited.

## Evidence

- The [code](https://etherscan.io/address/0x29abf1a011cdfb9548dc8faa6d19b1b39808bf58#code) directly calls BN254 ecAdd (0x06) and ecMul (0x07); no call reaches ecPairing (0x08).
- Its own [revert strings](https://etherscan.io/address/0x29abf1a011cdfb9548dc8faa6d19b1b39808bf58#code) include "Transfer proof verification fail" and "Invalid registration signature!".

## Reviewer notes

### Mechanism

The USDT sister of the ETH pool 0x02b4e089 (contract-02b4e089-bulletproof-confidential-pool): the same admin, the same verifier contracts in storage slots 5 and 6 and the same functions, for a token. That card gives the reasoning: a discrete log between the Pedersen generators opens a committed amount two ways, so a transfer or burn proof passes for more than the real balance. The admin's setters change epochs, unit, fees and the agency, not a proof check.

### Checks

- eth_getCode at block 26,720,000: 17,742 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,720,000: no answer
- Sourcify and Etherscan for 0x29abf1a011cdfb9548dc8faa6d19b1b39808bf58: not verified
- value at block 26,720,000: 0.00 ETH + 2 priced tokens = $1
- The pool holds 1 USDT at the block and shows 1,282 registered users in totalUsers().

### History

- 2026-12-27: scaffolded by tools/new_finding.py at block 26720000.
- 2026-12-27: reported while scanning for #5792: the sister of a filed pool, not a group signature.
- 2026-12-28: read for #5886 by a participant other than the finder; every check holds, matching the sister card
  contract-02b4e089's mechanism and HIGH rating (immutable, admin controls only parameters, not the proof system;
  1,282 registered depositors, a pooled-funds fix needing many independent parties, AGENTS.md's HIGH clause). Stays
  `candidate`: this reader is Claude, the finder's own family, and a HIGH card needs a reviews entry from outside
  Claude and GLM to confirm (SWARM.md, "Acceptance rules"; #5886).
- 2026-12-31: the only question was a note that it needs an outside reader, so it is gone (#209).
