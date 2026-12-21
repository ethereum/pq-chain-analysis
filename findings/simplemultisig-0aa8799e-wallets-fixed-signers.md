---
id: simplemultisig-0aa8799e-wallets-fixed-signers
format: 2
title: Wallet sent only by a fixed executor locks once two owners take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a fixed executor that is not an owner sends execute, so the owners cannot vouch in it; nothing
  replaces them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  name: SimpleMultisig
  code: verified
  code_url: https://etherscan.io/address/0x0aa8799e517c6f95771ae455f8bfed41b0146567#code
  copies: 2
  family: 1962edbaa1555910e20f3a308bd9b75b
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Before a second owner moves to real code, have two owners sign and the executor send funds to a wallet whose
  owners can change.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  file: contracts/SimpleMultisig.sol
  line: 50
  has: address recovered = ecrecover(txHash, sigV[i], sigR[i], sigS[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: loop
  source: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  file: contracts/SimpleMultisig.sol
  lines:
  - 49
  - 52
  has: require(recovered > lastAdd && isOwner[recovered], "Invalid signature");
  says: threshold recovered addresses must be distinct owners in increasing order
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  file: contracts/SimpleMultisig.sol
  line: 57
  has: destination.call{value:value}(data);
  says: execute is the call that moves funds out
  for:
  - what
- id: onlyexec
  source: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  file: contracts/SimpleMultisig.sol
  lines:
  - 16
  - 18
  has: require(msg.sender == executor);
  says: only the executor may send execute
  for:
  - justification
  - action
  - what
- id: ctor
  source: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  file: contracts/SimpleMultisig.sol
  lines:
  - 22
  - 35
  has: executor = msg.sender;
  says: the constructor sets owners, threshold and executor
  for:
  - justification
  - what
- id: thr
  call: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  fn: threshold()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nown
  call: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  fn: nOwners()(uint256)
  is: 3
  says: the wallet has three owners
  for:
  - what
- id: o0
  call: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0x0f6ab7482762c5de53ae09764c858adab025ac8c'
  says: owner 0
  for:
  - action
  - what
- id: o1
  call: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  fn: ownersArr(uint256)(address)
  args:
  - 1
  is: '0x141ee13cd17188d55878207c0815eed575fe31b4'
  says: owner 1
  for:
  - action
  - what
- id: o2
  call: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  fn: ownersArr(uint256)(address)
  args:
  - 2
  is: '0x20c31ba0e7b080794798e49433cbd6e624468491'
  says: owner 2
  for:
  - action
  - what
- id: o3
  call: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  fn: ownersArr(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth owner
  for:
  - action
  - what
- id: exec
  call: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  fn: executor()(address)
  is: '0x9a26f4d07d4d86fd9f6a86255ce5f0941d87767e'
  says: the executor at the block
  for:
  - action
  - what
- id: exnotown
  call: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  fn: isOwner(address)(bool)
  args:
  - '0x9a26f4d07d4d86fd9f6a86255ce5f0941d87767e'
  is: false
  says: the executor is not an owner
  for:
  - justification
  - what
- id: ce
  code: '0x9a26f4d07d4d86fd9f6a86255ce5f0941d87767e'
  is: empty
  says: the executor has no code
  for:
  - action
- id: c0
  code: '0x0f6ab7482762c5de53ae09764c858adab025ac8c'
  is: empty
  says: owner 0 has no code
  for:
  - action
  - evidence-2
  - justification
- id: c1
  code: '0x141ee13cd17188d55878207c0815eed575fe31b4'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - evidence-2
  - justification
- id: c2
  code: '0x20c31ba0e7b080794798e49433cbd6e624468491'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - evidence-2
  - justification
- id: tx
  tx: '0xb48e923865946b65c170025a1b5ac9d961b3a2978c8b750854bc4256ec6bd4be'
  to: '0x0aa8799e517c6f95771ae455f8bfed41b0146567'
  ok: true
  says: a signed execute on this wallet succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-0aa8799e, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Verified SimpleMultisig: 2 of 3 fixed owners (no code) sign with ECDSA; the executor gate is
    separate from the signature check; no setter. Locks once two owners take real code. Re-rated HIGH to INFORMATIONAL,
    PQ-17. Refuter agreed with no objection.'
related: []
---

## What happens

This wallet runs a call only when two of its three fixed owners sign with ECDSA and its fixed executor, which is not an owner, sends it. The owners cannot send it to vouch first, and nothing replaces owners or executor: once two owners' accounts take real code, nothing can leave the wallet.

## Evidence

- [execute](https://etherscan.io/address/0x0aa8799e517c6f95771ae455f8bfed41b0146567#code) recovers each signature with ecrecover and requires threshold owners in increasing order.
- [A signed execute](https://etherscan.io/tx/0xb48e923865946b65c170025a1b5ac9d961b3a2978c8b750854bc4256ec6bd4be) succeeded; its three owners hold no code.

## Reviewer notes

### Mechanism

execute (SimpleMultisig.sol lines 38-59) is onlyExecutor (line 17: msg.sender must equal the stored executor, set to the deployer in the constructor, line 34). It hashes the call with ERC-191, then for threshold signatures (2 at the block) calls ecrecover (line 50) and requires each recovered address to exceed the previous one and be flagged in isOwner (line 51), then checks the nonce window and calls the destination with the value (line 57). The constructor (lines 22-35) is the only writer of owners, threshold and executor; no other function sets them and there is no delegatecall or upgrade. ownersArr holds three owners (index 3 reverts); the executor is not one of them.

### Checks

- Amended EIP-8151: execute is onlyExecutor (lines 16-18), the executor 0x9a26...767e is not an owner (isOwner false),
  and only the constructor writes it (lines 22-35), so the owners never send the transaction that recovers their keys
  and cannot vouch in it. Under the lead's ruling on #3445 (2026-12-19), a fixed executor that is not the owners' key
  and that the owners cannot replace is unfixed: third-party.
- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a direct path for an owner: the only sender check is onlyExecutor (line 17), which never replaces a signature; the executor is not an owner.
- Ruled out: an ERC-1271 path for an owner with code: execute uses ecrecover only (lines 49-53).
- Ruled out: a way to replace owners, threshold or executor: only the constructor writes them (lines 22-35); the contract has no setter and no delegatecall.
- Ruled out: owners already with code: all three owners are empty accounts at the block.
- Ruled out: a fixed gas amount: ecrecover is the Solidity built-in, which forwards all remaining gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: #3445: kept with unfixed: third-party; only the fixed executor, not an owner, sends execute.
