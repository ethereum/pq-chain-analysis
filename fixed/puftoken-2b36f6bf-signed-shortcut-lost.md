---
id: puftoken-2b36f6bf-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code cannot sign a permit; the holder's own approve call still
  approves.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b36f6bfd223f460e7e43ef49bc487481648948c'
  name: PufToken
  code: verified
  code_url: https://etherscan.io/address/0x2b36f6bfd223f460e7e43ef49bc487481648948c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve with their own call instead of permit before their account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x2b36f6bfd223f460e7e43ef49bc487481648948c'
  file: src/PufToken.sol
  has: contract PufToken is IPufStakingPool, ERC20, ERC20Permit {
  says: the contract is PufToken and inherits ERC20Permit
  line: 19
  for:
  - name
- id: permit-hdr
  source: '0x2b36f6bfd223f460e7e43ef49bc487481648948c'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  has: function permit(
  says: the permit function header
  lines:
  - 44
  - 52
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2b36f6bfd223f460e7e43ef49bc487481648948c'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the whole permit body recovers the signer with ECDSA.recover
  lines:
  - 44
  - 67
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2b36f6bfd223f460e7e43ef49bc487481648948c'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer equals the owner
  line: 62
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x2b36f6bfd223f460e7e43ef49bc487481648948c'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  has: _approve(owner, spender, value);
  says: permit ends by approving the spender
  line: 66
  for:
  - what
- id: approve-hdr
  source: '0x2b36f6bfd223f460e7e43ef49bc487481648948c'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: the direct approve header
  line: 132
  for:
  - action
  - evidence-2
  - what
- id: approve-owner
  source: '0x2b36f6bfd223f460e7e43ef49bc487481648948c'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  has: address owner = _msgSender();
  says: approve takes the caller as owner
  line: 133
  for:
  - evidence-2
  - what
- id: approve-act
  source: '0x2b36f6bfd223f460e7e43ef49bc487481648948c'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  has: _approve(owner, spender, value);
  says: approve makes the same internal approval
  line: 134
  for:
  - action
  - evidence-2
  - justification
  - what
- id: migrate-sig-hdr
  source: '0x2b36f6bfd223f460e7e43ef49bc487481648948c'
  file: src/PufToken.sol
  has: function migrateWithSignature(
  says: a second signed function
  line: 131
  for:
  - notes
- id: migrate-sig-check
  source: '0x2b36f6bfd223f460e7e43ef49bc487481648948c'
  file: src/PufToken.sol
  has: SignatureChecker.isValidSignatureNow(depositor,
  says: that function checks its signature with SignatureChecker
  line: 157
  for:
  - notes
- id: supply
  call: '0x2b36f6bfd223f460e7e43ef49bc487481648948c'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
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
- who: r-0x2b36f6bf, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code cannot sign a permit; the holder''s
    own approve call still approves.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and reverts unless signer equals owner (ERC20Permit.sol:62); approve makes the same _approve (ERC20.sol:134); supply reads 0."
  claims: "605af88fb73e6b2d33fcf9d1bbc2316ba58f83831ab44c132fbaf2dd58f3785a"
related: []
---

## What happens

The permit function recovers the signer with ECDSA.recover and reverts unless the signer equals the owner, then approves the spender. The holder's own approve call makes the same approval. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x2b36f6bfd223f460e7e43ef49bc487481648948c#code) recovers the signer with ECDSA.recover and compares it with the owner.
- [approve](https://etherscan.io/address/0x2b36f6bfd223f460e7e43ef49bc487481648948c#code) approves from the caller with the same internal approval call.

## Reviewer notes

### Mechanism

permit-hdr and recover show the permit function whose body recovers the signer; compare shows the signer is required to equal the owner; permit-act and approve-act show both paths end in the same internal approval; approve-owner shows approve takes the caller as owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: migrate-sig-hdr and migrate-sig-check show migrateWithSignature checks its signature with SignatureChecker.isValidSignatureNow; it is a separate signed path and this card makes no claim about it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
