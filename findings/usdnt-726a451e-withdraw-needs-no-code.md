---
id: usdnt-726a451e-withdraw-needs-no-code
format: 2
title: 'Users whose account has code cannot take their USDNT tokens out of this contract'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then redeem and withdrawProfit, the only payouts, refuse it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x726a451e84db1d29e9cdb5323434c684acdce420"
  name: "USDNT"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x726a451e84db1d29e9cdb5323434c684acdce420#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xda3f755735e3a7305870ecf238bbed3fdf1534af"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Redeem before the account moves to code; a delegated account can clear its delegation first and then redeem.'
evidence_level: onchain
checks:
- id: gate
  source: '0x726a451e84db1d29e9cdb5323434c684acdce420'
  file: USDNT.sol
  line: 367
  has: require(codeLength == 0, "sorry humans only");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x726a451e84db1d29e9cdb5323434c684acdce420'
  file: USDNT.sol
  line: 366
  has: assembly {codeLength := extcodesize(addr)}
  says: the check reads the caller's code
  for:
  - what
  - evidence-1
- id: pay
  source: '0x726a451e84db1d29e9cdb5323434c684acdce420'
  file: USDNT.sol
  line: 670
  has: tokenTransfer(tokencontract).transfer(msg.sender,resultMoney.mul(100));
  says: redeem pays the caller
  for:
  - what
  - notes
- id: plain-amount
  call: '0x726a451e84db1d29e9cdb5323434c684acdce420'
  data: '0xbe040fb0'
  from: '0x3304b1afa34ca0d2a777702e1213c20b9204e59d'
  override:
    '0x3684914d935b09201ca0bf41675c722e387039ee':
      code: '0x5f3560e01c8063a9059cbb1461004c57806323b872dd1461004c57806342842e0e1461004c578063b88d4fde1461004c57806340c10f191461004c5768e3aeb5737240a000005f5260205ff35b365f5f37365ffd'
  reverts_with: '0xa9059cbb0000000000000000000000003304b1afa34ca0d2a777702e1213c20b9204e59d00000000000000000000000000000000000000000000003635c9adc5dea00000'
  says: 'redeem sends 0x3304b1af 1,000 USDNT: a token that echoes its call returns that transfer'
  for:
  - what
  - notes
  - evidence-2
- id: plain
  call: '0x726a451e84db1d29e9cdb5323434c684acdce420'
  data: '0xbe040fb0'
  from: '0x3304b1afa34ca0d2a777702e1213c20b9204e59d'
  is: 0x
  says: an account without code can take its tokens out
  for: &id001
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: coded
  call: '0x726a451e84db1d29e9cdb5323434c684acdce420'
  data: '0xbe040fb0'
  from: '0x3304b1afa34ca0d2a777702e1213c20b9204e59d'
  override:
    '0x3304b1afa34ca0d2a777702e1213c20b9204e59d': &id002
      code: '0x00'
  reverts_with: sorry humans only
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: also-1
  call: '0x726a451e84db1d29e9cdb5323434c684acdce420'
  data: '0x959499b6'
  from: '0x3304b1afa34ca0d2a777702e1213c20b9204e59d'
  override:
    '0x3304b1afa34ca0d2a777702e1213c20b9204e59d': *id002
  reverts_with: sorry humans only
  says: withdrawProfit refuses an account with code too
  for:
  - what
  - justification
  - notes
- id: held
  call: '0x3684914d935b09201ca0bf41675c722e387039ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x726a451e84db1d29e9cdb5323434c684acdce420'
  is: 4200000000000000000000
  says: the contract holds 4,200 USDNT
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a133-3ce0-702e-9113-65d748d47982, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem and withdrawProfit refuse a coded caller and pay an uncoded one; all 6 registered accounts were read from state and redeem 4,200 USDNT."
  claims: "354ab699335e344b4be9765b666da060c4623fd09b6134f5c2797adc7810df91"
related: []
---

## What happens

This investment contract holds USDNT tokens for 6 users. It gives them back in redeem and pays profits in withdrawProfit, and both refuse a caller that has code. A user whose account moves to code can no longer take its tokens out.

## Evidence

- [redeem](https://etherscan.io/address/0x726a451e84db1d29e9cdb5323434c684acdce420#code) refuses a caller that has code, with "sorry humans only".
- [A user](https://etherscan.io/address/0x3304b1afa34ca0d2a777702e1213c20b9204e59d) that is owed 1,000 USDNT can take it out today, but not once its account has code.

## Reviewer notes

### Mechanism

redeem and withdrawProfit read the caller's code size and compare the caller with tx.origin, then send USDNT to the caller. No other function of the source pays a user.

At the block, 6 users can take out 4,200 USDNT in all through redeem; none of them has code. The contract holds 4,200 USDNT. Profits come on top: withdrawProfit pays 6 users. USDNT has no price source here, so the value on this card leaves it out. An EIP-7702 delegation can be cleared first; code adopted in place under EIP-8298 would stay.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x3304b1af, which has no code, can call redeem, and is refused once it has one byte of code.
- Every account the contract registered was read at the block: the uid in getGameInfo matches the distinct accounts in its LogInvestIn events and its owner's registerUserInfo calls (6 accounts). Each exit was run for that account with the token's code replaced by one that returns the transfer it is asked for.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4710: filed as a PQ-26 candidate from #4545's scan, after reading the contract's whole history.
- 2026-12-24: #5097: at 26,690,000, 6 accounts; none has code at 26,699,774.
