---
id: simpleaccount-20bcdd9d-signed-shortcut-lost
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
  address: '0x20bcdd9d70d588e56d8441f12cb19fcbb08d0d5b'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code
  proxy_of: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc4a9a64a9b63bac398552065759b34c9be244bc6'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Use execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x20bcdd9d70d588e56d8441f12cb19fcbb08d0d5b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000028426d752372d68d34340bd94390950dce3c9ec3'
  says: the proxy runs the verified SimpleAccount implementation
  for:
  - notes
- id: ep
  call: '0x20bcdd9d70d588e56d8441f12cb19fcbb08d0d5b'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the EntryPoint the wallet trusts is v0.8
  for:
  - notes
- id: recover
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  lines:
  - 73
  - 80
  has: if (owner != ECDSA.recover(userOpHash, userOp.signature))
  says: a user operation passes only if ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: validate
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/core/BaseAccount.sol
  lines:
  - 80
  - 86
  has: validationData = _validateSignature(userOp, userOpHash);
  says: validateUserOp checks the signature through _validateSignature
  for:
  - evidence-1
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
  lines:
  - 68
  - 70
  has: 'require(msg.sender == address(entryPoint()) || msg.sender == owner, "account: not Owner or EntryPoint");'
  says: execute and executeBatch accept the EntryPoint or the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upg-src
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  lines:
  - 105
  - 108
  has: _onlyOwner();
  says: an upgrade needs the owner or the wallet itself as caller
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x20bcdd9d70d588e56d8441f12cb19fcbb08d0d5b'
  fn: owner()(address)
  is: '0xc4a9a64a9b63bac398552065759b34c9be244bc6'
  says: the wallet's owner
  for:
  - evidence-3
  - what
  - whose
- id: owner-code
  code: '0xc4a9a64a9b63bac398552065759b34c9be244bc6'
  is: delegation
  says: the owner holds an EIP-7702 delegation, not real code
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0xc4a9a64a9b63bac398552065759b34c9be244bc6'
  is: 3620
  says: the owner has sent 3,620 transactions
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x20bcdd9d70d588e56d8441f12cb19fcbb08d0d5b'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
- id: exec-owner
  call: '0x20bcdd9d70d588e56d8441f12cb19fcbb08d0d5b'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xc4a9a64a9b63bac398552065759b34c9be244bc6'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0x20bcdd9d70d588e56d8441f12cb19fcbb08d0d5b'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - evidence-2
- id: upg-owner
  call: '0x20bcdd9d70d588e56d8441f12cb19fcbb08d0d5b'
  data: '0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xc4a9a64a9b63bac398552065759b34c9be244bc6'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - what
- id: upg-other
  call: '0x20bcdd9d70d588e56d8441f12cb19fcbb08d0d5b'
  data: '0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade the wallet
  for:
  - evidence-2
- id: init
  call: '0x20bcdd9d70d588e56d8441f12cb19fcbb08d0d5b'
  data: '0xc4d66de8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xf92ee8a9'
  says: initialize cannot set another owner (InvalidInitialization)
  for:
  - notes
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
- who: r-20bcdd9d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A SimpleAccount v0.8 proxy (not the family''s parent): user operations run only when ECDSA recovers
    the owner, with no ERC-1271 path; the owner, an EOA with an EIP-7702 delegation, can still call execute and
    upgrade directly. Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL (PQ-19). It holds 0
    ETH. The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the owner-only ECDSA recovery in _validateSignature, the owner's direct execute and upgrade paths, the stored owner and the balance. PQ-19 at INFORMATIONAL fits: only the signed path is lost if the owner's account takes real code."
  claims: "4c976b59bee38fcff1f067a4f88a24d83a5fbbf4c5f3db8038b51930abc2a4e8"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "4a5df785b6a98171990bab5c813cf1c99ab6e38a0f2efc6a802a908f33992a9e"
related: []
---

## What happens

This SimpleAccount runs user operations signed with ECDSA by its owner; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.8: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts a user operation only if ECDSA recovers the owner; there is no ERC-1271 branch.
- [execute](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts the EntryPoint or a direct call from the owner; only the owner or the wallet itself can upgrade it.
- The [owner](https://etherscan.io/address/0xc4a9a64a9b63bac398552065759b34c9be244bc6) holds an EIP-7702 delegation and has sent 3,620 transactions; the wallet holds no ETH.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of SimpleAccount 0x28426d752372d68d34340bd94390950dce3c9ec3 (EntryPoint v0.8 0x4337084d9e255ff0702461cf8895ce9e3b5ff108). validateUserOp (BaseAccount, lines 80-86) calls _validateSignature (SimpleAccount, lines 73-80), which compares the stored owner with ECDSA.recover of the user operation hash; OpenZeppelin's recover calls ecrecover with no code check and no fixed gas. owner is written only by _initialize (lines 62-65), and initialize reverts at the block (InvalidInitialization). execute and executeBatch (BaseAccount, lines 47-63) go through _requireForExecute (SimpleAccount, lines 68-70), which accepts the EntryPoint or a direct call from the owner, and _authorizeUpgrade (lines 105-108) lets the owner, or the wallet itself, upgrade through upgradeToAndCall. The owner 0xc4a9...4bc6 holds an EIP-7702 delegation (0xef0100 code) and has nonce 3,620. If it moves to real code, _validateSignature no longer matches, but the owner keeps execute, executeBatch and upgradeToAndCall by direct call, so only the signed route is lost.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's upgrade-only signer issue: the owner keeps every act by direct call (execute, executeBatch, upgradeToAndCall), so this is a lost signed shortcut, not a key the wallet refuses until an upgrade.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature selector, and _validateSignature asks no account.
- Ruled out: a setter for the owner: none; initialize reverts with InvalidInitialization at the block.
- Ruled out: an unused implementation: this address is an initialized proxy with its own owner; the implementation 0x28426d75 itself has no owner.
- Ruled out: a break with nobody migrating: recovery gets no fixed gas, and the owner's EIP-7702 delegation still recovers under the change.
- Ruled out: value: the wallet holds no ETH at the block, and the scaffold found no priced tokens.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
