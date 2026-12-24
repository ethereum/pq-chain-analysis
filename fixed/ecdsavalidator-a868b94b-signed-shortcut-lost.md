---
id: ecdsavalidator-a868b94b-signed-shortcut-lost
format: 2
title: Kernel owner with real code loses signing but still calls its account directly
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa868b94b286e69c4c21801672e4e19ff3ce95192'
  name: ECDSAValidator
  code: verified
  code_url: https://etherscan.io/address/0xa868b94b286e69c4c21801672e4e19ff3ce95192#code
  copies: 2
  family: 283463d1eed738a24ad7a4d0d88fd45e
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 113
impact: liveness
action: 'Kernel owners moving to real code: act by direct calls, or install a new owner or validator first.'
evidence_level: source
checks:
- id: install
  source: '0xa868b94b286e69c4c21801672e4e19ff3ce95192'
  file: src/validator/ECDSAValidator.sol
  line: 21
  has: ecdsaValidatorStorage[msg.sender].owner = owner;
  says: onInstall stores an owner for the calling account
  for:
  - action
  - what
  - whose
- id: userop-raw
  source: '0xa868b94b286e69c4c21801672e4e19ff3ce95192'
  file: src/validator/ECDSAValidator.sol
  line: 52
  has: if (owner == ECDSA.recover(userOpHash, sig)) {
  says: validateUserOp succeeds when ECDSA recovers the owner from the raw hash
  for:
  - evidence-1
  - what
- id: userop-eth
  source: '0xa868b94b286e69c4c21801672e4e19ff3ce95192'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 56
  - 58
  has: return SIG_VALIDATION_FAILED_UINT;
  says: otherwise it recovers from the eth-signed hash and fails unless that equals the owner
  for:
  - evidence-1
  - what
- id: sig-raw
  source: '0xa868b94b286e69c4c21801672e4e19ff3ce95192'
  file: src/validator/ECDSAValidator.sol
  line: 69
  has: if (owner == ECDSA.recover(hash, sig)) {
  says: isValidSignatureWithSender accepts when ECDSA recovers the owner
  for:
  - evidence-1
  - what
- id: sig-eth
  source: '0xa868b94b286e69c4c21801672e4e19ff3ce95192'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 73
  - 75
  has: return ERC1271_INVALID;
  says: otherwise it recovers from the eth-signed hash and refuses unless that equals the owner
  for:
  - evidence-1
  - what
- id: recover
  source: '0xa868b94b286e69c4c21801672e4e19ff3ce95192'
  file: lib/solady/src/utils/ECDSA.sol
  line: 70
  has: result := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: recovery calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: precheck
  source: '0xa868b94b286e69c4c21801672e4e19ff3ce95192'
  file: src/validator/ECDSAValidator.sol
  lines:
  - 85
  - 88
  has: msgSender == ecdsaValidatorStorage[msg.sender].owner,
  says: preCheck approves a call whose sender is the account's stored owner, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: account-id
  call: '0x43990e3f0032665fb7beede35a9c4b7bfdeb597b'
  fn: accountId()(string)
  is: kernel.advanced.v0.3.3
  says: the account is a Kernel v0.3.3 smart account
  for:
  - evidence-2
- id: root
  call: '0x43990e3f0032665fb7beede35a9c4b7bfdeb597b'
  fn: rootValidator()(bytes21)
  is: '0x01a868b94b286e69c4c21801672e4e19ff3ce95192'
  says: the account's root validator is this module
  for:
  - evidence-2
  - what
- id: owner-of-account
  call: '0xa868b94b286e69c4c21801672e4e19ff3ce95192'
  fn: ecdsaValidatorStorage(address)(address)
  args:
  - '0x43990e3f0032665fb7beede35a9c4b7bfdeb597b'
  is: '0x9d9ab4c2aa689892992ffdeea9dc31784933fc95'
  says: the account's stored owner here
  for:
  - evidence-2
  - whose
- id: owner-eoa
  code: '0x9d9ab4c2aa689892992ffdeea9dc31784933fc95'
  is: empty
  says: that owner has no code at the block
  for:
  - whose
- id: used
  tx: '0x2d95ac65b98cf57546d380d66e79beb2b504c1194f21a8663f371dbf874d1421'
  to: '0x88b33607d841f9f3892e2ec067a64ad43656e9c2'
  ok: true
  says: a bundle with a user operation of that account succeeded in November 2026
  for:
  - evidence-2
- id: direct-owner
  call: '0x43990e3f0032665fb7beede35a9c4b7bfdeb597b'
  data: '0xe9ae5c530000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000349d9ab4c2aa689892992ffdeea9dc31784933fc950000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9d9ab4c2aa689892992ffdeea9dc31784933fc95'
  is: 0x
  says: the owner's direct call to the account's execute succeeds, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-other
  call: '0x43990e3f0032665fb7beede35a9c4b7bfdeb597b'
  data: '0xe9ae5c530000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000349d9ab4c2aa689892992ffdeea9dc31784933fc950000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'ECDSAValidator: sender is not owner'
  says: the same call from another sender is refused by this module's preCheck
  for:
  - evidence-2
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  tx: '0xe69fa0a1e9200071af30c5cc94c71ba3b0f3890ed83d76bcdeec1c3854fe1282'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: "an operation of account 0x43990e3f..., validated by this module, went through EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a868b94b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-66, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to signed-shortcut-lost, PQ-19, INFORMATIONAL, as the confirmed cards for the same ZeroDev
    code (0x845adb2c, 0xd9ab5096) are. The ECDSAValidator accepts a Kernel account''s user operations and ERC-1271
    signatures only when ECDSA recovers the owner stored for that account; the owner can still call its account
    directly through preCheck (a direct execute from the owner of Kernel 0x43990e3f succeeds at the block, another
    sender''s reverts). The path is live (used through a bundler in November 2026). The refuter agreed with no objections.'
- who: "reader-66"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp and isValidSignatureWithSender only compare ECDSA recoveries (lines 46-78); preCheck lets the owner call directly, shown by eth_call; the path is live per a November user op"
  claims: "81393a5616c59218e7439d7592aa45b0fbb41aa419245d0de8dc518331defb88"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the module's validateUserOp recovers the stored owner; the owner is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "b79600bcc135559cfd7f7cb16be926b2cdd8a82c484165d2d88b2be25db41adf"
related: []
---

## What happens

This module approves a Kernel account's user operations and signed messages only when ECDSA recovers the owner stored for that account. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7, so its wallet vouches first; it can also call its account directly.

## Evidence

- In the [verified source](https://etherscan.io/address/0xa868b94b286e69c4c21801672e4e19ff3ce95192#code), user operations and signatures pass only when ECDSA recovers the stored owner; preCheck approves the owner's own call.
- [A Kernel account](https://etherscan.io/address/0x43990e3f0032665fb7beede35a9c4b7bfdeb597b) uses it as root validator, and has used it through a bundler; its owner's direct call to execute succeeds.

## Reviewer notes

### Mechanism

onInstall (line 21) stores the owner given by the calling account in ecdsaValidatorStorage[account]. validateUserOp (lines 46-61) and isValidSignatureWithSender (lines 63-78) accept only when solady ECDSA.recover of the hash, or of its eth-signed form, equals that owner; recover calls the precompile with all remaining gas and reverts when it returns nothing, so under EIP-8151 an owner with real code makes validation revert. preCheck (lines 80-90), the hook entry (isModuleType(4) is true), approves a call when msgSender equals the stored owner, with no signature. Kernel v0.3.3 account 0x43990e3f0032665fb7beede35a9c4b7bfdeb597b has this module as root validator (rootValidator 0x01a868b9...) and the EOA 0x9d9ab4c2aa689892992ffdeea9dc31784933fc95 as owner; at the block an eth_call of execute (single call, mode 0) from that owner returns, while the same call from another sender reverts 'ECDSAValidator: sender is not owner'. So an owner whose account takes real code loses signed user operations and ERC-1271 signatures, and keeps the direct call, through which the account can also call onInstall with a new owner, or install another validator. The path is live: that account sent user operations through it in November 2026 (tx 0x2d95ac65..., block 26,343,520). onUninstall (line 27) deletes the owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the old root issue (a stored key that must be rotated first, no other path): the owner keeps a direct call through preCheck on an account whose root validator is this module, so this is a lost signed shortcut, not a lock.
- Ruled out: an ERC-1271 or code-size path for an owner with code on the signed path: validateUserOp and isValidSignatureWithSender (lines 46-78) only compare ECDSA recoveries.
- Ruled out: a fixed gas amount: solady recover calls the precompile with gas() (ECDSA.sol line 70).
- Ruled out: breaks with nobody migrating: the family lists no replays, and recovery forwards all gas; the recovered addresses in the trace window have no code at the block.
- Ruled out: funds held by the module: it holds nothing; the Kernel accounts hold the funds.
- Ruled out: unused implementation: the address is called directly as a module, with an owner stored for account 0x43990e3f...; the study counts 2 addresses with this code, this card covers this address alone.
- Ruled out: the full list of accounts that install this module needs OwnerRegistered logs, not read here; the account read is one in recent use.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
