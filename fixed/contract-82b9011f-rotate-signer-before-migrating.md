---
id: contract-82b9011f-rotate-signer-before-migrating
format: 2
title: USDT payout signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop when the signer's account takes real code; the signer role can be granted to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82b9011fff28f04028bc66f44f981fe1dfab3cb1'
  code: bytecode
  code_url: https://etherscan.io/address/0x82b9011fff28f04028bc66f44f981fe1dfab3cb1#code
  copies: 1
value:
  usd: 32828
  basis: held
activity:
  txs_90d: 22
impact: liveness
action: Have the admin grant SIGNER_ROLE to a new key and revoke the old one before the signer's account takes real
  code.
evidence_level: executed
checks:
- id: tx
  tx: '0x656966e58bd56726c21a80954c6d4512e0c5bc18aba593afe9ae00a290a228e3'
  to: '0x82b9011fff28f04028bc66f44f981fe1dfab3cb1'
  ok: true
  says: a real claim through selector 0x35c3c946 succeeded and paid USDT to its sender
  for:
  - evidence-1
  - what
- id: replay-code
  replay: '0x656966e58bd56726c21a80954c6d4512e0c5bc18aba593afe9ae00a290a228e3'
  run: eip8151_signer_code
  ok: false
  says: under EIP-8151 with real code at the signer, the claim reverts
  for:
  - evidence-1
  - justification
  - what
- id: replay-7702
  replay: '0x656966e58bd56726c21a80954c6d4512e0c5bc18aba593afe9ae00a290a228e3'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer, the claim still succeeds
  for:
  - what
- id: is-signer
  call: '0x82b9011fff28f04028bc66f44f981fe1dfab3cb1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x6a7a22116621e786b3a4b73309b1c637a363f59d'
  is: 'true'
  says: the recovered key holds SIGNER_ROLE
  for:
  - what
- id: role-admin
  call: '0x82b9011fff28f04028bc66f44f981fe1dfab3cb1'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers SIGNER_ROLE
  for:
  - action
  - justification
- id: grant
  selector: '0x82b9011fff28f04028bc66f44f981fe1dfab3cb1'
  fn: grantRole(bytes32,address)
  says: the code has grantRole, which gives a role to a new key
  for:
  - action
  - justification
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x82b9011fff28f04028bc66f44f981fe1dfab3cb1'
  is: '32860840000'
  says: the contract holds 32,860.84 USDT
  for:
  - evidence-2
  - what
- id: paused
  call: '0x82b9011fff28f04028bc66f44f981fe1dfab3cb1'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - evidence-2
- id: revoke
  selector: '0x82b9011fff28f04028bc66f44f981fe1dfab3cb1'
  fn: revokeRole(bytes32,address)
  says: revokeRole is in the code
  for:
  - action
- id: admin-holds
  call: '0x82b9011fff28f04028bc66f44f981fe1dfab3cb1'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x48a2a023e10e921dc833c78bb1ab896b4e02df4b'
  is: 'true'
  says: 0x48a2a023 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
- id: admin-eoa
  code: '0x48a2a023e10e921dc833c78bb1ab896b4e02df4b'
  is: empty
  says: the admin is an account with no code
  for:
  - action
- id: admin-granted
  logs: '0x82b9011fff28f04028bc66f44f981fe1dfab3cb1'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 26147191
  to: 26147191
  count: 1
  says: DEFAULT_ADMIN_ROLE was granted to the current admin in block 26,147,191
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-82b9011f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, though an INFORMATIONAL notice must say what to do first and the card''s own justification
    gives it; it should read ''Grant SIGNER_ROLE to a new key and revoke the old one before the signer''s account
    takes real code.'' (the card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified payout contract: a claim pays USDT only on a payout signed by a key holding SIGNER_ROLE
    (0x6a7a2211), recovered with ECDSA, no ERC-1271 path; the fork replay reverts with code at the signer and succeeds
    with an EIP-7702 delegation. A signer that takes real code stops claims: a migration notice (PQ-17), re-rated
    from the old LOW to INFORMATIONAL, a candidate on bytecode evidence. Not paused; holds 32,860.84 USDT. The refuter
    objected to the empty action; the reader answered the author''s open question from the role logs (Blockscout):
    the deployer granted DEFAULT_ADMIN_ROLE to 0x48a2a023 at block 26,147,191 and revoked its own at 26,147,196,
    and at the block 0x48a2a023 holds it and has no code. The reader added the action (the admin grants SIGNER_ROLE
    to a new key and revokes the old one) with those checks, and after the model check corrected the notes'' payout
    amount to 59.99 USDT. What withdraw(address,uint256) allows stays open, and whose with it.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claim tx 0x656966e5 paid its sender 59.99 USDT; 0x6a7a2211 holds SIGNER_ROLE with no code; grantRole/revokeRole sit under DEFAULT_ADMIN_ROLE held by an EOA; no 1626ba7e in the code."
  claims: "adc133819b7c27797c8574944a2967ac632e2336202df2a6227ca405bd767f3f"
related: []
---

## What happens

This contract pays out USDT to a caller who presents a payout signed by a key holding its signer role. If that key's account takes real code, the signature no longer recovers and claims revert; an EIP-7702 delegation keeps working.

## Evidence

- [A real claim](https://etherscan.io/tx/0x656966e58bd56726c21a80954c6d4512e0c5bc18aba593afe9ae00a290a228e3) succeeds today and reverts when the signer's account has real code.
- [The contract](https://etherscan.io/address/0x82b9011fff28f04028bc66f44f981fe1dfab3cb1#code) holds about 32,860 USDT and is not paused.

## Reviewer notes

### Mechanism

Unverified code. Selector 0x35c3c946 takes an id, the recipient, amounts, a deadline and a signature; the real transaction 0x656966e5 (sender = recipient) recovers 0x6a7a22116621e786b3a4b73309b1c637a363f59d, which holds SIGNER_ROLE (keccak of the name is a constant in the code), and transfers 59.99 USDT from the contract to the sender. The code carries OpenZeppelin AccessControl selectors (grantRole, revokeRole, getRoleAdmin) and Pausable; SIGNER_ROLE's admin role is DEFAULT_ADMIN_ROLE. Replay on the fork: with real code at the signer the claim reverts; with a delegation it succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: the scanner found no constant gas, and the EIP-8151 replay without code at the signer succeeds.
- Ruled out: an ERC-1271 path: the replay with real code at the signer reverts.
- Ruled out: pause: paused() is false at the block.
- Ruled out: a rated signature finding: the signed payout carries a deadline (0x6af7beed in the real claim's calldata), and the operator can already withhold it without migrating (pause, selector 0x8456cb59), so migrating adds nothing for the holder of an unclaimed payout.

### Questions

- What withdraw(address,uint256) (selector 0xf3fef3a3) allows, and to whom: the code is unverified. Until then whose money it is stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
