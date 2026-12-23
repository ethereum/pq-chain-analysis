---
id: ejackpot-e0566208-fixed-gas-recovery
format: 2
title: Jackpot game can never settle a bet once EIP-8151 raises the recovery price
status: confirmed
severity: CRITICAL
justification: Its randomness proof check gives the recovery a fixed 3,000 gas, and the code cannot be changed.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0566208e3a66078e109bae35ce6e82417d89833'
  name: EJackpot
  code: verified
  code_url: https://etherscan.io/address/0xe0566208e3a66078e109bae35ce6e82417d89833#code
  copies: 1
  upgradeable: 'no'
  admin: '0xab1b521cdb2235cab3083f100280f81c13994a60'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Withdraw any funds and stop taking bets before EIP-8151 activates; this code cannot be changed.
evidence_level: source
checks:
- id: fixed-gas
  source: '0xe0566208e3a66078e109bae35ce6e82417d89833'
  file: EJackpot.sol
  line: 1310
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the recovery precompile gets a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: fixed-gas-code
  bytecode: '0xe0566208e3a66078e109bae35ce6e82417d89833'
  has: 60006001610bb8f1
  says: the deployed code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
- id: callback
  source: '0xe0566208e3a66078e109bae35ce6e82417d89833'
  file: EJackpot.sol
  line: 1779
  has: require(oraclize_randomDS_proofVerify__returnCode(
  says: the callback reverts unless the randomness proof verifies
  for:
  - evidence-2
  - what
- id: payout
  source: '0xe0566208e3a66078e109bae35ce6e82417d89833'
  file: EJackpot.sol
  line: 1800
  has: query.user.transfer(prize);
  says: the player's prize is paid only in the callback's settlement
  for:
  - evidence-2
  - whose
- id: play
  source: '0xe0566208e3a66078e109bae35ce6e82417d89833'
  file: EJackpot.sol
  line: 1743
  has: function play(address payable referrer) external payable
  says: players send their bet in ETH
  for:
  - whose
- id: withdraw
  source: '0xe0566208e3a66078e109bae35ce6e82417d89833'
  file: EJackpot.sol
  lines:
  - 1938
  - 1940
  has: function withdraw(uint amount) external onlyOwner
  says: the owner can withdraw ETH without the oracle
  for:
  - action
- id: owner
  call: '0xe0566208e3a66078e109bae35ce6e82417d89833'
  fn: owner()(address)
  is: '0xab1b521cdb2235cab3083f100280f81c13994a60'
  says: the owner is set at the block
  for:
  - action
- id: no-proxy
  storage: '0xe0566208e3a66078e109bae35ce6e82417d89833'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0xe0566208e3a66078e109bae35ce6e82417d89833'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: opened
  call: '0xe0566208e3a66078e109bae35ce6e82417d89833'
  fn: openedCases()(uint256)
  is: 0
  says: no bet has ever been placed
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe0566208e3a66078e109bae35ce6e82417d89833'
  is: 0
  says: the game holds no ETH
  for:
  - what
- id: cb1
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: one known callback sender's count in 2021
  for:
  - what
- id: cb2
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: cb3
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: the other known sender's count in January 2022
  for:
  - what
- id: cb4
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
- who: r-e0566208, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: eJackpot (verified): a bet settles only after an Oraclize proof check whose recovery gets a fixed
    3,000 gas; not a proxy, no upgrade: re-rated from MEDIUM to CRITICAL PQ-14 (fixed gas, no update path). Never
    played, holds 0 ETH; the live owner can withdraw without the oracle, which the action says. The oracle has sent
    nothing since January 2022. The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySig (EJackpot.sol:1157) recovers via safer_ecrecover's call(3000,1,...) (line 1310), required by __callback (line 1779); code is immutable, all checks pass"
  claims: "93b2a0a64e05df3a08be642c937c70e8c214e83f1c724ab771702c7f3f6ef611"
related: []
---

## What happens

A bet is settled only when the oracle's callback carries a randomness proof whose signatures pass a recovery given a fixed 3,000 gas. Under EIP-8151 that recovery fails, so no bet settles. Nobody has played: the game holds no ETH and the oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xe0566208e3a66078e109bae35ce6e82417d89833#code) calls the recovery with a constant 3,000 gas; the deployed code holds the same call.
- [__callback](https://etherscan.io/address/0xe0566208e3a66078e109bae35ce6e82417d89833#code) requires the proof check to pass before it pays the prize.

## Reviewer notes

### Mechanism

play (line 1743) takes a bet and sends an Oraclize random query. __callback (line 1779) requires oraclize_randomDS_proofVerify__returnCode to return 0; that runs verifySig on the session key and the Ledger key, which call safer_ecrecover, whose assembly does call(3000, 1, ...) (line 1310). Under EIP-8151 a recovery costs more than 3,000 gas, the call fails, sigok is false, the proof check returns 2 and the callback reverts, so calculateProfit never pays. The owner's withdraw (line 1938) still moves any ETH out. No proxy slot and no upgrade function: the gas cannot be changed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a handled failure: a failed call returns sigok false, the proof check returns a non-zero code and the callback's require reverts (lines 1209-1220, 1779).
- Ruled out: an update path: EIP-1967 slot empty, no upgradeTo selector, not a proxy.
- Ruled out: funds at stake today: openedCases is 0 and the balance is 0 at the block; the owner (an EOA, nonce 148) could fund it and restart it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
