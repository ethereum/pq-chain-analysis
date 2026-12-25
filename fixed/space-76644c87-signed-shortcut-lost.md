---
id: space-76644c87-signed-shortcut-lost
format: 2
title: Space account loses signed operations if its admin's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the admin's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x76644c879d0b61ea8fbbf306879eb60a292ab45f'
  name: Space
  code: verified
  code_url: https://etherscan.io/address/0xe126dda0717e11ba687461f12657202c294d17e7#code
  proxy_of: '0xe126dda0717e11ba687461f12657202c294d17e7'
  copies: 29
  family: 4795b93f76d0549dd946091eeedabebd
  upgradeable: 'yes'
value:
  usd: 80
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Call execute directly once the admin account takes real code; add a second admin key first if signed operations
  are still needed.
evidence_level: source
checks:
- id: recover
  source: '0xe126dda0717e11ba687461f12657202c294d17e7'
  file: src/utils/AccountCore.sol
  line: 215
  has: address signer = hash.recover(userOp.signature);
  says: a user operation's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: valid-signer
  source: '0xe126dda0717e11ba687461f12657202c294d17e7'
  file: src/utils/AccountCore.sol
  line: 217
  has: if (!isValidSigner(signer, userOp)) return SIG_VALIDATION_FAILED;
  says: the operation fails unless the recovered address is a valid signer
  for:
  - evidence-1
  - what
- id: admin-first
  source: '0xe126dda0717e11ba687461f12657202c294d17e7'
  file: src/utils/AccountCore.sol
  line: 88
  has: if (_accountPermissionsStorage().isAdmin[_signer]) {
  says: an admin is a valid signer
  for:
  - what
- id: gate
  source: '0xe126dda0717e11ba687461f12657202c294d17e7'
  file: src/Space.sol
  line: 373
  has: if (!(msg.sender == address(entryPoint()) || isAdmin(msg.sender) || msg.sender == address(this))) {
  says: the gate lets the entry point, any admin or the account itself through, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-modifier
  source: '0xe126dda0717e11ba687461f12657202c294d17e7'
  file: src/Space.sol
  line: 120
  has: onlyAdminOrEntrypoint
  says: execute is behind that gate
  for:
  - evidence-2
- id: set-admin
  source: '0xe126dda0717e11ba687461f12657202c294d17e7'
  file: node_modules/@thirdweb-dev/contracts/extension/upgradeable/AccountPermissions.sol
  line: 146
  has: success = !_accountPermissionsStorage().executed[req.uid] && isAdmin(signer);
  says: a new admin is added only with a request signed by an existing admin
  for:
  - action
- id: one-admin
  call: '0x76644c879d0b61ea8fbbf306879eb60a292ab45f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000096c7cbbeb7242e619617da62140a6edc67d3047f'
  says: getAllAdmins returns exactly one address, the plain-address admin 0x96c7cbbeb7242e619617da62140a6edc67d3047f
  data: '0xe9523c97'
  for:
  - what
  - whose
- id: admin-eoa
  code: '0x96c7cbbeb7242e619617da62140a6edc67d3047f'
  is: empty
  says: the admin is a plain address without code
  for:
  - what
  - whose
- id: direct-tx
  tx: '0xa442a62fe4bf4847caf9d65626d806c78216d04c6c58e837bbd2e72473b321f8'
  to: '0x76644c879d0b61ea8fbbf306879eb60a292ab45f'
  ok: true
  says: a transaction sent to the account itself, calling execute, succeeded
  for:
  - evidence-3
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0x76644c879d0b61ea8fbbf306879eb60a292ab45f'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: "the account trusts EntryPoint v0.6"
  for: [what]
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-76644c87, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-27, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Space (thirdweb-derived ERC-4337 account behind an EIP-1967 proxy, verified): the author moved the
    row from PQ-17 to PQ-19 under patterns.md ''Choosing between patterns'' step 3: execute/withdraw/upgrade also
    accept a direct call from an admin (onlyAdminOrEntrypoint, Space.sol 372-376), so only the signed paths (UserOps,
    ERC-1271) are lost; the sibling account card is filed the same way. Refuter agreed, no objections. INFORMATIONAL
    as filed; action tells the holder to add a second admin before migrating.'
- who: "reader-27"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: ECDSA recover (AccountCore.sol 215-217), onlyAdminOrEntrypoint gate (Space.sol 373), single plain-address admin, direct execute tx succeeded."
  claims: "505eb324e3b0d6e71fbb6b12ef7f4965cd8d9d891edca18bcfaa7116ee41c0da"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "c9825861c89f00dc919f933cf2e56527772ed78ba7a8e6f1f7aaea2add435375"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "1d0b02606fec6aa9772d7b6347af05a0b1255fd90f7d16b83b6036c0bb3d2427"
related: []
---

## What happens

This smart account accepts user operations by recovering an ECDSA signer that must be an admin or session signer; an admin can also call execute directly. If its one admin's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xe126dda0717e11ba687461f12657202c294d17e7#code) recovers the signer with ECDSA and accepts an admin or an active session signer.
- [execute](https://etherscan.io/address/0xe126dda0717e11ba687461f12657202c294d17e7#code) accepts a direct call from any admin, with no signature.
- A [transaction sent straight to the account](https://etherscan.io/tx/0xa442a62fe4bf4847caf9d65626d806c78216d04c6c58e837bbd2e72473b321f8) called execute and succeeded.

## Reviewer notes

### Mechanism

Space is a UUPS proxy of a thirdweb-derived ERC-4337 account. validateUserOp -> _validateSignature (src/utils/AccountCore.sol 214-217) recovers the signer by ECDSA from the EntryPoint's userOpHash and passes only if isValidSigner (admin, or an active scoped signer). isValidSignature (src/Space.sol 253-271, ERC-1271 for third parties) also recovers by ECDSA and compares with isAdmin or an active signer. execute, executeBatch, withdraw* and upgrades are gated by onlyAdminOrEntrypoint (Space.sol 372-376): the EntryPoint, any admin address, or the account itself. So an admin whose own account has real code loses the signed paths (user operations, ERC-1271) but keeps every direct call. At the block the only admin is a plain address (getAllAdmins) that has sent such direct transactions. Adding another admin goes through setPermissionsForSigner, which needs an admin's ECDSA signature, so a second admin key has to be added before migrating.

### Checks

- Header facts: this address alone, at block 26,438,999; 29 addresses run this code.
- Ruled out: An ERC-1271 route for a migrated admin: _validateSignature and isValidSignature both recover by plain ECDSA and never ask the recovered address (AccountCore.sol 214-217; Space.sol 256-259).
- Ruled out: Rotating the key as the only way out (PQ-17): execute, executeBatch, withdraw* and the upgrade gate accept a direct call from an admin, so the act stays open; checked in a real transaction sent straight to the account.
- Ruled out: An unset or dead admin: getAllAdmins returns one non-empty address with no code.
- Ruled out: A break with nobody migrating: the recovery is not given a fixed gas amount in this source.
- Ruled out: A same-contract rated issue: no EIP-8151 replay of this address is listed in the dossier; none cited.
- Ruled out: Other copies of the code (29 addresses in the family) are not this card; only this address's own admin and state are read.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
