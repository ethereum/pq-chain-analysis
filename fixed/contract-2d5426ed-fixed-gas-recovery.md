---
id: contract-2d5426ed-fixed-gas-recovery
format: 2
title: Betting game cannot verify its oracle's random numbers once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: The proof check gives recovery a fixed 3,000 gas, too little under EIP-8151, and the code cannot
  be changed.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d5426edba78238d71ccbdbb6947959037fda532'
  code: bytecode
  code_url: https://etherscan.io/address/0x2d5426edba78238d71ccbdbb6947959037fda532#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Stop new bets with updateMaxMinComparables before EIP-8151 activates; this code cannot be changed, so settling
  bets needs a new game.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x2d5426edba78238d71ccbdbb6947959037fda532'
  has: 60208160808360006001610bb8f1
  says: the code calls precompile 0x01 (signature recovery) with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: random
  bytecode: '0x2d5426edba78238d71ccbdbb6947959037fda532'
  has: 72616e646f6d
  says: the code holds the string 'random', the Oraclize random data source it queries
  for:
  - what
- id: callback
  selector: '0x2d5426edba78238d71ccbdbb6947959037fda532'
  fn: __callback(bytes32,string,bytes)
  says: the code has the Oraclize callback that carries a proof
  for:
  - what
- id: resolver
  storage: '0x2d5426edba78238d71ccbdbb6947959037fda532'
  slot: '0x0'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: the stored oracle resolver is the Oraclize address resolver
  for:
  - what
- id: bet-range
  bytecode: '0x2d5426edba78238d71ccbdbb6947959037fda532'
  has: 600d543411806101e35750600e543410
  says: the fallback compares the ETH sent with the stored maximum (slot 13) and minimum (slot 14) bet
  for:
  - what
  - whose
- id: bet-max
  storage: '0x2d5426edba78238d71ccbdbb6947959037fda532'
  slot: '0xd'
  is: '0x000000000000000000000000000000000000000000000000016345785d8a0000'
  says: the maximum bet is 0.1 ETH
  for:
  - notes
- id: bet-min
  storage: '0x2d5426edba78238d71ccbdbb6947959037fda532'
  slot: '0xe'
  is: '0x000000000000000000000000000000000000000000000000002386f26fc10000'
  says: the minimum bet is 0.01 ETH
  for:
  - notes
- id: no-proxy
  storage: '0x2d5426edba78238d71ccbdbb6947959037fda532'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-1
  - justification
- id: no-upgrade
  selector: '0x2d5426edba78238d71ccbdbb6947959037fda532'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-1
  - justification
- id: refund
  selector: '0x2d5426edba78238d71ccbdbb6947959037fda532'
  fn: refundTransfer(address,uint256)
  says: the code has a refund function the owner calls to send ETH out
  for:
  - notes
- id: owner
  storage: '0x2d5426edba78238d71ccbdbb6947959037fda532'
  slot: '0xb'
  is: '0x000000000000000000000000711a303e020f12ec5b6a858fbd64aa8cc9c5b228'
  says: the owner checked by the owner-only functions is 0x711a…b228
  for:
  - action
- id: owner-live
  nonce: '0x711a303e020f12ec5b6a858fbd64aa8cc9c5b228'
  min: 49
  says: the owner is an account that has sent transactions
  for:
  - action
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2d5426edba78238d71ccbdbb6947959037fda532'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: orc1-2021
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first Oraclize callback sender's transaction count in March 2021
  for:
  - evidence-2
  - what
- id: orc1-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: 'unchanged at the block: it has sent nothing since'
  for:
  - evidence-2
  - what
- id: orc2-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second Oraclize callback sender's count in August 2021
  for:
  - what
- id: orc2-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: orc2-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'unchanged at the block: it has sent nothing since January 2022'
  for:
  - what
- id: refund-on-fail
  bytecode: '0x2d5426edba78238d71ccbdbb6947959037fda532'
  has: 5b60ff1615610e9157604080516001815290517f1f8ae3f0d7c6d810dad23ecd5371e191555098c95147308c8220a7c10255a8de9181900360200190a1600086815260216020526040808220549051600160a060020a039091169185156108fc02918691818181858888f193505050501515610e6557fe
  says: on a failed proof the callback emits an event and sends the stored bet back to its bettor
  for:
  - what
- id: retire-setter
  bytecode: '0x2d5426edba78238d71ccbdbb6947959037fda532'
  has: 5b600b5433600160a060020a039081169116146116285760006000fd5b600d849055600e839055
  says: an owner-only function writes the maximum bet (slot 13) and the minimum bet (slot 14)
  for:
  - action
- id: owner-deposit
  bytecode: '0x2d5426edba78238d71ccbdbb6947959037fda532'
  has: 5b600b546000908190819033600160a060020a0390811691161461026357
  says: the fallback skips the bet logic when the sender is the owner, so the owner's ETH is kept as bankroll
  for:
  - whose
- id: owner-eoa
  code: '0x711a303e020f12ec5b6a858fbd64aa8cc9c5b228'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: owner-refund
  bytecode: '0x2d5426edba78238d71ccbdbb6947959037fda532'
  has: 5b600b5433600160a060020a039081169116146115be5760006000fd5b604051600160a060020a0383169082156108fc029083906000818181858888f1
  says: refundTransfer checks the caller against the owner in slot 11 and sends ETH with no recovery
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
- who: r-2d5426ed, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/gas: under EIP-8151 a failed proof does not leave the bet stuck: the callback emits an
    event and returns the stored bet to its bettor; the card should say bets are refunded instead of settled; action:
    refunds need no deadline (refundTransfer is owner-only and uses no recovery); it should say: stop new bets before
    activation with updateMaxMinComparables (max below min), and refund any open bets; whose: the owner funds the
    bankroll through the fallback, so whose should be mixed, not users (the card was edited after this answer)'
- who: reader-21, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize betting game (judged from bytecode): the proof''s recovery call gives 0x01
    a constant 3,000 gas, no proxy or upgrade path, so PQ-14 CRITICAL (re-rated from MEDIUM). Corrections from the
    refuter, each backed by its bytecode checks: a failed proof refunds the bet (what-2 now says so), refunds need
    no deadline because the owner-only refundTransfer uses no recovery, so the action is now to stop new bets with
    updateMaxMinComparables; whose is mixed (the fallback keeps the owner''s ETH as bankroll). Holds 0 ETH; oracle
    silent since January 2022. Candidate on bytecode evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: fixed-gas settles the 3,000-gas call to 0x01 (610bb8f1); no-proxy/no-upgrade settle 'cannot be changed'; refund-on-fail and idle-oracle nonce checks settle the refund and dormancy claims"
  claims: "2dae670ff361cc79c58f4921768cc689046a37c4dfa10a30778a7ef7f8db1400"
related: []
---

## What happens

This betting game settles bets with Oraclize random numbers and checks their signed proof. Its check gives signature recovery a fixed 3,000 gas, too little under EIP-8151, so every bet is refunded, never settled. It holds no ETH; the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0x2d5426edba78238d71ccbdbb6947959037fda532#code) calls signature recovery with a constant 3,000 gas and has no upgrade function.
- The oracle's callback sender [0x2658…2d51](https://etherscan.io/address/0x26588a9301b0428d95e6fc3a5024fce8bec12d51) sent no transaction between block 12,000,000 and block 26,438,999.

## Reviewer notes

### Mechanism

The fallback takes bets when the value lies between the stored minimum (0.01 ETH, slot 14) and maximum (0.1 ETH, slot 13) and asks the Oraclize resolver (slot 0) for a random number. __callback(bytes32,string,bytes) verifies the oracle's randomDS proof; its signature routine (code at 0x3361) writes hash, v, r, s to memory and calls precompile 0x01 with a constant 3,000 gas (bytes 60208160808360006001610bb8f1 at 0x3382), the oraclizeAPI safer_ecrecover. Under EIP-8151 a successful recovery costs more than 3,000 gas, so the call fails for every signature and the proof is rejected; bets can no longer settle. The code has no proxy slot, no upgrade function and no DELEGATECALL to replace it. When the proof fails, the callback emits an event and sends the stored bet back to the bettor. The owner (slot 11, an account with 49 transactions) can move ETH out with refundTransfer, which checks the caller against slot 11 and uses no recovery, so ETH sent in is not locked; an owner-only setter writes the maximum and minimum bet (slots 13 and 14), which can stop new bets. The fallback keeps the owner's own ETH as bankroll.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: the EIP-1967 slot is empty and upgradeTo is absent; the gas amount is a PUSH2 constant in the code.
- Ruled out: a handled failure: the recovery's result feeds the proof check; no second recovery path with forwarded gas exists (the only call to 0x01 is the 3,000-gas one).
- Ruled out: locked funds: the address holds 0 ETH at the block and an owner-only refundTransfer exists, so impact is liveness, not funds-locked.
- Ruled out: a closed path: the oracle's two known callback senders are idle since January 2022, but a sender nobody can list may exist, so the path is dormant, not closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
