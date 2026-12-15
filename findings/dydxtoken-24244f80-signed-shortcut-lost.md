---
id: dydxtoken-24244f80-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers the owner with ecrecover and no ERC-1271 selector; the holder's direct approve call
  remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  name: DydxToken
  code: verified
  code_url: https://etherscan.io/address/0x24244f8060eace82b36eb46c5d313bd0a72e3bcb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x07537aee36666c1bc151f729748e51fdc12c94a3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Ask holders whose accounts will take real code to call approve or delegate directly instead of signing.
evidence_level: source
checks:
- id: cname
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  line: 1197
  has: contract DydxToken is
  says: the contract is DydxToken
  for:
  - name
- id: permith
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  line: 1463
  has: function permit(
  says: permit header
  for:
  - action
  - evidence-1
  - what
- id: permit
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  lines:
  - 1463
  - 1497
  has: function permit(
  says: the whole permit function
  for:
  - justification
  - what
- id: sig
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  line: 1492
  has: ecrecover(
  says: permit recovers with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  line: 1492
  has: owner == ecrecover(digest, v, r, s)
  says: permit requires the recovered address to equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: apprp
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  line: 1496
  has: _approve(owner, spender, value);
  says: permit calls _approve for the owner
  for:
  - evidence-1
  - what
- id: approve
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  line: 469
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: approve header
  for:
  - action
  - evidence-2
  - justification
  - what
- id: appr
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  line: 470
  has: _approve(_msgSender(), spender, amount);
  says: approve calls _approve for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noerc
  bytecode: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  has: 1626ba7e
  absent: true
  says: the runtime code has no 1626ba7e byte sequence
  for:
  - justification
  - what
- id: supply
  call: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: total supply reads 1000000000000000000000000000
  for:
  - what
- id: dbsh
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  says: delegateBySig header
  has: function delegateBySig(
  line: 1705
  for:
  - action
  - justification
  - what
- id: dbsw
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  says: the whole delegateBySig function
  has: function delegateBySig(
  lines:
  - 1705
  - 1732
  for:
  - action
  - justification
  - what
- id: dbsg
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  says: delegateBySig recovers with ecrecover
  has: ecrecover(
  line: 1717
  for:
  - action
  - justification
  - what
- id: dbsa
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  says: delegateBySig delegates for the recovered signer
  has: _delegateByType(signer, delegatee, DelegationType.VOTING_POWER);
  line: 1730
  for:
  - action
  - justification
  - what
- id: dbth
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  says: delegateByTypeBySig header
  has: function delegateByTypeBySig(
  line: 1664
  for:
  - action
  - justification
  - what
- id: dbtw
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  says: the whole delegateByTypeBySig function
  has: function delegateByTypeBySig(
  lines:
  - 1664
  - 1693
  for:
  - action
  - justification
  - what
- id: dbtg
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  says: delegateByTypeBySig recovers with ecrecover
  has: ecrecover(
  line: 1679
  for:
  - action
  - justification
  - what
- id: dbta
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  says: delegateByTypeBySig delegates for the recovered signer
  has: _delegateByType(signer, delegatee, delegationType);
  line: 1692
  for:
  - action
  - justification
  - what
- id: dh
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  says: delegate header
  has: function delegate(
  line: 867
  for:
  - action
  - justification
  - what
- id: da
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  says: delegate acts for the caller
  has: _delegateByType(msg.sender, delegatee, DelegationType.VOTING_POWER);
  line: 873
  for:
  - action
  - justification
  - what
- id: dth
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  says: delegateByType header
  has: function delegateByType(
  line: 852
  for:
  - action
  - justification
  - what
- id: dta
  source: '0x24244f8060eace82b36eb46c5d313bd0a72e3bcb'
  file: DydxToken.sol
  says: delegateByType acts for the caller
  has: _delegateByType(msg.sender, delegatee, delegationType);
  line: 859
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x24244f80, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers the owner with ecrecover and no ERC-1271 selector; the holder''s
    direct approve call remains.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (DydxToken.sol:1492) requires owner == ecrecover; delegateBySig/delegateByTypeBySig recover signer and delegate (1730, 1692); direct approve/delegate/delegateByType twins and absent 1626ba7e checked"
  claims: "3ceb839ef9ec3f13f40f9ee076b7b7ebff73bf6f9a50e5b8f0022e23ece2e376"
related: []
---

## What happens

permit, delegateBySig and delegateByTypeBySig recover the signer with ecrecover. permit requires the result to equal the owner; the delegate ones act for it. The holder's own approve, delegate and delegateByType calls do the same acts. Total supply reads 1000000000000000000000000000.

## Evidence

- [permit](https://etherscan.io/address/0x24244f8060eace82b36eb46c5d313bd0a72e3bcb#code) requires the ecrecover result to equal the owner and then calls _approve.
- [approve](https://etherscan.io/address/0x24244f8060eace82b36eb46c5d313bd0a72e3bcb#code) calls _approve for the caller.

## Reviewer notes

### Mechanism

permit (permith, permit) recovers with ecrecover (sig) and requires the result to equal the owner argument (cmp); the runtime code has no 1626ba7e byte sequence (noerc); approve (approve, appr) is the direct twin. delegateBySig (dbsh, dbsw, dbsg, dbsa) and delegateByTypeBySig (dbth, dbtw, dbtg, dbta) recover with ecrecover and delegate for the recovered signer; direct twins delegate (dh, da) and delegateByType (dth, dta).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the whole permit body (permit) has none and the selector is absent (noerc).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
