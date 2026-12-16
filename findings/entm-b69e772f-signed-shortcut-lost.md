---
id: entm-b69e772f-signed-shortcut-lost
format: 2
title: Permit and delegateBySig check the signer by ECDSA recovery
status: confirmed
severity: INFORMATIONAL
justification: Both signed calls recover the signer with ECDSA; approve and delegate do the same acts for the caller.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47'
  name: EnTM
  code: verified
  code_url: https://etherscan.io/address/0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47#code
  copies: 2
  family: abe5a2615d9fd4333818da08c7f56b07
  upgradeable: 'no'
  admin: '0xe53688063271c3d9f2eee87d4e3733a6bb2356f3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: permit-head
  source: '0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: function permit(
  says: line 44 declares permit
  line: 44
  for:
  - what
- id: permit-body
  source: '0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the whole permit body recovers the signer with ECDSA.recover
  lines:
  - 44
  - 67
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: if (signer != owner) {
  says: line 62 compares the recovered address with owner
  line: 62
  for:
  - evidence-1
  - what
- id: permit-act
  source: '0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: _approve(owner, spender, value);
  says: line 66 approves
  line: 66
  for:
  - what
- id: approve-head
  source: '0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: line 126 declares approve
  line: 126
  for:
  - what
- id: approve-act
  source: '0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  has: _approve(owner, spender, value);
  says: line 128 approves for the caller
  line: 128
  for:
  - justification
  - what
- id: dbs-head
  source: '0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  has: function delegateBySig(
  says: line 143 declares delegateBySig
  line: 143
  for:
  - what
- id: dbs-body
  source: '0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  has: address signer = ECDSA.recover(
  says: the whole delegateBySig body recovers the signer with ECDSA.recover
  lines:
  - 143
  - 162
  for:
  - justification
  - what
- id: dbs-act
  source: '0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  has: _delegate(signer, delegatee);
  says: line 161 delegates for the recovered signer
  line: 161
  for:
  - what
- id: delegate-head
  source: '0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  has: function delegate(address delegatee) public virtual {
  says: line 135 declares delegate
  line: 135
  for:
  - what
- id: delegate-act
  source: '0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  has: _delegate(account, delegatee);
  says: line 137 delegates for the caller
  line: 137
  for:
  - justification
  - what
- id: name-line
  source: '0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47'
  file: EnTM
  has: contract EnTM is
  says: line 11 declares the contract
  line: 11
  for:
  - name
- id: no1271
  bytecode: '0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47'
  has: 1626ba7e
  absent: true
  says: the runtime holds no 1626ba7e bytes
  for:
  - what
- id: permit-valid
  call: '0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c14f18eaf243533e501f658d24c1204d93a90b0cc97b2587dd2b358751b49af9a70b3f4b60529b2709e136fd82038db3c020d8a3710d0ddbe5ecdc0174e6988a1'
  says: permit with a signature of a throwaway key returns
  is: 0x
  for:
  - what
- id: permit-changed
  call: '0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c14f18eaf243533e501f658d24c1204d93a90b0cc97b2587dd2b358751b49af9a70b3f4b60529b2709e136fd82038db3c020d8a3710d0ddbe5ecdc0174e6988a1'
  says: the same call with a changed value reverts
  reverts: true
  for:
  - what
- id: dbs-valid
  call: '0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cc212a42e065ebd77e5dc4685c45421d4e4b67888d0c185dc003b71edeae367b86c3780cde98dec15778fd9674bf55a3b66e289f9a157ddb39b917ac8d2f0b604'
  says: delegateBySig with a signature of a throwaway key returns
  is: 0x
  for:
  - what
- id: dbs-changed
  call: '0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cc212a42e065ebd77e5dc4685c45421d4e4b67888d0c185dc003b71edeae367b86c3780cde98dec15778fd9674bf55a3b66e289f9a157ddb39b917ac8d2f0b604'
  says: the same call with a changed nonce reverts
  reverts: true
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
- who: r-0xb69e772f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Both signed calls recover the signer with ECDSA; approve and delegate do
    the same acts for the caller.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol 44-67) and delegateBySig (Votes.sol 143-162) recover with ECDSA.recover; approve/delegate lines 128/137 are the msg.sender twins; valid calls return, changed ones revert."
  claims: "d9415d853374a3c4feaa97c49be268c9f7891e84f6c991983d38c4f32782b805"
related: []
---

## What happens

permit recovers the signer with ECDSA, requires it to equal the owner, then approves. delegateBySig recovers the signer with ECDSA, then delegates for it. approve and delegate do the same acts for the caller. Each signed call returns for a valid signature and reverts for a changed one.

## Evidence

- [permit](https://etherscan.io/address/0xb69e772f514d9586a7c5c363d5e45d4fa17a1c47#code) recovers the signer with ECDSA.recover and compares it with the owner.

## Reviewer notes

### Mechanism

permit-body and dbs-body recover the signer; permit-compare compares it with owner; permit-act and dbs-act act; approve-act and delegate-act are the direct twins; no1271 reads no 1626ba7e bytes; the valid and changed checks show both calls run.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271: no1271 reads no 1626ba7e bytes; permit-body and dbs-body are whole functions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
