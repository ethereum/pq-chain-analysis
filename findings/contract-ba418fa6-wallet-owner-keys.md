---
id: contract-ba418fa6-wallet-owner-keys
format: 2
title: Smart-account module trusts each account's ECDSA owner plus a fixed co-signer
status: confirmed
severity: MEDIUM
justification: 'Not upgradeable and the co-signer has no owner; each account must switch modules: MEDIUM.'
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba418fa699622de824b258c61eb150ed7a13967b'
  code: decompiled
  code_url: code/0xade4e6901daea70b5100613e06087588be935157dc5c208ad653d15c61e60790.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 82
impact: funds-loss
action: Deploy a post-quantum ownership module and have each account enable it and disable this one.
evidence_level: bytecode
checks:
- id: code
  code: '0xba418fa699622de824b258c61eb150ed7a13967b'
  is: contract
  bytes: 4128
  says: the module is plain contract code
  for:
  - justification
- id: ecrec
  bytecode: '0xba418fa699622de824b258c61eb150ed7a13967b'
  has: 60015afa
  says: the module calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: co-const
  bytecode: '0xba418fa699622de824b258c61eb150ed7a13967b'
  has: 82eace5d23ef8fc5e825a05e8eacd908289ee4dc165afa
  says: the module static-calls the constant co-signer 0x82eace5d
  for:
  - evidence-1
  - justification
  - what
- id: co-signer
  call: '0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  data: '0x441f7f5f'
  is: '0x0000000000000000000000005e028b8ce6397e8a81f94d80931ee02a8a854cdd'
  says: the co-signer's stored signer is 0x5e028b8c
  for:
  - evidence-2
  - what
- id: co-owner
  call: '0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the co-signer's owner is the zero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-getowner
  selector: '0xba418fa699622de824b258c61eb150ed7a13967b'
  fn: getOwner(address)
  says: getOwner exists
  for:
  - what
- id: sel-init
  selector: '0xba418fa699622de824b258c61eb150ed7a13967b'
  fn: initForSmartAccount(address)
  says: initForSmartAccount exists
  for:
  - what
- id: acct-owner
  call: '0xba418fa699622de824b258c61eb150ed7a13967b'
  fn: getOwner(address)(address)
  args:
  - '0x3571aab86a72f65ca27b12a6997b23f23372b256'
  is: '0xd23ed73ce22fd6794ef5b16a3262127e8ad33c26'
  says: account 0x3571aab8 has an EOA owner stored here
  for:
  - what
  - whose
- id: acct-enabled
  call: '0x3571aab86a72f65ca27b12a6997b23f23372b256'
  fn: isModuleEnabled(address)(bool)
  args:
  - '0xba418fa699622de824b258c61eb150ed7a13967b'
  is: true
  says: that account has this module enabled
  for:
  - action
  - what
  - whose
- id: replay-ok
  replay: '0xe8dc66c591c4cd64eabcc0ee82069de3edcd01aa8632f4bd533ad4c1ca39b722'
  run: today
  ok: true
  says: a real user operation through this module succeeds today
  for:
  - what
- id: mod-cosign-required
  bytecode: '0xba418fa699622de824b258c61eb150ed7a13967b'
  has: 82eace5d23ef8fc5e825a05e8eacd908289ee4dc165afa908115610a05576000916109d8575b5015
  says: after the co-signer call a false result jumps to the failure return
  for:
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review08 (paymaster bytecode, EntryPoint deposit reads, deployer siblings)
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: LOW
- study: top-callers-classification
  who: Review18 (LiquidityBank bytecode strings and selectors, proxy and paymaster reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: LOW
- study: top-callers-classification
  who: Review15 (co-signer bytecode, module immutable, traced user operation)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
- study: top-callers-classification
  who: Review22 (module bytecode, NAME/VERSION, trace, account enumeration and balances; moved from biconomy-ecdsa-validator)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: r-ba418fa6-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 're-rated: Quantum exposure: an account module moves each account''s assets on its own ECDSA owner key plus
    a co-signer fixed in code (0x82eace5d, whose owner is zero and transfer disabled), no proxy; each account must
    switch to a new module: MEDIUM. Pattern changed PQ-4 to PQ-12 (owner keys of a wallet that holds its own assets)
    on the refuter''s objection; a second round agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: a real operation passes through the module; it recovers the account's owner with ecrecover and needs the constant co-signer, whose owner is zero, so neither check can be changed here."
  claims: "2c03a5cc984a0dcd28988c1c9058fffd55eabb15ac347931dbe5acfedc6de99c"
related: []
---

## What happens

The module stores an ECDSA owner per smart account and recovers signatures to validate its user operations. It also asks a fixed co-signer, which trusts one ECDSA key and has no owner to change it. Whoever forges both keys can sign user operations that take over an account.

## Evidence

- The [module](https://etherscan.io/address/0xba418fa699622de824b258c61eb150ed7a13967b#code) calls ecrecover and makes a static call to the fixed co-signer 0x82eace5d.
- The [co-signer](https://etherscan.io/address/0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc#code) trusts 0x5e028b8c and its owner is the zero address.

## Reviewer notes

### Mechanism

Unverified, non-proxy module (4,128 bytes, name 'Multichain PassKeys Ownership Registry Module' 0.2.0), a fork of Biconomy Smart Account v2's ECDSA ownership module. initForSmartAccount stores an owner per calling account; transferOwnership (per account) rejects addresses with code. validateUserOp and isValidSignature recover the owner with ecrecover, and the code makes a static call to the constant co-signer 0x82eace5d, whose own isValidSignature recovers against its stored signer 0x5e028b8c. The co-signer's owner() is zero, so its signer cannot be changed or turned off by an operator; the module has no proxy. Accounts in use: 0x3571aab8 has this module enabled with owner 0xd23ed73c, used in a user operation at block 26350465.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an operator switch (LOW): the co-signer's owner is the zero address and the module has no admin or proxy.
- Ruled out: an ERC-1271 route for owners with code: transferOwnership refuses an owner with code.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
