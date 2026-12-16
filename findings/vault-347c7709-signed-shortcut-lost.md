---
id: vault-347c7709-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers with ECDSA and the code has no ERC-1271 selector; approve is a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x347c77098a6ffcf1c7af2de9e96a1be854d70602'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x347c77098a6ffcf1c7af2de9e96a1be854d70602#code
  copies: 2
  family: e81ed4eb75ad073f92b845d7c9bf1bf2
  upgradeable: 'no'
  admin: '0x0a1f3a2c20a7e8e4470ffa52c01646e1ff4c759a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x347c77098a6ffcf1c7af2de9e96a1be854d70602'
  file: src/Vault.sol
  has: contract Vault is
  says: the contract is declared Vault
  line: 13
  for:
  - name
- id: permit-head
  source: '0x347c77098a6ffcf1c7af2de9e96a1be854d70602'
  file: lib/solmate/src/tokens/ERC20.sol
  has: function permit(
  says: permit is declared here
  line: 116
  for:
  - what
- id: permit-body
  source: '0x347c77098a6ffcf1c7af2de9e96a1be854d70602'
  file: lib/solmate/src/tokens/ERC20.sol
  has: ecrecover(
  says: the whole permit function recovers the signature with ecrecover
  lines:
  - 116
  - 158
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x347c77098a6ffcf1c7af2de9e96a1be854d70602'
  file: lib/solmate/src/tokens/ERC20.sol
  has: recoveredAddress == owner
  says: permit requires the recovered address to equal the owner argument
  line: 154
  for:
  - evidence-1
  - what
- id: act
  source: '0x347c77098a6ffcf1c7af2de9e96a1be854d70602'
  file: lib/solmate/src/tokens/ERC20.sol
  has: allowance[recoveredAddress][spender] = value;
  says: a matching signature writes the owner's allowance
  line: 156
  for:
  - notes
- id: approve-head
  source: '0x347c77098a6ffcf1c7af2de9e96a1be854d70602'
  file: lib/solmate/src/tokens/ERC20.sol
  has: function approve(
  says: approve is declared here
  line: 68
  for:
  - what
- id: approve-act
  source: '0x347c77098a6ffcf1c7af2de9e96a1be854d70602'
  file: lib/solmate/src/tokens/ERC20.sol
  has: allowance[msg.sender][spender] = amount;
  says: approve writes the caller's allowance
  line: 69
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x347c77098a6ffcf1c7af2de9e96a1be854d70602'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - justification
- id: supply
  call: '0x347c77098a6ffcf1c7af2de9e96a1be854d70602'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: name-call
  call: '0x347c77098a6ffcf1c7af2de9e96a1be854d70602'
  fn: name()(string)
  is: Unagii USD Coin Vault v3
  says: name() returns this text
  for:
  - notes
- id: valid
  call: '0x347c77098a6ffcf1c7af2de9e96a1be854d70602'
  says: a permit call with a signature by the owner key does not revert
  data: '0xd505accf000000000000000000000000563bd9e11d18b6ea60c2f159f8d3062d30e8039e00000000000000000000000000000000000000000000000000000000000000b20000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c3cf2a94383b30578b182034078ff9fb1cebedf237d0da3f936c8dad05f84e9f54511249037f0af4888a381e9d1847db606e31bb7b57fe876d9975aac8d03a233'
  is: 0x
  for:
  - what
- id: wrong-owner
  call: '0x347c77098a6ffcf1c7af2de9e96a1be854d70602'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000c3'
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x3cf2a94383b30578b182034078ff9fb1cebedf237d0da3f936c8dad05f84e9f5'
  - '0x4511249037f0af4888a381e9d1847db606e31bb7b57fe876d9975aac8d03a233'
  says: the same signature with another owner reverts with INVALID_SIGNER
  reverts_with: INVALID_SIGNER
  for:
  - notes
- id: stub-owner
  call: '0x347c77098a6ffcf1c7af2de9e96a1be854d70602'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000c3'
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0x3cf2a94383b30578b182034078ff9fb1cebedf237d0da3f936c8dad05f84e9f5'
  - '0x4511249037f0af4888a381e9d1847db606e31bb7b57fe876d9975aac8d03a233'
  says: the same call with code at that owner that answers the ERC-1271 magic value still reverts with INVALID_SIGNER
  reverts_with: INVALID_SIGNER
  override:
    '0x00000000000000000000000000000000000000c3':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - notes
- id: approve-code
  call: '0x347c77098a6ffcf1c7af2de9e96a1be854d70602'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  from: '0x00000000000000000000000000000000000000c3'
  is: true
  override:
    '0x00000000000000000000000000000000000000c3':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an account holding that code calls approve directly and it returns true
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x347c7709, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers with ECDSA and the code has no ERC-1271 selector; approve
    is a direct call.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20.sol:116-158) recovers with ecrecover and requires recoveredAddress == owner (154); approve (68-69) writes msg.sender's allowance; supply reads 0, valid permit call returns 0x."
  claims: "3239f915267b4a0bbce6ad2654ec20cace9504e27b7d57883719172f812275bc"
related: []
---

## What happens

Permit recovers the signature with ECDSA and requires the result to equal the owner. A direct approve call writes the caller's allowance. Total supply reads 0; a permit call with a valid signature does not revert.

## Evidence

- [permit](https://etherscan.io/address/0x347c77098a6ffcf1c7af2de9e96a1be854d70602#code) recovers the signer with ecrecover and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x347c77098a6ffcf1c7af2de9e96a1be854d70602#code) writes the caller's allowance directly.

## Reviewer notes

### Mechanism

permit-body recovers with ecrecover; compare requires the result to equal the owner; act writes the allowance. no-1271 shows the code has no isValidSignature selector. stub-owner shows code answering the magic value at the owner does not change the revert. approve-act and approve-code show the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: wrong-owner and stub-owner revert identically, so owner code is not consulted by permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
