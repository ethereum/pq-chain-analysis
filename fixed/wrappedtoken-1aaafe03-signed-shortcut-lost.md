---
id: wrappedtoken-1aaafe03-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; the holder's direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1aaafe03a8a2e93a399dbce03f88bbaff1b08d60'
  name: WrappedToken
  code: verified
  code_url: https://etherscan.io/address/0x1aaafe03a8a2e93a399dbce03f88bbaff1b08d60#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders who plan to move their account to real code: use approve instead of permit signatures, then migrate.'
evidence_level: source
checks:
- id: name
  source: '0x1aaafe03a8a2e93a399dbce03f88bbaff1b08d60'
  file: src/WrappedToken.sol
  line: 6
  has: contract WrappedToken is ERC20
  says: the contract is named WrappedToken
  for:
  - name
- id: permit
  source: '0x1aaafe03a8a2e93a399dbce03f88bbaff1b08d60'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 116
  - 160
  has: function permit(
  says: the permit function, whole body, recovers with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x1aaafe03a8a2e93a399dbce03f88bbaff1b08d60'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: recoveredAddress == owner
  says: the recovered address must equal the owner
  for:
  - evidence-1
  - what
- id: act
  source: '0x1aaafe03a8a2e93a399dbce03f88bbaff1b08d60'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 156
  has: allowance[recoveredAddress][spender] = value;
  says: permit sets the allowance
  for:
  - what
- id: deadline
  source: '0x1aaafe03a8a2e93a399dbce03f88bbaff1b08d60'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 125
  has: require(deadline >= block.timestamp
  says: permit requires an unexpired deadline
  for:
  - what
- id: approve
  source: '0x1aaafe03a8a2e93a399dbce03f88bbaff1b08d60'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 68
  has: function approve(address spender, uint256 amount)
  says: approve header
  for:
  - action
  - justification
  - what
- id: approveact
  source: '0x1aaafe03a8a2e93a399dbce03f88bbaff1b08d60'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance
  for:
  - what
- id: noerc1271
  selector: '0x1aaafe03a8a2e93a399dbce03f88bbaff1b08d60'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no isValidSignature selector
  for:
  - notes
- id: supply
  call: '0x1aaafe03a8a2e93a399dbce03f88bbaff1b08d60'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: recover
  source: '0x1aaafe03a8a2e93a399dbce03f88bbaff1b08d60'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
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
- who: r-0x1aaafe03, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses permit; the holder''s direct
    approve call still works.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit whole-body, ecrecover (line 130), recovered==owner (154), deadline (125), approve twin (68-69), no 1626ba7e and totalSupply 0 are each backed by a check"
  claims: "7f7658d72e3943ebb37d3dc2cf0636b22d012be2328b80de17df76411fa25e8e"
related: []
---

## What happens

permit sets an allowance only if ecrecover returns the owner, after a deadline check. An owner whose account takes real code is no longer recovered. The holder's direct approve call still sets an allowance. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x1aaafe03a8a2e93a399dbce03f88bbaff1b08d60#code) recovers the signer with ecrecover and compares it with the owner.

## Reviewer notes

### Mechanism

permit (check permit, cmp, act) recovers with ecrecover; approve (checks approve, approveact) is the direct twin; the runtime holds no 1626ba7e selector (check noerc1271); deadline guard (check deadline); supply read (check supply).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the runtime has no 1626ba7e selector (noerc1271).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
