---
id: liquiditygaugev6-d62dacb7-signed-shortcut-lost
format: 2
title: Curve gauge permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; the direct approve still works
  for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd62dacb743e275073d753fa1225e1ea233731c2b'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xd62dacb743e275073d753fa1225e1ea233731c2b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: author
  source: '0xd62dacb743e275073d753fa1225e1ea233731c2b'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source is Curve's gauge
  for:
  - project
- id: ecrec
  source: '0xd62dacb743e275073d753fa1225e1ea233731c2b'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when the recovery returns the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-sets
  source: '0xd62dacb743e275073d753fa1225e1ea233731c2b'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the holder's allowance for the spender
  for:
  - what
- id: approve
  source: '0xd62dacb743e275073d753fa1225e1ea233731c2b'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the same allowance for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deadline
  source: '0xd62dacb743e275073d753fa1225e1ea233731c2b'
  file: LiquidityGaugeV6.vy
  line: 559
  has: assert block.timestamp <= _deadline
  says: permit asserts the deadline has not passed
  for:
  - notes
- id: valid
  call: '0xd62dacb743e275073d753fa1225e1ea233731c2b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '28'
  - '0xf788a7386daa4d71913c66991d2dc91c20b1b4811fdf7513bef3795e44bc0007'
  - '0x769dd5c32ea29b67b5a3e0ab8947810c78760bcf60bb10e162263e3cad404a80'
  is: true
  says: a permit with a valid signature by an account without code is accepted
  for:
  - what
- id: nostub
  call: '0xd62dacb743e275073d753fa1225e1ea233731c2b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xf788a7386daa4d71913c66991d2dc91c20b1b4811fdf7513bef3795e44bc0007'
  - '0xf788a7386daa4d71913c66991d2dc91c20b1b4811fdf7513bef3795e44bc0007'
  reverts: true
  says: a junk signature is refused with no code at the owner
  for:
  - notes
- id: stub
  call: '0xd62dacb743e275073d753fa1225e1ea233731c2b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0xf788a7386daa4d71913c66991d2dc91c20b1b4811fdf7513bef3795e44bc0007'
  - '0xf788a7386daa4d71913c66991d2dc91c20b1b4811fdf7513bef3795e44bc0007'
  reverts: true
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'the same junk signature is still refused when the owner''s code answers the ERC-1271 magic value: permit
    never asks it'
  for:
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xd62dacb743e275073d753fa1225e1ea233731c2b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: approve called from the holder's own account is accepted
  for:
  - action
  - evidence-2
  - what
- id: supply
  call: '0xd62dacb743e275073d753fa1225e1ea233731c2b'
  fn: totalSupply()(uint256)
  is: 0
  says: 'no gauge token exists at the block: total supply is 0'
  for:
  - evidence-3
  - what
- id: not-killed
  call: '0xd62dacb743e275073d753fa1225e1ea233731c2b'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - evidence-3
  - what
- id: no-1271
  bytecode: '0xd62dacb743e275073d753fa1225e1ea233731c2b'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 checker selector is absent from the runtime code, though the permit note claims smart-wallet
    support
  for:
  - evidence-1
  - what
- id: full-gas
  bytecode: '0xd62dacb743e275073d753fa1225e1ea233731c2b'
  has: 60015afa
  says: the call to the recovery precompile forwards all remaining gas, so no fixed gas amount fails with nobody
    migrating
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d62dacb7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve LiquidityGaugeV6 gauge: a holder sets an allowance by a signed EIP-2612 permit that recovers
    only to the holder, or by a direct approve call, and the code never asks the holder''s contract. INFORMATIONAL
    PQ-19 migration notice: nothing breaks unless a holder''s own account takes real code, approve keeps working
    and an EIP-7702 delegation recovers permit; the gauge is not killed but has no token yet, so the notice is for
    future holders (fix: approve directly or keep the delegation). No corrections: author and refuter agree, and
    the card already carries the ruling''s attempts as checks — the refuter re-ran permit against ERC-1271-answering
    owner code (still refused), approve from a code-holding holder (true), supply 0, is_killed false, 0 ETH, and
    the recovery forwarding all remaining gas.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The source checks pin permit's acceptance to the recovery-equals-owner assert and approve's signature-free path; the executed checks show both sides: a valid permit is accepted, a junk signature is refused even when the owner's code answers the ERC-1271 magic value, and approve from the holder's account returns true. Dormancy is read at the block (supply 0, not killed) and the recovery forwards all remaining gas, so nothing fails with nobody migrating. Header facts re-read clean."
  claims: "a8d8568014a140035b16a59dabd0d8296a9ed5dc8ac7a07ea0db3ce9001f4b63"
related: []
---

## What happens

The gauge token lets a holder set an allowance by signed permit or by a direct approve call. Permit accepts only a signature that recovers to the holder; it never asks the holder's contract. A holder whose account takes real code loses permit and keeps approve; with no token yet, it is dormant.

## Evidence

- [permit](https://etherscan.io/address/0xd62dacb743e275073d753fa1225e1ea233731c2b#code) accepts a signature only when the recovery returns the holder; it never asks the holder's code.
- [approve](https://etherscan.io/address/0xd62dacb743e275073d753fa1225e1ea233731c2b#code) sets the same allowance for the caller with no signature.
- The [gauge](https://etherscan.io/address/0xd62dacb743e275073d753fa1225e1ea233731c2b#code) is not killed and has no token yet (total supply 0), so the signed path is dormant.

## Reviewer notes

### Mechanism

permit (lines 534-577) asserts the deadline has not passed, rebuilds the EIP-712 digest from the gauge's immutable domain separator, and asserts that ecrecover(digest, v, r, s) equals the owner named in the call (line 573); a valid permit sets allowance[owner][spender] and bumps the owner's nonce (lines 575-576). approve (lines 514-528) sets the same allowance for msg.sender with no signature. The source imports an ERC-1271 interface (lines 27-28) and the permit note claims smart-wallet support (line 547), but isValidSignature is never called: the ERC-1271 selector is absent from the runtime code, and a permit tried against an owner whose code answers the ERC-1271 magic value still reverts on a junk signature. The precompile call forwards all remaining gas (PUSH1 0x01; GAS; STATICCALL), so no fixed gas amount breaks with nobody migrating. Under the change, ecrecover returns nothing for an account that holds real code, so line 573 fails for that holder and only a direct approve from the account itself remains; an EIP-7702 delegation still recovers, so a delegated account keeps permit. The gauge is not killed, but its token has no supply at the block, so no holder exists yet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the interface and the permit note claim support, but the code never calls isValidSignature, and a permit against an owner whose code answers the ERC-1271 magic value still reverts (stub, no-1271).
- Ruled out: a fixed gas amount for the recovery: the precompile call passes GAS (full-gas), so nothing fails with nobody migrating, and the dossier lists no replay of this family to show otherwise.
- Ruled out: a signature another party holds and the contract checks again later: permit is checked once, in the call that uses it, and the nonce consumes it; nothing re-verifies it.
- Ruled out: an unused implementation behind proxies: the address runs the gauge itself (its own salt and name read on chain), the tool reads no implementation, and the code family is this one address.
- Ruled out: the direct path missing: approve exists (line 527) and a call from the holder's own account succeeds (approve-call).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
