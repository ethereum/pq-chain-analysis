---
id: mariana-d87f05f3-signed-shortcut-lost
format: 2
title: Mariana token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1'
  name: Mariana
  code: bytecode
  code_url: https://etherscan.io/address/0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell Mariana holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: bytecode
checks:
- id: code
  code: '0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1'
  is: contract
  bytes: 3368
  says: the runtime code at this address is the 3,368-byte contract the card describes
  for:
  - what
- id: name
  call: '0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1'
  fn: name()(string)
  is: Mariana
  says: the token's name is Mariana
  for:
  - name
- id: typehash
  bytecode: '0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1'
  has: '0x9553047bcb522850fd0636653b3b4618a4a15a6019a18b9377117cb786a0441c'
  says: the permit typehash the signed digest is built from is in the runtime code
  for:
  - evidence-1
  - what
- id: ec-gas
  bytecode: '0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1'
  has: '0x60015afa'
  says: the ecrecover call passes all remaining gas (PUSH1 0x01, GAS, STATICCALL), not a fixed amount
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1'
  has: '0x1626ba7e'
  absent: true
  says: 'the final ERC-1271 selector is absent: the code never asks a holder with code'
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1'
  has: '0x20c13b0b'
  absent: true
  says: the legacy ERC-1271 selector is absent too
  for:
  - evidence-1
  - what
- id: no-owner
  selector: '0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: no-paused
  selector: '0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1'
  fn: paused()
  absent: true
  says: the code has no paused flag reader
  for:
  - what
- id: no-pause
  selector: '0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: permit-ok
  call: '0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1'
  data: '0xd505accf000000000000000000000000eb4665750b1382df4aebf49e04b429aaac4d9929000000000000000000000000000000000022d473030f116ddee9f6b43ac78ba300000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c28dcbf5dba41c7da29b67e6d941f4b3c20f031b1a50f13fb56eef10910cddb8061e0f874a6883c473809dee61c81d7e7629daed849faa679d049bdc6394a7900'
  from: '0x00000000000000000000000000000000000000d2'
  is: ''
  says: a permit signed by the owner named in the call (a fresh key with no code) succeeds at the block, submitted
    by another address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1'
  data: '0xd505accf000000000000000000000000eb4665750b1382df4aebf49e04b429aaac4d9929000000000000000000000000000000000022d473030f116ddee9f6b43ac78ba300000000000000000000000000000000000000000000000000000000000003e9000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c28dcbf5dba41c7da29b67e6d941f4b3c20f031b1a50f13fb56eef10910cddb8061e0f874a6883c473809dee61c81d7e7629daed849faa679d049bdc6394a7900'
  from: '0x00000000000000000000000000000000000000d2'
  reverts_with: '0x85d5f44e'
  says: the same signature with another value recovers someone else and the permit reverts
  for:
  - evidence-1
  - what
- id: approve-ok
  call: '0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000022D473030F116dDEE9F6B43aC78BA3'
  - '1'
  from: '0xe13874a063f3384d8621ecdbe0353fce64f55636'
  is: true
  says: a holder's direct approve call sets its allowance and returns true, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1'
  fn: totalSupply()(uint256)
  is: '640000000000000000000000000'
  says: 640,000,000 tokens (18 decimals) exist at the block
  for:
  - evidence-3
- id: bal-deployer
  call: '0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe13874a063f3384d8621ecdbe0353fce64f55636'
  is: '639999999999999999999999999'
  says: the deployer holds all the supply but one smallest unit
  for:
  - evidence-3
- id: bal-pool
  call: '0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cB358380D2e3dE08A90'
  is: '1'
  says: the other holder holds one smallest unit
  for:
  - evidence-3
- id: code-deployer
  code: '0xe13874a063f3384d8621ecdbe0353fce64f55636'
  is: empty
  says: the largest holder's account has no code
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d87f05f3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Mariana token, judged from bytecode and a simulated permit: permit checks only ecrecover
    against the holder, no ERC-1271; a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL
    PQ-19 candidate; live (no owner, pause or outside call on the path). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover only (no 1271 selectors), succeeds at the block with no owner/pause; approve-ok shows the direct path; supply and balances match the node"
  claims: "34f420000326433a73fe0076970eb1eb454561af861bd8e68572a23c7b1a09ea"
related: []
---

## What happens

A Mariana holder sets an allowance by calling approve, or by a permit whose signature the ecrecover precompile must recover to that holder. Permit has no owner or pause and is live at the block. Real code at a holder's account ends permit for it; approve and an EIP-7702 delegation keep working.

## Evidence

- [permit](https://etherscan.io/address/0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1#code) succeeds only when the ecrecover precompile returns the holder named in the call; it never asks ERC-1271.
- [approve](https://etherscan.io/address/0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1#code) sets the caller's own allowance with no signature.
- [The token](https://etherscan.io/address/0xd87f05f3d5dc4d932e8612c0a79912c57fee14b1#readContract) has 640,000,000 tokens; one account without code holds all but the smallest unit.

## Reviewer notes

### Mechanism

Unverified 3,368-byte runtime; read from its disassembly. The dispatch has 19 selectors: the ERC-20 set, DOMAIN_SEPARATOR, nonces, permit (0xd505accf) and seven unnamed ones: four views, a burn of the caller's own tokens and two that update records keyed by the caller; none compares the caller with a stored address, and none is an owner, pause, mint or upgrade function. permit rejects a v above 255, reverts once the timestamp passes the deadline, reads the owner's nonce (mapping slot 3), hashes abi.encode(typehash 0x9553047b..., owner, spender, value, nonce, deadline) under the EIP-712 domain of name Mariana, version 1, chain 1 and this address, and calls the ecrecover precompile with all remaining gas. It reverts unless the result is nonzero and equals the owner argument, then bumps the nonce and writes allowance (mapping slot 2). approve writes the same allowance for msg.sender with no signature and no external call. The typehash is not the standard EIP-2612 one, so a wallet that signs a standard permit gets a signature this token rejects; a signer of this typehash passes, as the simulated permit shows. Both holders at the block have permit nonce 0. Transfers, transferFrom and burn ask an external contract (0x54a4...3419) about the sender; permit and approve do not.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount on the recovery: the precompile call's gas operand is the GAS opcode (bytes 60015afa).
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a signature held by another party and checked later: permit recovers and spends the signature in the same call.
- Ruled out: implementation code unused alone: not a proxy; the deployer received the 640,000,000-token supply at this address and holds it at the block.
- Ruled out: a closed path: permit has no flag, window or cap; its only guards are the deadline, the nonce and the signature, and nothing can set them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
