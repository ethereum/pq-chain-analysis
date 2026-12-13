---
id: market-0971b169-signed-shortcut-lost
format: 2
title: DAI market borrowers whose accounts take real code lose signed withdrawals
status: confirmed
severity: INFORMATIONAL
justification: A borrower loses only the signed way, and only by moving its account to real code; a direct withdraw
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0971b1690d101169bfca4715897ad3a9b3c39b26'
  name: Market
  code: verified
  code_url: https://etherscan.io/address/0x0971b1690d101169bfca4715897ad3a9b3c39b26#code
  copies: 4
  family: 30d4a0a35f47ce2f3d92c1bdd1c864e6
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell borrowers that signed withdrawals stop once their account takes real code; a direct withdraw call keeps
  working.
evidence_level: source
checks:
- id: recover-w
  source: '0x0971b1690d101169bfca4715897ad3a9b3c39b26'
  file: src/Market.sol
  line: 512
  has: address recoveredAddress = ecrecover(
  says: withdrawOnBehalf recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match-w
  source: '0x0971b1690d101169bfca4715897ad3a9b3c39b26'
  file: src/Market.sol
  lines:
  - 535
  - 536
  has: recoveredAddress == from
  says: the recovered address must be the borrower before the withdrawal runs
  for:
  - action
  - evidence-1
  - justification
  - what
- id: withdraw-body
  source: '0x0971b1690d101169bfca4715897ad3a9b3c39b26'
  file: src/Market.sol
  lines:
  - 486
  - 488
  has: withdrawInternal(msg.sender, msg.sender, amount);
  says: withdraw pays the caller's own collateral without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x0971b1690d101169bfca4715897ad3a9b3c39b26'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0971b1690d101169bfca4715897ad3a9b3c39b26'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: collateral
  call: '0x0971b1690d101169bfca4715897ad3a9b3c39b26'
  fn: collateral()(address)
  is: '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  says: the market's collateral is DAI
  for:
  - what
- id: paused
  call: '0x0971b1690d101169bfca4715897ad3a9b3c39b26'
  fn: borrowPaused()(bool)
  is: true
  says: borrowing is paused at the block
  for:
  - what
- id: unpause
  source: '0x0971b1690d101169bfca4715897ad3a9b3c39b26'
  file: src/Market.sol
  lines:
  - 225
  - 231
  has: require(msg.sender == gov, "Only governance can unpause");
  says: only gov can unpause borrowing
  for:
  - what
- id: gov
  call: '0x0971b1690d101169bfca4715897ad3a9b3c39b26'
  fn: gov()(address)
  is: '0x926dF14a23BE491164dCF93f4c468A50ef659D5B'
  says: gov is set to a live address
  for:
  - what
- id: gov-delay
  call: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  fn: delay()(uint256)
  is: 172800
  says: gov is a timelock with a two-day delay
  for:
  - notes
- id: escrow-of
  call: '0x0971b1690d101169bfca4715897ad3a9b3c39b26'
  fn: escrows(address)(address)
  args:
  - '0xED9376094Ce37635827E0Cfddc23bFbb6D788469'
  is: '0x327626971791A4CdEe05A67D47b570D1eCCC13c1'
  says: a borrower has an escrow of its own
  for:
  - what
  - whose
- id: escrow-balance
  call: '0x327626971791a4cdee05a67d47b570d1eccc13c1'
  fn: balance()(uint256)
  is: 600589515893181400
  says: that borrower's escrow holds about 0.6 DAI of collateral
  for:
  - whose
- id: debt-total
  call: '0x0971b1690d101169bfca4715897ad3a9b3c39b26'
  fn: totalDebt()(uint256)
  is: 26231693322637037541
  says: borrowers owe about 26.2 DOLA in this market
  for:
  - whose
- id: tx-helper
  tx: '0x8f250134003ba4934305f5d8fd131eb3709e4dda16dae24090617b9beca01fb2'
  to: '0x958979432a7c58fd3f30be8071bba79401bbae3e'
  ok: true
  says: a helper contract's transaction succeeded
  for:
  - evidence-3
- id: log-helper
  logs: '0x0971b1690d101169bfca4715897ad3a9b3c39b26'
  topic: '0x9b1bfa7fa9ee420a16e124f794c35ac9f90472acc99140eb2f6447c714cad8eb'
  from: 18870100
  to: 18870100
  has: 958979432a7c58fd3f30be8071bba79401bbae3e
  count: 1
  says: the market paid a borrower's collateral to the helper contract in that block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0971b169, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DAI-collateral Market: withdrawOnBehalf, withdrawMaxOnBehalf and borrowOnBehalf accept only an
    ECDSA signature from the borrower (Market.sol 535, no ERC-1271), while a direct withdraw stays open. A borrower
    that takes real code loses only the signed paths: INFORMATIONAL PQ-19 (re-rated from LOW). Borrowing is paused
    by gov; whether a contract can still borrow directly is not established, so the card speaks of withdrawals.
    Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf recovers and matches the borrower (recover-w, match-w), no 1271 path; withdraw-body pays the caller directly"
  claims: "12c9de86eb2500c59032d589962a0c85c0756e650d3f1c686456862575e16980"
related: []
---

## What happens

This market holds borrowers' DAI collateral in escrows; a borrower withdraws by a direct call or lets another party act on its ECDSA signature. Borrowing is paused; governance can unpause it. A borrower whose account takes real code loses the signed path; an EIP-7702 delegation keeps working.

## Evidence

- [withdrawOnBehalf](https://etherscan.io/address/0x0971b1690d101169bfca4715897ad3a9b3c39b26#code) recovers the signer with ECDSA and requires it to be the borrower; it never asks the borrower's account.
- [withdraw](https://etherscan.io/address/0x0971b1690d101169bfca4715897ad3a9b3c39b26#code) pays out the caller's own collateral without a signature.
- In [this transaction](https://etherscan.io/tx/0x8f250134003ba4934305f5d8fd131eb3709e4dda16dae24090617b9beca01fb2) a helper contract withdrew a borrower's collateral on its signature.

## Reviewer notes

### Mechanism

withdrawOnBehalf (src/Market.sol, lines 509-538), withdrawMaxOnBehalf (551-579) and borrowOnBehalf (435-463) build an EIP-712 digest over the caller, the borrower (from), the amount and the borrower's nonce, recover it with ecrecover and require the result to equal from (lines 461, 535, 576). They then run the same internal withdraw or borrow as the direct functions: withdraw (486-488) and withdrawMax pay the caller's own escrow; borrow (421-423) borrows for the caller. No ERC-1271 path exists. Under EIP-8151 the recovery returns nothing for an account with real code, so its signatures are refused; a delegated account still recovers. At the block borrowPaused is true (line 403 refuses every borrow); only gov can unpause (lines 225-231); gov is a timelock contract with a two-day delay. Withdrawals are not paused. totalDebt is about 26.2 DOLA, and a sampled borrower's escrow holds about 0.6 DAI of collateral, so positions remain. The market itself holds nothing.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for borrowers with code: neither isValidSignature selector is in the runtime code, and the three signed functions compare the recovered address with from only.
- Ruled out: a path closed for good: withdrawals are not paused, and borrowing can be unpaused by gov, a timelock contract (admin 0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6, delay 172,800 s).
- Ruled out: a failure under EIP-8151 with nobody migrating: the family's replay 0x9ecb98a0... succeeds under both runs; no fixed gas amount is given to the recovery (plain ecrecover).
- Ruled out: direct borrowing by an account with real code: the borrow controller 0xeebea1ed06eeb120cbf72fad195683746b5a5245 returns false for a contract caller that is not allowlisted (tested with an escrow address), so whether such an account can still borrow directly depends on it being tx.origin; borrowing is paused at the block, so the card speaks of withdrawals.
- Ruled out: use: no transaction called this address in the 90 days to the block; the signed path was last seen recovering at block 22,016,831. The dossier names 3 more addresses running this code but lists none; they were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
