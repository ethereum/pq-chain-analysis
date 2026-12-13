---
id: contract-9aff1446-rotate-signer-before-migrating
format: 2
title: Refund contract's signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer key moves to real code; the admin can then grant the role to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9aff1446396c7a8a0d3dbff71443c673439572b1'
  code: bytecode
  code_url: https://etherscan.io/address/0x9aff1446396c7a8a0d3dbff71443c673439572b1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: sig-check
  bytecode: '0x9aff1446396c7a8a0d3dbff71443c673439572b1'
  has: 7fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f708261091c565b61066b57604051638baa579f
  says: the code checks the recovered address against SIGNER_ROLE and otherwise reverts with InvalidSignature()
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x9aff1446396c7a8a0d3dbff71443c673439572b1'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: rwa-call
  bytecode: '0x9aff1446396c7a8a0d3dbff71443c673439572b1'
  has: 7f0000000000000000000000002e363d7e8843387897c6d71eb7b3297a652dfd146001600160a01b0316639bfddd79
  says: after the check, the code calls the RWA token with selector 0x9bfddd79
  for:
  - what
- id: signer-holds
  call: '0x9aff1446396c7a8a0d3dbff71443c673439572b1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x6a7a22116621e786b3a4b73309b1c637a363f59d'
  is: true
  says: the key recovered in real refunds holds SIGNER_ROLE
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x6a7a22116621e786b3a4b73309b1c637a363f59d'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - notes
- id: role-admin
  call: '0x9aff1446396c7a8a0d3dbff71443c673439572b1'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: admin-holds
  call: '0x9aff1446396c7a8a0d3dbff71443c673439572b1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x48a2a023e10e921dc833c78bb1ab896b4e02df4b'
  is: true
  says: 0x48a2a023... holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - justification
- id: admin-eoa
  code: '0x48a2a023e10e921dc833c78bb1ab896b4e02df4b'
  is: empty
  says: the admin is an account without code
  for:
  - action
- id: admin-nonce
  nonce: '0x48a2a023e10e921dc833c78bb1ab896b4e02df4b'
  min: 1
  says: the admin account has sent a transaction
  for:
  - notes
- id: admin-grant
  logs: '0x9aff1446396c7a8a0d3dbff71443c673439572b1'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000000000000000000000048a2a023e10e921dc833c78bb1ab896b4e02df4b'
  from: 26147156
  to: 26147300
  count: 1
  says: the deployer granted DEFAULT_ADMIN_ROLE to 0x48a2a023... at block 26,147,197
  for:
  - notes
- id: grant-sel
  selector: '0x9aff1446396c7a8a0d3dbff71443c673439572b1'
  fn: grantRole(bytes32,address)
  says: the code has grantRole
  for:
  - action
  - justification
- id: revoke-sel
  selector: '0x9aff1446396c7a8a0d3dbff71443c673439572b1'
  fn: revokeRole(bytes32,address)
  says: the code has revokeRole
  for:
  - action
- id: no-1271
  bytecode: '0x9aff1446396c7a8a0d3dbff71443c673439572b1'
  has: 631626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: not-paused
  call: '0x9aff1446396c7a8a0d3dbff71443c673439572b1'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9aff1446396c7a8a0d3dbff71443c673439572b1'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9aff1446396c7a8a0d3dbff71443c673439572b1'
  is: 0
  says: the contract holds no USDT
  for:
  - notes
- id: rwa-bal
  call: '0x2e363d7e8843387897c6d71eb7b3297a652dfd14'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9aff1446396c7a8a0d3dbff71443c673439572b1'
  is: 0
  says: the contract holds no RWA tokens
  for:
  - notes
- id: use-tx
  tx: '0xd9a1f74e3f8301c0e9ca98ced9cf3e0969deeae0f685f9350018a504a8ce23d0'
  to: '0x9aff1446396c7a8a0d3dbff71443c673439572b1'
  ok: true
  says: a real signed refund to this contract succeeded
  for:
  - evidence-2
  - what
- id: burn-log
  logs: '0x2e363d7e8843387897c6d71eb7b3297a652dfd14'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000d031009a9caf27eeaa744293c4609da15795818'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 26420129
  to: 26420129
  count: 1
  says: in that refund the caller's RWA tokens were burned
  for:
  - what
  - whose
- id: replay-8151
  replay: '0xd9a1f74e3f8301c0e9ca98ced9cf3e0969deeae0f685f9350018a504a8ce23d0'
  run: eip8151
  ok: true
  says: the refund still succeeds under EIP-8151 with the signer unchanged
  for:
  - what
- id: replay-code
  replay: '0xd9a1f74e3f8301c0e9ca98ced9cf3e0969deeae0f685f9350018a504a8ce23d0'
  run: eip8151_signer_code
  ok: false
  says: the refund reverts under EIP-8151 when the signer's account holds real code
  for:
  - evidence-2
  - justification
  - what
- id: replay-deleg
  replay: '0xd9a1f74e3f8301c0e9ca98ced9cf3e0969deeae0f685f9350018a504a8ce23d0'
  run: eip8151_signer_delegated
  ok: true
  says: the refund succeeds when the signer's account holds an EIP-7702 delegation
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9aff1446, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified RWA cooling-off refund contract: a refund requires the claim''s user as caller and
    an ECDSA signature from a SIGNER_ROLE holder, then burns the user''s RWA; the admin (account without code) grants
    and revokes SIGNER_ROLE. Replays: works with an EIP-7702 delegation, fails with real code at the signer. Migration
    notice, PQ-17, INFORMATIONAL (from LOW); candidate (bytecode). Refuter agreed; no corrections by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sig-check and recover show refunds require a SIGNER_ROLE holder's ECDSA signature; role-admin and admin-holds show the admin, an account without code, can grant and revoke it"
  claims: "bca9cbd6ed4babf929291be1ee906c017eb0711d72f1932855d1bf552e34bcfd"
related: []
---

## What happens

This contract runs refunds of an RWA token: a caller's claim goes through, and its tokens are burned, only if a key holding the signer role signed it. If that key's account takes real code, claims fail; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0x9aff1446396c7a8a0d3dbff71443c673439572b1#code) recovers the claim's signer with ecrecover and reverts unless that address holds the signer role.
- A [real refund](https://etherscan.io/tx/0xd9a1f74e3f8301c0e9ca98ced9cf3e0969deeae0f685f9350018a504a8ce23d0) signed by the signer key succeeds today and reverts when that key's account holds real code.

## Reviewer notes

### Mechanism

Function 0x0f37254e (unverified code, read from the disassembly) requires the caller to be the claim's user, builds an EIP-712 digest (domain KechienCoolingOffRefund, version 1), recovers the signer through the ecrecover precompile with all remaining gas (offset 0x1071-0x1087), and checks hasRole(SIGNER_ROLE, recovered) (offset 0x628); otherwise it reverts with InvalidSignature(). On success it marks the claim used and calls the RWA token 0x2e363d7e... with selector 0x9bfddd79 (offset 0x6cf), which burned the caller's tokens in the real refund, and emits an event. SIGNER_ROLE is held by 0x6a7a2211..., an account with no code. Its admin role is DEFAULT_ADMIN_ROLE, held at the block by 0x48a2a023..., an account with no code and a nonce of 1, which can call grantRole and revokeRole. The deployer granted SIGNER_ROLE at block 26,147,178, granted DEFAULT_ADMIN_ROLE to 0x48a2a023... at block 26,147,197 and renounced its own roles at block 26,147,200.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is not in the code.
- Ruled out: a break under EIP-8151 alone: the real refund replayed under EIP-8151 with the signer unchanged succeeds.
- Ruled out: a fixed gas amount: the recovery is called with all remaining gas (GAS before STATICCALL).
- Ruled out: funds locked: the contract holds no ETH, USDT or RWA tokens at the block, and the refund path is not paused.
- Ruled out: an admin nobody can act as: the admin role holder is an account without code that has sent a transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
