---
id: contract-7c8fa94d-signer-upgrade-only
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
  address: '0x7c8fa94d90e6f586585ed3f2029b955d1c062e44'
  code: bytecode
  code_url: https://etherscan.io/address/0x7c8fa94d90e6f586585ed3f2029b955d1c062e44#code
  proxy_of: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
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
  storage: '0x7c8fa94d90e6f586585ed3f2029b955d1c062e44'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000056d3544eb3aa0b4520b2985b45f8b78317b9c747'
  says: the address is an EIP-1967 proxy to implementation 0x56d3544e
  for:
  - notes
- id: owner
  storage: '0x7c8fa94d90e6f586585ed3f2029b955d1c062e44'
  slot: '0x1'
  is: '0x00000000000000000000f7fbc0ac6f7ad2866bfe98a284d0ab77e9bb82bd0001'
  says: slot 1 holds the owner 0xf7fbc0ac above the initialized flag (1)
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
- id: no-1271
  selector: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the account does not answer ERC-1271
  for:
  - notes
- id: owner-eoa
  code: '0xf7fbc0ac6f7ad2866bfe98a284d0ab77e9bb82bd'
  is: empty
  says: the owner key's account has no code today
  for:
  - what
  - whose
- id: owner-nonce
  nonce: '0xf7fbc0ac6f7ad2866bfe98a284d0ab77e9bb82bd'
  is: 0
  says: the owner key has never sent a transaction itself; it signs user operations
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7c8fa94d90e6f586585ed3f2029b955d1c062e44'
  is: 255706190363374
  says: the account holds about 0.000256 ETH
  for:
  - what
  - whose
- id: ep-nonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x7c8fa94d90e6f586585ed3f2029b955d1c062e44'
  - 0
  is: 2
  says: the EntryPoint has run two user operations of this account
  for:
  - evidence-2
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
- who: r11-7c8fa94d, the row's refuter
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
  claims: "8a4803407c0da624306f06823dc42aa4c3f3d9154a8b90691173c2e6a30ece78"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "eac5771c15d0ce80c08f8637a16bfdcfcd5b43d46870000fb9216b8b0abad6ac"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block. validateUserOp (EntryPoint-only) recovers the owner's ECDSA signature and compares it with the stored owner; no ERC-1271 selector, execute is EntryPoint-only, upgradeTo self-only, no owner setter, so the key is never recovered where the owner's code could have run first and no vouch can be set: unfixed no-vouch holds."
  claims: "fe78029df17b1e6bf1a9ce26c78f7d9d36d4fd0fe6cff9f72d1ce5dea5735e08"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "fe78029df17b1e6bf1a9ce26c78f7d9d36d4fd0fe6cff9f72d1ce5dea5735e08"
related: []
---

## What happens

This ERC-4337 smart account runs calls only through the EntryPoint when ECDSA recovers its stored owner key. If the owner's account takes real code, the owner cannot move the account's funds; validateUserOp runs where the owner's code cannot run first, so no vouch can be set.

## Evidence

- The account's [code](https://etherscan.io/address/0x56d3544eb3aa0b4520b2985b45f8b78317b9c747#code) compares the recovered signer with the stored owner, and has no function that replaces the owner.
- The EntryPoint's [records](https://etherscan.io/address/0x7c8fa94d90e6f586585ed3f2029b955d1c062e44) show two user operations of this account already run.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (verified as a plain ERC1967Proxy) to unverified implementation 0x56d3544e, the same code as a filed card on 0xe13df91f. validateUserOp (0x3a871cdd) is callable only by EntryPoint v0.6 (0x5ff137d4), recovers the signature with the ecrecover precompile forwarding all gas, and compares the result with the owner kept in slot 1 above the Initializable flag; a mismatch returns signature failure. execute and executeBatch require the EntryPoint as caller. The owner is written only in initialize; slot 1 shows initialized=1 and owner 0xf7fbc0ac. upgradeTo and upgradeToAndCall require msg.sender == address(this), so an upgrade runs only from an owner-signed user operation. The owner 0xf7fbc0ac has no code and nonce 0: a key that signs user operations. The EntryPoint's nonce for this account (key 0) is 2 and it holds a deposit of about 0.0000082 ETH there; the proxy itself holds about 0.000256 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature(bytes32,bytes) is not in the implementation.
- Ruled out: a direct path for the owner: execute and executeBatch accept only the EntryPoint as caller; the owner key has sent no transaction itself (nonce 0).
- Ruled out: a setter for the owner: no transferOwnership (0xf2fde38b); the owner field of slot 1 is written only in initialize, already done.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: unused proxy: this address is initialized with an owner, holds ETH and its EntryPoint nonce is 2.
- Ruled out: the proxy's verified name HashnoteWhitelistManagerProxy is the generic ERC1967Proxy under another name; no check ties this account to Hashnote, so no project is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

