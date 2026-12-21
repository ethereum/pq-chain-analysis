---
id: nitrodome-19c2f0d1-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the signed approval; the direct approve call remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19c2f0d1a1f5379891bbede6d9a562c01a948ae7'
  name: NitroDome
  code: verified
  code_url: https://etherscan.io/address/0x19c2f0d1a1f5379891bbede6d9a562c01a948ae7#code
  copies: 2
  family: 87ece1ba6a8b347a871b9f36aa648238
  upgradeable: 'no'
  admin: '0xcc36e9e7d043977581a32376a94a68ff939af449'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve with the direct approve call, not a permit signature, before moving the account to real code.
evidence_level: source
checks:
- id: name
  call: '0x19c2f0d1a1f5379891bbede6d9a562c01a948ae7'
  fn: name()(string)
  is: NitroDome
  says: name() returns NitroDome
  for:
  - what
- id: supply
  call: '0x19c2f0d1a1f5379891bbede6d9a562c01a948ae7'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: total supply at the block
  for:
  - what
- id: contract
  source: '0x19c2f0d1a1f5379891bbede6d9a562c01a948ae7'
  file: contracts/NitroDome.sol
  line: 12
  has: contract NitroDome is
  says: the contract is named NitroDome
  for:
  - name
- id: permit
  source: '0x19c2f0d1a1f5379891bbede6d9a562c01a948ae7'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 49
  - 68
  has: function permit(
  says: the permit function, whole body
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x19c2f0d1a1f5379891bbede6d9a562c01a948ae7'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: owner
  source: '0x19c2f0d1a1f5379891bbede6d9a562c01a948ae7'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 65
  has: require(signer == owner
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x19c2f0d1a1f5379891bbede6d9a562c01a948ae7'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector 1626ba7e is absent from the runtime code
  for:
  - justification
  - what
- id: approve
  source: '0x19c2f0d1a1f5379891bbede6d9a562c01a948ae7'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 136
  has: function approve(
  says: the direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0x19c2f0d1a1f5379891bbede6d9a562c01a948ae7'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 138
  has: _approve(owner, spender, amount);
  says: approve sets the allowance of the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-act
  source: '0x19c2f0d1a1f5379891bbede6d9a562c01a948ae7'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 67
  has: _approve(owner, spender, value);
  says: permit approves for the owner after the signer check
  for:
  - evidence-1
  - justification
- id: msgs
  source: '0x19c2f0d1a1f5379891bbede6d9a562c01a948ae7'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 137
  has: address owner = _msgSender();
  says: approve takes the caller as owner
  for:
  - action
  - evidence-2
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
- who: r-0x19c2f0d1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses the signed approval; the direct
    approve call remains.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol 49-68) recovers via ECDSA.recover (l.64), requires signer == owner (l.65), then _approve (l.67); no 1626ba7e in bytecode; approve (l.136-138) uses _msgSender."
  claims: "5836589001f42d4eb6055543254c61ae77a043bc6c1dc372f679c126bc0f4ad2"
related: []
---

## What happens

NitroDome's permit recovers the signer with ECDSA and requires it to equal the owner. An owner whose account takes real code can no longer approve by signature. The holder can still call approve directly. Total supply reads 100000000000000000000000000.

## Evidence

- [permit](https://etherscan.io/address/0x19c2f0d1a1f5379891bbede6d9a562c01a948ae7#code) recovers the signer with ECDSA and requires it to equal the owner before it approves.
- [approve](https://etherscan.io/address/0x19c2f0d1a1f5379891bbede6d9a562c01a948ae7#code) approves from the caller with no signature.

## Reviewer notes

### Mechanism

permit (permit) recovers with ECDSA (recover), requires the owner (owner) and then approves (permit-act); the selector 1626ba7e is absent from the runtime code (no1271); approve (approve, msgs, approve-act) acts from the caller.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
