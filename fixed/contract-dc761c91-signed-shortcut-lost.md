---
id: contract-dc761c91-signed-shortcut-lost
format: 2
title: stETH-ng-f LP permit passes only 65-byte signatures to holders with code
status: candidate
severity: INFORMATIONAL
justification: Holders with code get ERC-1271 with only v, r, s, so wallets needing longer signatures lose permit;
  approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc761c912d541c3cf115a65152f0e69ff2226c67'
  code: bytecode
  code_url: https://etherscan.io/address/0xdc761c912d541c3cf115a65152f0e69ff2226c67#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set LP allowances with approve() once an account takes real code; permit then needs its ERC-1271 to take
  65 bytes.
evidence_level: bytecode
checks:
- id: symbol
  call: '0xdc761c912d541c3cf115a65152f0e69ff2226c67'
  fn: symbol()(string)
  is: stETH-ng-f
  says: the pool's LP token reports the symbol stETH-ng-f
  for:
  - what
- id: sel-permit
  selector: '0xdc761c912d541c3cf115a65152f0e69ff2226c67'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit that takes v, r and s
  for:
  - evidence-1
  - what
- id: sel-approve
  selector: '0xdc761c912d541c3cf115a65152f0e69ff2226c67'
  fn: approve(address,uint256)
  says: the code has the approve selector
  for:
  - evidence-2
- id: bc-branch
  bytecode: '0xdc761c912d541c3cf115a65152f0e69ff2226c67'
  has: 3b15610ae757
  says: permit branches on the owner's code size before it checks the signature
  for:
  - evidence-1
  - justification
  - what
- id: bc-1271
  bytecode: '0xdc761c912d541c3cf115a65152f0e69ff2226c67'
  has: 630b135d3f60e11b
  says: the code builds the ERC-1271 isValidSignature selector by a shift
  for:
  - evidence-1
- id: bc-ecrec
  bytecode: '0xdc761c912d541c3cf115a65152f0e69ff2226c67'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
- id: owner-code
  code: '0xe06b1d22505e19ab190f6c228835aa442e8b1db7'
  is: empty
  says: the test owner of the ECDSA permit call has no code
  for:
  - notes
- id: p-ecdsa
  call: '0xdc761c912d541c3cf115a65152f0e69ff2226c67'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xd505accf000000000000000000000000e06b1d22505e19ab190f6c228835aa442e8b1db700000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c5fb29f860656e374a8331201ababb490c5fba8d78f23bf49a600cfbb773eae552c7a4a6bfc7d5ff4c8f8afd077f3c6eeb5f170124ba26d7cf7aae671890d58c2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: permit accepts a code-less owner's fresh ECDSA signature and returns true
  for:
  - what
- id: p-ecdsa-code
  call: '0xdc761c912d541c3cf115a65152f0e69ff2226c67'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xd505accf000000000000000000000000e06b1d22505e19ab190f6c228835aa442e8b1db700000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c5fb29f860656e374a8331201ababb490c5fba8d78f23bf49a600cfbb773eae552c7a4a6bfc7d5ff4c8f8afd077f3c6eeb5f170124ba26d7cf7aae671890d58c2'
  override:
    '0xe06b1d22505e19ab190f6c228835aa442e8b1db7':
      code: '0x60206000f3'
  reverts: true
  says: the same ECDSA signature reverts once that owner has code that refuses ERC-1271
  for:
  - notes
- id: p-1271
  call: '0xdc761c912d541c3cf115a65152f0e69ff2226c67'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xd505accf000000000000000000000000555555555555555555555555555555555555555500000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x60443560411460003560e01c631626ba7e1416601b5760206000f35b631626ba7e60e01b60005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: an owner with code passes when its isValidSignature accepts only a 65-byte signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: p-1271-66
  call: '0xdc761c912d541c3cf115a65152f0e69ff2226c67'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xd505accf000000000000000000000000555555555555555555555555555555555555555500000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x60443560421460003560e01c631626ba7e1416601b5760206000f35b631626ba7e60e01b60005260206000f3'
  reverts: true
  says: the same permit reverts when the owner's isValidSignature accepts only 66 bytes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0xdc761c912d541c3cf115a65152f0e69ff2226c67'
  from: '0xcb46bd754eec31ecffa6fba1482cba6298b3944d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  is: true
  says: the LP holder sets an allowance by a direct approve call without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xdc761c912d541c3cf115a65152f0e69ff2226c67'
  fn: totalSupply()(uint256)
  is: '12865184259014107'
  says: the LP token's total supply in base units at the block
  for:
  - what
- id: holder
  call: '0xdc761c912d541c3cf115a65152f0e69ff2226c67'
  fn: balanceOf(address)(uint256)
  args:
  - '0xcb46bd754eec31ecffa6fba1482cba6298b3944d'
  is: '12865184259014107'
  says: this one account's LP balance equals the whole supply
  for:
  - what
- id: holder-code
  code: '0xcb46bd754eec31ecffa6fba1482cba6298b3944d'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the LP holder's account carries an EIP-7702 delegation
  for:
  - what
- id: deleg-dead
  call: '0xdc761c912d541c3cf115a65152f0e69ff2226c67'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xd505accf000000000000000000000000e06b1d22505e19ab190f6c228835aa442e8b1db700000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c5fb29f860656e374a8331201ababb490c5fba8d78f23bf49a600cfbb773eae552c7a4a6bfc7d5ff4c8f8afd077f3c6eeb5f170124ba26d7cf7aae671890d58c2'
  override:
    '0xe06b1d22505e19ab190f6c228835aa442e8b1db7':
      code: '0xef0100000000000000000000000000000000000000dead'
  reverts: true
  says: a valid ECDSA permit reverts once the owner carries an EIP-7702 delegation to an address without code
  for:
  - evidence-1
  - what
- id: deleg-1271
  call: '0xdc761c912d541c3cf115a65152f0e69ff2226c67'
  from: '0x1111111111111111111111111111111111111111'
  data: '0xd505accf000000000000000000000000e06b1d22505e19ab190f6c228835aa442e8b1db700000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c5fb29f860656e374a8331201ababb490c5fba8d78f23bf49a600cfbb773eae552c7a4a6bfc7d5ff4c8f8afd077f3c6eeb5f170124ba26d7cf7aae671890d58c2'
  override:
    '0xe06b1d22505e19ab190f6c228835aa442e8b1db7':
      code: '0xef01003333333333333333333333333333333333333333'
    '0x3333333333333333333333333333333333333333':
      code: '0x631626ba7e60e01b60005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same permit passes when the owner's delegate answers ERC-1271
  for:
  - evidence-1
  - what
- id: delegate-1271
  selector: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  fn: isValidSignature(bytes32,bytes)
  says: the sole LP holder's delegate code has an ERC-1271 entry point
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dc761c91, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Reworded under ruling #1030 after the first refuter''s answer: holders with code get ERC-1271 with
    only the 65-byte v, r, s, so wallets needing longer signatures lose permit; approve remains. Fresh refuter agrees;
    PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code-size branch gives ERC-1271 only v,r,s: p-1271 passes a 65-byte stub, p-1271-66 refuses a 66-byte one (#1030); approve works directly; p-ecdsa shows permit live"
  claims: "e16bec3b608b0c25d7447d583f58beced0605a6c507debd949e5d3f95f72ea56"
related: []
---

## What happens

The stETH-ng-f LP permit asks any holder with code, an EIP-7702 delegation included, through ERC-1271 with only the 65-byte v, r, s; holders without code sign with ECDSA. A wallet that needs a longer signature cannot use permit; approve still works. Permit is open; its sole LP holder is delegated.

## Evidence

- [permit](https://etherscan.io/address/0xdc761c912d541c3cf115a65152f0e69ff2226c67#code) checks the owner's code size first: with code, ERC-1271 gets a 65-byte r, s, v signature; without, ecrecover.
- [approve](https://etherscan.io/address/0xdc761c912d541c3cf115a65152f0e69ff2226c67#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. permit(owner, spender, value, deadline, v, r, s) builds the EIP-712 digest, then branches on the owner's code size. With code, an EIP-7702 delegation included, it calls the owner's isValidSignature with a signature made of r, s and v: a stub owner that accepts only a 65-byte signature passes, one that accepts only 66 bytes is refused, and a valid ECDSA signature reverts once the owner carries a delegation to an address without code. Without code, it calls ecrecover with all remaining gas and compares the result with the owner; a fresh ECDSA permit by a code-less test owner returns true at the block. approve sets the caller's allowance with no signature. The whole LP supply sits with one account that carries an EIP-7702 delegation, whose delegate code has an ERC-1271 entry point.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 with the full signature (ruling on #1030): ERC-1271 gets only the 65-byte r, s, v; a stub wanting 66 bytes is refused, so the path is lost and approve remains.
- Ruled out: ECDSA for holders with code: a delegated owner's valid ECDSA permit reverts when its delegate does not answer ERC-1271.
- Ruled out: a fixed gas amount for the recovery: ecrecover is called with all remaining gas; the dossier lists no replay of this code.
- Ruled out: a paused or closed permit: a fresh ECDSA permit returns true at the block.
- Ruled out: an unused address: one account holds the whole LP supply at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
