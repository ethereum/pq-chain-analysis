---
id: rewards-0ec0702d-rotate-signer-before-migrating
format: 2
title: Reward claims stop if the signing key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signing key moves to real code; a factory admin can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ec0702d4ba4862acf206c803b0991a89de539e1'
  name: Rewards
  code: verified
  code_url: https://etherscan.io/address/0x0ec0702d4ba4862acf206c803b0991a89de539e1#code
  copies: 3
  family: 3a78529e00ce8c8642015f7abb3a9af9
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the rewards signer role to a new key and revoke the old one before any signing key's account takes
  real code.
evidence_level: bytecode
checks:
- id: codehash
  code: '0x0ec0702d4ba4862acf206c803b0991a89de539e1'
  is: contract
  bytes: 6028
  says: the address holds 6,028 bytes of contract code
  for:
  - name
- id: ecdsa-text
  bytecode: '0x0ec0702d4ba4862acf206c803b0991a89de539e1'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the runtime code contains the text "ECDSA: invalid signature"'
  for:
  - evidence-1
  - what
- id: role-const
  bytecode: '0x0ec0702d4ba4862acf206c803b0991a89de539e1'
  has: 7f7d8b3de75816e1b6ae6b2e26a9f8fc008de74e8251836a865fe72945f6497b47
  says: the runtime code pushes the rewards signer role constant
  for:
  - evidence-1
  - justification
  - what
- id: hasrole-sel
  bytecode: '0x0ec0702d4ba4862acf206c803b0991a89de539e1'
  has: '6324745215'
  says: the runtime code pushes 0x24745215, which shifted left by two bits is the hasRole selector 0x91d14854
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x0ec0702d4ba4862acf206c803b0991a89de539e1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
  - what
- id: factory
  call: '0x0ec0702d4ba4862acf206c803b0991a89de539e1'
  fn: factory()(address)
  args: []
  is: '0xdbf4292ed67a08755ad619a2e44716239b70b7c2'
  says: factory() returns 0xdbf4292ed67a08755ad619a2e44716239b70b7c2
  for:
  - what
- id: signer-role
  call: '0xdbf4292ed67a08755ad619a2e44716239b70b7c2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x7d8b3de75816e1b6ae6b2e26a9f8fc008de74e8251836a865fe72945f6497b47'
  - '0xc44957690f63e855e06e70bd9676d001d8041abd'
  is: 'true'
  says: 0xc44957690f63e855e06e70bd9676d001d8041abd holds the rewards signer role in the factory
  for:
  - justification
  - what
- id: role-admin
  call: '0xdbf4292ed67a08755ad619a2e44716239b70b7c2'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x7d8b3de75816e1b6ae6b2e26a9f8fc008de74e8251836a865fe72945f6497b47'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the rewards signer role's admin role is 0x00
  for:
  - action
- id: admin-b268
  call: '0xdbf4292ed67a08755ad619a2e44716239b70b7c2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb268f6f8def9f8496748488081e29ee42baf2820'
  is: 'true'
  says: 0xb268f6f8def9f8496748488081e29ee42baf2820 holds role 0x00 in the factory
  for:
  - action
  - justification
- id: admin-d67b
  call: '0xdbf4292ed67a08755ad619a2e44716239b70b7c2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd67b5a5a871ad23f35258713c8c3ec3ed3b1e924'
  is: 'true'
  says: 0xd67b5a5a871ad23f35258713c8c3ec3ed3b1e924 holds role 0x00 in the factory
  for:
  - action
- id: grant-ok
  call: '0xdbf4292ed67a08755ad619a2e44716239b70b7c2'
  data: '0x2f2ff15d7d8b3de75816e1b6ae6b2e26a9f8fc008de74e8251836a865fe72945f6497b47000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xb268f6f8def9f8496748488081e29ee42baf2820'
  is: 0x
  says: a grantRole call for the rewards signer role from 0xb268f6f8def9f8496748488081e29ee42baf2820 does not revert
  for:
  - action
  - justification
- id: revoke-ok
  call: '0xdbf4292ed67a08755ad619a2e44716239b70b7c2'
  data: '0xd547741f7d8b3de75816e1b6ae6b2e26a9f8fc008de74e8251836a865fe72945f6497b47000000000000000000000000c44957690f63e855e06e70bd9676d001d8041abd'
  from: '0xb268f6f8def9f8496748488081e29ee42baf2820'
  is: 0x
  says: a revokeRole call for the rewards signer role from 0xb268f6f8def9f8496748488081e29ee42baf2820 does not revert
  for:
  - action
- id: claim-tx
  tx: '0x7e9a98d7d40fe3fb169cafc73cc8b256b3e62899347fd4b952b8cf8716839792'
  to: '0x0ec0702d4ba4862acf206c803b0991a89de539e1'
  ok: true
  says: the transaction called this address and succeeded
  for:
  - evidence-2
  - what
- id: claims-2025
  logs: '0x0ec0702d4ba4862acf206c803b0991a89de539e1'
  topic: '0xa7eec4344f5836499be61132985d9e5742b8d28094d2f58e9ac2a0a8dc3a84cf'
  from: 23419500
  to: 23421499
  count: 2
  says: this address emitted two logs with topic 0xa7eec434 in blocks 23,419,500 to 23,421,499
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0ec0702d4ba4862acf206c803b0991a89de539e1'
  is: '1'
  says: the address holds 1 wei of ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ec0702d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate: Rewards claims need one key with the factory''s signer or admin
    role; admins can rotate it with grantRole and revokeRole. The refuter agrees; reopened only to set the contract''s
    name.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "18777186e5498bcf3264b5de7de4d7d016e31b3083ddb404a2cc65aed3932577"
related: []
---

## What happens

This rewards contract pays a claim when an ECDSA signature recovers to one key with the rewards signer or admin role in its factory. A signer whose account takes real code stops counting; an EIP-7702 delegation still works. The path is open but dormant: two claims in September 2025, 1 wei held.

## Evidence

- [Bytecode](https://etherscan.io/address/0x0ec0702d4ba4862acf206c803b0991a89de539e1#code) recovers the signer with ECDSA and asks the factory hasRole for the rewards signer role; it has no ERC-1271 call.
- [A signed claim](https://etherscan.io/tx/0x7e9a98d7d40fe3fb169cafc73cc8b256b3e62899347fd4b952b8cf8716839792) paid out in September 2025.

## Reviewer notes

### Mechanism

claim (0x7a9c77db) and claimAll (0xb5f082c2) require the caller to be the recipient, check a per-user nonce and a deadline, hash the typed claim, and recover v, r, s with OpenZeppelin ECDSA (precompile 0x01). The recovered address goes to an internal check that asks the factory stored in slot 4 (0xdbf4292ed67a08755ad619a2e44716239b70b7c2, a UUPS proxy) hasRole(0x00, signer) and then hasRole(REWARDS_SIGNER_ROLE 0x7d8b3de7..., signer); if neither holds, the call reverts. So one key holding either role signs a claim alone. The signer recovered in the September 2025 claim, 0xc44957690f63e855e06e70bd9676d001d8041abd, still holds the rewards signer role and is an account with no code and nonce 0. The role's admin is 0x00, held by 0xb268f6f8def9f8496748488081e29ee42baf2820 and 0xd67b5a5a871ad23f35258713c8c3ec3ed3b1e924 (both accounts with no code); either can call grantRole and revokeRole on the factory, and a simulated call from 0xb268f6f8def9f8496748488081e29ee42baf2820 succeeds at the block. Rotation needs no payout from this contract. The factory's rewards() points at this address.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code.
- Ruled out: a rated signature-rechecked issue: a claim signature is a reward the signer issues, not a voucher another party acted on; the admin can also take the funds back through emergencyWithdraw, which asks the factory hasRole(0x00, caller) with no signature.
- Ruled out: a fixed gas amount: the recovery staticcall forwards GAS (decompiled reading).
- Ruled out: dossier copies: none listed for this address; the row's family has 3 addresses, judged here only for this one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
