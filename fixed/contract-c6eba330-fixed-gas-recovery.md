---
id: contract-c6eba330-fixed-gas-recovery
format: 2
title: Dice game's oracle randomness check fails for good once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: The proof check gives signature recovery a fixed 3,000 gas and the code cannot change, so no bet
  can settle.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc6eba3304c888cfdfa7d1f6d0ec9fea6e88d962e'
  code: bytecode
  code_url: https://etherscan.io/address/0xc6eba3304c888cfdfa7d1f6d0ec9fea6e88d962e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Retire this game before EIP-8151 activates and tell players to withdraw their balances; its code cannot
  be changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xc6eba3304c888cfdfa7d1f6d0ec9fea6e88d962e'
  has: 60006001610bb8f1
  says: a CALL to address 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: proof-check
  bytecode: '0xc6eba3304c888cfdfa7d1f6d0ec9fea6e88d962e'
  has: 7f4c00000000000000000000000000000000000000000000000000000000000000
  says: the code checks the 'L' prefix of an Oraclize Ledger proof
  for:
  - evidence-1
  - what
- id: callback
  selector: '0xc6eba3304c888cfdfa7d1f6d0ec9fea6e88d962e'
  fn: __callback(bytes32,string,bytes)
  says: the oracle callback that carries a proof is present
  for:
  - what
- id: dice
  selector: '0xc6eba3304c888cfdfa7d1f6d0ec9fea6e88d962e'
  fn: throwDice(uint256)
  says: the game takes bets through throwDice
  for:
  - what
- id: withdraw
  selector: '0xc6eba3304c888cfdfa7d1f6d0ec9fea6e88d962e'
  fn: withdraw(uint256)
  says: players have a withdraw function
  for:
  - action
- id: no-proxy
  storage: '0xc6eba3304c888cfdfa7d1f6d0ec9fea6e88d962e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - evidence-2
  - justification
- id: no-upgrade
  selector: '0xc6eba3304c888cfdfa7d1f6d0ec9fea6e88d962e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: bets
  call: '0xc6eba3304c888cfdfa7d1f6d0ec9fea6e88d962e'
  fn: getTotalBets()(uint256)
  is: 0
  says: the game's bet counter is zero at the block
  for:
  - what
- id: sender-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: an Oraclize callback sender's count at block 12,000,000
  for:
  - what
- id: sender-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'unchanged at the block: it has sent nothing since'
  for:
  - what
- id: sender2-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the other callback sender's count in August 2021
  for:
  - what
- id: sender2-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: sender2-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'unchanged at the block: nothing sent since January 2022'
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
- who: r-c6eba330, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize dice game whose proof check, run by both callbacks, gives ecrecover a fixed
    3,000 gas; under EIP-8151 every proof fails and no bet can settle. The owner is fixed in the code and can only
    set the oracle gas price; no upgrade: PQ-14, CRITICAL from MEDIUM by the fixed-gas rule. Holds 0 ETH and has
    taken no bets; the oracle path is dormant, not closed. Refuter agrees. Candidate at bytecode level with open
    questions.'
- who: "reader-25"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the 0x01 call in the proof check both callbacks run gets a fixed 3,000 gas; the code-fixed owner can only set the gas price; no upgrade"
  claims: "ce9e07ee97166a80d7ddd8c3ce95f565c241a2f0d49587635cdd5dc97fdf4f13"
related: []
---

## What happens

This dice game settles bets in an oracle callback that checks a randomness proof, giving each signature recovery a fixed 3,000 gas. Under EIP-8151 recovery costs more, so every proof fails and no bet can settle. Its bet count is zero; the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0xc6eba3304c888cfdfa7d1f6d0ec9fea6e88d962e#code) calls the signature precompile with a constant 3,000 gas inside the oracle proof check.
- The [contract](https://etherscan.io/address/0xc6eba3304c888cfdfa7d1f6d0ec9fea6e88d962e#code) has no proxy slot and no upgrade function, so that gas amount cannot change.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and a decompiler. It embeds the Oraclize library: the OAR at slot 0 (0x1d3b...06ed) resolves the connector 0x3dbd...dcf6 held in slot 1. throwDice(uint256) debits the caller's internal balance, queries Oraclize random data and records the bet. __callback(bytes32,string,bytes) checks msg.sender against the connector's cbAddress(), then the randomDS proof: the 'L','P',1 prefix (PUSH32 0x4c.. at 0x10c5, 0x50.. at 0x1117) and the Ledger session-key signatures through safer_ecrecover, whose CALL to 0x01 at 0x32dc gets a literal 3,000 gas (PUSH2 0x0bb8). When that call fails, the library reads its input buffer back as the signer, the comparison fails and the proof is rejected. Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so every proof is rejected. There is one such call site in the code. Player balances are credited by deposit(address,uint256) from the funds contract in slot 5 and paid out by withdraw(uint256) through the contract in slot 6 (both 0xb958...1619, which holds no ETH at the block).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade path: no EIP-1967 implementation slot, no upgradeTo selector, no DELEGATECALL in the code; the only setter, selector 0xf8901566 restricted to 0x0d5330ed..., sets the oracle callback gas, not the recovery gas.
- Ruled out: the path being closed for good: the connector's admin (slot 3, 0xa35f...61cb, an account with nonce 640) can register callback senders, so callbacks can resume.
- Ruled out: handled failure: the success flag of the 3,000-gas call is not what decides the proof; the recovered address compared is the stale input, which never matches.
- Ruled out: value: the game holds 0 ETH and its funds contract 0xb958...1619 holds 0 ETH at the block.

### Questions

- Confirm by simulation with EIP-8151 gas prices that __callback reverts for a valid Ledger proof (read here from bytecode only).
- Does a placed bet have any refund path if its callback never settles? The decompiled code shows none, but it is not verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
