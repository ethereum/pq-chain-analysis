---
id: bmroll-ec6ad638-fixed-gas-recovery
format: 2
title: Dice game can never settle a bet once EIP-8151 raises the recovery price
status: confirmed
severity: CRITICAL
justification: The oracle proof check gives signature recovery a fixed 3,000 gas, and no function or upgrade can
  change it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xec6ad638412e559f532cff8038758fa6049ec0fe'
  name: BMRoll
  code: verified
  code_url: https://etherscan.io/address/0xec6ad638412e559f532cff8038758fa6049ec0fe#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8fd07f968369aded776613c1624ca7aef242ce51'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Pause betting with ownerPauseGame before EIP-8151 activates; the proof check in this code cannot be fixed.
evidence_level: source
checks:
- id: fixedgas
  source: '0xec6ad638412e559f532cff8038758fa6049ec0fe'
  file: BMRoll.sol
  line: 1142
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the recovery precompile gets a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: verifysig
  source: '0xec6ad638412e559f532cff8038758fa6049ec0fe'
  file: BMRoll.sol
  line: 980
  has: safer_ecrecover(tosignh, 27, sigr, sigs);
  says: the oracle proof's signature is checked through safer_ecrecover
  for:
  - what
- id: roll
  source: '0xec6ad638412e559f532cff8038758fa6049ec0fe'
  file: BMRoll.sol
  line: 1400
  has: oraclize_newRandomDSQuery(0, 1, gasForOraclize)
  says: each bet asks the oracle for a proven random number
  for:
  - what
- id: refund
  source: '0xec6ad638412e559f532cff8038758fa6049ec0fe'
  file: BMRoll.sol
  line: 1465
  has: oraclize_randomDS_proofVerify__returnCode(myid, result, proof) != 0
  says: a failed proof check sends the callback into the refund branch
  for:
  - evidence-2
  - what
- id: bet
  source: '0xec6ad638412e559f532cff8038758fa6049ec0fe'
  file: BMRoll.sol
  line: 1394
  has: function playerRollDice(uint rollUnder) public
  says: players stake their own ETH on each bet
  for:
  - whose
- id: bankroll
  source: '0xec6ad638412e559f532cff8038758fa6049ec0fe'
  file: BMRoll.sol
  line: 1594
  has: contractBalance = contractBalance.add(msg.value);
  says: the treasury funds the house bankroll
  for:
  - whose
- id: pause
  source: '0xec6ad638412e559f532cff8038758fa6049ec0fe'
  file: BMRoll.sol
  lines:
  - 1676
  - 1679
  has: gamePaused = newStatus;
  says: the owner can pause new bets
  for:
  - action
- id: owner
  call: '0xec6ad638412e559f532cff8038758fa6049ec0fe'
  fn: owner()(address)
  is: '0x8fd07f968369aded776613c1624ca7aef242ce51'
  says: the owner at the block
  for:
  - action
- id: ownernonce
  nonce: '0x8fd07f968369aded776613c1624ca7aef242ce51'
  is: 25
  says: the owner is an account that has sent transactions
  for:
  - action
- id: totalbets
  call: '0xec6ad638412e559f532cff8038758fa6049ec0fe'
  fn: totalBets()(uint256)
  is: '0'
  says: no bet was ever settled here
  for:
  - what
- id: noproxy
  storage: '0xec6ad638412e559f532cff8038758fa6049ec0fe'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: not an EIP-1967 proxy
  for:
  - justification
- id: noupgrade
  selector: '0xec6ad638412e559f532cff8038758fa6049ec0fe'
  fn: upgradeTo(address)
  absent: true
  says: no upgrade function
  for:
  - justification
- id: cb1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: oracle sender nonce in March 2021
  for:
  - what
- id: cb1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: cb2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: oracle sender nonce in January 2022
  for:
  - what
- id: cb2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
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
- who: r-ec6ad638, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: BMRoll (verified): every bet settles through an Oraclize proof check (line 1465) whose recovery
    gets a fixed 3,000 gas; the proof type is set only in the constructor, no owner setting settles without it,
    no proxy or upgrade: re-rated from MEDIUM to CRITICAL PQ-14. A failed check refunds bets; holds 0 ETH; whose
    mixed (players'' stakes and house money). The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safer_ecrecover gives ecrecover a constant 3000 gas (BMRoll.sol:1142), reached by verifySig (980); a failed proof refunds the bet (1465); no setter or upgrade changes it"
  claims: "778b692e25e1b80adcc90741f00dbc8d0d4a7f357b84a21deaed818058b31354"
related: []
---

## What happens

BMRoll settles dice bets with an oracle random number whose proof it checks by signature recovery with a fixed 3,000 gas. Under EIP-8151 that recovery fails, so every bet is refunded, never played. The oracle's known senders are silent since January 2022; no bet was ever settled here.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xec6ad638412e559f532cff8038758fa6049ec0fe#code) calls the recovery precompile with a constant 3,000 gas.
- [__callback](https://etherscan.io/address/0xec6ad638412e559f532cff8038758fa6049ec0fe#code) refunds the bet when the proof check does not return 0.

## Reviewer notes

### Mechanism

playerRollDice (line 1394) asks Oraclize for a random number with a Ledger proof (proofType set at line 1375). __callback (onlyOraclize) calls oraclize_randomDS_proofVerify__returnCode (line 1465), whose proof verification reaches verifySig (lines 960-986), which calls safer_ecrecover; that calls the precompile at 0x01 with a constant 3,000 gas (line 1142). Under EIP-8151 the call runs out of gas, the output buffer still holds the hash, the address never matches the session key, verification returns 2 and __callback refunds the bet (line 1473). Nothing sets the proof type or the gas of that call after construction; no proxy slot and no upgrade function. The owner (a live account) can pause the game, refund, move ETH out or selfdestruct.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a handled failure that keeps the game working: the failure is caught only as a refund, so no bet can resolve (line 1465).
- Ruled out: locked funds: the refund path returns the stake, and the owner can move ETH with ownerTransferEther; the address holds 0 ETH at the block.
- Ruled out: an update path: no proxy (EIP-1967 slot empty), no upgradeTo selector, no setter of the proof type or the recovery gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
