---
id: market-b686f195-signed-shortcut-lost
format: 2
title: Borrowers whose accounts take real code lose signed withdraw and borrow
status: confirmed
severity: INFORMATIONAL
justification: A borrower loses only the signed way, by moving its account to real code; direct withdraw still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  name: Market
  code: verified
  code_url: https://etherscan.io/address/0xb686f195ecfb7cbdfc16d7d17cf12f500709c867#code
  copies: 22
  family: 1d7da7d638ed2f474efca95369444baf
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell borrowers that signed withdrawals and borrows stop once their account takes real code; direct withdraw
  keeps working.
evidence_level: source
checks:
- id: rec-borrow
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 433
  has: address recoveredAddress = ecrecover(
  says: borrowOnBehalf recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: match-borrow
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 456
  has: require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER");
  says: borrowOnBehalf requires the recovered signer to be the borrower
  for:
  - evidence-1
  - what
- id: rec-withdraw
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 507
  has: address recoveredAddress = ecrecover(
  says: withdrawOnBehalf recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match-withdraw
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 530
  has: require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER");
  says: withdrawOnBehalf requires the recovered signer to be the borrower
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec-max
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 549
  has: address recoveredAddress = ecrecover(
  says: withdrawMaxOnBehalf recovers the signer with ECDSA
  for:
  - evidence-1
- id: match-max
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 571
  has: require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER");
  says: withdrawMaxOnBehalf requires the recovered signer to be the borrower
  for:
  - evidence-1
- id: withdraw-direct
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  lines:
  - 481
  - 482
  has: withdrawInternal(msg.sender, msg.sender, amount);
  says: withdraw pays the caller from its own escrow without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: paused
  call: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  fn: borrowPaused()(bool)
  is: true
  says: borrowing is paused at the block
  for:
  - evidence-2
  - what
- id: pause-guard
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 398
  has: require(!borrowPaused, "Borrowing is paused");
  says: every borrow, signed or direct, stops while borrowing is paused
  for:
  - evidence-2
  - what
- id: unpause
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 224
  has: require(msg.sender == gov, "Only governance can unpause");
  says: only gov can lift the borrow pause
  for:
  - notes
- id: gov
  call: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  fn: gov()(address)
  is: '0x926dF14a23BE491164dCF93f4c468A50ef659D5B'
  says: gov is set at the block
  for:
  - notes
- id: gov-timelock
  call: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  fn: delay()(uint256)
  is: 172800
  says: gov is a timelock with a two-day delay
  for:
  - notes
- id: gov-admin
  call: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  fn: admin()(address)
  is: '0xBeCCB6bb0aa4ab551966A7E4B97cec74bb359Bf6'
  says: the timelock has an admin
  for:
  - notes
- id: gov-admin-code
  code: '0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6'
  is: contract
  says: the timelock's admin is a contract
  for:
  - notes
- id: debt
  call: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  fn: totalDebt()(uint256)
  is: 0
  says: the market has no debt outstanding at the block
  for:
  - notes
- id: recall
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  lines:
  - 211
  - 213
  has: require(msg.sender == lender, "Only lender can recall");
  says: the DOLA the market holds is the lender's, which it alone can recall
  for:
  - whose
- id: dola-held
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  is: 52201851646471946642
  says: the market holds about 52.2 DOLA
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b686f195, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PT-USDe Market: borrowOnBehalf, withdrawOnBehalf and withdrawMaxOnBehalf accept only an ECDSA
    signature from the user (no ERC-1271), while withdraw needs none; borrowing is paused by gov (two-day timelock).
    A borrower that takes real code loses only the signed paths: INFORMATIONAL PQ-19 (re-rated from LOW). Author
    and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf and borrowOnBehalf recover and match the borrower; withdraw-direct pays from the caller's escrow; paused reads true"
  claims: "a189733870c5412373932db262ccf6bc2ebc1033ef07c07bb33c8baa8157f0e3"
related: []
---

## What happens

This lending market lets a caller withdraw a borrower's collateral, or borrow for it, with the borrower's ECDSA signature; the borrower can also withdraw directly. A borrower whose account takes real code loses the signed way; an EIP-7702 delegation keeps working. Borrowing is paused at this block.

## Evidence

- [withdrawOnBehalf](https://etherscan.io/address/0xb686f195ecfb7cbdfc16d7d17cf12f500709c867#code) recovers the signer with ECDSA and requires it to be the borrower; borrowOnBehalf and withdrawMaxOnBehalf do the same.
- [withdraw](https://etherscan.io/address/0xb686f195ecfb7cbdfc16d7d17cf12f500709c867#code) pays the caller from its own escrow without a signature; borrowing is paused at this block.

## Reviewer notes

### Mechanism

borrowOnBehalf (src/Market.sol, lines 430-459), withdrawOnBehalf (504-533) and withdrawMaxOnBehalf (546-574) build an EIP-712 digest over the caller, the borrower (from), the amount, the borrower's nonce and a deadline, recover the signer with ecrecover (lines 433, 507, 549) and require it to equal from (lines 456, 530, 571) before borrowing to or withdrawing to the caller. No branch asks the borrower's account (neither ERC-1271 selector is in the code). Under EIP-8151 the recovery returns nothing for an account with real code, so these three functions refuse it; a delegated account still recovers. withdraw (lines 481-482) and withdrawMax pay msg.sender from its own escrow without a signature. borrowInternal requires !borrowPaused (line 398); borrowPaused() is true at the block, and only gov can unpause (lines 220-227). gov() is a timelock (delay() 172800) whose admin() is a contract, so borrowing is dormant, not closed for good. totalDebt() is 0 at the block. The market holds 52.2 DOLA, which the lender alone can recall (lines 211-213).

### Checks

- Header facts: this address alone, at block 26,438,999; 22 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for borrowers with code: neither isValidSignature selector is in the runtime code, and the three signed functions have no such branch.
- Ruled out: path closed for good: withdrawOnBehalf and withdrawMaxOnBehalf have no pause; borrowOnBehalf is paused, but gov (a timelock with a contract admin) can unpause it through pauseBorrows(false).
- Ruled out: a direct borrow for an account with real code: borrow goes through the borrow controller, whose code has contractAllowlist(address); since borrowing is paused the card claims no direct borrow, only direct withdraw.
- Ruled out: the family's replay 0x284934da798100b2813540c2b67460bbb691472fbad946683731572d4a787ba2 runs code at 0x3542b39dcedc01f82c6e7af0eec424726d019eaa, not this address, and succeeds under EIP-8151; it is not cited.
- Ruled out: a rated issue beside the notice: the recovery forwards all gas (plain ecrecover in Solidity), and no fixed gas amount is in the source.
- Ruled out: users' collateral left in escrows: the escrows are separate clone contracts and summing them needs logs; the one signer read (0x690b632f40bf52e403f4b3754176516707b2489f, from transaction 0x48b23a7d864f8159626781eef0e8243f962e6cf12f46ddbd8e042e2b58b15203) has an empty escrow and no debt at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
