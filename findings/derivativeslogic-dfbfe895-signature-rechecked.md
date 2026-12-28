---
id: derivativeslogic-dfbfe895-signature-rechecked
format: 2
title: 'Gluon derivatives app: users'' exits fail if its fixed operator takes real code'
status: confirmed
severity: CRITICAL
justification: exitOnHalt pays only on entries the fixed operator signed, checked later; the halted app cannot be upgraded.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdfbfe895e07e5115773cb9631cb2148114589cac'
  name: DerivativesLogic
  code: verified
  code_url: https://etherscan.io/address/0xdfbfe895e07e5115773cb9631cb2148114589cac#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Keep the operator's account free of real code, and tell users holding signed entries to exit with exitOnHalt
  now.
evidence_level: source
checks:
- id: 'off'
  call: '0xdfbfe895e07e5115773cb9631cb2148114589cac'
  fn: isOn()(bool)
  is: 'false'
  says: the app is halted
  for:
  - action
  - justification
  - what
- id: halt
  source: '0xdfbfe895e07e5115773cb9631cb2148114589cac'
  file: DerivativesLogic.sol
  has: Entry memory entry = parseAndValidateEntry(entry_, signature, account);
  says: exitOnHalt checks the signed entry
  lines:
  - 1500
  - 1502
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: op
  source: '0xdfbfe895e07e5115773cb9631cb2148114589cac'
  file: DerivativesLogic.sol
  has: require(entry.signer == operator, "failed to verify signature");
  says: the entry's signer must be the operator
  line: 1568
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  source: '0xdfbfe895e07e5115773cb9631cb2148114589cac'
  file: DerivativesLogic.sol
  has: result.signer = recover(result.hash, signature);
  says: the entry's signer is recovered with ECDSA
  line: 1168
  for:
  - what
- id: fixed
  source: '0xdfbfe895e07e5115773cb9631cb2148114589cac'
  file: DerivativesLogic.sol
  has: operator = operator_;
  says: the operator is set in the constructor
  line: 1353
  for:
  - evidence-1
  - justification
- id: noup
  source: '0xdfbfe895e07e5115773cb9631cb2148114589cac'
  file: DerivativesLogic.sol
  has: function upgrade() external whenOn onlyUpgradeOperator {
  says: upgrade needs the app on
  line: 1361
  for:
  - evidence-1
  - justification
  - what
- id: opaddr
  call: '0xdfbfe895e07e5115773cb9631cb2148114589cac'
  fn: operator()(address)
  is: '0xdb2e992e3026c16b95299457a3f62636bd67bf50'
  says: the operator
  for:
  - notes
- id: opcode
  code: '0xdb2e992e3026c16b95299457a3f62636bd67bf50'
  is: empty
  says: the operator has no code today
  for:
  - notes
- id: app-id
  call: '0xdfbfe895e07e5115773cb9631cb2148114589cac'
  fn: id()(uint32)
  is: 3
  says: this contract is app 3
  for:
  - what
  - notes
- id: app-gluon
  call: '0xdfbfe895e07e5115773cb9631cb2148114589cac'
  fn: gluon()(address)
  is: '0x75ace7a086ea0fb1a79e43cc6331ad053d8c67cb'
  says: this contract's Gluon is 0x75ace7a0
  for:
  - what
  - notes
- id: app-state
  call: '0xdfbfe895e07e5115773cb9631cb2148114589cac'
  fn: state()(uint8)
  is: 0
  says: this app's state is 0, OFF (halted), not RETIRED
  for:
  - what
  - justification
  - notes
- id: dai
  call: '0x75ace7a086ea0fb1a79e43cc6331ad053d8c67cb'
  fn: getBalance(uint32,address)(uint256)
  is: 4922252273161548145812
  says: Gluon holds 4,922.25 DAI for app 3
  args:
  - 3
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  for:
  - what
  - whose
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dfbfe895-2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: HIGH
  note: 'moved: ''Gluon derivatives app: users'''' exits fail if its fixed operator takes real code''. This halted
    Gluon app pays out users'' balances only against balance entries its operator signed with ECDSA, checked when
    the user exits. If the operator''s account takes real code, those entries no longer verify and the 4,922 DAI
    the app holds stays locked. Keep the operator''s account free of real code, and tell users holding signed entries
    to exit with exitOnHalt HIGH PQ-15 (confirmed), moved from the old INFORMATIONAL entry. Refuter agreed.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: off, app-state, halt, op, rec and fixed show exitOnHalt pays users only on entries the constructor-fixed operator signed, recovered by plain ecrecover; only its code could vouch"
  claims: "4b992c9ff4a392345139fe567ca178c5c370d4e625b25193e34a8eafe6d1c21a"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "597ca71560c6d68eae469f7b961f1959c8238b3bc714586076b122fab3a17e79"
related: []
---

## What happens

This halted Gluon app pays users through exitOnHalt only on balance entries its operator signed; if the operator takes real code, those stop verifying. Gluon holds 4,922 DAI for it. Only the operator's own code could vouch, which the party who relied on it cannot make it do.

## Evidence

- [exitOnHalt](https://etherscan.io/address/0xdfbfe895e07e5115773cb9631cb2148114589cac#code) requires the entry's ECDSA signer to be the operator set in the constructor; upgrade needs the app on.

## Reviewer notes

### Mechanism

exitOnHalt (lines 1500-1510, whenOff) calls parseAndValidateEntry (1565-1570): parseEntry recovers the entry's signer with ecrecover (1072, 1168) and it must equal operator, written only in the constructor (1353). upgrade (1361) and retire_ need the app on, so the halted app cannot move to a new version. Gluon holds 4,922.25 DAI for app 3.

Rated CRITICAL (R3, the owner, 2026-12-25): nothing gets the funds out and no update path exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the operator taking the entries back without migrating: entries carry no nonce or expiry, and the app is halted.
- Ruled out: a setter for the operator: the only write is in the constructor (line 1353).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: #3537: added the amended-text sentence.
- 2026-12-25: re-rated HIGH to CRITICAL (R3, the owner, 2026-12-25): nothing gets the funds out and no update path exists.

