---
id: contract-7636a5bf-rotate-signer-before-migrating
format: 2
title: Admin Safe must swap this 1inch maker's order signer before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; the admin Safe can grant the role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7636a5bfd763cefec2da9858c459f2a9b0fe8a6c'
  code: bytecode
  code_url: https://etherscan.io/address/0x7636a5bfd763cefec2da9858c459f2a9b0fe8a6c#code
  proxy_of: '0x865d7d2dcb0843f30a645b2d509927dc561d73b3'
  copies: 2
  family: 7c9e228b06656e64d3df18beafbce582
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to a new key from Safe 0xa260f8b7c8f37c2f1bc11b04c19902829de6ac8a before a signer's
  account takes real code.
evidence_level: bytecode
checks:
- id: proxy
  storage: '0x7636a5bfd763cefec2da9858c459f2a9b0fe8a6c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x865d7d2dcb0843f30a645b2d509927dc561d73b3'
  says: the EIP-1967 implementation slot holds 0x865d7d2dcb0843f30a645b2d509927dc561d73b3
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x865d7d2dcb0843f30a645b2d509927dc561d73b3'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation's code makes a STATICCALL to precompile 1 (ecrecover) forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: rolecheck
  bytecode: '0x865d7d2dcb0843f30a645b2d509927dc561d73b3'
  has: 73ffffffffffffffffffffffffffffffffffffffff811660009081527f128efb9e888de603af273f0d970a3855efaf495d4e9cbae8528f9edb8ce6d73e602052604090205490915060ff16156109b957507f1626ba7e00000000000000000000000000000000000000000000000000000000
  says: the code reads an address's flag in mapping 0x128efb9e... and returns 0x1626ba7e when it is set
  for:
  - evidence-1
  - justification
  - what
- id: junk
  call: '0x7636a5bfd763cefec2da9858c459f2a9b0fe8a6c'
  data: '0x1626ba7e1111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000431337222222222222222222222222222222222222222222222222222222222222222233333333333333333333333333333333333333333333333333333333333333331b0000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: isValidSignature with a made-up signature reverts
  for:
  - evidence-1
  - what
- id: holder
  call: '0x7636a5bfd763cefec2da9858c459f2a9b0fe8a6c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x8d8fd8c86f2763826d88d6306f64f432b2ebab7d7f5e205db0e492ac7377c2f0'
  - '0x7374e5a0aa341f8b9c1df17bbd3ea156a5bfb927'
  is: true
  says: hasRole returns true for role 0x8d8fd8c8... and 0x7374e5a0aa341f8b9c1df17bbd3ea156a5bfb927
  for:
  - what
- id: holder-code
  code: '0x7374e5a0aa341f8b9c1df17bbd3ea156a5bfb927'
  is: empty
  says: 0x7374e5a0aa341f8b9c1df17bbd3ea156a5bfb927 has no code
  for:
  - what
- id: admin
  call: '0x7636a5bfd763cefec2da9858c459f2a9b0fe8a6c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa260f8b7c8f37c2f1bc11b04c19902829de6ac8a'
  is: true
  says: hasRole returns true for the default admin role and 0xa260f8b7c8f37c2f1bc11b04c19902829de6ac8a
  for:
  - action
  - evidence-3
  - justification
- id: role-admin
  call: '0x7636a5bfd763cefec2da9858c459f2a9b0fe8a6c'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x8d8fd8c86f2763826d88d6306f64f432b2ebab7d7f5e205db0e492ac7377c2f0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: getRoleAdmin of role 0x8d8fd8c8... returns the default admin role
  for:
  - action
  - evidence-3
- id: safe-threshold
  call: '0xa260f8b7c8f37c2f1bc11b04c19902829de6ac8a'
  fn: getThreshold()(uint256)
  is: 2
  says: getThreshold of 0xa260f8b7c8f37c2f1bc11b04c19902829de6ac8a returns 2
  for:
  - evidence-3
- id: grant-ok
  call: '0x7636a5bfd763cefec2da9858c459f2a9b0fe8a6c'
  data: '0x2f2ff15d8d8fd8c86f2763826d88d6306f64f432b2ebab7d7f5e205db0e492ac7377c2f0000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xa260f8b7c8f37c2f1bc11b04c19902829de6ac8a'
  is: 0x
  says: grantRole(role 0x8d8fd8c8..., 0x...dead) called from 0xa260f8b7c8f37c2f1bc11b04c19902829de6ac8a succeeds
  for:
  - action
  - evidence-3
  - justification
- id: revoke-ok
  call: '0x7636a5bfd763cefec2da9858c459f2a9b0fe8a6c'
  data: '0xd547741f8d8fd8c86f2763826d88d6306f64f432b2ebab7d7f5e205db0e492ac7377c2f00000000000000000000000007374e5a0aa341f8b9c1df17bbd3ea156a5bfb927'
  from: '0xa260f8b7c8f37c2f1bc11b04c19902829de6ac8a'
  is: 0x
  says: revokeRole(role 0x8d8fd8c8..., 0x7374e5a0aa341f8b9c1df17bbd3ea156a5bfb927) called from 0xa260f8b7c8f37c2f1bc11b04c19902829de6ac8a
    succeeds
  for:
  - action
  - justification
- id: grant-other
  call: '0x7636a5bfd763cefec2da9858c459f2a9b0fe8a6c'
  data: '0x2f2ff15d8d8fd8c86f2763826d88d6306f64f432b2ebab7d7f5e205db0e492ac7377c2f0000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x7374e5a0aa341f8b9c1df17bbd3ea156a5bfb927'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: grantRole called from 0x7374e5a0aa341f8b9c1df17bbd3ea156a5bfb927 reverts for a missing default admin role
  for:
  - action
  - evidence-3
- id: router
  call: '0x7636a5bfd763cefec2da9858c459f2a9b0fe8a6c'
  data: '0x722dffe4'
  is: '0x0000000000000000000000001111111254eeb25477b68fb85ed929f73a960582'
  says: function 0x722dffe4 returns 0x1111111254eeb25477b68fb85ed929f73a960582
  for:
  - evidence-2
  - what
- id: router-src
  source: '0x1111111254eeb25477b68fb85ed929f73a960582'
  file: AggregationRouterV5.sol
  line: 4438
  has: if (!ECDSA.recoverOrIsValidSignature(order.maker, orderHash, signature)) revert BadSignature();
  says: the router checks an order's maker with recoverOrIsValidSignature on a first fill
  for:
  - evidence-2
  - what
- id: router-1271
  source: '0x1111111254eeb25477b68fb85ed929f73a960582'
  file: AggregationRouterV5.sol
  lines:
  - 3122
  - 3136
  has: if staticcall(gas(), signer, ptr, add(0x64, signature.length), 0, 0x20) {
  says: isValidSignature in the router's ECDSA library calls the signer's ERC-1271 isValidSignature
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7636a5bf, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the ''no calls in 90 days'' sentence is backed only by a 2,000-block RoleGranted log
    check, which says nothing about calls; it must rest on the activity facts (0 transactions in 90 days, last recovery
    at block 18,838,174) or be dropped (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17) candidate on bytecode: isValidSignature approves orders signed by one signer-role
    key, relied on by the 1inch router; the admin Safe can rotate the role. Refuter''s one objection (unbacked dormancy)
    was fixed by dropping the sentence.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "200f44d220a4cd21c2f936233b506d70708678d26fb52a8f4af1454c65e09f79"
related: []
---

## What happens

1inch's router fills this contract's orders only if its isValidSignature approves: an ECDSA signature by one holder of its signer role. If holder 0x7374e5a0aa341f8b9c1df17bbd3ea156a5bfb927 takes real code, its orders fail; an EIP-7702 delegation still works.

## Evidence

- The [implementation](https://etherscan.io/address/0x865d7d2dcb0843f30a645b2d509927dc561d73b3#code) recovers the signer with ECDSA and approves only if it holds the signer role, else reverts.
- [1inch's router](https://etherscan.io/address/0x1111111254eeb25477b68fb85ed929f73a960582#code), which this contract stores, asks a contract maker's isValidSignature before a first fill.
- Safe [0xa260f8b7c8f37c2f1bc11b04c19902829de6ac8a](https://etherscan.io/address/0xa260f8b7c8f37c2f1bc11b04c19902829de6ac8a), 2 of 3 owners, holds the admin role; grantRole runs from it.

## Reviewer notes

### Mechanism

ERC-1967 proxy to unverified implementation 0x865d7d2dcb0843f30a645b2d509927dc561d73b3 (code hash matches the dossier). isValidSignature (0x1626ba7e) drops a 2-byte prefix of the signature, recovers a 65-byte ECDSA signature (OpenZeppelin ECDSA, STATICCALL to precompile 1 with all gas at 0x2561), then reads AccessControl membership at keccak(signer . 0x128efb9e...), which is keccak(role 0x8d8fd8c8... . slot 101), the role function 0x9f1923f5 returns. Member: returns the magic value; else reverts WrongSigner (0x32c15fc2). No call back to the signer. Fewest keys on the path: one role holder. Known holders at the block: 0x7374e5a0aa341f8b9c1df17bbd3ea156a5bfb927 (no code, also a WORKER and a Safe owner) and the Safe 0xa260f8b7c8f37c2f1bc11b04c19902829de6ac8a (granted at initialization; has code, so ECDSA cannot recover it). The role's admin is DEFAULT_ADMIN, held by that Safe (threshold 2 of 3); eth_calls of grantRole and revokeRole from the Safe succeed, and from 0x7374e5a0aa341f8b9c1df17bbd3ea156a5bfb927 revert for the missing admin role. The router 0x1111111254eeb25477b68fb85ed929f73a960582 (stored, returned by 0x722dffe4) calls recoverOrIsValidSignature(order.maker, ...) on a first fill, which asks a contract maker through ERC-1271.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Junk signature: a random 65-byte signature reverts with WrongSigner, and one with r = s = 0 reverts with 'ECDSA: invalid signature'.
- Ruled out: ERC-1271 for the signer: after recovery the code reads role membership and returns or reverts; it does not ask the signer.
- Ruled out: Fixed gas: the recovery STATICCALL forwards all gas, so nothing breaks under EIP-8151 unless a holder migrates.
- Ruled out: Unused implementation: this address was created and initialized in transaction 0x994d4bc166000b3a4c317eab07f474e1c5891544004d7bffe75da57c0e22995e and filled orders in 2023 (0x361e80fb695dd42c982ba821814faae84393d52c78b3c7f0a5c9f9b446a0cad2).
- Ruled out: The one other address running this code is not judged here.

### Questions

- Which other addresses hold the signer role (0x8d8fd8c86f2763826d88d6306f64f432b2ebab7d7f5e205db0e492ac7377c2f0)? The contract cannot list members; it needs RoleGranted and RoleRevoked logs from block 16,561,457 to the block.
- Which team runs this contract? No verified source or tag names it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
