---
id: simpleaccount-65089980-signed-shortcut-lost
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
  address: '0x65089980bf733253c2acd4d2b7c179d3b85aff7a'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code
  proxy_of: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x62ad03ae1f70011e75d7e695c3509c77af18aff3'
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
  storage: '0x65089980bf733253c2acd4d2b7c179d3b85aff7a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000028426d752372d68d34340bd94390950dce3c9ec3'
  says: the proxy runs the verified SimpleAccount implementation
  for:
  - what
- id: ep
  call: '0x65089980bf733253c2acd4d2b7c179d3b85aff7a'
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
  - whose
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
- id: upg-src
  source: '0x28426d752372d68d34340bd94390950dce3c9ec3'
  file: contracts/accounts/SimpleAccount.sol
  line: 49
  has: require(msg.sender == owner || msg.sender == address(this), "only owner");
  says: an upgrade needs the owner or the account itself as caller
  for:
  - action
  - evidence-2
- id: owner
  call: '0x65089980bf733253c2acd4d2b7c179d3b85aff7a'
  fn: owner()(address)
  is: '0x62ad03ae1f70011e75d7e695c3509c77af18aff3'
  says: the account's owner
  for:
  - evidence-2
  - what
  - whose
- id: owner-code
  code: '0x62ad03ae1f70011e75d7e695c3509c77af18aff3'
  is: delegation
  target: '0x5a7fc11397e9a8ad41bf10bf13f22b0a63f96f6d'
  says: the owner holds an EIP-7702 delegation, not real code
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x62ad03ae1f70011e75d7e695c3509c77af18aff3'
  is: 1
  says: the owner has sent one transaction
  for:
  - notes
- id: ep-nonce
  call: '0x65089980bf733253c2acd4d2b7c179d3b85aff7a'
  fn: getNonce()(uint256)
  is: '1'
  says: one user operation has run through the EntryPoint
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x65089980bf733253c2acd4d2b7c179d3b85aff7a'
  is: '0'
  says: the account holds no ETH
  for:
  - notes
- id: deposit
  call: '0x65089980bf733253c2acd4d2b7c179d3b85aff7a'
  fn: getDeposit()(uint256)
  is: '0'
  says: the account has no EntryPoint deposit
  for:
  - notes
- id: exec-owner
  call: '0x65089980bf733253c2acd4d2b7c179d3b85aff7a'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x62ad03ae1f70011e75d7e695c3509c77af18aff3'
  is: 0x
  says: the owner can call execute directly
  for:
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0x65089980bf733253c2acd4d2b7c179d3b85aff7a'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - notes
- id: own-owner
  call: '0x65089980bf733253c2acd4d2b7c179d3b85aff7a'
  data: '0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x62ad03ae1f70011e75d7e695c3509c77af18aff3'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - what
- id: own-other
  call: '0x65089980bf733253c2acd4d2b7c179d3b85aff7a'
  data: '0x4f1ef28600000000000000000000000028426d752372d68d34340bd94390950dce3c9ec300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade the account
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
- who: r-65089980, the row's refuter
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
    upgradeToAndCall directly, and other callers are refused. Moved from signer-upgrade-only to signed-shortcut-lost,
    INFORMATIONAL (PQ-19). It holds no ETH and no EntryPoint deposit; its EntryPoint nonce is 1. The refuter agrees;
    no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the owner-only ECDSA recovery in _validateSignature, the owner direct execute and upgrade paths, the stored owner and its EIP-7702 delegation. PQ-19 at INFORMATIONAL fits: only the signed path is lost if the owner account takes real code."
  claims: "8cfbd2fcf62878d38614ed2f68f93efa9bafe25333fe8e3b3304baedbcda8f96"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "8f56167329798057be0aa34bb77a02b01eda6eb1b05c114c5bf0363a39be8293"
related: []
---

## What happens

This SimpleAccount runs operations signed with ECDSA by its owner, whose account holds an EIP-7702 delegation; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.8: its wallet runs first and vouches.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts a user operation only if ECDSA recovers the owner; there is no ERC-1271 branch.
- [execute](https://etherscan.io/address/0x28426d752372d68d34340bd94390950dce3c9ec3#code) accepts the EntryPoint or a direct call from the owner; only the owner can upgrade the account.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of SimpleAccount 0x28426d75 (EntryPoint v0.8, entryPoint() 0x4337084d). validateUserOp calls _validateSignature, which compares the stored owner with ECDSA.recover of the user operation hash (line 77); OpenZeppelin's recover calls ecrecover with no code check and no fixed gas. execute and executeBatch accept the EntryPoint or the owner (line 69), and upgrades need the owner or the account itself (line 49). There is no owner setter in this logic: only an upgrade changes the signer. The owner keeps every act by a direct call, so the loss is the signed shortcut, not the account. The owner 0x62ad03ae holds an EIP-7702 delegation to 0x5a7fc113 at the block and has nonce 1; the account's EntryPoint nonce is 1 (one user operation ran). The account holds no ETH and no EntryPoint deposit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's old root issue (a signer only an upgrade can replace): true that only an upgrade replaces the owner, but the owner keeps execute and upgradeToAndCall by direct call (lines 49 and 69; eth_call from the owner returns), so the act stays open and the notice is a lost signed shortcut.
- Ruled out: an ERC-1271 or code-size path for an owner with code: the implementation has no isValidSignature selector and _validateSignature has one ECDSA comparison (line 77).
- Ruled out: a fixed gas amount: ECDSA.recover calls the precompile with all gas; nothing breaks with nobody migrating.
- Ruled out: a locked balance: the account holds 0 ETH and 0 EntryPoint deposit at the block; the owner's direct execute moves anything it receives.
- Ruled out: an unused address: the account is initialized with its own owner and its EntryPoint nonce is 1.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
