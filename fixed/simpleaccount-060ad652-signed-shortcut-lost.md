---
id: simpleaccount-060ad652-signed-shortcut-lost
format: 2
title: Smart account loses signed operations if its owner takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x060ad652f7552d86e8ae69341470b388b0de95b4'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code
  proxy_of: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1c3bdfa77c066813a3d183e96742027f8474cc72'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Act through direct calls from the owner, or upgrade to logic that asks the owner by ERC-1271, before it
  takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x060ad652f7552d86e8ae69341470b388b0de95b4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000028426d752372d68d34340bd94390950dce3c9ec3'
  says: the address is a proxy running the SimpleAccount implementation
  for:
  - evidence-1
  - what
- id: recover
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 77
  has: if (owner != ECDSA.recover(userOpHash, userOp.signature))
  says: an operation counts only if ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: direct-exec
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 69
  has: require(msg.sender == address(entryPoint()) || msg.sender == owner
  says: execute and executeBatch also run on a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 49
  has: require(msg.sender == owner || msg.sender == address(this), "only owner");
  says: owner-only functions accept the owner or the account itself
  for:
  - action
- id: upgrade-auth
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  lines:
  - 105
  - 108
  has: _onlyOwner();
  says: the owner can upgrade the account
  for:
  - action
- id: owner
  call: '0x060ad652f7552d86e8ae69341470b388b0de95b4'
  fn: owner()(address)
  is: '0x1c3bdfa77c066813a3d183e96742027f8474cc72'
  says: the owner is set
  for:
  - what
- id: owner-key
  code: '0x1c3bdfa77c066813a3d183e96742027f8474cc72'
  is: delegation
  target: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  says: the owner is an account with an EIP-7702 delegation, not real code
  for:
  - justification
  - what
- id: entrypoint
  call: '0x060ad652f7552d86e8ae69341470b388b0de95b4'
  fn: getNonce()(uint256)
  is: '1'
  says: one operation has been sent through the entry point
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x060ad652f7552d86e8ae69341470b388b0de95b4'
  is: '0'
  says: the account holds no ETH
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0x060ad652f7552d86e8ae69341470b388b0de95b4'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: "the account trusts EntryPoint v0.8"
  for: [what]
- id: handleops-open
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.8 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-060ad652, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A SimpleAccount v0.8 proxy (not the family''s parent): user operations run only when ECDSA recovers
    the owner, with no ERC-1271 path; the owner, an EOA with an EIP-7702 delegation, can still call execute, executeBatch
    and upgrade directly. Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL (PQ-19). It holds
    no ETH and no EntryPoint deposit; its EntryPoint nonce is 1. The refuter agrees; no correction to the author''s
    draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the owner-only ECDSA recovery in _validateSignature, the owner direct execute and upgrade paths, the stored owner and its EIP-7702 delegation, and the balance. PQ-19 at INFORMATIONAL fits: only the signed path is lost if the owner account takes real code."
  claims: "5fc6758309cc185abcc9f7d489a995cc25c692606dfcd474e129d00829bac868"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "bdc2fa3cce6456dd8f58dcff6f65b08a5abc8d0dab575ab7145464318f123a6b"
related: []
---

## What happens

This smart account runs operations sent via the ERC-4337 entry point when its owner signs them with ECDSA, and the owner can call it directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.8: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts an operation only if ECDSA recovers the stored owner.
- [execute and executeBatch](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) also accept a direct call from the owner, with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation slot points to SimpleAccount (EntryPoint v0.8 sample). validateUserOp, callable only by the entry point 0x4337084d..., calls _validateSignature (SimpleAccount.sol line 77), which compares ECDSA.recover(userOpHash, signature) with the stored owner and returns SIG_VALIDATION_FAILED otherwise; there is no ERC-1271 path. _requireForExecute (line 69) lets execute and executeBatch run when msg.sender is the entry point or the owner, so the owner keeps a direct path. _authorizeUpgrade (lines 105-108) uses _onlyOwner (line 49: owner or the account itself), so the owner can also upgrade directly. There is no function that changes owner other than an upgrade; initialize is guarded by the initializer. At the block the owner 0x1c3bdfa7... carries an EIP-7702 delegation, so recovery still works; the entry point nonce is 1 (one operation sent) and the account holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only (the old root issue): the owner never needs to be replaced for the account to keep working, because execute, executeBatch and upgradeToAndCall accept a direct call from the owner (lines 49, 69).
- Ruled out: unused implementation: this address is the proxy, its owner is set and the entry point nonce for it is 1.
- Ruled out: an ERC-1271 path for an owner with code: _validateSignature has none (lines 73-80).
- Ruled out: fixed gas: the recovery goes through OpenZeppelin ECDSA.recover, a staticcall with all gas, in the verified source.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
