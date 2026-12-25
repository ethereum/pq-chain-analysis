---
id: contract-e13df91f-signer-upgrade-only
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
  address: '0xe13df91f2fbb339e362fbcc7937d88e94ea01f0d'
  label: 'deployed by Biconomy: ERC-4337 Bundler 14'
  code: bytecode
  code_url: https://etherscan.io/address/0xe13df91f2fbb339e362fbcc7937d88e94ea01f0d#code
  proxy_of: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  copies: 6
  family: 36adfc7b346cefdf6f8c3686127956d9
  upgradeable: 'yes'
value:
  usd: 16
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-vouch
action: Upgrade the account to code that accepts a new owner, or move its funds out, before the owner key's account
  takes real code.
evidence_level: bytecode
checks:
- id: proxy
  storage: '0xe13df91f2fbb339e362fbcc7937d88e94ea01f0d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000056d3544eb3aa0b4520b2985b45f8b78317b9c747'
  says: the address is an EIP-1967 proxy to implementation 0x56d3544e
  for:
  - notes
- id: owner
  storage: '0xe13df91f2fbb339e362fbcc7937d88e94ea01f0d'
  slot: '0x1'
  is: '0x00000000000000000000284d10f3004d736bc068cc76e2c24d7b093669c90001'
  says: slot 1 holds the owner 0x284d10f3 above the initialized flag (1)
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
- id: ep-msg
  bytecode: '0x56d3544eb3aa0b4520b2985b45f8b78317b9c747'
  has: 6163636f756e743a206e6f742066726f6d20456e747279506f696e74
  says: 'the revert text ''account: not from EntryPoint'' is in the code'
  for:
  - notes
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
  code: '0x284d10f3004d736bc068cc76e2c24d7b093669c9'
  is: empty
  says: the owner key's account has no code today
  for:
  - what
  - whose
- id: owner-nonce
  nonce: '0x284d10f3004d736bc068cc76e2c24d7b093669c9'
  is: 0
  says: the owner key has never sent a transaction itself; it signs user operations
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe13df91f2fbb339e362fbcc7937d88e94ea01f0d'
  is: 9081028287143477
  says: the account holds about 0.00908 ETH
  for:
  - what
  - whose
- id: split-owner
  call: '0xe13df91f2fbb339e362fbcc7937d88e94ea01f0d'
  fn: getSplitPay(address)(uint256)
  args:
  - '0x284d10f3004d736bc068cc76e2c24d7b093669c9'
  is: 0
  says: the owner has no split-pay allowance to pull from
  for:
  - notes
- id: tx
  tx: '0x9a01f0eb608c61f0984c0447bbb1b2d7eb95a9af51fe4b95c919853e1d22733a'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: the transaction of 13 January 2026 went to the EntryPoint and succeeded
  for:
  - evidence-2
- id: userop
  logs: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - null
  - '0x000000000000000000000000e13df91f2fbb339e362fbcc7937d88e94ea01f0d'
  from: 24227788
  to: 24227788
  count: 1
  says: the EntryPoint logged one successful user operation (nonce 10) of this account in block 24,227,788
  has: 000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000001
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
reviews:
- who: r-e13df91f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-2: the linked transaction is from 28 December 2025, not January 2026, and is not the
    last known operation; the card should link tx 0x9a01f0eb608c61f0984c0447bbb1b2d7eb95a9af51fe4b95c919853e1d22733a
    (block 24,227,788, 13 January 2026), the account''s last known successful user operation (the card was edited
    after this answer)'
- who: reader-11, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: In-use ERC-4337 account, proxy of unverified 0x56d3544e: a user operation counts only if its
    signature recovers the stored owner 0x284d10f3 (no code), and only an upgrade that owner signs can replace it;
    calls come only through the EntryPoint. Migration notice PQ-17 INFORMATIONAL, re-rated from HIGH. The refuter
    objected that evidence-2 linked a December 2025 operation; the author now links the successful 13 January 2026
    operation (tx 0x9a01f0eb…, block 24,227,788) with a tx check, drops the word ''last'', and resubmitted. Bytecode
    evidence, so the card stays a candidate.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: the EIP-1967 slot names 0x56d3544e; the code compares ecrecover (all gas) with the owner in slot 1, calls come only from EntryPoint v0.6, it has no owner transfer or ERC-1271, upgrade needs the account itself; the owner has no code; the Jan 2026 user operation succeeded. No other card covers this address."
  claims: "dec638fb4352aa8891eb624ba66ebb86ed39c7c9f3e9706db96236ee3a9b54ba"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "d0525500a09b264b63a1fd4e3c49651792f2b97517c72c9c283567847f3e52cb"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block. validateUserOp (EntryPoint-only caller) recovers the owner's ECDSA signature and compares it with the stored owner; no ERC-1271 selector, execute is EntryPoint-only and the owner has no setter or direct call path, so the key is never recovered where the owner's code could have run first and no vouch can be set: unfixed no-vouch holds."
  claims: "34e1f958679b881e798871330d66ac6bc2f4e6667c30f99bb5e63f75204e6667"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "34e1f958679b881e798871330d66ac6bc2f4e6667c30f99bb5e63f75204e6667"
related: []
---

## What happens

This ERC-4337 smart account runs calls only through the EntryPoint when ECDSA recovers its stored owner key. If the owner's account takes real code, the owner cannot move the account's funds; validateUserOp runs where the owner's code cannot run first, so no vouch can be set.

## Evidence

- The account's [code](https://etherscan.io/address/0x56d3544eb3aa0b4520b2985b45f8b78317b9c747#code) compares the recovered signer with the stored owner, and has no function that replaces the owner.
- A user [operation](https://etherscan.io/tx/0x9a01f0eb608c61f0984c0447bbb1b2d7eb95a9af51fe4b95c919853e1d22733a) of this account succeeded through the EntryPoint on 13 January 2026.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified implementation 0x56d3544e (version 4). validateUserOp (0x3a871cdd) is callable only by EntryPoint v0.6 (0x5ff137d4), recovers the signature with the ecrecover precompile forwarding all gas (offset 0x20f9-0x2110), and compares the result with the owner kept in slot 1 above the Initializable flags (offset 0x17a9-0x17cc); a mismatch returns 1 (signature failed). execute and executeBatch require the EntryPoint as caller (revert 'account: not from EntryPoint'). The owner is written only in initialize, guarded by Initializable; slot 1 shows initialized=1. upgradeTo and upgradeToAndCall require msg.sender == address(this), so an upgrade runs only from an owner-signed user operation. The owner 0x284d10f3 is an account with no code and nonce 0: a key that signs user operations. The proxy holds about 0.00908 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation.
- Ruled out: a direct path for the owner: execute and executeBatch accept only the EntryPoint as caller; no owner-call branch is in the code.
- Ruled out: a setter for the owner: no transferOwnership (0xf2fde38b); the only write of slot 1's owner field is in initialize, already done.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: split-pay payees that the account itself approved (acceptSplitPay, slot 6) can pull ETH up to their allowance; the owner's own allowance is 0, and other payees cannot be listed without traces.
- Ruled out: unused implementation: this address is the proxy, initialized with an owner, and ran a successful user operation (nonce 10) on 13 January 2026, block 24,227,788; 5 other addresses run the same implementation code and are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

