---
id: dsr-1c2eb7b3-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers with ECDSA and no ERC-1271 selector is in the code; the holder's direct approve call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c2eb7b3d83955ca346a4cac57198efb483798c0'
  name: Dsr
  code: verified
  code_url: https://etherscan.io/address/0x1c2eb7b3d83955ca346a4cac57198efb483798c0#code
  copies: 5
  family: bc5c9bf249dcbed0ebf762df80e3e1bb
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have holders approve spenders by a direct approve call, not permit, before their account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x1c2eb7b3d83955ca346a4cac57198efb483798c0'
  file: contract-b013e77771.sol
  line: 11
  has: contract Dsr is ERC20
  says: the contract declaration
  for:
  - name
- id: permit-head
  source: '0x1c2eb7b3d83955ca346a4cac57198efb483798c0'
  file: '@openzeppelin/contracts@5.6.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 42
  has: function permit(
  says: the permit function header
  for:
  - what
- id: permit-body
  source: '0x1c2eb7b3d83955ca346a4cac57198efb483798c0'
  file: '@openzeppelin/contracts@5.6.0/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 42
  - 65
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with the library recover function
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1c2eb7b3d83955ca346a4cac57198efb483798c0'
  file: '@openzeppelin/contracts@5.6.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 60
  has: if (signer != owner) {
  says: permit reverts unless the recovered address equals the owner
  for:
  - evidence-1
  - what
- id: permit-approve
  source: '0x1c2eb7b3d83955ca346a4cac57198efb483798c0'
  file: '@openzeppelin/contracts@5.6.0/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: permit approves the spender for the owner
  for:
  - what
- id: recover-fn
  source: '0x1c2eb7b3d83955ca346a4cac57198efb483798c0'
  file: '@openzeppelin/contracts@5.6.0/utils/cryptography/ECDSA.sol'
  line: 202
  has: function recover(bytes32 hash, uint8 v, bytes32 r, bytes32 s)
  says: the recover function permit calls
  for:
  - notes
- id: ecrecover
  source: '0x1c2eb7b3d83955ca346a4cac57198efb483798c0'
  file: '@openzeppelin/contracts@5.6.0/utils/cryptography/ECDSA.sol'
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1c2eb7b3d83955ca346a4cac57198efb483798c0'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - justification
  - what
- id: approve-head
  source: '0x1c2eb7b3d83955ca346a4cac57198efb483798c0'
  file: '@openzeppelin/contracts@5.6.0/token/ERC20/ERC20.sol'
  line: 120
  has: function approve(address spender, uint256 value)
  says: the direct approve function header
  for:
  - action
  - evidence-2
  - what
- id: approve-owner
  source: '0x1c2eb7b3d83955ca346a4cac57198efb483798c0'
  file: '@openzeppelin/contracts@5.6.0/token/ERC20/ERC20.sol'
  line: 121
  has: address owner = _msgSender();
  says: approve acts for the caller
  for:
  - action
  - evidence-2
  - what
- id: approve-act
  source: '0x1c2eb7b3d83955ca346a4cac57198efb483798c0'
  file: '@openzeppelin/contracts@5.6.0/token/ERC20/ERC20.sol'
  line: 122
  has: _approve(owner, spender, value);
  says: approve approves the spender for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x1c2eb7b3d83955ca346a4cac57198efb483798c0'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: paused
  call: '0x1c2eb7b3d83955ca346a4cac57198efb483798c0'
  fn: paused()(bool)
  is: false
  says: paused() reads false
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
- who: r-0x1c2eb7b3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers with ECDSA and no ERC-1271 selector is in the code; the
    holder''s direct approve call still works.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:59-64) recovers via ECDSA.recover/ecrecover, requires signer == owner, approves; no 1626ba7e in code; direct approve (ERC20.sol:120-122) acts for the caller."
  claims: "00e445350af9fd8e5acc8b2636fc9e3dab9054291b21b6b2150d31283ed5e068"
related: []
---

## What happens

permit recovers the signer with ECDSA, requires it to equal the owner, then approves the spender. No ERC-1271 selector is in the code, so a holder whose account takes real code loses permit; the holder's direct approve call still works. Total supply reads 0 and paused() reads false.

## Evidence

- [permit](https://etherscan.io/address/0x1c2eb7b3d83955ca346a4cac57198efb483798c0#code) recovers the signer with ECDSA and reverts unless it equals the owner.
- [approve](https://etherscan.io/address/0x1c2eb7b3d83955ca346a4cac57198efb483798c0#code) approves a spender when the holder calls it directly.

## Reviewer notes

### Mechanism

permit-head and permit-body show permit recovering the signer through the library recover function (recover-fn), whose ecrecover call is the ecrecover check; compare is the owner comparison and permit-approve the approval. no-1271 shows the selector absent from the code. approve-head, approve-owner and approve-act are the holder's direct approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 branch: no-1271 reads the selector absent from the code and permit-body shows only the ECDSA recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
