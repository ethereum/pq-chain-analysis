---
id: simpleaccount-56a2841c-signed-shortcut-lost
format: 2
title: Smart account's owner loses signed operations once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56a2841cdb7aa499cc4782ba07f389da8e1f60a4'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code
  proxy_of: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x064c7a6ad12da2e149d6ad8b1decbdaf75669e1d'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the owner on an EIP-7702 delegation, or plan to call execute directly from it, before its account takes
  real code.
evidence_level: source
checks:
- id: impl
  storage: '0x56a2841cdb7aa499cc4782ba07f389da8e1f60a4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  says: the address is a proxy running the SimpleAccount implementation
  for:
  - evidence-1
  - what
- id: recover
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 77
  has: if (owner != ECDSA.recover(userOpHash, userOp.signature))
  says: an operation is accepted only when ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 69
  has: require(msg.sender == address(entryPoint()) || msg.sender == owner
  says: execute accepts the entry point or a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execute
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/core/BaseAccount.sol
  lines:
  - 47
  - 50
  has: _requireForExecute();
  says: execute checks _requireForExecute and then makes the call
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x56a2841cdb7aa499cc4782ba07f389da8e1f60a4'
  fn: owner()(address)
  is: '0x064c7a6ad12da2e149d6ad8b1decbdaf75669e1d'
  says: the account's stored owner
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x064c7a6ad12da2e149d6ad8b1decbdaf75669e1d'
  is: empty
  says: the owner has no code at the block, so its signatures count today
  for:
  - justification
- id: initialized
  storage: '0x56a2841cdb7aa499cc4782ba07f389da8e1f60a4'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x1'
  says: the account has been initialized, so initialize cannot set another owner
  for:
  - notes
- id: used
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x56a2841cdb7aa499cc4782ba07f389da8e1f60a4'
  - 0
  is: '1'
  says: one operation of this account has gone through the entry point
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x56a2841cdb7aa499cc4782ba07f389da8e1f60a4'
  is: '0'
  says: the account holds no ETH
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0x56a2841cdb7aa499cc4782ba07f389da8e1f60a4'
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
- who: r-56a2841c, the row's refuter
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
    the owner, which has no code and nonce 0, with no ERC-1271 path; the owner can still call execute, executeBatch
    and upgrade directly. Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL (PQ-19). It holds
    no ETH; its EntryPoint nonce is 1. The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the owner-only ECDSA recovery in _validateSignature, the owner direct execute and upgrade paths, the stored owner and the balance. PQ-19 at INFORMATIONAL fits: only the signed path is lost if the owner account takes real code."
  claims: "4339b91f5d4620914f2619849449281031c4f5abf7cd44fccb9875618494b028"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "72255ebc056ecfe853dfecb5f087041da49602693a2bef27310537dba98dd894"
related: []
---

## What happens

This smart account runs operations sent through the ERC-4337 entry point when its stored owner signs them with ECDSA; the owner can also call it directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.8: its wallet runs first and vouches.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts an operation only when ECDSA recovers the stored owner.
- [execute](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) also accepts a direct call from the owner, without a signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy whose implementation slot points to SimpleAccount (EntryPoint v0.8) at 0x28426d75. validateUserOp (BaseAccount.sol, lines 80-89) is callable only by the entry point and calls _validateSignature (SimpleAccount.sol, lines 73-80), which compares ECDSA.recover(userOpHash, signature) with the stored owner. Under EIP-8151 the recovery of an owner with real code fails, so operations signed by it are refused. execute and executeBatch (BaseAccount.sol, lines 47-77) call _requireForExecute (SimpleAccount.sol, lines 68-70), which also accepts msg.sender == owner, so the owner keeps every act by a direct call. The owner has no setter: it is set only in initialize (lines 58-65), already run here (Initializable slot is 1); changing it needs an upgrade, which only the owner or the account itself can authorise (lines 105-108). At the block the owner 0x064c7a6a is an account with no code and nonce 0, the entry point nonce of this account is 1, and the account holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: _validateSignature has none (SimpleAccount.sol, lines 73-80).
- Ruled out: a rated loss with nobody migrating: the recovery goes through OpenZeppelin ECDSA with no fixed gas amount, and the dossier lists no replays.
- Ruled out: the row's old root issue (signer upgrade only): the owner is replaceable only by an upgrade, but the owner keeps the same acts by a direct call to execute, so this is a lost signed shortcut, not a lost key.
- Ruled out: an implementation not in use: this address is the proxy with its own initialized owner, and the entry point nonce of 1 shows one operation went through it.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
