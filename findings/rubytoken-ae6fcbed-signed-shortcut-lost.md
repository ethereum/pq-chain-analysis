---
id: rubytoken-ae6fcbed-signed-shortcut-lost
format: 2
title: RubyToken permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Migration notice: a holder whose account takes real code loses the gasless permit path; the direct
  approve call stays.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae6fcbedc1385bdf05f7a7662491c1ae1f1763e8'
  name: RubyToken
  code: bytecode
  code_url: https://etherscan.io/address/0xae6fcbedc1385bdf05f7a7662491c1ae1f1763e8#code
  copies: 9
  family: fe1ebf10b5b15f163d46002c81f0e675
  upgradeable: 'no'
  admin: '0x55792e1f0a41d3af8b6d41dfdcf24651aa80fa1e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct call once your account runs real code; permit stops then, while EIP-7702
  delegations keep working.
evidence_level: bytecode
checks:
- id: code-shape
  code: '0xae6fcbedc1385bdf05f7a7662491c1ae1f1763e8'
  is: contract
  bytes: 8142
  says: the address holds 8,142 bytes of contract code at the block
  for:
  - what
- id: permit-sel
  selector: '0xae6fcbedc1385bdf05f7a7662491c1ae1f1763e8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the permit selector is in the runtime code
  for:
  - what
- id: approve-sel
  selector: '0xae6fcbedc1385bdf05f7a7662491c1ae1f1763e8'
  fn: approve(address,uint256)
  says: the direct approve selector is in the runtime code
  for:
  - action
  - justification
  - what
- id: permit-typehash
  bytecode: '0xae6fcbedc1385bdf05f7a7662491c1ae1f1763e8'
  has: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the standard ERC-2612 Permit struct hash, which carries the owner, is in the code
  for:
  - evidence-1
  - what
- id: invalid-signer-code
  bytecode: '0xae6fcbedc1385bdf05f7a7662491c1ae1f1763e8'
  has: '0x4b800e46'
  says: the invalid-signer revert selector is in the code
  for:
  - evidence-1
  - justification
  - what
- id: erc1271-absent
  bytecode: '0xae6fcbedc1385bdf05f7a7662491c1ae1f1763e8'
  has: '0x1626ba7e'
  absent: true
  says: no ERC-1271 isValidSignature selector, in either compiled form, is in the code
  for:
  - action
  - justification
  - what
- id: permit-bad
  call: '0xae6fcbedc1385bdf05f7a7662491c1ae1f1763e8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x000000000000000000000000000000000009c9df'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x2b0faf845bbe9ca4f296d0e5e4f990eb06917799fd5eeb7c4162e5b7bc627993'
  reverts_with: '0x4b800e46'
  says: permit with a valid signature by another key reverts with the invalid-signer error
  for:
  - evidence-1
  - evidence-2
  - what
- id: permit-ok
  call: '0xae6fcbedc1385bdf05f7a7662491c1ae1f1763e8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x06996e908dc137e5d6b63462bb06b01304df9622'
  - '0x0000000000000000000000000000000000000002'
  - 1
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - 27
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x40c3e1a507e2c8e2c391823a9486737c90e79d2bbe2fc6d4a618adf3b311c617'
  is: null
  says: the same permit signed by the named owner itself succeeds
  for:
  - evidence-2
- id: supply
  call: '0xae6fcbedc1385bdf05f7a7662491c1ae1f1763e8'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000'
  says: the token supply is 1,000,000 RUBY (18 decimals)
  for:
  - evidence-3
- id: self-balance
  call: '0xae6fcbedc1385bdf05f7a7662491c1ae1f1763e8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xae6fcbedc1385bdf05f7a7662491c1ae1f1763e8'
  is: 0
  says: the token contract holds none of its own token
  for:
  - evidence-3
- id: name-call
  call: '0xae6fcbedc1385bdf05f7a7662491c1ae1f1763e8'
  fn: name()(string)
  is: RubyToken
  says: the token's name, for the card header
  for:
  - name
- id: not-paused
  call: '0xae6fcbedc1385bdf05f7a7662491c1ae1f1763e8'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ae6fcbed-2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RubyToken (unverified 8,142-byte runtime, bytecode evidence, so the card files as candidate):
    a standard OZ-style ERC-2612 permit token — a holder whose account takes real code loses the gasless permit
    path (ecrecover returns nothing so the recovered==owner check reverts with the invalid-signer error 0x4b800e46),
    while the direct approve call stays; a PQ-19 migration notice, INFORMATIONAL, no funds at stake. No ERC-1271
    path exists: no 0x1626ba7e selector in either compiled form, no 0x20c13b0b, no EXTCODESIZE/EXTCODEHASH instruction,
    and exactly one STATICCALL (the recovery precompile, forwarding all gas — so not a fixed-gas finding). The two
    executed calls at the block (a wrong-key permit reverting with 0x4b800e46 and the owner-signed permit succeeding)
    are the strongest proof, re-runnable as call checks. The row stood for 9 copies; this card is this address alone
    (0 calls to it in the 90 days, its 1,000,000 RUBY supply held outside the contract), and one question remains
    open: who is behind the token (owner 0x55792e1f... is a plain account; no team record found) — left as the card''s
    open question. Refuters: both agreed with no objections (the first executing the wrong-key and owner-signed
    permits itself and checking the absence of ERC-1271/EXTCODESIZE/the all-gas precompile call; the second reproducing
    the mismatch revert, the ERC-1271 absence, the single ecrecover site, and confirming the direct path works from
    both plain and code accounts); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-bad reverts 0x4b800e46 naming the recovered address and permit-ok succeeds at the block; approve selector present, 0x1626ba7e absent, not paused: all claims check out."
  claims: "a44bf2bfc2097603902a90c6800208c6b29b77b39d58ff1db26dc5b5a830ee0d"
related: []
---

## What happens

RubyToken lets a holder grant an allowance by a signed permit or by calling approve directly. permit recovers the signature and reverts unless it matches the owner named in the call. A holder whose account takes real code stops recovering, so their permit reverts; direct approve stays.

## Evidence

- [Permit](https://etherscan.io/address/0xae6fcbedc1385bdf05f7a7662491c1ae1f1763e8#code) reverts with an invalid-signer error unless the recovered address equals the owner named in the call.
- [permit](https://etherscan.io/address/0xae6fcbedc1385bdf05f7a7662491c1ae1f1763e8#code) reverts with the invalid-signer error when the signature recovers another key; the owner's signature succeeds.
- [The token](https://etherscan.io/address/0xae6fcbedc1385bdf05f7a7662491c1ae1f1763e8#code) holds none of its 1,000,000 RUBY supply itself.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf, handler at code offset 807) checks the deadline (reverting with the expired-signature error 0x62791302), hashes the standard ERC-2612 Permit struct (typehash 0x6e71edae...26c9) over the owner and spender named in the call, mixes in this contract's EIP-712 domain, and recovers the signer: the runtime code holds exactly one STATICCALL, the GAS STATICCALL to the recovery precompile at offset 4868 (the byte pair 0x5afa appears once). It reverts with the invalid-signer error (0x4b800e46) unless the recovered address equals the owner named in the call (the two addresses are masked and compared at offsets 1901-1951, the mismatch branch reverts, the match branch at 2014 calls the allowance write), then sets the allowance the call names. approve (0x095ea7b3) writes the same allowance by a direct call. The code holds no isValidSignature selector in either compiled form, no EXTCODESIZE or EXTCODEHASH instruction, and no other external call, so an owner whose account has code is never asked for a signature there. Under the change, recovery returns nothing for an account with real code (an EIP-7702 delegation still recovers), so that holder's permit reverts with the invalid-signer error. The token is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: An ERC-1271 path for owners whose accounts have code: the runtime code holds no isValidSignature selector in either compiled form (the plain 0x1626ba7e and the shifted form current compilers emit), no legacy 0x20c13b0b, no EXTCODESIZE or EXTCODEHASH instruction, and exactly one STATICCALL, the one to the recovery precompile.
- Ruled out: A fixed-gas recovery: the single recovery forwards all gas (GAS STATICCALL, no 3,000 constant), so the higher recovery cost does not fail the call; nothing here fails until a holder's account takes real code.
- Ruled out: A signature another party holds and this contract re-checks later (a voucher, a channel proof): permit grants the allowance in the same call, so the root issue is the signed shortcut, not a re-checked signature.
- Ruled out: The row stands for 9 addresses running this code; this card speaks for this address alone (the study counted 13 transactions in 90 days across all copies, none to this one). The reads and the two executed calls above are this address's own.
- Ruled out: A replay of a real transaction: the study lists none for this family and observed no recoveries here; the proof above is the two executed calls at the block instead.

### Questions

- Who is behind this token: the owner account (0x55792e1f0a41d3af8b6d41dfdcf24651aa80fa1e) is a plain account, and no verified source or on-chain record names a team; the action is addressed to holders, so nothing here waits on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
