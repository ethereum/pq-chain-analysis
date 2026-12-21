---
id: orangedx-4b595771-signed-shortcut-lost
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
  address: '0x4b59577175f06e5e870b81b2d4b1a87cef0408b1'
  name: OrangeDx
  code: verified
  code_url: https://etherscan.io/address/0x4b59577175f06e5e870b81b2d4b1a87cef0408b1#code
  copies: 2
  family: bd7f50f3932e8c1c4d37c3dfd0dc85d5
  upgradeable: 'no'
  admin: '0x06c253cb7441f1bf7c47d9d7b4f877bbaaf8c8b6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x4b59577175f06e5e870b81b2d4b1a87cef0408b1'
  file: contracts/OrangeDx.sol
  has: contract OrangeDx is
  says: the contract is declared OrangeDx
  line: 10
  for:
  - name
- id: permit-head
  source: '0x4b59577175f06e5e870b81b2d4b1a87cef0408b1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  has: function permit(
  says: permit is declared here
  line: 49
  for:
  - what
- id: permit-body
  source: '0x4b59577175f06e5e870b81b2d4b1a87cef0408b1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  has: ECDSA.recover(
  says: the whole permit function recovers the signature with ECDSA.recover
  lines:
  - 49
  - 68
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x4b59577175f06e5e870b81b2d4b1a87cef0408b1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit requires the block time to be at most the deadline argument
  line: 58
  for:
  - notes
- id: nonce
  source: '0x4b59577175f06e5e870b81b2d4b1a87cef0408b1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  has: _useNonce(owner)
  says: permit hashes the owner's nonce and consumes it
  line: 60
  for:
  - notes
- id: compare
  source: '0x4b59577175f06e5e870b81b2d4b1a87cef0408b1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  has: require(signer == owner,
  says: permit requires the recovered address to equal the owner argument
  line: 65
  for:
  - evidence-1
  - what
- id: act
  source: '0x4b59577175f06e5e870b81b2d4b1a87cef0408b1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  has: _approve(owner, spender, value);
  says: a matching signature approves the spender for the owner
  line: 67
  for:
  - notes
- id: approve-head
  source: '0x4b59577175f06e5e870b81b2d4b1a87cef0408b1'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  has: function approve(
  says: approve is declared here
  line: 136
  for:
  - what
- id: approve-act
  source: '0x4b59577175f06e5e870b81b2d4b1a87cef0408b1'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  has: _approve(owner, spender, amount);
  says: approve writes the allowance of the caller
  line: 138
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x4b59577175f06e5e870b81b2d4b1a87cef0408b1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - justification
- id: supply
  call: '0x4b59577175f06e5e870b81b2d4b1a87cef0408b1'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: total supply reads 100000000000000000000000000
  for:
  - what
- id: owner
  call: '0x4b59577175f06e5e870b81b2d4b1a87cef0408b1'
  fn: owner()(address)
  is: '0x06c253CB7441f1BF7c47d9d7B4F877bbaaF8c8b6'
  says: owner() reads this address
  for:
  - notes
- id: valid
  call: '0x4b59577175f06e5e870b81b2d4b1a87cef0408b1'
  says: a permit call with a signature by the throwaway key (deadline the largest value, nonce 0) does not revert
  data: '0xd505accf000000000000000000000000585ad581620eef9e6976ded7b1ba6992665ed0a100000000000000000000000000000000000000000000000000000000000000b20000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cd7771cc73270eeabaa9a7b92a87f222230f298f8d9f59b22a9ecb816b25726e35b25f8033780ab2fef1f7c6b3d7dbb6c3b677543f6ded1b768bea12e6c22ecbf'
  is: 0x
  for:
  - what
- id: wrong-owner
  call: '0x4b59577175f06e5e870b81b2d4b1a87cef0408b1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000c3'
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xd7771cc73270eeabaa9a7b92a87f222230f298f8d9f59b22a9ecb816b25726e3'
  - '0x5b25f8033780ab2fef1f7c6b3d7dbb6c3b677543f6ded1b768bea12e6c22ecbf'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature with another owner reverts with ERC20Permit: invalid signature'
  for:
  - notes
- id: stub-owner
  call: '0x4b59577175f06e5e870b81b2d4b1a87cef0408b1'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000c3'
  - '0x00000000000000000000000000000000000000b2'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xd7771cc73270eeabaa9a7b92a87f222230f298f8d9f59b22a9ecb816b25726e3'
  - '0x5b25f8033780ab2fef1f7c6b3d7dbb6c3b677543f6ded1b768bea12e6c22ecbf'
  reverts_with: 'ERC20Permit: invalid signature'
  override:
    '0x00000000000000000000000000000000000000c3':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'the same call with code at that owner that answers the ERC-1271 magic value still reverts with ERC20Permit:
    invalid signature'
  for:
  - notes
- id: approve-code
  call: '0x4b59577175f06e5e870b81b2d4b1a87cef0408b1'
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
- id: recover-line
  source: '0x4b59577175f06e5e870b81b2d4b1a87cef0408b1'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA.recover
  line: 64
  for:
  - evidence-1
  - justification
  - what
- id: approve-caller
  source: '0x4b59577175f06e5e870b81b2d4b1a87cef0408b1'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  has: address owner = _msgSender();
  says: approve takes the owner from the caller
  line: 137
  for:
  - evidence-2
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
- who: r-0x4b595771, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover (draft-ERC20Permit.sol:64) and requires signer == owner (:65); approve (ERC20.sol:136-138) is the direct twin; valid permit call runs, no ERC-1271 selector."
  claims: "49e6e9465d6596d9f8093399bfa08b1d44d531fd7074ec1c2075fe6827f6eb21"
related: []
---

## What happens

Permit recovers the signature with ECDSA and requires the result to equal the owner. A direct approve call approves from the caller. Total supply reads 100000000000000000000000000; a permit call with a valid signature does not revert.

## Evidence

- [permit](https://etherscan.io/address/0x4b59577175f06e5e870b81b2d4b1a87cef0408b1#code) recovers the signer with ECDSA and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x4b59577175f06e5e870b81b2d4b1a87cef0408b1#code) approves from the caller directly.

## Reviewer notes

### Mechanism

permit-body recovers with ECDSA; compare requires the result to equal the owner; act approves the spender. deadline and nonce show the other guards of the function; valid shows it runs. no-1271 shows no isValidSignature selector. stub-owner shows code answering the magic value at the owner does not change the revert. approve-act and approve-code show the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: wrong-owner and stub-owner revert identically, so owner code is not consulted by permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
