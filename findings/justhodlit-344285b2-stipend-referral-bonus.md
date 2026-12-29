---
id: justhodlit-344285b2-stipend-referral-bonus
format: 2
title: "JustHodlIt: a referrer with code loses the bonus an investor pays it"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if a referrer's account takes code that can't take a 2,300-gas send; that referrer then loses its bonus."
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-29
block: 26733000
contract:
  address: "0x344285b2082d9c7981241dcc160beca6057637e6"
  name: "JustHodlIt"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x344285b2082d9c7981241dcc160beca6057637e6#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 23864
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Before a referrer's account takes code, keep a receive that fits the 2,300-gas stipend, or stay a plain key."
evidence_level: source
checks:
- id: "invest"
  source: "0x344285b2082d9c7981241dcc160beca6057637e6"
  file: "JustHodlIt.sol"
  lines: [53, 56]
  has: "_invest(msg.sender, referrer, msg.value);"
  says: "an investment runs in the investor's own transaction"
  for: [what, evidence-1, justification]
- id: "bonus-send"
  source: "0x344285b2082d9c7981241dcc160beca6057637e6"
  file: "JustHodlIt.sol"
  line: 90
  has: "(user.referrer.send(value * REFERRAL_PERCENT / 100));"
  says: "the referrer's bonus is pushed with send, a 2,300-gas call whose failure is ignored"
  for: [what, evidence-1, justification, action]
- id: "referral-percent"
  call: "0x344285b2082d9c7981241dcc160beca6057637e6"
  fn: "REFERRAL_PERCENT()(uint256)"
  is: 3
  says: "the bonus is 3% of the investment"
  for: [what]
- id: "cashback-send"
  source: "0x344285b2082d9c7981241dcc160beca6057637e6"
  file: "JustHodlIt.sol"
  line: 86
  has: "(recipient.send(value * CASHBACK_PERCENT / 100));"
  says: "a first investment also pushes a 2% cashback with send, to the investor or to the default referrer"
  for: [evidence-2, notes]
- id: "default-referrer"
  storage: "0x344285b2082d9c7981241dcc160beca6057637e6"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000008"
  is: "0x000000000000000000000000263a17c25c3927079926445d34f0f37af1e2095e"
  says: "the default referrer is 0x263a17c2"
  for: [evidence-2, notes]
- id: "default-referrer-code"
  code: "0x263a17c25c3927079926445d34f0f37af1e2095e"
  is: empty
  says: "the default referrer's account has no code"
  for: [evidence-2]
- id: "own-withdraw"
  source: "0x344285b2082d9c7981241dcc160beca6057637e6"
  file: "JustHodlIt.sol"
  line: 115
  has: "msg.sender.transfer(deposit + dividends);"
  says: "a holder's own withdrawal pays the caller itself"
  for: [notes, whose]
- id: "own-dividends"
  source: "0x344285b2082d9c7981241dcc160beca6057637e6"
  file: "JustHodlIt.sol"
  line: 129
  has: "msg.sender.transfer(payout);"
  says: "the other exit pays a holder its own dividends"
  for: [notes, whose]
- id: "no-owner"
  call: "0x344285b2082d9c7981241dcc160beca6057637e6"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "no owner is set"
  for: [notes, whose]
- id: "default-referrer-claim"
  call: "0x344285b2082d9c7981241dcc160beca6057637e6"
  fn: "getAll(address)(uint256)"
  args: ["0x263a17c25c3927079926445d34f0f37af1e2095e"]
  is: "0"
  says: "the default referrer has no claim on the pool"
  for: [notes, whose]
- id: "last-bonus"
  logs: "0x344285b2082d9c7981241dcc160beca6057637e6"
  topic: "0xf4c34c56693dc38fd35563fe26023526ee6d5d9ec8f964e303dc91f53f7c64e0"
  from: 26363309
  to: 26363309
  count: 1
  says: "a referral bonus was paid in block 26,363,309"
  for: [evidence-3]
- id: "last-bonus-tx"
  tx: "0xbe2d20e68e7f6763d90dd6e80705f3ff2c7074001c3a9b1468aa8e3550d8236b"
  to: "0x344285b2082d9c7981241dcc160beca6057637e6"
  ok: true
  says: "the investment that paid it succeeded"
  for: [evidence-3]
sources:
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users now has checks: exits pay a holder its own deposit and dividends (lines 115, 129), owner() is zero and the default referrer's claim is 0; the send at line 90 drops a failed bonus."
  claims: "f3e43c8fc9b2f7b57d27719807cd1a2c3dad26ff4c8850f0daa280e0ad6abf53"
related: []
---

## What happens

JustHodlIt pays each investor's referrer a 3% bonus with send, in the investor's own transaction, and ignores a failed send. Once a referrer's account has code whose receive can't take the 2,300-gas stipend, the bonus stays in the pool and the referrer gets nothing.

## Evidence

- [_invest](https://etherscan.io/address/0x344285b2082d9c7981241dcc160beca6057637e6#code) pays the referrer's bonus with `send` (line 90) and does not check whether it went through.
- A first investment also pushes a 2% cashback with `send` (line 86), to the investor or to the default referrer [0x263a17c2](https://etherscan.io/address/0x263a17c25c3927079926445d34f0f37af1e2095e), an account without code.
- The last referral bonus on record was paid in [block 26,363,309](https://etherscan.io/tx/0xbe2d20e68e7f6763d90dd6e80705f3ff2c7074001c3a9b1468aa8e3550d8236b).

## Reviewer notes

### Mechanism

invest (line 53) calls _invest with the investor as sender. _invest credits the deposit, sets the investor's referrer on its first investment (a user it names, else the default referrer, lines 76-84), pays a 2% cashback on that first investment (line 86) and then the 3% bonus to the referrer (line 90), both with send and with the result dropped. The investor sends the transaction and loses nothing when the push fails, and nothing warms the referrer, so a referrer whose code needs more than 2,300 gas, or that is cold behind a proxy, gets nothing: the ETH stays in the contract's pool.

### Checks

- eth_getCode at block 26,733,000: 4,091 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,733,000: no answer
- Sourcify for 0x344285b2082d9c7981241dcc160beca6057637e6: verified, name JustHodlIt
- value at block 26,733,000: 15.24 ETH + 1 priced token = $23,864; the token is 0.0000001 WETH, so the value is the ETH pool
- whose: ETH leaves only by withdrawAll and withdrawDividends, which pay a holder its own deposit and dividends (lines 115, 129); owner() is zero and the default referrer's claim is 0, so the operator's accounts own none of it
- The referrer's own withdrawals (withdrawAll, withdrawDividends) pay msg.sender with transfer in its own transaction (lines 115, 129), so they are not this pattern: only the bonus and the cashback are pushed by someone else.
- 60 OnRefBonus events from block 10,800,073 to 26,363,309, from an index of mainnet's logs.
- The source has no admin function and no proxy, so nothing can change the send.

### History

- 2026-12-29: scaffolded by tools/new_finding.py at block 26733000.
- 2026-12-29: judgment written for issue #6284 (the census ruling of 02:18: PQ-40 case 1, a notice).
- 2026-12-29: checks for whose added (#6454).
