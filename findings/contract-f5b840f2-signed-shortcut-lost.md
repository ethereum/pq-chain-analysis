---
id: contract-f5b840f2-signed-shortcut-lost
format: 2
title: Test token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf5b840f2e5fd3603b133e7164a577c07a78e189b'
  code: bytecode
  code_url: https://etherscan.io/address/0xf5b840f2e5fd3603b133e7164a577c07a78e189b#code
  copies: 3
  family: 16c9f0ddd607f2946f1c60c8e97c5ed7
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Call approve directly instead of signing a permit once your account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xf5b840f2e5fd3603b133e7164a577c07a78e189b'
  fn: name()(string)
  args: []
  is: Test
  says: the token's name() is Test
  for:
  - what
- id: permit-sel
  selector: '0xf5b840f2e5fd3603b133e7164a577c07a78e189b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0xf5b840f2e5fd3603b133e7164a577c07a78e189b'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code hashes the EIP-2612 Permit typehash
  for:
  - what
- id: staticcall
  bytecode: '0xf5b840f2e5fd3603b133e7164a577c07a78e189b'
  has: 5afa
  says: the code's only external call is a STATICCALL forwarding all remaining gas (to the recovery precompile)
  for:
  - evidence-1
- id: invalid-signer
  bytecode: '0xf5b840f2e5fd3603b133e7164a577c07a78e189b'
  has: 494e56414c49445f5349474e4552
  says: permit reverts INVALID_SIGNER when the recovered address is zero or not the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-live
  call: '0xf5b840f2e5fd3603b133e7164a577c07a78e189b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: INVALID_SIGNER
  says: 'permit runs at the block: with a far deadline it reaches the signer check and refuses a signature that
    does not recover the owner'
  for:
  - justification
  - what
- id: approve-sel
  selector: '0xf5b840f2e5fd3603b133e7164a577c07a78e189b'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
- id: approve-live
  call: '0xf5b840f2e5fd3603b133e7164a577c07a78e189b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: a holder can approve a spender by direct call, with no signature
  for:
  - action
  - justification
  - what
- id: no-1271
  selector: '0xf5b840f2e5fd3603b133e7164a577c07a78e189b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f5b840f2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it, a candidate from bytecode. The unverified token 0xf5b840f2 (Test/TEST,
    fixed supply) accepts permit only when the recovered address is the holder (a forged signature reverts INVALID_SIGNER),
    with no ERC-1271 call, while approve works directly: PQ-19, INFORMATIONAL. Permit is live at the block. Who
    holds the supply is not established. The refuter agreed with no objections, adding that a permit signed by a
    test key for its own address succeeds at the block.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-live reverts INVALID_SIGNER at the block, approve-live returns true, and the code's only external call is one GAS STATICCALL with no 1271 selector"
  claims: "ac5e0f13b6efd53a0d512acd9e48599cf4109daaa51fc1237ec09c2e786f7234"
related: []
---

## What happens

This token, named Test, lets a holder approve a spender by an ECDSA-signed permit, and permit accepts the signature only if the recovered address is the holder. A holder whose account takes real code loses permit; approve by direct call still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- The [bytecode](https://etherscan.io/address/0xf5b840f2e5fd3603b133e7164a577c07a78e189b#code) has permit, one recovery call, an INVALID_SIGNER revert and no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified code of the solmate ERC20 shape. permit (0xd505accf) checks the deadline (PERMIT_DEADLINE_EXPIRED), increments nonces[owner], hashes the EIP-2612 Permit struct (typehash 0x6e71edae...) under DOMAIN_SEPARATOR, and makes its only external call: a STATICCALL with all remaining gas to the ecrecover precompile. It then requires the recovered address to be non-zero and equal to owner, else reverts INVALID_SIGNER, and sets allowance[owner][spender]. approve (0x095ea7b3) sets allowance[msg.sender][spender] with no signature. The code has no owner, pause, mint or upgrade function; permit is live at the block (a call with a bad signature and a far deadline reaches the signer check). Fixed supply SUPPLY() = totalSupply() = 1,000,000,000 tokens at 18 decimals.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the code has no 0x1626ba7e selector and no CALL, EXTCODESIZE or DELEGATECALL opcode; its only external call is the one STATICCALL to the precompile.
- Ruled out: a fixed gas amount: the STATICCALL forwards GAS (0x5afa), so the new recovery price does not break it by itself.
- Ruled out: a proxy or upgrade path: the code has no DELEGATECALL and no owner or upgrade selector.
- Ruled out: the 2 other addresses running this code are separate rows; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
