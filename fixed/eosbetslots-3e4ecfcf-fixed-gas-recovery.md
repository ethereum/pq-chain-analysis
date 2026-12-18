---
id: eosbetslots-3e4ecfcf-fixed-gas-recovery
format: 2
title: EOSBet slots' oracle bets fail once signature checks cost more gas
status: confirmed
severity: LOW
justification: Oracle-settled bets fail under the new price, but one owner can set every bet to settle in-house.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e4ecfcfdabb36c1f0058694941801cbb11f6582'
  name: EOSBetSlots
  code: verified
  code_url: https://etherscan.io/address/0x3e4ecfcfdabb36c1f0058694941801cbb11f6582#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Raise MINBET_forORACLIZE with setMinBetForOraclize so that no bet waits on the oracle proof.
evidence_level: source
checks:
- id: gas
  source: '0x3e4ecfcfdabb36c1f0058694941801cbb11f6582'
  file: EOSBetSlots.sol
  line: 1001
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the recovery precompile gets a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: gasbyte
  bytecode: '0x3e4ecfcfdabb36c1f0058694941801cbb11f6582'
  has: 6001610bb8f1
  says: the deployed code pushes 3000 gas and calls address 1
  for:
  - evidence-1
- id: verify
  source: '0x3e4ecfcfdabb36c1f0058694941801cbb11f6582'
  file: EOSBetSlots.sol
  lines:
  - 839
  - 843
  has: safer_ecrecover(tosignh, 27, sigr, sigs);
  says: the proof's signature is checked through safer_ecrecover
  for:
  - what
- id: callback
  source: '0x3e4ecfcfdabb36c1f0058694941801cbb11f6582'
  file: EOSBetSlots.sol
  line: 1903
  has: oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0
  says: the oracle callback rejects a bet whose proof fails
  for:
  - what
- id: refund
  source: '0x3e4ecfcfdabb36c1f0058694941801cbb11f6582'
  file: EOSBetSlots.sol
  lines:
  - 1905
  - 1916
  has: data.player.transfer(data.etherReceived);
  says: a failed proof refunds the bet
  for:
  - what
- id: minbet
  call: '0x3e4ecfcfdabb36c1f0058694941801cbb11f6582'
  fn: MINBET_forORACLIZE()(uint256)
  is: '1'
  says: every bet of 1 wei or more uses the oracle
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3e4ecfcfdabb36c1f0058694941801cbb11f6582'
  is: '0'
  says: the game holds no ETH
  for:
  - what
- id: liab
  call: '0x3e4ecfcfdabb36c1f0058694941801cbb11f6582'
  fn: LIABILITIES()(uint256)
  is: '0'
  says: no bet is pending
  for:
  - notes
- id: maxwin
  call: '0x3e4ecfcfdabb36c1f0058694941801cbb11f6582'
  fn: getMaxWin()(uint256)
  is: '0'
  says: the bankroll is empty, so no bet can be placed now
  for:
  - notes
- id: ora1
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: oracle sender nonce in 2021
  for:
  - what
- id: ora2
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'same nonce at the block: no sends since'
  for:
  - what
- id: setter
  source: '0x3e4ecfcfdabb36c1f0058694941801cbb11f6582'
  file: EOSBetSlots.sol
  lines:
  - 1662
  - 1665
  has: MINBET_forORACLIZE = minBet;
  says: the owner sets the bet size from which the oracle is used
  for:
  - action
  - justification
- id: inhouse
  source: '0x3e4ecfcfdabb36c1f0058694941801cbb11f6582'
  file: EOSBetSlots.sol
  lines:
  - 1726
  - 1730
  has: if (betPerCredit < MINBET_forORACLIZE){
  says: bets below that size settle in-house from the block hash, with no proof
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x3e4ecfcfdabb36c1f0058694941801cbb11f6582'
  fn: OWNER()(address)
  is: '0xab58d311c31231444224cae5b2f335b061817d7f'
  says: the owner
  for:
  - action
  - justification
- id: owner-live
  nonce: '0xab58d311c31231444224cae5b2f335b061817d7f'
  min: 185
  says: the owner has sent transactions
  for:
  - justification
- id: owner-plain
  code: '0xab58d311c31231444224cae5b2f335b061817d7f'
  is: empty
  says: the owner is a plain account
  for:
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
- who: r-3e4ecfcf, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: severity: live EOA owner can call setMinBetForOraclize to route all bets off the oracle proof;
    an update path by setting makes PQ-14 LOW, not CRITICAL; title: ''can never settle a bet'' is false; bets settle
    without the oracle once the owner raises MINBET_forORACLIZE; action: should say ''Raise MINBET_forORACLIZE so
    bets no longer depend on the oracle proof'' (the card was edited after this answer)'
- who: reader-20, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: EOSBet slots (verified): oracle-settled bets check the proof with a fixed 3,000-gas recovery,
    but bets below MINBET_forORACLIZE settle in-house from the block hash (lines 1726-1730), and the live owner
    0xab58d311 (plain, 185 transactions) sets that size (setMinBetForOraclize, lines 1662-1665). Re-rated from MEDIUM
    to LOW PQ-14 (a setting fixes it), as the refuter argued; the reader corrected the title, justification, What
    happens and the action (raise the threshold), with checks.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safer_ecrecover calls precompile 1 with constant 3000 gas (EOSBetSlots.sol:1001, bytecode), below EIP-8151's 3,200; failed proof refunds (1903-1916); owner setter 1662"
  claims: "a2dff3dcdbfce8fb30e9544bb8097a92087b04894e8b29ee24b2956a95d816fd"
related: []
---

## What happens

This slots game settles bets from an owner-set size with oracle randomness, whose proof gets exactly 3,000 gas for recovery; smaller bets settle in-house. Under the new price every proof fails, so those bets are refunded. It holds nothing; the oracle has sent nothing since 2021.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x3e4ecfcfdabb36c1f0058694941801cbb11f6582#code) calls the recovery precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

play() sends every bet of at least MINBET_forORACLIZE (1 wei at the block) to an Oraclize random query. __callback (lines 1893-1903) runs oraclize_randomDS_proofVerify__returnCode, whose verifySig calls safer_ecrecover, which calls precompile 1 with gas 3000 (line 1001). Under EIP-8151 the call runs out of gas, the recovered address does not match the session key, the proof is rejected and, with REFUNDSACTIVE true, the player's bet is refunded (lines 1903-1916). No proxy, no DELEGATECALL, no setter for the gas: the amount cannot change. OWNER is an EOA (nonce 185) that can pause or self-destruct but not fix the gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: not a proxy (tool facts), the 3000 is a literal in bytecode (0x610bb8 before CALL to 0x01).
- Ruled out: a bet path without the oracle: small bets resolve in-house only below MINBET_forORACLIZE, which is 1 wei at the block, so every bet uses the oracle.
- Ruled out: funds locked: a failed proof refunds the bet while REFUNDSACTIVE is true, and LIABILITIES is 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
