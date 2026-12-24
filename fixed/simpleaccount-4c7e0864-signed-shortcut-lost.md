---
id: simpleaccount-4c7e0864-signed-shortcut-lost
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
  address: '0x4c7e08641adac037f4f55edfaf664bed7952560c'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code
  proxy_of: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x448b47f358da18749529bdeaec26322e58d13177'
value:
  usd: 14
  whose: users
  basis: held
activity: {}
impact: liveness
action: Use execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x4c7e08641adac037f4f55edfaf664bed7952560c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000028426d752372d68d34340bd94390950dce3c9ec3'
  says: the proxy runs the verified SimpleAccount implementation
  for:
  - notes
- id: ep
  call: '0x4c7e08641adac037f4f55edfaf664bed7952560c'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the EntryPoint the wallet trusts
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
  - 89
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
  - 47
  - 50
  has: require(msg.sender == owner || msg.sender == address(this), "only owner");
  says: the owner check used by _authorizeUpgrade accepts the owner or the wallet itself
  for:
  - action
  - evidence-2
  - what
- id: upg-auth
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  lines:
  - 105
  - 108
  has: _onlyOwner();
  says: an upgrade needs the owner or the wallet itself as caller
  for:
  - action
- id: owner
  call: '0x4c7e08641adac037f4f55edfaf664bed7952560c'
  fn: owner()(address)
  is: '0x448b47f358da18749529bdeaec26322e58d13177'
  says: the wallet's owner
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: '0x448b47f358da18749529bdeaec26322e58d13177'
  is: delegation
  target: '0xbc3926fe3d052f5451af02ba04e134edcb741977'
  says: the owner is an account with an EIP-7702 delegation, not real code
  for:
  - what
- id: owner-nonce
  nonce: '0x448b47f358da18749529bdeaec26322e58d13177'
  is: 5
  says: the owner has sent transactions itself
  for:
  - notes
- id: exec-owner
  call: '0x4c7e08641adac037f4f55edfaf664bed7952560c'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x448b47f358da18749529bdeaec26322e58d13177'
  is: 0x
  says: the owner can call execute directly and move the wallet's ETH
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0x4c7e08641adac037f4f55edfaf664bed7952560c'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - evidence-2
- id: upg-owner
  call: '0x4c7e08641adac037f4f55edfaf664bed7952560c'
  data: '0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x448b47f358da18749529bdeaec26322e58d13177'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - what
- id: upg-other
  call: '0x4c7e08641adac037f4f55edfaf664bed7952560c'
  data: '0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade the wallet
  for:
  - evidence-2
- id: init
  call: '0x4c7e08641adac037f4f55edfaf664bed7952560c'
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
  - '0x4c7e08641adac037f4f55edfaf664bed7952560c'
  is: '7815058304876386'
  says: the wallet holds 0.0078 ETH
  for:
  - evidence-3
  - whose
- id: opnonce
  call: '0x4c7e08641adac037f4f55edfaf664bed7952560c'
  fn: getNonce()(uint256)
  is: '2'
  says: 'the EntryPoint''s sequential nonce for the wallet is 2: two user operations ran'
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
- who: r-4c7e0864, the row's refuter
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
    the owner, with no ERC-1271 path; the owner can still call execute, executeBatch and upgradeToAndCall directly.
    Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL (PQ-19). The owner has an EIP-7702 delegation;
    the account holds 0.0078 ETH and its EntryPoint nonce is 2. The refuter agrees; no correction to the author''s
    draft.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the owner-only ECDSA recovery in _validateSignature (line 77), the owner's direct execute and upgrade paths (lines 69 and 49), the stored owner and the balance. PQ-19 at INFORMATIONAL fits: only the signed path is lost if the owner's account takes real code."
  claims: "cdc7f790a4b621e5744d3e00cb19e2fb14c16def7a11fce78e0014fcb0d2444a"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "ca3e28c299956b518ff77a44cebaf70fa4d021ddc979333ba6f64f2ebe5e4eca"
related: []
---

## What happens

This SimpleAccount runs user operations signed with ECDSA by its owner; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.8: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts a user operation only if ECDSA recovers the owner; there is no ERC-1271 branch.
- [execute](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts the EntryPoint or a direct call from the owner; only the owner or the wallet itself can upgrade it.
- The [wallet](https://etherscan.io/address/0x4c7e08641adac037f4f55edfaf664bed7952560c) holds 0.0078 ETH, and its EntryPoint nonce shows two user operations have run.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of SimpleAccount 0x28426d752372d68d34340bd94390950dce3c9ec3, whose immutable EntryPoint is 0x4337084d9e255ff0702461cf8895ce9e3b5ff108. validateUserOp (BaseAccount, lines 80-89) calls _validateSignature (SimpleAccount, lines 73-80), which compares the stored owner with ECDSA.recover of the user operation hash; OpenZeppelin's recover calls ecrecover with no code check and no fixed gas. owner is written only by initialize (lines 58-65), which reverts with InvalidInitialization at the block. execute and executeBatch accept the EntryPoint or a direct call from the owner (line 69), and _authorizeUpgrade (lines 105-108) lets the owner or the wallet itself upgrade through upgradeToAndCall. The owner 0x448b...3177 holds an EIP-7702 delegation to 0xbc3926fe3d052f5451af02ba04e134edcb741977 and has nonce 5, so it sends transactions itself; a delegation still recovers under EIP-8151. An owner whose account takes real code no longer passes _validateSignature but keeps execute, executeBatch and upgradeToAndCall by direct call, so only the signed route is lost.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's upgrade-only signer issue: no function but an upgrade replaces the owner, but the owner keeps every act by direct call (execute, executeBatch, upgradeToAndCall), so this is a lost signed shortcut, not a key the wallet refuses until an upgrade.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature(bytes32,bytes) selector, and _validateSignature asks no account.
- Ruled out: a setter for the owner: none; initialize reverts with InvalidInitialization at the block.
- Ruled out: a break with nobody migrating: ECDSA.recover forwards all gas to the precompile; the dossier lists no replays for this row.
- Ruled out: an unused address: the wallet holds 0.0078 ETH plus an EntryPoint deposit of 0.0000593 ETH, and its EntryPoint nonce is 2; the implementation itself has no owner and is not used alone.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
