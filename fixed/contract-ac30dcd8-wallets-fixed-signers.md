---
id: contract-ac30dcd8-wallets-fixed-signers
format: 2
title: 2-of-3 wallet with fixed owners locks its ETH if two move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; two owners can first sign the funds out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac30dcd8a68b00dd84d26940a070024b00b3cc1a'
  code: decompiled
  code_url: code/0xbd6166e0cd2ee396b397ab25b798403773d0d1c639855945c1f2140dc1ece724.sol
  copies: 38
  family: c272500a72d1ae02a081fdfc636e0b2a
  upgradeable: 'no'
value:
  usd: 384
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner moves its account to real code, have two owners sign a transfer of the ETH to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: exec
  selector: '0xac30dcd8a68b00dd84d26940a070024b00b3cc1a'
  fn: execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)
  says: execute is the wallet's spending function
  for:
  - action
- id: ecrec
  bytecode: '0xac30dcd8a68b00dd84d26940a070024b00b3cc1a'
  has: 5afa1580156106cb573d6000803e3d6000fd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1611801561075b575060026000
  says: each signature is recovered with all remaining gas and must exceed the last and be flagged in isOwner (slot
    2)
  for:
  - evidence-1
  - justification
  - what
- id: executor
  bytecode: '0xac30dcd8a68b00dd84d26940a070024b00b3cc1a'
  has: 3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614
  says: the only caller check compares msg.sender with the executor argument
  for:
  - what
- id: store
  bytecode: '0xac30dcd8a68b00dd84d26940a070024b00b3cc1a'
  has: '600160005401600081905550'
  says: execute increments the nonce in slot 0
  for:
  - justification
  - what
- id: no1271a
  selector: '0xac30dcd8a68b00dd84d26940a070024b00b3cc1a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xac30dcd8a68b00dd84d26940a070024b00b3cc1a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: thr
  call: '0xac30dcd8a68b00dd84d26940a070024b00b3cc1a'
  fn: threshold()(uint256)
  is: 2
  says: 2 owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0xac30dcd8a68b00dd84d26940a070024b00b3cc1a'
  fn: nonce()(uint256)
  is: 4
  says: 4 signed executions have run
  for:
  - evidence-2
- id: len
  storage: '0xac30dcd8a68b00dd84d26940a070024b00b3cc1a'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the owner array holds 3 addresses
  for:
  - action
  - justification
  - what
  - whose
- id: probe
  call: '0xac30dcd8a68b00dd84d26940a070024b00b3cc1a'
  data: '0xa0ab96530000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000002111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000002111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000000'
  says: a call with signatures that recover to no owner is refused, whoever sends it
  reverts: true
  for:
  - evidence-1
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xac30dcd8a68b00dd84d26940a070024b00b3cc1a'
  is: '212900000000000000'
  says: the wallet holds 0.2129 ETH
  for:
  - evidence-2
  - what
  - whose
- id: s0
  call: '0xac30dcd8a68b00dd84d26940a070024b00b3cc1a'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0x1951a09eafd91f32534692532bb6332512d59bc5'
  says: owner 0 at the block
  for:
  - action
  - what
  - whose
- id: s1
  call: '0xac30dcd8a68b00dd84d26940a070024b00b3cc1a'
  fn: ownersArr(uint256)(address)
  args:
  - 1
  is: '0x3a563346d1ac485a3ec065f6b08504cc59c7cef0'
  says: owner 1 at the block
  for:
  - action
  - what
  - whose
- id: s2
  call: '0xac30dcd8a68b00dd84d26940a070024b00b3cc1a'
  fn: ownersArr(uint256)(address)
  args:
  - 2
  is: '0xb55f7af6e2e85d9515d6455d5e02b5290dd2c67c'
  says: owner 2 at the block
  for:
  - action
  - what
  - whose
- id: s3
  call: '0xac30dcd8a68b00dd84d26940a070024b00b3cc1a'
  fn: ownersArr(uint256)(address)
  args:
  - 3
  reverts: true
  says: there is no fourth owner
  for:
  - action
  - what
  - whose
- id: dispatch
  bytecode: '0xac30dcd8a68b00dd84d26940a070024b00b3cc1a'
  has: 60806040526004361061003f5760003560e01c806342cde4e814610099578063a0ab9653146100c4578063aa5df9e21461039d578063affed0e014610418575b
  says: the dispatcher lists exactly four functions (threshold, execute, ownersArr, nonce); none sets owners
  for:
  - justification
  - what
- id: c0
  code: '0x1951a09eafd91f32534692532bb6332512d59bc5'
  is: empty
  says: owner 0 holds no code
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: n0
  nonce: '0x1951a09eafd91f32534692532bb6332512d59bc5'
  is: 0
  says: owner 0 has sent 0 transactions
  for:
  - evidence-2
- id: c1
  code: '0x3a563346d1ac485a3ec065f6b08504cc59c7cef0'
  is: empty
  says: owner 1 holds no code
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: n1
  nonce: '0x3a563346d1ac485a3ec065f6b08504cc59c7cef0'
  is: 0
  says: owner 1 has sent 0 transactions
  for:
  - evidence-2
- id: c2
  code: '0xb55f7af6e2e85d9515d6455d5e02b5290dd2c67c'
  is: empty
  says: owner 2 holds no code
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: n2
  nonce: '0xb55f7af6e2e85d9515d6455d5e02b5290dd2c67c'
  is: 466
  says: owner 2 has sent 466 transactions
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
- who: r-ac30dcd8, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified SimpleMultiSig-style wallet (0.2129 ETH): 2 of 3 fixed owners must sign; the dispatcher
    is threshold, execute, ownersArr and nonce, no setter, no ERC-1271. Locks once two owners take real code. Re-rated
    HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the fixed owners lose; anyone (or the signed executor) sends execute (code/0xbd6166e0cd2ee396b397ab25b798403773d0d1c639855945c1f2140dc1ece724.sol:43, executor check :48, card check executor), so a migrated owner sends it and its wallet vouches first (ecrecover :58, owner check :61); the payout (:52, printed as .transfer) is CALL 0x794 with the signed gasLimit, value and destination, no 0x08fc stipend in the code."
related: []
---

## What happens

This wallet pays out only when two of its three fixed owners sign with ECDSA; anyone may submit, and the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once two owners take real code, the 0.2129 ETH is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xac30dcd8a68b00dd84d26940a070024b00b3cc1a#code) recovers each signature with ecrecover and requires owners in increasing order, two in all.
- [The wallet](https://etherscan.io/address/0xac30dcd8a68b00dd84d26940a070024b00b3cc1a) holds 0.2129 ETH after 4 signed executions; none of its three owners holds code.

## Reviewer notes

### Mechanism

Unverified code with the SimpleMultiSig layout (nonce slot 0, threshold slot 1, isOwner mapping slot 2, ownersArr slot 3, EIP-712 domain separator slot 4), read from the disassembly and the decompiler. The dispatcher has four functions: threshold(), execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256), ownersArr(uint256), nonce(); a plain transfer only logs a deposit. execute checks the signature array lengths against threshold, requires the executor argument to be msg.sender or zero (who may send, not an approval), hashes the typed transaction with the nonce, calls precompile 1 with all remaining gas (GAS STATICCALL) for each signature and requires each recovered address to exceed the previous one and be flagged in isOwner, then increments the nonce and calls the destination. The nonce increment is the only storage write in the runtime code, so owners and threshold are fixed. At the block: threshold 2, three owners (slot 3 = 3; ownersArr(3) reverts), all empty accounts (nonces 0, 0, 466); nonce 4; 0.2129 ETH. Under EIP-8151 an owner with real code recovers to nothing and fails the isOwner test; with two such owners only one can sign and the ETH is stuck.

### Checks

- Header facts: this address alone, at block 26,438,999; 38 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code; recovered addresses are only compared with isOwner.
- Ruled out: a direct path for an owner: the only caller check compares msg.sender with the executor argument; signatures are always required (a call with two non-owner signatures reverts).
- Ruled out: a way to replace owners or threshold: the dispatcher has four functions and none sets owners; the only storage write is the nonce increment; no delegatecall or selfdestruct opcode.
- Ruled out: owners already with code: all three owners are empty accounts at the block.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas, no fixed amount; no replay is listed for this address.
- Ruled out: that this card speaks for every copy: the other addresses running this code have their own owners and balances.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
