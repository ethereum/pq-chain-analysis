---
id: eosbetdice-7e03b8f8-fixed-gas-recovery
format: 2
title: EOSBet dice oracle bets fail their proof check once EIP-8151 is live
status: confirmed
severity: LOW
justification: The oracle's proof check gets a fixed 3,000 gas; the live owner can route every bet to the in-house
  path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e03b8f86b9cfade0328a4a2c7588a659972129b'
  name: EOSBetDice
  code: verified
  code_url: https://etherscan.io/address/0x7e03b8f86b9cfade0328a4a2c7588a659972129b#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Raise the oracle bet threshold with setMinBetForOraclize, or pause the game, before EIP-8151 activates.
evidence_level: source
checks:
- id: fixed-gas
  source: '0x7e03b8f86b9cfade0328a4a2c7588a659972129b'
  file: EOSBetDice.sol
  line: 1001
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile at address 1 gets a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: fixed-gas-code
  bytecode: '0x7e03b8f86b9cfade0328a4a2c7588a659972129b'
  has: 6001610bb8f1
  says: the deployed code calls address 1 with 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: refund-callback
  source: '0x7e03b8f86b9cfade0328a4a2c7588a659972129b'
  file: EOSBetDice.sol
  lines:
  - 1870
  - 1880
  has: data.player.transfer(data.etherReceived);
  says: a failed proof refunds the player's bet while refunds are on
  for:
  - what
  - whose
- id: minbet-setter
  source: '0x7e03b8f86b9cfade0328a4a2c7588a659972129b'
  file: EOSBetDice.sol
  lines:
  - 1673
  - 1677
  has: MINBET_forORACLIZE = minBet;
  says: the owner sets the oracle bet threshold
  for:
  - action
  - evidence-2
  - justification
- id: inhouse
  source: '0x7e03b8f86b9cfade0328a4a2c7588a659972129b'
  file: EOSBetDice.sol
  line: 1739
  has: if (betPerRoll < MINBET_forORACLIZE) {
  says: bets below the threshold are settled in house without the oracle
  for:
  - action
  - evidence-2
  - justification
  - what
- id: minbet-now
  call: '0x7e03b8f86b9cfade0328a4a2c7588a659972129b'
  fn: MINBET_forORACLIZE()(uint256)
  is: '1'
  says: the threshold is 1 wei, so every bet goes to the oracle
  for:
  - what
- id: owner
  call: '0x7e03b8f86b9cfade0328a4a2c7588a659972129b'
  fn: OWNER()(address)
  is: '0xab58d311c31231444224cae5b2f335b061817d7f'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-live
  nonce: '0xab58d311c31231444224cae5b2f335b061817d7f'
  is: 185
  says: the owner is an account that has sent transactions
  for:
  - justification
- id: liabilities
  call: '0x7e03b8f86b9cfade0328a4a2c7588a659972129b'
  fn: LIABILITIES()(uint256)
  is: '0'
  says: no bet is waiting on the oracle
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7e03b8f86b9cfade0328a4a2c7588a659972129b'
  is: '0'
  says: the game holds no ETH
  for:
  - what
- id: cb1-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: callback sender count in August 2021
  for:
  - what
- id: cb1-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: callback sender count in January 2022
  for:
  - what
- id: cb1-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged since January 2022
  for:
  - what
- id: cb2-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the other callback sender's count at block 12,000,000
  for:
  - what
- id: cb2-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged since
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
- who: r-7e03b8f8, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: EOSBetDice (verified): the oracle proof check gives ecrecover a constant 3,000 gas, but the live
    owner can route every bet to the in-house block-hash path with setMinBetForOraclize (no signature), as on the
    other EOSBet games: re-rated from MEDIUM to LOW PQ-14. Refunds are on; the bankroll is empty and no bet waits.
    The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safer_ecrecover calls address 1 with 3000 gas (EOSBetDice.sol:1001, bytecode), a failed proof refunds (1870-1880), and the live owner can set MINBET_forORACLIZE (1673) or pause (1653)"
  claims: "65d781a2ae7fe1a27403ba715182602399de8ef3f3d28c954211b95c7dfa55fa"
related: []
---

## What happens

This dice game checks the oracle's randomness proof with a fixed 3,000 gas for each signature, which fails under the new price, so an oracle bet is refunded instead of settled. Today every bet goes to the oracle, whose known senders have sent nothing since January 2022. The game holds no ETH.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x7e03b8f86b9cfade0328a4a2c7588a659972129b#code) calls the signature precompile with a constant 3,000 gas.
- [setMinBetForOraclize](https://etherscan.io/address/0x7e03b8f86b9cfade0328a4a2c7588a659972129b#code) lets the owner send bets below a threshold to the in-house path.

## Reviewer notes

### Mechanism

play() resolves a bet in house (blockhash) when betPerRoll < MINBET_forORACLIZE, else queries Oraclize random. __callback runs oraclize_randomDS_proofVerify__returnCode, whose verifySig uses safer_ecrecover with call(3000, 1, ...). Under EIP-8151 the call runs out of gas, the proof fails and, with REFUNDSACTIVE true, the bet is refunded. MINBET_forORACLIZE is 1 at the block, so all bets go to the oracle; the owner (an EOA with 185 transactions) can raise it via setMinBetForOraclize. getMaxWin is 0 at the block (the bankroll is empty), so play() reverts for any bet today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: funds lost: a failed proof refunds the bet while REFUNDSACTIVE is true (it is), and refund() also returns a bet after ORACLIZEQUERYMAXTIME.
- Ruled out: a dead owner: OWNER is an EOA with nonce 185.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
