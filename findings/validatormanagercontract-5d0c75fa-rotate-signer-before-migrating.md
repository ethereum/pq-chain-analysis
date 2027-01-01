---
id: validatormanagercontract-5d0c75fa-rotate-signer-before-migrating
format: 2
title: A validator key must be replaced before its account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the one validator takes real code, its approvals stop; users can''t make it vouch, and only it signs a new one in.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d0c75fa055549ff4fe9e38928c8b1d82ffff895'
  name: ValidatorManagerContract
  code: verified
  code_url: https://etherscan.io/address/0x5d0c75fa055549ff4fe9e38928c8b1d82ffff895#code
  copies: 2
  family: '36f56705c5157203637c4c0e49af032c'
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Replace the validator key with rotateValidators before moving that validator's account to real code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: name
  source: '0x5d0c75fa055549ff4fe9e38928c8b1d82ffff895'
  file: ValidatorManagerContract.sol
  line: 111
  has: contract ValidatorManagerContract {
  says: the contract declaration
  for:
  - name
- id: ecdsa
  source: '0x5d0c75fa055549ff4fe9e38928c8b1d82ffff895'
  file: ValidatorManagerContract.sol
  line: 338
  has: address signer = ecrecover(hash, _v[i], _r[i], _s[i]);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: whole
  source: '0x5d0c75fa055549ff4fe9e38928c8b1d82ffff895'
  file: ValidatorManagerContract.sol
  lines:
  - 312
  - 348
  has: require(signer == validators[_signersIndexes[i]]
  says: the whole checkThreshold body compares the recovered address with the listed validator
  for:
  - evidence-1
- id: rotate
  source: '0x5d0c75fa055549ff4fe9e38928c8b1d82ffff895'
  file: ValidatorManagerContract.sol
  lines:
  - 255
  - 264
  has: function rotateValidators(
  says: rotateValidators replaces the validator set
  for:
  - action
  - justification
- id: setter-whole
  source: '0x5d0c75fa055549ff4fe9e38928c8b1d82ffff895'
  file: ValidatorManagerContract.sol
  lines:
  - 255
  - 284
  has: checkThreshold(message, _signersIndexes, _v, _r, _s);
  says: rotateValidators calls checkThreshold before _rotateValidators
  for:
  - justification
- id: vals
  call: '0x5d0c75fa055549ff4fe9e38928c8b1d82ffff895'
  fn: getValidators()(address[])
  is:
  - '0xdfda76ddd9949b8cd1b1687bfee7bd2c2df40598'
  says: one validator is listed
  for:
  - what
- id: powers
  call: '0x5d0c75fa055549ff4fe9e38928c8b1d82ffff895'
  fn: getPowers()(uint64[])
  is:
  - 100
  says: its power is 100
  for:
  - what
- id: total
  call: '0x5d0c75fa055549ff4fe9e38928c8b1d82ffff895'
  fn: totalPower()(uint256)
  is: 100
  says: the total power is 100
  for:
  - what
- id: thr-num
  call: '0x5d0c75fa055549ff4fe9e38928c8b1d82ffff895'
  fn: threshold_num()(uint8)
  is: 2
  says: threshold numerator
  for:
  - what
- id: thr-den
  call: '0x5d0c75fa055549ff4fe9e38928c8b1d82ffff895'
  fn: threshold_denom()(uint8)
  is: 3
  says: threshold denominator
  for:
  - what
- id: nonce-state
  call: '0x5d0c75fa055549ff4fe9e38928c8b1d82ffff895'
  fn: nonce()(uint256)
  is: 0
  says: no change has been applied
  for:
  - notes
- id: vcode
  code: '0xdfda76ddd9949b8cd1b1687bfee7bd2c2df40598'
  is: empty
  says: the validator account has no code
  for:
  - what
- id: vnonce
  nonce: '0xdfda76ddd9949b8cd1b1687bfee7bd2c2df40598'
  is: 0
  says: the validator account has sent no transaction
  for:
  - notes
- id: "who-sends"
  source: "0x5d0c75fa055549ff4fe9e38928c8b1d82ffff895"
  file: "ValidatorManagerContract.sol"
  line: 312
  has: "function checkThreshold(bytes32 _message, uint256[] memory _signersIndexes, uint8[] memory _v, bytes32[] memory _r, bytes32[] memory _s) public view {"
  says: "anyone can have the validator's signatures checked"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x5d0c75fa, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: ''only the validators'' signatures change the set'' has no whole-contract check;
    say rotateValidators needs the validators'' signatures, which setter-whole shows (the card was edited after
    this answer)'
- who: reader-111, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL card: rotateValidators needs the validators'' signatures; the refuter agreed
    on substance and objected only to one justification sentence, which the author changed to what the checks show.'
- who: "reader-111"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkThreshold (ValidatorManagerContract.sol:312-348) ecrecovers and requires signer == validators[i], no ERC-1271 or guard; 1 validator, power 100/100, threshold 2/3, no code."
  claims: "4277e6354cf8d1d16149efeb839192c19a1481e8596498b97b911a48acbc9f52"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only a refused approval is lost: value 0, no funds, no relier found; the lone validator is fixed behind rotateValidators, which itself needs its signature; 14 checks ok."
  claims: "2f37aff0e4d93f69badd1b46e480556bee0f14501cd44bdeeda5c2ed9c22a2f4"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkThreshold requires ecrecover to equal the listed validator (ecdsa, whole); rotateValidators needs that same threshold (setter-whole); one validator holds all 100 power (vals, powers)"
  claims: "c131d0acdb75ad9e06588aef778ffa91430c90b017e85a76161b3c03b9c057c4"
related: []
---

## What happens

Validators holding two thirds of the power sign approvals and set changes with ECDSA here; one validator holds all the power. If its account takes real code, both stop, and whoever needs an approval can't make it vouch. An EIP-7702 delegation keeps working.

## Evidence

- [checkThreshold](https://etherscan.io/address/0x5d0c75fa055549ff4fe9e38928c8b1d82ffff895#code) recovers each signature with ECDSA and requires it to equal the listed validator.

## Reviewer notes

### Mechanism

ecdsa and whole show checkThreshold recovering each signature with ECDSA and requiring the listed validator. rotate shows rotateValidators installing a new set; setter-whole shows it checks the threshold first. vals, powers, total, thr-num, thr-den, nonce-state, vcode and vnonce give the state read. checkThreshold is open to any caller, who brings the signatures. No contract that relies on this address was found. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). 

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): none found. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: An ERC-1271 branch: whole covers the whole checkThreshold body and has none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
