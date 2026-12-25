---
id: simpleaccount-84c0dbeb-signed-shortcut-lost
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
  address: '0x84c0dbeb6fe508ac4207f6b5e9f4b310cd34d08f'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code
  proxy_of: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9bbdb4b73f283f4241a6e20a44c70d87d65627e0'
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
  storage: '0x84c0dbeb6fe508ac4207f6b5e9f4b310cd34d08f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000028426d752372d68d34340bd94390950dce3c9ec3'
  says: the proxy runs the verified implementation
  for:
  - what
- id: ep
  call: '0x84c0dbeb6fe508ac4207f6b5e9f4b310cd34d08f'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: the EntryPoint the account trusts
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
  says: execute accepts the EntryPoint or a direct call from the owner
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
  says: an upgrade needs the owner or the account itself as caller
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x84c0dbeb6fe508ac4207f6b5e9f4b310cd34d08f'
  fn: owner()(address)
  is: '0x9bbdb4b73f283f4241a6e20a44c70d87d65627e0'
  says: the account's owner
  for:
  - evidence-2
  - what
  - whose
- id: owner-code
  code: '0x9bbdb4b73f283f4241a6e20a44c70d87d65627e0'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x9bbdb4b73f283f4241a6e20a44c70d87d65627e0'
  is: 0
  says: the owner has nonce 0
  for:
  - notes
- id: ep-nonce
  call: '0x84c0dbeb6fe508ac4207f6b5e9f4b310cd34d08f'
  fn: getNonce()(uint256)
  is: '0'
  says: no user operation has run with key 0
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x84c0dbeb6fe508ac4207f6b5e9f4b310cd34d08f'
  is: '0'
  says: the account holds no ETH
  for:
  - notes
- id: exec-owner
  call: '0x84c0dbeb6fe508ac4207f6b5e9f4b310cd34d08f'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9bbdb4b73f283f4241a6e20a44c70d87d65627e0'
  is: 0x
  says: the owner can call execute directly
  for:
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0x84c0dbeb6fe508ac4207f6b5e9f4b310cd34d08f'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - notes
- id: own-owner
  call: '0x84c0dbeb6fe508ac4207f6b5e9f4b310cd34d08f'
  data: '0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9bbdb4b73f283f4241a6e20a44c70d87d65627e0'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - what
- id: own-other
  call: '0x84c0dbeb6fe508ac4207f6b5e9f4b310cd34d08f'
  data: '0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade
  for:
  - evidence-2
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
- who: r-84c0dbeb, the row's refuter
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
    the owner 0x9bbdb4b7, which has no code, with no ERC-1271 path; the owner can still call execute and upgrade
    the account directly. Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL (PQ-19). It holds
    0 ETH and no user operation has run with nonce key 0. The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the owner-only ECDSA recovery in _validateSignature (line 77), the owner's direct execute and upgrade paths (lines 69 and 49), the stored owner and the balance. PQ-19 at INFORMATIONAL fits: only the signed path is lost if the owner's account takes real code."
  claims: "9a940866d37dfc81da5e0dae0bf7650bb236b5f9371fe06790b77ab29f4b6d77"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "054aacb0f0601ccba4b9340067025623bfeac8767f1b8d22d68b5188788fa2e4"
related: []
---

## What happens

This SimpleAccount runs user operations signed with ECDSA by its owner; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.8: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts a user operation only if ECDSA recovers the owner; there is no ERC-1271 branch.
- [execute](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts the EntryPoint or a direct call from the owner; only the owner can upgrade the account.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of SimpleAccount 0x28426d75 (EntryPoint v0.8, entryPoint() returns 0x4337084d). validateUserOp calls _validateSignature, which compares the stored owner with ECDSA.recover of the user operation hash (line 77); OpenZeppelin's recover calls ecrecover with all gas and no code check. There is no setter for owner: initialize runs once, so only an upgrade (owner or the account itself, line 49) changes the signer. But execute and executeBatch accept the owner as a direct caller (line 69), and the owner can upgrade directly, so a migrated owner keeps every act by direct call: the signed user-operation path is a shortcut it loses. The row's old issue (signer-upgrade-only) is replaced by this one for that reason.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a locked balance: the account holds 0 ETH at the block, and the owner's direct execute moves anything it holds (exec-owner).
- Ruled out: an ERC-1271 path: isValidSignature(bytes32,bytes) is absent from the implementation's code.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas to the precompile; no replay lists a failure.
- Ruled out: an unused address: the proxy is initialized with its own owner 0x9bbdb4b7 (no code, nonce 0); its EntryPoint nonce for key 0 is 0, so no user operation has run yet.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
