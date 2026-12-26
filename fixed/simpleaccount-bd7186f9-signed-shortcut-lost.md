---
id: simpleaccount-bd7186f9-signed-shortcut-lost
format: 2
title: Smart account loses signed operations if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd7186f94d48fc3d860f3356463f0037bf7d7351'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code
  proxy_of: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  copies: 1
  upgradeable: 'yes'
  admin: '0xae4d494ad7314a81ca10bc7ec3c2773aff84ac75'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call execute directly from the owner's account, or upgrade the account to accept the new signer, after moving
  to real code.
evidence_level: source
checks:
- id: impl
  storage: '0xbd7186f94d48fc3d860f3356463f0037bf7d7351'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000028426d752372d68d34340bd94390950dce3c9ec3'
  says: the proxy runs SimpleAccount 0x28426d75
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 77
  has: if (owner != ECDSA.recover(userOpHash, userOp.signature))
  says: an operation is valid only when ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: direct-exec
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 69
  has: require(msg.sender == address(entryPoint()) || msg.sender == owner
  says: execute also accepts a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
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
  call: '0xbd7186f94d48fc3d860f3356463f0037bf7d7351'
  fn: owner()(address)
  is: '0xae4d494ad7314a81ca10bc7ec3c2773aff84ac75'
  says: the account's owner at the block
  for:
  - justification
  - what
  - whose
- id: owner-eoa
  code: '0xae4d494ad7314a81ca10bc7ec3c2773aff84ac75'
  is: empty
  says: the owner has no code at the block, so its signatures still count today
  for:
  - what
  - whose
- id: entrypoint
  call: '0xbd7186f94d48fc3d860f3356463f0037bf7d7351'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the account trusts the EntryPoint v0.8
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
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
- who: r-bd7186f9, the row's refuter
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
    the owner, which has no code and nonce 0, with no ERC-1271 path; the owner can still call execute and upgrade
    directly. Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL (PQ-19). It holds no ETH and
    no EntryPoint deposit; its EntryPoint nonce is 1. The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the owner-only ECDSA recovery in _validateSignature, the owner direct execute and upgrade paths, the stored owner and the balance. PQ-19 at INFORMATIONAL fits: only the signed path is lost if the owner account takes real code."
  claims: "cc2589e7c9ade3f03cda83e85148361dadc244dffe3ec7b9c12ced8e5b3fdc7e"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "517ea15f203ee2b90268cf334f0578eedbe554471156589fe83fdb8da9ff8ac4"
related: []
---

## What happens

This ERC-4337 smart account runs an operation only when its stored owner signed it with ECDSA; the owner can also call the account directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.8: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts an operation only when ECDSA recovers the stored owner.
- [_requireForExecute](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) also lets the owner call execute directly, with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to SimpleAccount 0x28426d75 (EntryPoint 0x4337084d...). validateUserOp (BaseAccount.sol 80-89) calls _validateSignature, which compares ECDSA.recover(userOpHash, signature) with the stored owner (SimpleAccount.sol 77) and returns SIG_VALIDATION_FAILED otherwise. Under EIP-8151 an owner whose account has real code recovers nothing, so every operation it signs fails validation. execute and executeBatch pass _requireForExecute (line 69), which also accepts msg.sender == owner, so the owner keeps the same act by a direct call from its own account. No function sets owner after initialize; _authorizeUpgrade (line 105-108) lets the owner (or the account itself) upgrade to code that trusts another signer. At the block the owner 0xae4d494a is an account with no code and nonce 0, the account holds no ETH and no deposit at the entry point, and the entry point records one operation (nonce 1).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only (the row's old root issue): the owner keeps execute and upgrade by direct call (lines 49, 69), so nothing is locked; the act stays open without a signature, which is a signed shortcut lost.
- Ruled out: an ERC-1271 path: _validateSignature only recovers with ECDSA and compares with owner (line 77); no isValidSignature call.
- Ruled out: unused implementation: this address is the proxy itself, initialized with its own owner (slot 0) and one operation recorded at the entry point.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, a staticcall that forwards all gas.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
