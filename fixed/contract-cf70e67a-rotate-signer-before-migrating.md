---
id: contract-cf70e67a-rotate-signer-before-migrating
format: 2
title: Signed calls stop if the signer key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer key's account takes real code; live admins can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcf70e67a2c160f87d46792a868945bf2c0123ddf'
  code: bytecode
  code_url: https://etherscan.io/address/0xcf70e67a2c160f87d46792a868945bf2c0123ddf#code
  copies: 16
  family: 8c8161f5084aca23f8b69c1896479dee
  admin: '0x29ff57f9730fe51cf107fa3e6348250596100662'
value:
  usd: 20
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Grant the signer role to a new key here and in the controller before the current signer's account moves
  to real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0xcf70e67a2c160f87d46792a868945bf2c0123ddf'
  has: 363d3d373d3d3d363d73aa69b67cbcf16709caf8225e13106ec4f0ec84df5af4
  says: the address delegates every call to the code at 0xaa69b67c…84df
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0xaa69b67cbcf16709caf8225e13106ec4f0ec84df'
  has: 82805260015afa
  says: the code calls the ECDSA recovery precompile at 0x01 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: local-check
  bytecode: '0xaa69b67cbcf16709caf8225e13106ec4f0ec84df'
  has: 7e86351406c23dbc71a591952f27289ea07511c37f994a907c1618d0e9b6c5ce602052604090205460ff1615614b5a57
  says: after recovery the code reads a flag for the recovered address in this contract's storage and reverts when
    it is unset
  for:
  - evidence-1
  - justification
  - what
- id: ctrl-check
  bytecode: '0xaa69b67cbcf16709caf8225e13106ec4f0ec84df'
  has: 7f827527e38fa0e1c30b5631186efe45fe113a275f8f85e3f973cfbc1eea7cdcac6004840152169081602482015260208160448173ffffffffffffffffffffffffffffffffffffffff7f00000000000000000000000053e79fb9086b0d7f0896637d928e2bba7d84f1ef165afa
  says: the code then asks the controller 0x53e79fb9…f1ef hasRole(0x827527e3…, recovered address)
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xaa69b67cbcf16709caf8225e13106ec4f0ec84df'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xaa69b67cbcf16709caf8225e13106ec4f0ec84df'
  has: 20c13b0b
  absent: true
  says: the code has no legacy ERC-1271 call either
  for:
  - what
- id: local-holder
  call: '0xcf70e67a2c160f87d46792a868945bf2c0123ddf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x827527e38fa0e1c30b5631186efe45fe113a275f8f85e3f973cfbc1eea7cdcac'
  - '0x500b22f7c77ab49f27b88b9c808ca45f25bcb775'
  is: true
  says: 0x500b22f7…b775 holds the signer role in this contract
  for:
  - what
- id: ctrl-holder
  call: '0x53e79fb9086b0d7f0896637d928e2bba7d84f1ef'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x827527e38fa0e1c30b5631186efe45fe113a275f8f85e3f973cfbc1eea7cdcac'
  - '0x500b22f7c77ab49f27b88b9c808ca45f25bcb775'
  is: true
  says: 0x500b22f7…b775 holds the signer role in the controller
  for:
  - what
- id: signer-code
  code: '0x500b22f7c77ab49f27b88b9c808ca45f25bcb775'
  is: empty
  says: the signer key's account has no code today
  for:
  - justification
- id: local-admin
  call: '0xcf70e67a2c160f87d46792a868945bf2c0123ddf'
  fn: defaultAdmin()(address)
  is: '0x29ff57f9730fe51cf107fa3e6348250596100662'
  says: this contract's default admin is 0x29ff57f9…0662
  for:
  - evidence-3
- id: ctrl-admin
  call: '0x53e79fb9086b0d7f0896637d928e2bba7d84f1ef'
  fn: defaultAdmin()(address)
  is: '0x2f076d7348c54d279d470bd8292650c2db7993bf'
  says: the controller's default admin is 0x2f076d73…93bf
  for:
  - evidence-3
- id: local-admin-live
  nonce: '0x29ff57f9730fe51cf107fa3e6348250596100662'
  min: 1
  says: this contract's admin has sent transactions
  for:
  - evidence-3
- id: ctrl-admin-live
  nonce: '0x2f076d7348c54d279d470bd8292650c2db7993bf'
  min: 1
  says: the controller's admin has sent transactions
  for:
  - evidence-3
- id: grant-local
  call: '0xcf70e67a2c160f87d46792a868945bf2c0123ddf'
  data: '0x2f2ff15d827527e38fa0e1c30b5631186efe45fe113a275f8f85e3f973cfbc1eea7cdcac0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x29ff57f9730fe51cf107fa3e6348250596100662'
  is: 0x
  says: this contract's admin can grant the signer role to a new key
  for:
  - action
  - evidence-3
  - justification
- id: grant-ctrl
  call: '0x53e79fb9086b0d7f0896637d928e2bba7d84f1ef'
  data: '0x2f2ff15d827527e38fa0e1c30b5631186efe45fe113a275f8f85e3f973cfbc1eea7cdcac0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x2f076d7348c54d279d470bd8292650c2db7993bf'
  is: 0x
  says: the controller's admin can grant the signer role to a new key
  for:
  - action
  - evidence-3
  - justification
- id: used
  tx: '0x0833a0049a37430f4f6f157e67d273b93ac55364043f4bbc8c775294f1c6b84a'
  to: '0xcf70e67a2c160f87d46792a868945bf2c0123ddf'
  ok: true
  says: a transaction to this contract succeeded
  for:
  - evidence-2
- id: paused
  call: '0xcf70e67a2c160f87d46792a868945bf2c0123ddf'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cf70e67a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified clone (code of 0xaa69b67c...) read from bytecode: signed calls recover an ECDSA signature
    and require the signer to hold the signer role both here and in the controller 0x53e79fb9...; no ERC-1271 path;
    this contract, its parent and the controller are unpaused at the block. Both admins are live and can grant the
    role to a new key. A signer whose account takes real code stops counting until replaced: PQ-17, INFORMATIONAL
    (was LOW), impact liveness; fix: grant the role to a new key in both places first. Candidate on bytecode evidence;
    who holds the signer key 0x500b22f7... is not established. The family''s replay belongs to another copy and
    is not cited. An admin-only entry needs no signature; it is another party''s path and changes nothing claimed.
    Refuter agreed, no objection; no correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at block 26438999: clone bytecode, ECDSA recovery, both signer-role checks with no ERC-1271, holder without code, live admins whose grantRole succeeds."
  claims: "749c2227d43b6a6d966e6866214b6a2b777cf554ced15611c083e6ee287b62f2"
related: []
---

## What happens

This contract accepts signed calls when the ECDSA signature recovers to a key that holds its signer role, both here and in a separate controller contract. If that key's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- Its [code](https://etherscan.io/address/0xaa69b67cbcf16709caf8225e13106ec4f0ec84df#code) recovers the signer with ECDSA and requires the signer role here and in the controller.
- It is in use and not paused: this [transaction](https://etherscan.io/tx/0x0833a0049a37430f4f6f157e67d273b93ac55364043f4bbc8c775294f1c6b84a) to it succeeded.
- Admins can add a key: [grantRole](https://etherscan.io/address/0x53e79fb9086b0d7f0896637d928e2bba7d84f1ef#code) succeeds from each one's admin.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of unverified code at 0xaa69b67c…84df. A signed-call routine (bytecode 0x49af) recovers a 65-byte calldata signature with OpenZeppelin-style tryRecover (staticcall to 0x01 with all gas, bytecode 0x5d87) and reverts on a recovery error. It then requires a per-address flag in this contract's storage (base 0x0086…c5ce, the clone's own signer role 0x827527e3…cac; hasRole on the clone answers the same) and calls hasRole(0x827527e3…cac, signer) on the controller 0x53e79fb9…f1ef, a constant in the code; either failing reverts with AccessControlUnauthorizedAccount. At the block, 0x500b22f7…b775 holds the role in both and has no code. getRoleAdmin of the role is DEFAULT_ADMIN_ROLE in both; defaultAdmin() is 0x29ff57f9…0662 here and 0x2f076d73…93bf on the controller, both EOAs that have sent transactions, and an eth_call of grantRole from each succeeds. The clone reports paused() false.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: the implementation contains neither 0x1626ba7e nor the legacy 0x20c13b0b.
- Ruled out: a direct call by the signer instead of a signature: the role check (bytecode 0x49c6) is entered only from the recovery routine, and the role's other use is the initializer that grants it.
- Ruled out: a fixed gas amount: the recovery staticcall forwards all remaining gas (PUSH1 0x01 GAS STATICCALL).
- Ruled out: the family's replay (tx 0x25c879c0…d0) goes to another copy, 0xef9e3d78…f046, not to this address, so it is not cited; under EIP-8151 alone it succeeds, and it reverts only with code at the signer.
- Ruled out: an unset or code-holding signer: 0x500b22f7…b775 holds the role here and in the controller and its account is empty.
- Ruled out: an unused address: this clone has its own admin and role state and a successful transaction to it; the 15 other copies of this code are separate rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
