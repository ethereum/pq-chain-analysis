---
id: cellarinitializable-444e271c-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit asks no ERC-1271 owner; the holder's own approve call is declared, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x444e271c481fd5cfd37373327a928b3a58b3a676'
  name: CellarInitializable
  code: verified
  code_url: https://etherscan.io/address/0x644d0f801521810530b60cc338931d835b5b4c24#code
  proxy_of: '0x644d0f801521810530b60cc338931d835b5b4c24'
  copies: 2
  family: 65e92140e5743faf1632304df215fa8a
  admin: '0x97238b45c626a4ca4c99e7eb34e2dad5e5107d32'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: permit-head
  source: '0x644d0f801521810530b60cc338931d835b5b4c24'
  file: src/base/ERC20.sol
  says: the function is declared here
  line: 116
  has: function permit(
  for:
  - notes
- id: permit-body
  source: '0x644d0f801521810530b60cc338931d835b5b4c24'
  file: src/base/ERC20.sol
  says: the whole permit function recovers the signature with ecrecover and ends at line 160
  lines:
  - 116
  - 160
  has: ecrecover(
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x644d0f801521810530b60cc338931d835b5b4c24'
  file: src/base/ERC20.sol
  says: the recovered address must equal the owner argument
  line: 154
  has: recoveredAddress == owner
  for:
  - evidence-1
  - what
- id: permit-act
  source: '0x644d0f801521810530b60cc338931d835b5b4c24'
  file: src/base/ERC20.sol
  says: permit writes the allowance of the recovered address
  line: 156
  has: allowance[recoveredAddress][spender] = value;
  for:
  - notes
- id: permit-deadline
  source: '0x644d0f801521810530b60cc338931d835b5b4c24'
  file: src/base/ERC20.sol
  says: permit requires the deadline not to be before the block time
  line: 125
  has: require(deadline >= block.timestamp
  for:
  - what
- id: approve-head
  source: '0x644d0f801521810530b60cc338931d835b5b4c24'
  file: src/base/ERC20.sol
  says: the direct function is declared here
  line: 68
  has: function approve(
  for:
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0x644d0f801521810530b60cc338931d835b5b4c24'
  file: src/base/ERC20.sol
  says: approve writes the allowance of the caller
  line: 69
  has: allowance[msg.sender][spender] = amount;
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0x644d0f801521810530b60cc338931d835b5b4c24'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code lacks the ERC-1271 selector
  for:
  - justification
  - what
- id: clone
  bytecode: '0x444e271c481fd5cfd37373327a928b3a58b3a676'
  has: 644d0f801521810530b60cc338931d835b5b4c24
  says: this address's runtime code embeds the implementation address (an EIP-1167 clone)
  for:
  - notes
- id: name
  source: '0x644d0f801521810530b60cc338931d835b5b4c24'
  file: src/base/CellarInitializable.sol
  line: 8
  has: contract CellarInitializable is Cellar, Initializable {
  says: the contract name
  for:
  - name
- id: supply
  call: '0x444e271c481fd5cfd37373327a928b3a58b3a676'
  fn: totalSupply()(uint256)
  is: 6481605917852985569
  says: total supply reads this value through this address
  for:
  - notes
- id: nonce
  call: '0x444e271c481fd5cfd37373327a928b3a58b3a676'
  fn: nonces(address)(uint256)
  args:
  - '0x3b328271F38a60a3A0b667603d77F45F5e075103'
  is: 0
  says: the test key's nonce reads 0
  for:
  - what
- id: valid
  call: '0x444e271c481fd5cfd37373327a928b3a58b3a676'
  says: a permit signed by a fresh test key with the largest deadline runs without reverting
  data: '0xd505accf0000000000000000000000003b328271f38a60a3a0b667603d77f45f5e075103000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001be55aa1d10d2d7418854dfc164c56c782acbd70522579c529b1be80db2652641f7d7ea4b78fe2c2509abdf5eaa2d56812b4f5cb43e21578c6ca34ea8e8a0481d1'
  is: 0x
  for:
  - what
- id: changed
  call: '0x444e271c481fd5cfd37373327a928b3a58b3a676'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3b328271F38a60a3A0b667603d77F45F5e075103'
  - '0x000000000000000000000000000000000000dEaD'
  - 1001
  - 115792089237316195423570985008687907853269984665640564039457584007913129639935
  - 27
  - '0xe55aa1d10d2d7418854dfc164c56c782acbd70522579c529b1be80db2652641f'
  - '0x7d7ea4b78fe2c2509abdf5eaa2d56812b4f5cb43e21578c6ca34ea8e8a0481d1'
  reverts_with: INVALID_SIGNER
  says: the same call with the value changed reverts
  for:
  - what
- id: plain
  call: '0x444e271c481fd5cfd37373327a928b3a58b3a676'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000057b0'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 115792089237316195423570985008687907853269984665640564039457584007913129639935
  - 27
  - '0xe55aa1d10d2d7418854dfc164c56c782acbd70522579c529b1be80db2652641f'
  - '0x7d7ea4b78fe2c2509abdf5eaa2d56812b4f5cb43e21578c6ca34ea8e8a0481d1'
  reverts_with: INVALID_SIGNER
  says: an owner address with no code and a signature by another key reverts
  for:
  - what
- id: stub
  call: '0x444e271c481fd5cfd37373327a928b3a58b3a676'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000057b0'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  - 115792089237316195423570985008687907853269984665640564039457584007913129639935
  - 27
  - '0xe55aa1d10d2d7418854dfc164c56c782acbd70522579c529b1be80db2652641f'
  - '0x7d7ea4b78fe2c2509abdf5eaa2d56812b4f5cb43e21578c6ca34ea8e8a0481d1'
  override:
    '0x00000000000000000000000000000000000057b0':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: INVALID_SIGNER
  says: the same call, with code at the owner address that returns the ERC-1271 magic value, reverts the same way
  for:
  - justification
  - what
- id: approve-call
  call: '0x444e271c481fd5cfd37373327a928b3a58b3a676'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x3b328271F38a60a3A0b667603d77F45F5e075103'
  is: true
  says: the test key's own approve call returns true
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
- who: r-0x444e271c, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit asks no ERC-1271 owner; the holder''s own approve call is declared,
    so nothing is locked.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover (ERC20.sol:130, whole-function check 116-160), requires recoveredAddress == owner (154); approve writes allowance[msg.sender] (68-69); isValidSignature selector absent."
  claims: "b2cf41df2a945cc136efc7cb54ac323e04f312d640726a5479e6c92b0345e280"
related: []
---

## What happens

permit recovers the signer with ecrecover and requires it to equal owner. The code has no ERC-1271 selector; an owner with ERC-1271-answering code is not asked. A holder whose account takes real code loses permit; its approve call is declared. A fresh key's valid permit runs at the block.

## Evidence

- [permit](https://etherscan.io/address/0x644d0f801521810530b60cc338931d835b5b4c24#code) recovers with ecrecover and compares the result with owner.
- [approve](https://etherscan.io/address/0x644d0f801521810530b60cc338931d835b5b4c24#code) writes the allowance of the caller.

## Reviewer notes

### Mechanism

permit-head, permit-body and permit-cmp show the ecrecover recovery compared with owner; permit-act writes the allowance. no-1271, plain and stub show an owner with ERC-1271-answering code is not asked. approve-head and approve-act show the direct twin; approve-call returns true from the key. valid and changed show permit runs for a valid signature and reverts for a changed value; this address is a clone (clone) with supply read by supply.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch: no-1271 and stub show none is reached.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
