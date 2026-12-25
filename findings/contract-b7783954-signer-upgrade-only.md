---
id: contract-b7783954-signer-upgrade-only
format: 2
title: Smart account's owner must upgrade it before moving its key to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner key's account takes real code; only an upgrade the owner signs can change that
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb778395485d075af3134933b7b59bd5db9426742'
  code: bytecode
  code_url: https://etherscan.io/address/0xb778395485d075af3134933b7b59bd5db9426742#code
  proxy_of: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: no-vouch
action: Upgrade the account to code that accepts a new owner, or move its funds out, before the owner key's account
  takes real code.
evidence_level: bytecode
checks:
- id: proxy
  storage: '0xb778395485d075af3134933b7b59bd5db9426742'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000056d3544eb3aa0b4520b2985b45f8b78317b9c747'
  says: the address is an EIP-1967 proxy to implementation 0x56d3544e
  for:
  - notes
- id: owner
  storage: '0xb778395485d075af3134933b7b59bd5db9426742'
  slot: '0x1'
  is: '0x000000000000000000005b81015d52eaef538b501c88807a0d1710f2f6620001'
  says: slot 1 holds the owner 0x5b81015d above the initialized flag (1)
  for:
  - justification
  - what
  - whose
- id: compare
  bytecode: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  has: 60015462010000900473ffffffffffffffffffffffffffffffffffffffff908116911614
  says: the recovered address is compared with the owner read from slot 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a static call to precompile 1 with all remaining gas
  for:
  - what
- id: ep-only
  bytecode: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  has: 3373ffffffffffffffffffffffffffffffffffffffff7f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d27891614
  says: the account requires the EntryPoint v0.6 as caller
  for:
  - what
- id: self-upgrade
  bytecode: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  has: '333014'
  says: the account's own functions (upgrade included) require the account itself as caller
  for:
  - action
  - justification
- id: upgrade-sel
  selector: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  fn: upgradeTo(address)
  says: the implementation has an upgrade function
  for:
  - action
- id: only-init-sets-owner
  selector: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  fn: initialize(address)
  says: the owner is set by initialize, which slot 1 shows already done
  for:
  - evidence-1
  - justification
- id: no-transfer-ownership
  selector: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  fn: transferOwnership(address)
  absent: true
  says: the code has no owner transfer function
  for:
  - evidence-1
  - justification
- id: no-1271
  selector: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the account does not answer ERC-1271
  for:
  - notes
- id: owner-eoa
  code: '0x5b81015d52eaef538b501c88807a0d1710f2f662'
  is: empty
  says: the owner key's account has no code today
  for:
  - what
  - whose
- id: owner-nonce
  nonce: '0x5b81015d52eaef538b501c88807a0d1710f2f662'
  is: 0
  says: the owner key has never sent a transaction itself; it signs user operations
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb778395485d075af3134933b7b59bd5db9426742'
  is: 296043588173963
  says: the account holds about 0.000296 ETH
  for:
  - what
  - whose
- id: ep-nonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xb778395485d075af3134933b7b59bd5db9426742'
  - 0
  is: 4
  says: the EntryPoint has counted four user operations of this account (nonce key 0)
  for:
  - evidence-2
- id: split-owner
  call: '0xb778395485d075af3134933b7b59bd5db9426742'
  fn: getSplitPay(address)(uint256)
  args:
  - '0x5b81015d52eaef538b501c88807a0d1710f2f662'
  is: 0
  says: the owner has no split-pay allowance to pull from
  for:
  - notes
- id: validate-sel
  bytecode: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r11-b7783954, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC-4337 account proxy of 0x56d3544e (unverified), in use: user operations need the owner''s
    ECDSA signature, no ERC-1271, no direct owner execute, no owner setter; only an owner-signed upgrade replaces
    the key. PQ-17 migration notice, INFORMATIONAL from HIGH, funds-locked; bytecode, candidate. Same judgment as
    contract-e13df91f-signer-upgrade-only. Refuter agrees.'
- who: "reader-11"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode validateUserOp recovers the owner, no 1271; owner's direct execute and upgradeTo revert; owner written only by initialize"
  claims: "8a1aa2a8e4540e2dbd352067d8be2cead7f4f79a50df91814cd67a097cc24220"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "d00e28b7521ddda945a01701e2a1f87a0d2bb24e9204fdf33f897a68f73ad8f2"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block. validateUserOp (EntryPoint-only) recovers the owner's ECDSA signature and compares it with the stored owner; no ERC-1271 selector, execute and executeBatch take only the EntryPoint, upgradeTo self-only, no owner setter, so the key is never recovered where the owner's code could have run first and no vouch can be set: unfixed no-vouch holds."
  claims: "59f1e7d14bd834964b337972c7b3145d6ab1f503d8f5c087f0710310df8b7f5e"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "59f1e7d14bd834964b337972c7b3145d6ab1f503d8f5c087f0710310df8b7f5e"
related: []
---

## What happens

This ERC-4337 smart account runs calls only through the EntryPoint when ECDSA recovers its stored owner key. If the owner's account takes real code, the owner cannot move the account's funds; validateUserOp runs where the owner's code cannot run first, so no vouch can be set.

## Evidence

- The account's [code](https://etherscan.io/address/0x56d3544eb3aa0b4520b2985b45f8b78317b9c747#code) compares the recovered signer with the stored owner, and has no function that replaces the owner.
- The EntryPoint has counted four user operations of this [account](https://etherscan.io/address/0xb778395485d075af3134933b7b59bd5db9426742).

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified implementation 0x56d3544e. validateUserOp is callable only by EntryPoint v0.6 (0x5ff137d4), recovers the signature with the ecrecover precompile forwarding all gas, and compares the result with the owner kept in slot 1 above the Initializable flags; a mismatch returns 1 (signature failed). execute and executeBatch require the EntryPoint as caller (revert 'account: not from EntryPoint'). The owner is written only in initialize; slot 1 shows initialized=1 and owner 0x5b81015d. upgradeTo and upgradeToAndCall require msg.sender == address(this), so an upgrade runs only from an owner-signed user operation. The owner 0x5b81015d has no code and nonce 0: a key that signs user operations. The EntryPoint's nonce for this account (key 0) is 4. The proxy holds about 0.000296 ETH and an EntryPoint deposit of about 0.0000016 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither isValidSignature selector is in the implementation (0x1626ba7e absent).
- Ruled out: a direct path for the owner: execute and executeBatch accept only the EntryPoint as caller.
- Ruled out: a setter for the owner: no transferOwnership (0xf2fde38b); slot 1's owner field is written only by initialize, already done.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: split pay: the owner's split-pay allowance is 0; other payees cannot be listed without logs.
- Ruled out: unused proxy: this address is initialized with an owner and the EntryPoint counts four user operations of it.
- Ruled out: copies: 0xe13df91f (filed card) and four other proxies added in this lane run the same implementation; they are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

