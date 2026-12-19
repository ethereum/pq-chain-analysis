---
id: contract-523e3c8c-rotate-signer-before-migrating
format: 2
title: Smart account locks if its bootstrap key takes real code before any passkey
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the bootstrap key's account takes real code before a passkey is added; adding one first avoids it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x523e3c8c7e3cd4c75f26c256a3dccb8bb49543dc"
  name: "OxideAccount"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xda0d7cd0f49ce7b1d04bf03ee56374a8981c2844#code
  proxy_of: "0xda0d7cd0f49ce7b1d04bf03ee56374a8981c2844"
  copies: 56
  family: "0xa034e533225d962a793b333b33910693378bf30ebde36000139c069205482fd5"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Add a passkey (addAuthKey) before the bootstrap key's account takes real code.
evidence_level: source
checks:
- id: clone
  bytecode: "0x523e3c8c7e3cd4c75f26c256a3dccb8bb49543dc"
  has: "363d3d373d3d3d363d73da0d7cd0f49ce7b1d04bf03ee56374a8981c28445af43d82803e903d91602b57fd5bf3"
  says: the account is a fixed clone of the OxideAccount implementation, with its bootstrap key appended
  for: [proxy_of, upgradeable]
- id: name
  source: "0xda0d7cd0f49ce7b1d04bf03ee56374a8981c2844"
  file: src/periphery/OxideAccount.sol
  line: 16
  has: "contract OxideAccount is Account, ERC7821, ERC7739 {"
  says: the implementation is OxideAccount
  for: [name]
- id: no-upgrade
  selector: "0xda0d7cd0f49ce7b1d04bf03ee56374a8981c2844"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgrade function
  for: [upgradeable]
- id: ecdsa-bootstrap
  source: "0xda0d7cd0f49ce7b1d04bf03ee56374a8981c2844"
  file: src/periphery/OxideAccount.sol
  lines: [94, 96]
  has: "return recovered != address(0) && recovered == bootstrapOwner();"
  says: while no passkey is set, a signature counts only if ECDSA recovers the bootstrap key
  for: [what, evidence-1]
- id: add-key
  source: "0xda0d7cd0f49ce7b1d04bf03ee56374a8981c2844"
  file: src/periphery/OxideAccount.sol
  line: 48
  has: "function addAuthKey(R1Key calldata key, bytes calldata metadata) external onlyEntryPointOrSelf {"
  says: a passkey is added only through a user operation or the account itself
  for: [what, evidence-2, action]
- id: executor
  source: "0xda0d7cd0f49ce7b1d04bf03ee56374a8981c2844"
  file: src/periphery/OxideAccount.sol
  line: 116
  has: "return caller == address(entryPoint()) || super._erc7821AuthorizedExecutor(caller, mode, executionData);"
  says: execute accepts the EntryPoint or the account itself, no owner call
  for: [what, evidence-2, justification]
- id: no-keys
  call: "0x523e3c8c7e3cd4c75f26c256a3dccb8bb49543dc"
  fn: authKeyCount()(uint256)
  is: "0"
  says: no passkey is set on this account
  for: [what, evidence-1]
- id: bootstrap
  call: "0x523e3c8c7e3cd4c75f26c256a3dccb8bb49543dc"
  fn: bootstrapOwner()(address)
  is: "0x51478cbcec47f254befc5c94f0c9898691fdebbc"
  says: the bootstrap key is 0x5147...ebbc
  for: [what, evidence-1]
- id: bootstrap-code
  code: "0x51478cbcec47f254befc5c94f0c9898691fdebbc"
  is: empty
  says: the bootstrap key's account has no code
  for: [justification]
- id: owner-cannot-execute
  call: "0x523e3c8c7e3cd4c75f26c256a3dccb8bb49543dc"
  data: "0xe9ae5c530100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x51478cbcec47f254befc5c94f0c9898691fdebbc"
  reverts_with: "0x7cf8632b00000000000000000000000051478cbcec47f254befc5c94f0c9898691fdebbc"
  says: the bootstrap key's account cannot call execute directly (AccountUnauthorized)
  for: [what, evidence-2, justification]
- id: entry-point
  call: "0x523e3c8c7e3cd4c75f26c256a3dccb8bb49543dc"
  fn: entryPoint()(address)
  is: "0x4337084d9e255ff0702461cf8895ce9e3b5ff108"
  says: user operations come through the ERC-4337 EntryPoint v0.8
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: ep-open
  source: "0x4337084d9e255ff0702461cf8895ce9e3b5ff108"
  file: "contracts/core/EntryPoint.sol"
  lines: [58, 61]
  has: "function handleOps( PackedUserOperation[] calldata ops, address payable beneficiary ) external nonReentrant {"
  says: the EntryPoint's handleOps has no caller check, so the key holder may send the user operation itself
  for: [notes]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #524)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle it: while no passkey exists only the bootstrap key's ECDSA passes, execute and addAuthKey take only the EntryPoint or the account, and the key has no code."
  claims: "7595c6bdfa1ef91a2688f538425ddf5b6ce9116604f19e723d43d4ecc15d5b5f"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every fact and check re-read at the block holds; code now names the backed proxy_of 0xda0d7cd0, verified on Sourcify or Blockscout (#1114)"
  claims: "29de657a621db16cd9aec581662537a3f0a933ded7d633bf0f02713cc08053d0"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the bootstrap key's holder, who loses, sends handleOps to the EntryPoint itself (no caller check, ep-open) after its own wallet vouches in that transaction, so validateUserOp's recovery of the key passes (entry-point, ecdsa-bootstrap)."
related: []
---

## What happens

Until a passkey is added, this smart account accepts only user operations signed with ECDSA by its bootstrap key, and
it has no direct owner call. If that key's account takes real code first, no operation passes and what the account
holds stays locked.

## Evidence

- [_rawSignatureValidation](https://etherscan.io/address/0xda0d7cd0f49ce7b1d04bf03ee56374a8981c2844#code) accepts only the bootstrap key's ECDSA signature
  while no passkey is set; this account has none.
- [execute and addAuthKey](https://etherscan.io/address/0xda0d7cd0f49ce7b1d04bf03ee56374a8981c2844#code) accept only the EntryPoint or the account itself.

## Reviewer notes

### Mechanism

The address is a fixed clone (OpenZeppelin Clones with immutable arguments) of OxideAccount `0xda0d7cd0`, whose
bootstrap key is the clone's appended argument. _rawSignatureValidation (lines 93-107) uses that key with ECDSA while
authKeys is empty, then only WebAuthn P-256 passkeys. addAuthKey and execute accept the EntryPoint v0.8 or the
account itself. If the bootstrap key's account takes real code before a passkey is added, ecrecover no longer returns
it under EIP-8151, so no user operation validates and nothing can add a passkey: the account is stuck.

### Checks

- Header facts at block 26,590,000; 56 accounts created in blocks 26,438,000 to 26,588,999 run this code (the
  post-snapshot proxy rows of #524). 54 already have a passkey (authKeyCount 1 or 2), so their ECDSA path is off; this
  is the first of the two without one. None holds anything.
- The bootstrap key has no code and nonce 0; the account's EntryPoint nonce is 0.
- Not judged here: the passkeys' P-256 exposure, a different issue.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified implementation (task #554, family 16 of the post-snapshot proxy rows).
- 2026-12-10: code names the implementation the backed proxy_of runs, #1114.
- 2026-12-19: #3673: moved to fixed/: the key holder sends handleOps itself and vouches.
