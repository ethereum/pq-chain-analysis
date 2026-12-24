---
id: contract-620684c0-signed-shortcut-lost
format: 2
title: Owner of this smart account loses signed operations if it takes real code
status: candidate
severity: INFORMATIONAL
justification: The owner loses only the signed way, and only by moving its own account to real code; a direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x620684c05f7397d5eb41960a72dd9fc2ecbb1333'
  code: bytecode
  code_url: https://etherscan.io/address/0x620684c05f7397d5eb41960a72dd9fc2ecbb1333#code
  proxy_of: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  copies: 1
  upgradeable: 'yes'
  admin: '0x71b05a078a24c3ca33f93ee02e9689365341f9f4'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Call execute directly from the owner's account, not by signed operations, once that account takes real code.
evidence_level: bytecode
checks:
- id: owner
  call: '0x620684c05f7397d5eb41960a72dd9fc2ecbb1333'
  fn: owner()(address)
  is: '0x71b05a078a24c3ca33f93ee02e9689365341f9f4'
  says: the account's owner
  for:
  - what
  - whose
- id: slot0
  storage: '0x620684c05f7397d5eb41960a72dd9fc2ecbb1333'
  slot: '0x0'
  is: '0x00000000000000000000000071b05a078a24c3ca33f93ee02e9689365341f9f4'
  says: the owner is stored in slot 0, which the signature check reads
  for:
  - what
- id: owner-code
  code: '0x71b05a078a24c3ca33f93ee02e9689365341f9f4'
  is: empty
  says: the owner has no code at the block
  for:
  - what
  - whose
- id: owner-nonce
  nonce: '0x71b05a078a24c3ca33f93ee02e9689365341f9f4'
  is: 43
  says: the owner has sent 43 transactions
  for:
  - notes
- id: entrypoint
  call: '0x620684c05f7397d5eb41960a72dd9fc2ecbb1333'
  fn: entryPoint()(address)
  is: '0xceb6e002b787c3987b7029051f876947aaaede2b'
  says: the entry point the account trusts
  for:
  - what
- id: used
  call: '0x620684c05f7397d5eb41960a72dd9fc2ecbb1333'
  fn: getNonce()(uint256)
  is: '1'
  says: one operation has run through the entry point
  for:
  - notes
- id: ecdsa
  bytecode: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  has: 60015afa
  says: the implementation calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the implementation builds the Ethereum signed-message hash it recovers
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - notes
- id: exec-owner
  call: '0x620684c05f7397d5eb41960a72dd9fc2ecbb1333'
  data: '0xb61d27f60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x71b05a078a24c3ca33f93ee02e9689365341f9f4'
  is: 0x
  says: the owner can call execute directly and it succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0x620684c05f7397d5eb41960a72dd9fc2ecbb1333'
  data: '0xb61d27f60000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x62018a31000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000620684c05f7397d5eb41960a72dd9fc2ecbb1333000000000000000000000000ceb6e002b787c3987b7029051f876947aaaede2b00000000000000000000000071b05a078a24c3ca33f93ee02e9689365341f9f4'
  says: another address cannot call execute (NotOwnerOrEntryPoint)
  for:
  - evidence-2
- id: upgrade-other
  call: '0x620684c05f7397d5eb41960a72dd9fc2ecbb1333'
  fn: upgradeToAndCall(address,bytes)
  args:
  - '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  - 0x
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xcbce04d8000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000620684c05f7397d5eb41960a72dd9fc2ecbb133300000000000000000000000071b05a078a24c3ca33f93ee02e9689365341f9f4'
  says: only the owner can upgrade the account's logic (NotOwner for another caller)
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers; direct calls
    are unaffected
  for:
  - action
  - justification
  - what
- id: validate-sel
  bytecode: '0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd'
  has: '19822f7c'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-refused
  call: '0xceb6e002b787c3987b7029051f876947aaaede2b'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  reverts_with: '0xab143c06'
  says: "the account's entry point 0xceb6e002... refuses a bundle sent by a caller with code (Multicall3)"
  for: [what]
- id: handleops-plain
  call: '0xceb6e002b787c3987b7029051f876947aaaede2b'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: '0x'
  says: "the same bundle from an account without code runs"
  for: [what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-620684c0, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To signed-shortcut-lost, INFORMATIONAL PQ-19: an ERC-4337 account whose owner, if its account takes
    real code, loses only signed user operations and can still call execute (and upgrade) directly. Author and refuter
    agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode recovers with ecrecover over the signed-message hash against the slot-0 owner, has neither ERC-1271 selector, and an eth_call shows the owner's direct execute succeeds"
  claims: "b1b3c95a996a266c7af038d923fd89d437d496a6d9545307ad543be82f5e6b8c"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "c72668477e98ff987bf63d175025be8f6aca3eef47121455b0cea1c6c026a476"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: still no-vouch: the signer's own wallet can't send the operation and vouch first, as the card's checks and text now say"
  claims: "935cbe490f03866f663f7b8991a3b5b9db9a9b9a00285643745e996488928390"
related: []
---

## What happens

This smart account runs operations its owner signs with ECDSA, sent through its entry point. If the owner's account takes real code, they stop: that entry point refuses a sender with code, so the owner's wallet can't send them and vouch first. The owner can still call execute directly.

## Evidence

- The [implementation](https://etherscan.io/address/0xcfff8d8452208949ac947ea804b58ebbdb5f2fcd#code) recovers signatures with the ECDSA precompile over a signed-message hash and has no ERC-1271 selector.
- [execute](https://etherscan.io/address/0x620684c05f7397d5eb41960a72dd9fc2ecbb1333#code) succeeds when the owner calls it directly; another caller is refused as not the owner or the entry point.

## Reviewer notes

### Mechanism

The address is a 130-byte EIP-1967 proxy whose implementation slot names 0xcfff...2fcd, unverified (4,334 bytes). Its selectors match an ERC-4337 SimpleAccount with a UUPS upgrade (validateUserOp 0x19822f7c, execute, executeBatch, owner, initialize, upgradeToAndCall, entryPoint). validateUserOp builds the Ethereum signed-message hash, recovers an address with the ecrecover precompile (PUSH1 1, GAS, STATICCALL: all gas forwarded) and compares it with the owner stored in slot 0 (0x71b0...f9f4, an account without code, 43 transactions). execute is open to the entry point (0xceb6...de2b) or the owner: on chain, a direct call from the owner succeeds and one from another address reverts with NotOwnerOrEntryPoint. upgradeToAndCall reverts NotOwner for another caller, so only the owner can change the logic; no setter of the owner exists among the selectors. getNonce() is 1: one operation has run through the entry point.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only (a key only an upgrade replaces, with no other way in): the owner calls execute directly, so the signed path is a shortcut, not the only way.
- Ruled out: an ERC-1271 or legacy 1271 path: neither 1626ba7e nor 20c13b0b occurs in the implementation's code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas (GAS before STATICCALL).
- Ruled out: an implementation not in use: this address is the proxy itself, with its owner set and an operation run (getNonce 1).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: still `no-vouch`: the entry point refuses a sender with code.
