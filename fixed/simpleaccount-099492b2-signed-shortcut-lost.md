---
id: simpleaccount-099492b2-signed-shortcut-lost
format: 2
title: SimpleAccount owner loses user operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x099492b2a9fabb788e0936d44f85cb1fbb6d02c3'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code
  proxy_of: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa34807c6928e0dfc0389e72f76015e1ca5e848ab'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x099492b2a9fabb788e0936d44f85cb1fbb6d02c3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000028426d752372d68d34340bd94390950dce3c9ec3'
  says: the proxy runs the verified SimpleAccount implementation
  for:
  - what
- id: ep
  call: '0x099492b2a9fabb788e0936d44f85cb1fbb6d02c3'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the EntryPoint the wallet trusts
  for:
  - notes
- id: recover
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 77
  has: if (owner != ECDSA.recover(userOpHash, userOp.signature))
  says: a user operation passes only if ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: exec-src
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 69
  has: 'require(msg.sender == address(entryPoint()) || msg.sender == owner, "account: not Owner or EntryPoint");'
  says: execute and executeBatch accept the EntryPoint or a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: upg-src
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 49
  has: require(msg.sender == owner || msg.sender == address(this), "only owner");
  says: _onlyOwner admits the owner or the wallet itself; _authorizeUpgrade uses it
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x099492b2a9fabb788e0936d44f85cb1fbb6d02c3'
  fn: owner()(address)
  is: '0xa34807c6928e0dfc0389e72f76015e1ca5e848ab'
  says: the wallet's owner
  for:
  - what
  - whose
- id: owner-code
  code: '0xa34807c6928e0dfc0389e72f76015e1ca5e848ab'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
  - whose
- id: owner-nonce
  nonce: '0xa34807c6928e0dfc0389e72f76015e1ca5e848ab'
  is: 0
  says: the owner has never sent a transaction
  for:
  - notes
- id: exec-owner
  call: '0x099492b2a9fabb788e0936d44f85cb1fbb6d02c3'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa34807c6928e0dfc0389e72f76015e1ca5e848ab'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0x099492b2a9fabb788e0936d44f85cb1fbb6d02c3'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - evidence-2
- id: upg-owner
  call: '0x099492b2a9fabb788e0936d44f85cb1fbb6d02c3'
  data: '0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa34807c6928e0dfc0389e72f76015e1ca5e848ab'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upg-other
  call: '0x099492b2a9fabb788e0936d44f85cb1fbb6d02c3'
  data: '0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade the wallet
  for:
  - evidence-2
- id: init
  call: '0x099492b2a9fabb788e0936d44f85cb1fbb6d02c3'
  data: '0xc4d66de8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xf92ee8a9'
  says: initialize cannot set another owner
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x099492b2a9fabb788e0936d44f85cb1fbb6d02c3'
  is: 0
  says: the wallet holds no ETH
  for:
  - evidence-3
- id: deposit
  call: '0x099492b2a9fabb788e0936d44f85cb1fbb6d02c3'
  fn: getDeposit()(uint256)
  is: 0
  says: nothing is deposited for the wallet at the EntryPoint
  for:
  - evidence-3
- id: ep-nonce
  call: '0x099492b2a9fabb788e0936d44f85cb1fbb6d02c3'
  fn: getNonce()(uint256)
  is: 0
  says: the wallet has run no user operation with nonce key 0
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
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
- who: r-099492b2, the row's refuter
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
    the owner, a plain address with nonce 0, with no ERC-1271 path; the owner can still call execute and upgradeToAndCall
    directly, and other callers are refused. Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL
    (PQ-19). It holds no ETH and no EntryPoint deposit, and no user operation has run on nonce key 0. The refuter
    agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the owner-only ECDSA recovery in _validateSignature, the owner direct execute and upgrade paths with other callers refused, the stored owner, the EntryPoint nonce and the balance. PQ-19 at INFORMATIONAL fits: only the signed path is lost if the owner account takes real code."
  claims: "d9813404612535d2edc0b3ac79537b8e96745476baf735edb7b9ec6fc8d2d14b"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "85570224f00dfa527fb359d74368d87d04fb5f22b0624de59bbba102c3d6ce72"
related: []
---

## What happens

This SimpleAccount accepts a user operation only if ECDSA recovers its owner; it has no ERC-1271 path, and the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.8: its wallet runs first and vouches.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts a user operation only if ECDSA recovers the owner; there is no ERC-1271 branch.
- [execute](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts the EntryPoint or a direct call from the owner; only the owner or the wallet itself can upgrade.
- The [wallet](https://etherscan.io/address/0x099492b2a9fabb788e0936d44f85cb1fbb6d02c3) holds no ETH, nothing is deposited for it at the EntryPoint, and it has run no user operation with nonce key 0.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of SimpleAccount 0x28426d75 (EntryPoint v0.8, 0x4337...f108). validateUserOp (BaseAccount, lines 80-89) calls _validateSignature (SimpleAccount, lines 73-80), which compares the stored owner with ECDSA.recover of the user operation hash (line 77); the recovery has no code check and no fixed gas. owner is written only by _initialize (lines 62-65), reached through initialize, which reverts as already initialized at the block. execute and executeBatch accept the EntryPoint or a direct call from the owner (line 69); _authorizeUpgrade (lines 105-108) uses _onlyOwner (line 49), which admits the owner or the wallet itself. The owner 0xa348...48ab has no code and nonce 0 at the block. The owner keeps every act by direct call, so this is a lost signed shortcut, not a key replaceable only by an upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's old issue (a key replaceable only by an upgrade): the owner keeps execute, executeBatch and the upgrade by direct call (line 69, line 49; calls from the owner succeed at the block), so only the signed path is lost.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature(bytes32,bytes) selector and _validateSignature asks no account.
- Ruled out: a setter for the owner: none; initialize reverts with InvalidInitialization (0xf92ee8a9) at the block.
- Ruled out: a break with nobody migrating: the recovery goes through OpenZeppelin ECDSA with no fixed gas; the dossier has no replay for this code.
- Ruled out: a locked balance: the wallet holds no ETH and no EntryPoint deposit at the block, and the owner's direct execute moves whatever it later holds.
- Ruled out: the owner being unable to act: it is a plain address with nonce 0, presumed live as a key that has never sent a transaction.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
