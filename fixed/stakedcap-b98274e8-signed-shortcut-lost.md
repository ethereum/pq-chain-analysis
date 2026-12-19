---
id: stakedcap-b98274e8-signed-shortcut-lost
format: 2
title: Permit approvals rest on an ECDSA signature check
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers with ECDSA and compares the result to the owner; the direct approve function is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb98274e8b5683975c3778e65640ec0036d763162'
  name: StakedCap
  code: verified
  code_url: https://etherscan.io/address/0x9c3a8aa28e0388e89302390695478c8d00a7dbbb#code
  proxy_of: '0x9c3a8aa28e0388e89302390695478c8d00a7dbbb'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0x9c3a8aa28e0388e89302390695478c8d00a7dbbb'
  file: contracts/token/StakedCap.sol
  says: the implementation's contract declaration line
  line: 22
  has: contract StakedCap is
  for:
  - name
- id: impl-slot
  storage: '0xb98274e8b5683975c3778e65640ec0036d763162'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009c3a8aa28e0388e89302390695478c8d00a7dbbb'
  says: the EIP-1967 implementation slot of this address holds the implementation
  for:
  - notes
- id: permit-head
  source: '0x9c3a8aa28e0388e89302390695478c8d00a7dbbb'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: header line of permit
  line: 49
  has: function permit(
  for:
  - evidence-1
- id: permit-body
  source: '0x9c3a8aa28e0388e89302390695478c8d00a7dbbb'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: the whole permit function recovers the signer with ECDSA.recover
  lines:
  - 49
  - 72
  has: address signer = ECDSA.recover(hash, v, r, s);
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x9c3a8aa28e0388e89302390695478c8d00a7dbbb'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit checks the deadline against the block time
  line: 58
  has: if (block.timestamp > deadline) {
  for:
  - notes
- id: nonce
  source: '0x9c3a8aa28e0388e89302390695478c8d00a7dbbb'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit takes the owner's nonce
  line: 62
  has: _useNonce(owner)
  for:
  - notes
- id: cmp
  source: '0x9c3a8aa28e0388e89302390695478c8d00a7dbbb'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit compares the recovered address with the owner
  line: 67
  has: if (signer != owner) {
  for:
  - evidence-1
  - justification
  - what
- id: act
  source: '0x9c3a8aa28e0388e89302390695478c8d00a7dbbb'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit calls _approve for the owner
  line: 71
  has: _approve(owner, spender, value);
  for:
  - what
- id: approve-head
  source: '0x9c3a8aa28e0388e89302390695478c8d00a7dbbb'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  says: header line of the direct approve
  line: 150
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  for:
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0x9c3a8aa28e0388e89302390695478c8d00a7dbbb'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  says: approve calls _approve for the caller
  line: 152
  has: _approve(owner, spender, value);
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x9c3a8aa28e0388e89302390695478c8d00a7dbbb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation's code has no isValidSignature selector
  for:
  - notes
- id: supply
  call: '0xb98274e8b5683975c3778e65640ec0036d763162'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply() reads 0
  for:
  - what
- id: nonce-read
  call: '0xb98274e8b5683975c3778e65640ec0036d763162'
  fn: nonces(address)(uint256)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  is: 0
  says: the throwaway owner's nonce reads 0
  for:
  - notes
- id: permit-valid
  call: '0xb98274e8b5683975c3778e65640ec0036d763162'
  data: '0xd505accf000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed0000000000000000000000000000000000000000000000000000000000005678000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b7b57c6c137565f20226cb84dba02f4fdaad6da0c864deddf51e9a3cf94cd729c2a4adb51bc7d8e321bc2a1ea1185cf2f59e13a1f3216807e0e0a9748cb6d80e1'
  is: 0x
  says: permit signed by a throwaway key for value 1 returns
  for:
  - what
- id: permit-changed
  call: '0xb98274e8b5683975c3778e65640ec0036d763162'
  data: '0xd505accf000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed0000000000000000000000000000000000000000000000000000000000005678000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b7b57c6c137565f20226cb84dba02f4fdaad6da0c864deddf51e9a3cf94cd729c2a4adb51bc7d8e321bc2a1ea1185cf2f59e13a1f3216807e0e0a9748cb6d80e1'
  reverts_with: '0x4b800e46'
  says: the same call with value 2 reverts with the ERC2612InvalidSigner selector
  for:
  - what
- id: approve-call
  call: '0xb98274e8b5683975c3778e65640ec0036d763162'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000005678'
  - 1
  from: '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  is: true
  says: approve called from the throwaway account returns true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xb98274e8, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers with ECDSA and compares the result to the owner; the direct
    approve function is declared.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and reverts if signer != owner (ERC20PermitUpgradeable.sol:67), then _approve; approve twin at ERC20Upgradeable.sol:150-152; live per permit-valid/approve-call."
  claims: "68f4332c4b9783392ac0a32f774827047a99f3580f1dc6775a3cec8323e8c611"
related: []
---

## What happens

Permit recovers the signer with ECDSA.recover and reverts unless it equals the owner, then calls _approve. The direct approve function is declared and calls _approve for the caller. totalSupply() reads 0; a permit signed by a throwaway key returns, and the same call with another value reverts.

## Evidence

- [permit](https://etherscan.io/address/0x9c3a8aa28e0388e89302390695478c8d00a7dbbb#code) recovers the signer with ECDSA.recover and reverts if it is not the owner.
- [approve](https://etherscan.io/address/0x9c3a8aa28e0388e89302390695478c8d00a7dbbb#code) calls _approve for the caller.

## Reviewer notes

### Mechanism

permit-body recovers with ECDSA.recover and cmp compares the result with the owner; act then calls _approve. deadline and nonce show the guards read by permit-valid and permit-changed. approve-head and approve-act show the direct twin; approve-call returns true from a throwaway account. no-1271 shows the implementation has no isValidSignature selector. impl-slot shows this address runs the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The deadline in permit-valid is a caller input; permit-valid and permit-changed show that the guards (deadline, nonce) let the call through for a valid signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
