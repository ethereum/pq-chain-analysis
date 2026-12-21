---
id: cfhelpersvaulttemplatev1-1-245cfb3e-rotate-signer-before-migrating
format: 2
title: CFHelpers vault policy signers must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; there is no ERC-1271 route for policy approvals.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x245cfb3eaf23c15ead4587aba5faa4afa595b1a7"
  name: "CFHelpersVaultTemplatev1_1"
  project:
  label:
  code: verified
  code_url: https://sourcify.dev/#/lookup/0x0d922f158392ba241a87eae907ce785f85154827
  proxy_of: "0x0d922f158392ba241a87eae907ce785f85154827"
  copies: 40
  family: "0xe4a718c847a334f9dd5abb8d010b0a4819b223e21f16c12c1f972cbf823b1288"
  upgradeable: "no"
  admin:
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Rotate a policy signer's address through the client's users helper before that signer's account takes real
  code.
evidence_level: source
checks:
- id: clone
  bytecode: "0x245cfb3eaf23c15ead4587aba5faa4afa595b1a7"
  has: "730d922f158392ba241a87eae907ce785f851548275af4"
  says: the account is a clone that delegates every call to the vault template implementation
  for: [proxy_of, name, what, upgradeable, notes]
- id: clientid
  call: "0x245cfb3eaf23c15ead4587aba5faa4afa595b1a7"
  fn: clientId()(bytes32)
  is: "0xb05b99f12d562572c95636c305b3de04ccff5f2e9b9f238614a70f7a22538ba8"
  says: the clone is initialized, with a client id set
  for: [what, notes]
- id: state-addr
  call: "0x245cfb3eaf23c15ead4587aba5faa4afa595b1a7"
  fn: state()(address)
  is: "0xd59efc1803fb72231db0b6a872a9c22d8a0102c0"
  says: the clone reads policies and signers from this state contract
  for: [what, notes]
- id: checksigners-src
  source: "0x0d922f158392ba241a87eae907ce785f85154827"
  file: contracts/CFHelpersVaultTemplatev1.sol
  line: 242
  has: "address signer = ECDSA.recover(digest, signatures[i]);"
  says: each policy signature is recovered with plain ECDSA, with no ERC-1271 call on this path
  for: [what, evidence-1, justification, notes]
- id: resolve-src
  source: "0x0d922f158392ba241a87eae907ce785f85154827"
  file: contracts/CFHelpersVaultTemplatev1.sol
  line: 246
  has: "(bool ok, ) = state.resolvePolicySigner("
  says: each recovered address is resolved against the state contract's current policy signer set
  for: [what, evidence-1, notes]
- id: executetransfer-src
  source: "0x0d922f158392ba241a87eae907ce785f85154827"
  file: contracts/CFHelpersVaultTemplatev1.sol
  line: 270
  has: "function executeTransfer("
  says: executeTransfer moves tokens once enough policy signers' signatures recover
  for: [what, evidence-2, notes]
- id: rotate-src
  source: "0xd59efc1803fb72231db0b6a872a9c22d8a0102c0"
  file: contracts/CFHelpersStatev1.sol
  line: 294
  has: "function rotateUser("
  says: a user's signing address, and so a policy signer's address, can be rotated in the state contract
  for: [action, evidence-2, notes]
- id: resolve-current
  source: "0xd59efc1803fb72231db0b6a872a9c22d8a0102c0"
  file: contracts/CFHelpersStatev1.sol
  line: 401
  has: "function resolvePolicySigner("
  says: a policy's signer set is tracked by user id; resolvePolicySigner always reads the user's current address
  for: [action, evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #527)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSigners recovers each policy signature with ECDSA.recover (line 242) and resolves it via the state contract; rotateUser (line 294) re-points a signer."
  claims: "5bb3a6f70d04a64f5f9971ec731056714f56ffb3ea7a18dabdf2b8cb66a1283d"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the client''s users helper rotates a policy signer''s address before or after the migration (rotateUser needs no signature of the old key), and the vouch is a second way for the threshold checks; the transfers make general calls, so nothing else locks'
related: []
---

## What happens

This vault clone moves its client's tokens only when enough policy signers approve by plain ECDSA; there is no
ERC-1271 fallback. If one signer's account takes real code, its signature stops recovering until the client
rotates that signer to a new address.

## Evidence

- [_checkSigners](https://sourcify.dev/#/lookup/0x0d922f158392ba241a87eae907ce785f85154827) recovers each policy signature with plain ECDSA and resolves it against the state contract's current signer set.
- [rotateUser](https://sourcify.dev/#/lookup/0xd59efc1803fb72231db0b6a872a9c22d8a0102c0) in the shared state contract lets a signer's address be replaced without reissuing the policy.

## Reviewer notes

### Mechanism

The address is a 45-byte EIP-1167 clone of CFHelpersVaultTemplatev1_1 `0x0d922f15`, verified on Sourcify, and is
initialized (clientId `0xb05b99f1…`, wired to the shared state contract `0xd59efc18…`). executeTransfer and
executeTransaction (CFHelpersVaultTemplatev1.sol lines 270 and 355) call `_checkSigners` (line 235) over the
policy's required threshold of signatures; it recovers each one with `ECDSA.recover` (line 242, no `tryRecover`, no
ERC-1271) and resolves the recovered address through `state.resolvePolicySigner` (line 246), which looks up the
signer by the client's current reverse address index (CFHelpersStatev1.sol line 401) rather than by a fixed address:
a signer's signing address can be changed with `rotateUser` (line 294), called by the client's own "users" helper
contract, without reissuing the policy. The v1.1 extension's own isValidSignature (an ERC-1271 implementation of
this contract, for a separate "login" feature only) also recovers with plain ECDSA and never checks a signer's code
either. Under EIP-8151, once a policy signer's account has real code, `ecrecover` returns no address for it, and
its approvals stop counting toward any policy's threshold until that signer rotates to a new address.

### Checks

- Header facts at block 26,590,000; 40 clones of this family (post-snapshot rows, #527) run this implementation;
  this clone holds the family's largest balance, $3 of USDC, and is the only one that holds any priced value.
- Ruled out: an ERC-1271 fallback: `_checkSigners` calls only `ECDSA.recover`; the v1.1 login feature's own
  `isValidSignature` likewise only calls `ECDSA.tryRecover`, with no signer-code check anywhere in either file.
- Ruled out: a locked vault: a policy signer's rotation (through the client's users helper, in the shared state
  contract) restores the path without any vault upgrade.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #530, family F13 of the post-snapshot rows).
