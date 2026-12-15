---
id: stakev42069-23ef4b1e-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder's signed permit is refused once the account takes real code; the holder's own approve call
  still approves.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23ef4b1e76cc2c1ee53111dd89c4038bff9e92b6'
  name: StakeV42069
  code: verified
  code_url: https://etherscan.io/address/0x23ef4b1e76cc2c1ee53111dd89c4038bff9e92b6#code
  copies: 20
  family: 306842600ade65b0f689d592005760f3
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have holders approve directly before moving to real code, or make permit ask ERC-1271 for owners with real
  code.
evidence_level: source
checks:
- id: name
  source: '0x23ef4b1e76cc2c1ee53111dd89c4038bff9e92b6'
  file: stake.sol
  line: 13
  has: contract StakeV42069 is
  says: the contract is named StakeV42069
  for:
  - name
- id: permit-hdr
  source: '0x23ef4b1e76cc2c1ee53111dd89c4038bff9e92b6'
  file: ERC20Permit.sol
  line: 38
  has: function permit(
  says: the signed approval function is permit
  for:
  - what
- id: permit
  source: '0x23ef4b1e76cc2c1ee53111dd89c4038bff9e92b6'
  file: ERC20Permit.sol
  lines:
  - 38
  - 57
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the whole permit body recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x23ef4b1e76cc2c1ee53111dd89c4038bff9e92b6'
  file: ECDSA.sol
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover ends in ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x23ef4b1e76cc2c1ee53111dd89c4038bff9e92b6'
  file: ERC20Permit.sol
  line: 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - what
- id: appr
  source: '0x23ef4b1e76cc2c1ee53111dd89c4038bff9e92b6'
  file: ERC20Permit.sol
  line: 56
  has: _approve(owner, spender, value);
  says: permit approves the spender for the owner
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x23ef4b1e76cc2c1ee53111dd89c4038bff9e92b6'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: approve-fn
  source: '0x23ef4b1e76cc2c1ee53111dd89c4038bff9e92b6'
  file: stake.sol
  line: 203
  has: function approve(address spender, uint256 value)
  says: the direct approve function
  for:
  - justification
  - what
- id: approve-act
  source: '0x23ef4b1e76cc2c1ee53111dd89c4038bff9e92b6'
  file: stake.sol
  line: 204
  has: _approve(msg.sender, spender, value);
  says: approve approves the spender for the caller
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x23ef4b1e76cc2c1ee53111dd89c4038bff9e92b6'
  fn: totalSupply()(uint256)
  is: '5000000000000000'
  says: total supply reads 5000000000000000
  for:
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
- who: r-0x23ef4b1e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder''s signed permit is refused once the account takes real code; the
    holder''s own approve call still approves.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:38-57) recovers via ECDSA.recover/ecrecover, requires signer == owner (line 54), then _approve; selector 1626ba7e absent; direct approve (stake.sol:203-204) does the same act."
  claims: "8dbb7cbbc1885ca9fe60005bc47b49f45813289ca116bfe1a824bb332f7f2761"
related: []
---

## What happens

The token's permit recovers the signer with ECDSA, requires it to equal the owner, then approves the spender. It has no ERC-1271 branch. A holder whose account takes real code loses permit; the holder's own approve call still approves. Total supply reads 5000000000000000.

## Evidence

- [permit](https://etherscan.io/address/0x23ef4b1e76cc2c1ee53111dd89c4038bff9e92b6#code) recovers the signer with ECDSA and requires it to equal the owner before approving.

## Reviewer notes

### Mechanism

permit (check permit, header permit-hdr) calls ECDSA.recover, which reaches ecrecover (recover), requires the result to equal owner (cmp) and approves (appr). no1271 shows selector 1626ba7e is absent from the runtime code. The holder's direct approve (approve-fn) approves for the caller (approve-act).

### Checks

- Header facts: this address alone, at block 26,438,999; 20 addresses run this code.
- Ruled out: an ERC-1271 branch: permit has none (permit, no1271).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
