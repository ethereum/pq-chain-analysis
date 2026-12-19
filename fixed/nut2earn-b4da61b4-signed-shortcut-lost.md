---
id: nut2earn-b4da61b4-signed-shortcut-lost
format: 2
title: Token permit and transferWithPermit act for a recovered holder
status: candidate
severity: INFORMATIONAL
justification: Signed permit and transfer recover the target with ecrecover; direct approve and transfer calls are
  declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb4da61b4b8f720876023812a282410705eb594f3'
  name: Nut2Earn
  code: verified
  code_url: https://etherscan.io/address/0xb4da61b4b8f720876023812a282410705eb594f3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb435698b700a8e128ce84a4d8717185f276fdee7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  call: '0xb4da61b4b8f720876023812a282410705eb594f3'
  fn: name()(string)
  is: Nut2Earn
  says: the contract's name() reads Nut2Earn
  for:
  - name
- id: decl
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: contract Nut2Earn is IAnyswapV3ERC20
  says: the contract is declared as Nut2Earn
  line: 181
  for:
  - name
- id: supply
  call: '0xb4da61b4b8f720876023812a282410705eb594f3'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply() reads 0
  for:
  - what
- id: permit-head
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: function permit(address target, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s) external override {
  says: permit's header line has no modifier between its parameters and its body
  line: 472
  for:
  - what
- id: permit-body
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires verifyEIP712 or verifyPersonalSign to return true for the target, then sets the target's
    allowance
  lines:
  - 472
  - 489
  for:
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: 'require(block.timestamp <= deadline, "AnyswapV3ERC20: Expired permit");'
  says: permit requires the block timestamp to be at most the deadline argument
  line: 473
  for:
  - notes
- id: permit-nonce
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: nonces[target]++,
  says: permit increments the target's nonce when it builds the signed hash
  line: 481
  for:
  - notes
- id: permit-act
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: allowance[target][spender] = value;
  says: permit sets the allowance of the target address
  line: 487
  for:
  - notes
- id: twp-head
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: s) external override returns (bool) {
  says: transferWithPermit's header line has no modifier between its parameters and its body
  line: 491
  for:
  - what
- id: twp-body
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: transferWithPermit requires verifyEIP712 or verifyPersonalSign to return true for the target, then moves
    the target's balance
  lines:
  - 491
  - 515
  for:
  - evidence-1
  - justification
  - what
- id: twp-deadline
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: 'require(block.timestamp <= deadline, "AnyswapV3ERC20: Expired permit");'
  says: transferWithPermit requires the block timestamp to be at most the deadline argument
  line: 492
  for:
  - notes
- id: twp-act
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: balanceOf[target] = balance - value;
  says: transferWithPermit reduces the target's balance
  line: 510
  for:
  - notes
- id: eip712-head
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: function verifyEIP712(
  says: verifyEIP712 is declared here
  line: 517
  for:
  - notes
- id: eip712-recover
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: verifyEIP712 calls ecrecover on the digest
  lines:
  - 517
  - 525
  for:
  - evidence-1
  - justification
  - what
- id: eip712-cmp
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: return (signer != address(0) && signer == target);
  says: verifyEIP712 returns whether the recovered address equals target
  line: 524
  for:
  - evidence-1
  - what
- id: personal-head
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: function verifyPersonalSign(
  says: verifyPersonalSign is declared here
  line: 527
  for:
  - notes
- id: personal-recover
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: verifyPersonalSign calls ecrecover on the digest
  lines:
  - 527
  - 535
  for:
  - what
- id: personal-cmp
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: return (signer != address(0) && signer == target);
  says: verifyPersonalSign returns whether the recovered address equals target
  line: 534
  for:
  - what
- id: no-1271
  bytecode: '0xb4da61b4b8f720876023812a282410705eb594f3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xb4da61b4b8f720876023812a282410705eb594f3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: no-1271-fn
  selector: '0xb4da61b4b8f720876023812a282410705eb594f3'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: isValidSignature(bytes32,bytes) is absent from the code's selectors
  for:
  - what
- id: approve-head
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: function approve(
  says: approve is declared here
  line: 442
  for:
  - what
- id: approve-act
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: allowance[msg.sender][spender] = value;
  says: approve sets the allowance of the caller
  line: 444
  for:
  - evidence-2
  - justification
  - what
- id: transfer-head
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: function transfer(
  says: transfer is declared here
  line: 543
  for:
  - what
- id: transfer-act
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  has: balanceOf[msg.sender] = balance - value;
  says: transfer reduces the caller's balance
  line: 548
  for:
  - evidence-2
  - justification
  - what
- id: permit-valid
  call: '0xb4da61b4b8f720876023812a282410705eb594f3'
  data: '0xd505accf000000000000000000000000ad1881f799f617991cdeceefd78d0a87338662c500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000007ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b7d5e2f65151f16c6bde81532c22a6a62155a2a559336a4ad663e0f32fbb36b4e538ec476be1448d87e4f510281ac3534c958fea1666f98ed61d1b3c36f8533d9'
  says: permit with a valid signature of a throwaway key for its own address returns
  is: 0x
  for:
  - what
- id: permit-changed
  call: '0xb4da61b4b8f720876023812a282410705eb594f3'
  data: '0xd505accf000000000000000000000000ad1881f799f617991cdeceefd78d0a87338662c500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000008ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b7d5e2f65151f16c6bde81532c22a6a62155a2a559336a4ad663e0f32fbb36b4e538ec476be1448d87e4f510281ac3534c958fea1666f98ed61d1b3c36f8533d9'
  says: the same call with the value changed reverts
  reverts: true
  for:
  - what
- id: twp-valid
  call: '0xb4da61b4b8f720876023812a282410705eb594f3'
  data: '0x605629d6000000000000000000000000ad1881f799f617991cdeceefd78d0a87338662c500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b930bae49d09cc5391796d7f54ad960dca68ca4d56442f608f2c0b81e473742f56ac495a9af57a802109f47e4ccccb7c633503e45c9c9ca2bcc18d4f5a145badb'
  says: transferWithPermit with a valid signature of a throwaway key for its own address returns true
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  for:
  - notes
- id: twp-changed
  call: '0xb4da61b4b8f720876023812a282410705eb594f3'
  data: '0x605629d6000000000000000000000000ad1881f799f617991cdeceefd78d0a87338662c500000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b930bae49d09cc5391796d7f54ad960dca68ca4d56442f608f2c0b81e473742f56ac495a9af57a802109f47e4ccccb7c633503e45c9c9ca2bcc18d4f5a145badb'
  says: the same call with the recipient changed reverts
  reverts: true
  for:
  - notes
- id: permit-code-owner
  call: '0xb4da61b4b8f720876023812a282410705eb594f3'
  data: '0xd505accf000000000000000000000000555555555555555555555555555555555555555500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000007ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001be29886bba04b6dc7ccf8c9b89f17d7cd2581d45dacf568f46641dee01e2443fd7497e63b7cebb3a01ce978033e0640246209062b7b8e7b977a4666e96a11a05b'
  says: permit with the target address holding code that returns the ERC-1271 magic value, signed by another key,
    reverts
  reverts: true
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - notes
- id: permit-no-code-owner
  call: '0xb4da61b4b8f720876023812a282410705eb594f3'
  data: '0xd505accf000000000000000000000000555555555555555555555555555555555555555500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000007ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001be29886bba04b6dc7ccf8c9b89f17d7cd2581d45dacf568f46641dee01e2443fd7497e63b7cebb3a01ce978033e0640246209062b7b8e7b977a4666e96a11a05b'
  says: the same call without that code reverts too
  reverts: true
  for:
  - notes
- id: twp-code-owner
  call: '0xb4da61b4b8f720876023812a282410705eb594f3'
  data: '0x605629d6000000000000000000000000555555555555555555555555555555555555555500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bb18c5f139860f214deae98b09ed1cc26048509785693660d0aace1db38633b5b03fd4d10bdcb75b3157fb87aebffc0829f9834b6b4e221eada032fed71510928'
  says: transferWithPermit with the target address holding that code, signed by another key, reverts
  reverts: true
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - notes
- id: twp-no-code-owner
  call: '0xb4da61b4b8f720876023812a282410705eb594f3'
  data: '0x605629d6000000000000000000000000555555555555555555555555555555555555555500000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bb18c5f139860f214deae98b09ed1cc26048509785693660d0aace1db38633b5b03fd4d10bdcb75b3157fb87aebffc0829f9834b6b4e221eada032fed71510928'
  says: the same call without that code reverts too
  reverts: true
  for:
  - notes
- id: approve-code-caller
  call: '0xb4da61b4b8f720876023812a282410705eb594f3'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 5
  from: '0x5555555555555555555555555555555555555555'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve called from an address holding that code returns true
  for:
  - what
- id: transfer-code-caller
  call: '0xb4da61b4b8f720876023812a282410705eb594f3'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 0
  from: '0x5555555555555555555555555555555555555555'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: transfer of 0 called from an address holding that code returns true
  for:
  - what
- id: nonce-read
  call: '0xb4da61b4b8f720876023812a282410705eb594f3'
  fn: nonces(address)(uint256)
  args:
  - '0xAD1881f799f617991CdeCeEfD78d0A87338662C5'
  is: 0
  says: nonces of the throwaway signer reads 0
  for:
  - notes
- id: twp-balance
  source: '0xb4da61b4b8f720876023812a282410705eb594f3'
  file: Nut2Earn.sol
  line: 508
  has: 'require(balance >= value, "AnyswapV3ERC20: transfer amount exceeds balance");'
  says: transferWithPermit requires the target's balance to be at least the value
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
- who: r-b4da61b4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Signed permit and transfer recover the target with ecrecover; direct approve
    and transfer calls are declared. (candidate); the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and transferWithPermit require verifyEIP712/verifyPersonalSign, whose ecrecover result must equal target (lines 472-535); direct approve and transfer act on msg.sender (444, 548); no ERC-1271 selector."
  claims: "f8378147e2e2b69f67b69075f73de3fea249fd0993509fcfcf7f42815baf3e2f"
related: []
---

## What happens

permit and transferWithPermit require a signature that ecrecover maps to the target address. The code holds no ERC-1271 selector. approve from an address holding code returns true; transfer of value 0 does too while totalSupply() reads 0. permit with a valid signature returns.

## Evidence

- [permit and transferWithPermit](https://etherscan.io/address/0xb4da61b4b8f720876023812a282410705eb594f3#code) require a signature that recovers to the target address.
- [approve and transfer](https://etherscan.io/address/0xb4da61b4b8f720876023812a282410705eb594f3#code) change the caller's own allowance and balance.

## Reviewer notes

### Mechanism

permit-body and twp-body call verifyEIP712 or verifyPersonalSign; eip712-recover and personal-recover call ecrecover; eip712-cmp and personal-cmp compare the recovered address with target. permit-deadline and twp-deadline compare the block timestamp with the deadline argument; permit-nonce increments the target's nonce. permit-valid and twp-valid return, permit-changed and twp-changed revert. approve-act and transfer-act change the caller's allowance and balance. permit-head and twp-head show no modifier on either header. nonce-read reads 0 for the throwaway signer. twp-balance requires the target's balance to cover the value.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no-1271, no-1271-legacy and no-1271-fn read no ERC-1271 selector in the code.
- Ruled out: permit-code-owner and permit-no-code-owner revert alike, as do twp-code-owner and twp-no-code-owner: the code at the target address changes nothing for a signature by another key.

### Questions

- Whether any minting function can create a balance later is not read (isMinter / vault / onlyAuth guards unread).
- Whether any holder exists later is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
