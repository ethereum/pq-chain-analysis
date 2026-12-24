---
id: space-5a4a7ec1-signed-shortcut-lost
format: 2
title: Space admins lose signed user operations if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if an admin''s account takes real code; it can call execute directly or bundle its own operation.'
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x5a4a7ec1eb844e85df55e927a044ee1e8bdd6196"
  name: "Space"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5a4a7ec1eb844e85df55e927a044ee1e8bdd6196#code
  proxy_of: "0xe126dda0717e11ba687461f12657202c294d17e7"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have admins whose accounts will take real code call execute directly instead of signing user operations.
evidence_level: source
checks:
- id: userop
  source: "0xe126dda0717e11ba687461f12657202c294d17e7"
  file: src/utils/AccountCore.sol
  line: 215
  has: "address signer = hash.recover(userOp.signature);"
  says: a user operation's signer is recovered with ECDSA
  for: [what, evidence-1]
- id: erc1271
  source: "0xe126dda0717e11ba687461f12657202c294d17e7"
  file: src/Space.sol
  lines: [256, 260]
  has: "address signer = targetDigest.recover(_signature);"
  says: the account's own ERC-1271 answer also recovers an admin with ECDSA
  for: [what]
- id: execute
  source: "0xe126dda0717e11ba687461f12657202c294d17e7"
  file: src/Space.sol
  lines: [114, 121]
  has: "onlyAdminOrEntrypoint"
  says: execute is open to the entry point and to admins directly
  for: [justification, action, evidence-2]
- id: gate
  source: "0xe126dda0717e11ba687461f12657202c294d17e7"
  file: src/Space.sol
  line: 373
  has: "if (!(msg.sender == address(entryPoint()) || isAdmin(msg.sender) || msg.sender == address(this))) {"
  says: the gate admits an admin calling directly
  for: [justification, evidence-2]
- id: admins
  call: "0x5a4a7ec1eb844e85df55e927a044ee1e8bdd6196"
  fn: getAllAdmins()(address[])
  is: ["0x4aef36e8a2e907113b00e03f66f6015390490f88"]
  says: the account has one admin
  for: [what]
- id: no-signers
  call: "0x5a4a7ec1eb844e85df55e927a044ee1e8bdd6196"
  data: "0x8b52d723"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000"
  says: getAllActiveSigners returns no signer besides the admin, so nobody depends on the signed path alone
  for: [what, notes]
- id: admin-eoa
  code: "0x4aef36e8a2e907113b00e03f66f6015390490f88"
  is: empty
  says: the admin has no code at the block
  for: [notes]
- id: execute-admin
  call: "0x5a4a7ec1eb844e85df55e927a044ee1e8bdd6196"
  fn: execute(address,uint256,bytes)(bool)
  args: ["0x000000000000000000000000000000000000dead", "0", "0x"]
  from: "0x4aef36e8a2e907113b00e03f66f6015390490f88"
  reverts_with: "0xbbf6cfa7"
  says: the admin's direct execute passes the gate and stops only at the module allowlist for this test target
  for: [justification, action]
- id: execute-stranger
  call: "0x5a4a7ec1eb844e85df55e927a044ee1e8bdd6196"
  fn: execute(address,uint256,bytes)(bool)
  args: ["0x000000000000000000000000000000000000dead", "0", "0x"]
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xc53a135c"
  says: anyone else is stopped at the gate (CallerNotEntryPointOrAdmin)
  for: [justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: "entrypoint"
  call: "0x5a4a7ec1eb844e85df55e927a044ee1e8bdd6196"
  fn: "entryPoint()(address)"
  is: "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789"
  says: "the account trusts EntryPoint v0.6"
  for:
  - what
  - justification
- id: "handleops-open"
  call: "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789"
  data: "0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "EntryPoint v0.6 takes handleOps from a caller with code"
  for:
  - what
  - justification
sources:
- who: "skylenet:T-01a26094-2b55-72d6-9ba9-a70cb9b2cd6b"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers with ECDSA (AccountCore.sol:215); execute admits an admin directly (Space.sol:373); no active signer besides the admin"
  claims: "656b17bf710b5c06afdcc580303ec4d96341455551d40e862994e26f6ec392e2"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "b7e58d367a49fc3737dce3faf784e4a09c3fecc8154d41c5911e6e4563394ab0"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin can call execute directly or send EntryPoint v0.6 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The admin can call execute directly (execute-admin) and can send handleOps itself on EntryPoint v0.6, so its wallet vouches first: covered."
  claims: "100bfb60c4c970a4beb527b448a57ad1f09b12b79a48b5f420d4e2352a617458"
related: []
---

## What happens

This smart account runs a user operation only when its signer, recovered with ECDSA, is an admin or an active signer. An admin whose account takes real code can still call execute directly, or send its operation itself through EntryPoint v0.6, so its wallet runs first and vouches.

## Evidence

- [validateUserOp](https://etherscan.io/address/0xe126dda0717e11ba687461f12657202c294d17e7#code) recovers the operation's signer with ECDSA and checks it against the stored admins and signers.
- [execute](https://etherscan.io/address/0xe126dda0717e11ba687461f12657202c294d17e7#code) is open to an admin calling directly, with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of Space 0xe126dda0, a thirdweb-style account. _validateSignature (AccountCore line 215) recovers a user operation's signer with ECDSA and requires an admin or an active signer; isValidSignature (Space lines 256-272) does the same for ERC-1271 callers. execute and executeBatch (lines 114-140) accept the entry point, an admin or the account itself (line 373). Under EIP-8151 an admin with real code is not recovered unless its wallet vouched first, which it can when the admin sends handleOps itself; its direct calls pass the gate anyway.

### Checks

- Header facts at block 26,590,000; row 443 of the post-snapshot proxy rows (#524), family `0x8687c666`, alone in its family.
- The admin has no code (nonce 3). The account holds no ETH. getAllActiveSigners is empty at the block: no non-admin signer, which could act only by a signed operation, is registered.
- eth_getCode at block 26,590,000: 141 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xe126dda0717e11ba687461f12657202c294d17e7
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: no answer
- Sourcify/Blockscout for 0x5a4a7ec1eb844e85df55e927a044ee1e8bdd6196: verified, name ParkERC1967Proxy
- Sourcify/Blockscout for 0xe126dda0717e11ba687461f12657202c294d17e7: verified, name Space
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified implementation (task #561).
- 2026-12-10: second reading (#1449): active signers read; only the admin signs.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5006: re-judged by the owner's self-bundling ruling of 2026-12-23 and moved to fixed/: the admin can call execute directly or send EntryPoint v0.6 handleOps itself, so its own wallet runs first and vouches.
