---
id: contract-3d6b59e8-rotate-signer-before-migrating
format: 2
title: Wallet's signed admin actions stop if its admin account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the admin moves its account to real code, and the admin can add another admin key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d6b59e83a572e793cfcd6eeb9b7629b6454918b'
  code: bytecode
  code_url: https://etherscan.io/address/0x3d6b59e83a572e793cfcd6eeb9b7629b6454918b#code
  proxy_of: '0xf332ebc89ec0316c4ed4b44a069cc4bdac2b7a6b'
  copies: 6
  family: 7faa62056ca94f07be8f5054e8c7492f
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before moving the admin account to real code, add an admin key that stays without real code with addWhitelistAdmin.
evidence_level: bytecode
checks:
- id: clone
  code: '0x3d6b59e83a572e793cfcd6eeb9b7629b6454918b'
  is: contract
  bytes: 45
  says: the address is a 45-byte minimal clone
  for:
  - notes
- id: ecdsa
  bytecode: '0xf332ebc89ec0316c4ed4b44a069cc4bdac2b7a6b'
  has: 5b600186828585604051600081526020016040526040516134189493929190615119565b6020604051602081039080840390855afa
  says: the code recovers a signature by a STATICCALL to precompile 1 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: strings
  bytecode: '0xf332ebc89ec0316c4ed4b44a069cc4bdac2b7a6b'
  has: 6164644d6f64756c65
  says: the code holds the string addModule that its signed module call hashes
  for:
  - what
- id: no1271
  selector: '0xf332ebc89ec0316c4ed4b44a069cc4bdac2b7a6b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: no1271legacy
  selector: '0xf332ebc89ec0316c4ed4b44a069cc4bdac2b7a6b'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: badsig
  call: '0x3d6b59e83a572e793cfcd6eeb9b7629b6454918b'
  data: '0xe94e39ee000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: addSignedWhitelistAdmin from any caller is refused for a signature that recovers no admin
  for:
  - what
- id: modsig
  call: '0x3d6b59e83a572e793cfcd6eeb9b7629b6454918b'
  data: '0x4db11f3e000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'Roles: account is the zero address'
  says: the signed module call checks the recovered address against the admin role
  for:
  - what
- id: admin
  call: '0x3d6b59e83a572e793cfcd6eeb9b7629b6454918b'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf'
  is: true
  says: 0x259f...9bcf holds the whitelist admin role
  for:
  - action
  - evidence-2
- id: admincode
  code: '0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf'
  is: empty
  says: the admin's account has no code
  for:
  - evidence-2
- id: adminnonce
  nonce: '0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf'
  is: 151
  says: the admin account has a nonce of 151
  for:
  - evidence-2
- id: addadmin
  call: '0x3d6b59e83a572e793cfcd6eeb9b7629b6454918b'
  data: '0x7362d9c8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf'
  is: 0x
  says: the admin can add a new admin by a direct call
  for:
  - action
  - evidence-3
  - justification
  - what
- id: otheradmin
  call: '0x3d6b59e83a572e793cfcd6eeb9b7629b6454918b'
  data: '0x7362d9c8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: caller does not have the WhitelistAdmin role
  says: another caller cannot add an admin
  for:
  - evidence-3
- id: withdraw
  call: '0x3d6b59e83a572e793cfcd6eeb9b7629b6454918b'
  data: '0x4782f779000000000000000000000000259f872a24bcc095ba1d9798b9c2c52423ca9bcf0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf'
  is: 0x
  says: the admin can withdraw ETH by a direct call
  for:
  - what
- id: init
  storage: '0x3d6b59e83a572e793cfcd6eeb9b7629b6454918b'
  slot: 0
  is: 1
  says: the clone is initialized
  for:
  - notes
- id: modules
  storage: '0x3d6b59e83a572e793cfcd6eeb9b7629b6454918b'
  slot: 206
  is: 0
  says: the wallet has no modules at the block
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3d6b59e83a572e793cfcd6eeb9b7629b6454918b'
  is: 0
  says: the wallet holds no ETH
  for:
  - notes
- id: created
  tx: '0x0f1f40ee79c736a882e74d8fd4fb42835803c6e271d7a036fa31e1950b59f814'
  to: '0x3913b0a5227d13e24767d3a99a23d526a28bf56e'
  ok: true
  says: the admin's transaction deployed and initialized the clone
  for:
  - notes
- id: adminadded
  logs: '0x3d6b59e83a572e793cfcd6eeb9b7629b6454918b'
  topic: '0x22380c05984257a1cb900161c713dd71d39e74820f1aea43bd3f1bdd20961299'
  from: 11143797
  to: 11143797
  has: 259f872a24bcc095ba1d9798b9c2c52423ca9bcf
  says: the creation made 0x259f...9bcf a whitelist admin
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3d6b59e8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified smart-wallet clone of 0xf332ebc8: signed actions (add a module or an admin) need an
    ECDSA signature from a whitelist admin, no ERC-1271; the admin, a plain account, can add another admin and withdraw
    directly; modules have no direct path. LOW to INFORMATIONAL migration notice (PQ-17), candidate (bytecode).
    Refuter agrees; verify_card accepted. Not established: whether 0x259f872a is the only admin.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed actions recover with ECDSA against the admin role and never call ERC-1271 (ecdsa, no1271, badsig, modsig); the admin can add another admin directly (addadmin, otheradmin)"
  claims: "081e7aeaf34a047616643d906921176a51f3cbd0f72d15a97f31b024d83c081e"
related: []
---

## What happens

This wallet lets anyone submit actions a whitelist admin signed with ECDSA, such as adding a module or an admin. If the admin's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The admin still adds admins and withdraws by direct calls.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xf332ebc89ec0316c4ed4b44a069cc4bdac2b7a6b#code) recovers signed actions with ECDSA and never asks a signer through ERC-1271.
- [The admin](https://etherscan.io/address/0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf) holds the whitelist admin role, and its account has no code.
- [The wallet](https://etherscan.io/address/0x3d6b59e83a572e793cfcd6eeb9b7629b6454918b) adds a new admin when its admin calls addWhitelistAdmin directly, and refuses other callers.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of 0xf332...7a6b, deployed and initialized in tx 0x0f1f...f814 (block 11,143,797), which made 0x259f...9bcf a whitelist admin. The code is unverified; this reading is from the disassembly. Five functions build a hash of a fixed string (addSignedWhitelistAdmin, addSignedWhitelisted, addModule, removeModule, and one signed rebalancing-set call), the arguments and address(this), and recover it with an ECDSA routine in the OpenZeppelin 2.x style (returns zero on a bad length, a high s or a bad v; STATICCALL to precompile 1 with all gas, so no fixed gas). The recovered address must hold the whitelist admin role (mapping at slot 101); there is no ERC-1271 call. The admin role is stored and changed by addWhitelistAdmin (callable by an admin directly) and renounceWhitelistAdmin. At the block the clone is initialized (slot 0 = 1), the reentrancy flag is open (slot 51 = 1), it has no modules (slot 206 = 0) and holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) appears in the code.
- Ruled out: a fixed gas amount on the recovery: the STATICCALL to precompile 1 passes GAS (all remaining gas).
- Ruled out: a signed shortcut only (PQ-19): adding admins, whitelisting and withdrawals have direct calls, but adding or removing a module has no direct function; only a signature of an admin does it, so the admin must keep an admin key without real code.
- Ruled out: lock-out: an admin with real code can still call addWhitelistAdmin directly and add a key that signs, so nothing is locked.
- Ruled out: unused implementation: this address is the initialized clone with a live admin key, not the implementation (whose slot 0 is 0 and has no admin).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
