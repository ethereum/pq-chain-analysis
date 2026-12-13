---
id: contract-c018a7c2-signed-shortcut-lost
format: 2
title: GCT holders whose accounts take real code lose signed vote delegation
status: candidate
severity: INFORMATIONAL
justification: Only the signed way to delegate votes stops for a holder with real code; the direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc018a7c254c3e4139a32fddb33c9cc568056dbd5'
  code: decompiled
  code_url: code/0x748951b34c58f988aaa4ae19e34378e13241fa92730ec59c2ba14e8263236743.sol
  copies: 21
  family: 78898e200d71e06ea3aaeb40a4b37463
  upgradeable: 'no'
  admin: '0xfb497954d189d5b7c4c4b6201900deb00645b443'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 896
impact: liveness
action: Tell holders that an account moving to real code must delegate votes by calling delegate itself, not by
  signature.
evidence_level: bytecode
checks:
- id: token
  call: '0xc018a7c254c3e4139a32fddb33c9cc568056dbd5'
  fn: symbol()(string)
  is: GCT
  says: the token's symbol is GCT
  for:
  - what
- id: sig-sel
  selector: '0xc018a7c254c3e4139a32fddb33c9cc568056dbd5'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - evidence-1
  - justification
  - what
- id: msg
  bytecode: '0xc018a7c254c3e4139a32fddb33c9cc568056dbd5'
  has: 53555348493a3a64656c656761746542795369673a20696e76616c6964207369676e6174757265
  says: 'the code holds the revert text ''SUSHI::delegateBySig: invalid signature'''
  for:
  - evidence-1
- id: bad-sig
  call: '0xc018a7c254c3e4139a32fddb33c9cc568056dbd5'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xfb497954d189d5b7c4c4b6201900deb00645b443'
  - '0'
  - '99999999999'
  - '30'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'SUSHI::delegateBySig: invalid signature'
  says: a signature from which ecrecover recovers no address is refused as invalid
  for:
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0xc018a7c254c3e4139a32fddb33c9cc568056dbd5'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xfb497954d189d5b7c4c4b6201900deb00645b443'
  - '1'
  - '99999999999'
  - '27'
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'SUSHI::delegateBySig: invalid nonce'
  says: a signature that recovers an address is checked against that address's nonce, so the recovered signer is
    the one who delegates
  for:
  - evidence-1
  - justification
  - what
- id: direct-sel
  selector: '0xc018a7c254c3e4139a32fddb33c9cc568056dbd5'
  fn: delegate(address)
  says: the code has delegate(address)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct
  call: '0xc018a7c254c3e4139a32fddb33c9cc568056dbd5'
  data: '0x5c19a95c000000000000000000000000fb497954d189d5b7c4c4b6201900deb00645b443'
  from: '0xfb497954d189d5b7c4c4b6201900deb00645b443'
  is: 0x
  says: a holder calling delegate itself succeeds with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0xc018a7c254c3e4139a32fddb33c9cc568056dbd5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - justification
- id: no-permit
  selector: '0xc018a7c254c3e4139a32fddb33c9cc568056dbd5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the code has no permit function
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c018a7c2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0xc018a7c2 is the unverified Green Carbon Token (GCT; name and symbol read on chain): delegateBySig
    recovers the signer through the ecrecover precompile with all gas and no ERC-1271 path, so a holder whose account
    takes real code loses signed vote delegation; delegate() stays open. PQ-19, INFORMATIONAL (re-rated from LOW),
    candidate on bytecode. Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: checks settle it: delegateBySig recovers and nonce-checks the signer (bad-sig, nonce), delegate works with no signature (direct), no ERC-1271 (no-1271) \u2014 PQ-19 fits"
  claims: "08dca879e5524fdc1ec0dabb42502404ed64adebe725736d7a5df740f93c6bd2"
related: []
---

## What happens

Green Carbon Token lets a holder choose a vote delegate by calling delegate, or through delegateBySig, which recovers the signer with ECDSA. A holder whose account moves to real code loses the signed way; the direct call still works, and an EIP-7702 delegation keeps signing.

## Evidence

- The [contract's code](https://etherscan.io/address/0xc018a7c254c3e4139a32fddb33c9cc568056dbd5#code) is not verified; delegateBySig rejects a signature that recovers no address and checks the recovered signer's nonce.
- The same [code](https://etherscan.io/address/0xc018a7c254c3e4139a32fddb33c9cc568056dbd5#code) has delegate(address), which sets the caller's delegate without a signature.

## Reviewer notes

### Mechanism

Unverified SushiToken-style capped token (name Green Carbon Token, symbol GCT). Read from the decompiled code as a lead and confirmed by calls at the block: delegateBySig(delegatee, nonce, expiry, v, r, s) hashes the EIP-712 delegation message, calls ecrecover, reverts 'SUSHI::delegateBySig: invalid signature' when it returns zero, then requires the given nonce to equal the recovered signer's nonce ('invalid nonce') and the expiry not passed ('signature expired'), and moves the recovered signer's votes to the delegatee. delegate(delegatee) does the same for msg.sender with no signature. Under EIP-8151 ecrecover returns nothing for a signer with real code, so its signed delegation reverts as an invalid signature; the direct call is unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999; 21 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the code holds no isValidSignature selector (0x1626ba7e).
- Ruled out: a permit path: the code holds no permit selector (0xd505accf), so token approvals take no signature.
- Ruled out: a fixed gas amount to the precompile: the study's scan records none for this code; no replay exists for this family.
- Ruled out: other copies: 20 more addresses run the same code; each is its own row and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
