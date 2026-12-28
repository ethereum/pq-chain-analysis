---
id: contract-ba418fa6-fixed-signer
format: 2
title: 'Smart accounts lock if this module''s fixed co-signer takes real code'
status: candidate
severity: CRITICAL
justification: 'If the key takes real code, accounts with only this module can''t move anything; nobody can replace the key or vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba418fa699622de824b258c61eb150ed7a13967b'
  code: bytecode
  code_url: https://etherscan.io/address/0xba418fa699622de824b258c61eb150ed7a13967b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: no-vouch
action: 'Keep key 0x5e028b8c off real code (an EIP-7702 delegation is fine), and give each account another module first.'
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
  - what
- id: co-const
  bytecode: '0xba418fa699622de824b258c61eb150ed7a13967b'
  has: 82eace5d23ef8fc5e825a05e8eacd908289ee4dc165afa
  says: the module static-calls the constant co-signer 0x82eace5d
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mod-cosign-required
  bytecode: '0xba418fa699622de824b258c61eb150ed7a13967b'
  has: 82eace5d23ef8fc5e825a05e8eacd908289ee4dc165afa908115610a05576000916109d8575b5015
  says: after the co-signer call a false result jumps to the failure return
  for:
  - evidence-1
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
  - what
  - whose
- id: signer
  call: '0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  fn: getVerifyingSigner()(address)
  is: '0x5e028b8ce6397e8a81f94d80931ee02a8a854cdd'
  says: the stored verifying signer is 0x5e028b8c
  for:
  - action
  - what
- id: signereoa
  code: '0x5e028b8ce6397e8a81f94d80931ee02a8a854cdd'
  is: empty
  says: the signer key's account has no code
  for:
  - what
- id: owner0
  call: '0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the co-signer's owner is renounced, so its owner-only setters cannot run
  for:
  - action
  - justification
  - what
- id: mode0
  call: '0x82eace5d23ef8fc5e825a05e8eacd908289ee4dc'
  fn: getMode()(uint8)
  is: '0'
  says: mode 0, the ECDSA check, is active
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: "only-module"
  call: "0x3571aab86a72f65ca27b12a6997b23f23372b256"
  fn: "getModulesPaginated(address,uint256)(address[],address)"
  args: ["0x0000000000000000000000000000000000000001", 10]
  is: [["0xba418fa699622de824b258c61eb150ed7a13967b"], "0x0000000000000000000000000000000000000001"]
  says: "a real account has this module enabled and no other"
  for:
  - what
  - justification
  - notes
- id: "owner-refused"
  call: "0x3571aab86a72f65ca27b12a6997b23f23372b256"
  data: "0xb61d27f60000000000000000000000009999999999999999999999999999999999999999000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd23ed73ce22fd6794ef5b16a3262127e8ad33c26"
  reverts_with: "0xe6fce6a5"
  says: "the account refuses its owner's direct call: operations go through the module"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ba418fa6, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Account module stops once its fixed co-signer key takes real code. This module validates each
    smart account''s operations with the account owner''s ECDSA signature and a fixed co-signer that trusts one
    ECDSA key. The co-signer''s owner is renounced and the module has no setter, so if key 0x5e028b8c… takes real
    code, every account using the module fails validation. Keep key 0x5e028b8c off real code, or move accounts to
    a module with a replaceable co-signer first. INFORMATIONAL PQ-17 (candidate), re-rated from the old unrated
    entry. Refuter agreed.'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the module's validateUserOp recovers the owner and asks the fixed co-signer in the bundler's transaction, before either signer's code can run, so no vouch can be set."
  claims: "6d28a15ce5386a93332b003b35f25027f595eaa93dd17a00e8afda7bf0cb7360"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: still no-vouch: the signer's own wallet can't send the operation and vouch first, as the card's checks and text now say"
  claims: "2a5f3d356dfa9d6c97f1277aa66cc693022b909cfb19130454bcd671a0e81f23"
- who: "skylenet:T-01a2bcc5-a7da-72ae-b313-1e44bd3df342, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The module static-calls co-signer 0x82eace5d and fails on false; the co-signer's signer 0x5e028b8c is an EOA with owner() zero, and account 0x3571aab8 has only this module."
  claims: "0321c6264201f33961bc9d7baf1a4efda0f28da8978cf9442f1599d68bcdb5b8"
related: []
---

## What happens

This module lets a smart account act only when its owner signs and a co-signer, fixed in the code, agrees on one key's signature. If that key's account takes real code, accounts with only this module can't move their funds or change modules, and their owners can't make it vouch.

## Evidence

- [The module](https://etherscan.io/address/0xba418fa699622de824b258c61eb150ed7a13967b#code) static-calls the constant co-signer 0x82eace5d and fails when it answers false.

## Reviewer notes

### Mechanism

Unverified, non-proxy module (fork of Biconomy Smart Account v2's ECDSA ownership module). validateUserOp recovers the account owner's signature with ecrecover and static-calls the constant co-signer 0x82eace5d; a false answer jumps to the failure return. The co-signer recovers against its stored signer 0x5e028b8c in mode 0 (active); its owner() is zero, so neither signer nor mode can change. Account 0x3571aab8 has this module enabled with owner 0xd23ed73c. Account 0x3571aab8 has this module and no other, and refuses its owner's direct call to execute, so it can't leave the module without the co-signer. Still no-vouch: the check runs in validation, before the co-signer's key can run. Rated CRITICAL: others' funds would lock for good, and no update path exists. contract-82eace5d is the co-signer's own card.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the key: the co-signer recovers it with ecrecover and compares it with the stored address.
- Ruled out: breaks by itself (gas): the recovery forwards all gas; no fixed amount.
- Ruled out: each account owner's own key: an owner moving its own account loses only its own access; it is not the fixed key here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: still `no-vouch`: the co-signer is not the holder.
- 2026-12-28: re-rated from INFORMATIONAL to CRITICAL: an account with only this module can't leave it, so its owner's funds lock (#6011).
