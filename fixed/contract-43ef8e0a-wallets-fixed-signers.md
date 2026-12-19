---
id: contract-43ef8e0a-wallets-fixed-signers
format: 2
title: Wallet with seven fixed owners locks its ETH if five move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move their accounts to real code; three owners can first sign the funds out.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43ef8e0a13b45b948405239ceb1e08a80b57f205'
  code: decompiled
  code_url: code/0x10c8ad8a6cfa5b3a4315336a43abda1584e4021c41df767baa36848d3aec970c.sol
  copies: 6
  family: fa75bb86750f9a202be0cf847f985d75
  upgradeable: 'no'
value:
  usd: 436
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a fifth owner moves its account to real code, have three owners sign a transfer of the ETH to a wallet
  whose owners can change.
evidence_level: bytecode
checks:
- id: exec
  selector: '0x43ef8e0a13b45b948405239ceb1e08a80b57f205'
  fn: execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)
  says: execute is the wallet's spending function
  for:
  - action
- id: ecrec
  bytecode: '0x43ef8e0a13b45b948405239ceb1e08a80b57f205'
  has: 5afa1580156110da573d6000803e3d6000fd5b5050506020604051035190508273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1611801561116a575060026000
  says: each signature is recovered with all remaining gas and must exceed the last and be flagged in isOwner (slot
    2)
  for:
  - evidence-1
  - justification
  - what
- id: executor
  bytecode: '0x43ef8e0a13b45b948405239ceb1e08a80b57f205'
  has: 3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614
  says: the only caller check compares msg.sender with the executor argument
  for:
  - what
- id: store
  bytecode: '0x43ef8e0a13b45b948405239ceb1e08a80b57f205'
  has: '600160005401600081905550'
  says: execute increments the nonce in slot 0
  for:
  - justification
  - what
- id: no1271a
  selector: '0x43ef8e0a13b45b948405239ceb1e08a80b57f205'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0x43ef8e0a13b45b948405239ceb1e08a80b57f205'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: thr
  call: '0x43ef8e0a13b45b948405239ceb1e08a80b57f205'
  fn: threshold()(uint256)
  is: 3
  says: 3 owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0x43ef8e0a13b45b948405239ceb1e08a80b57f205'
  fn: nonce()(uint256)
  is: 2
  says: 2 signed executions have run
  for:
  - evidence-2
- id: len
  storage: '0x43ef8e0a13b45b948405239ceb1e08a80b57f205'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000007'
  says: the owner array holds 7 addresses
  for:
  - action
  - justification
  - what
  - whose
- id: probe
  call: '0x43ef8e0a13b45b948405239ceb1e08a80b57f205'
  data: '0xa0ab9653000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000280000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186a00000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000311111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222333333333333333333333333333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000000031111111111111111111111111111111111111111111111111111111111111111222222222222222222222222222222222222222222222222222222222222222233333333333333333333333333333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000000'
  says: a call with signatures that recover to no owner is refused, whoever sends it
  reverts_with: FAILED TO RECOVER SIGNATURES
  for:
  - evidence-1
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x43ef8e0a13b45b948405239ceb1e08a80b57f205'
  is: '241783359969361000'
  says: the wallet holds 0.2418 ETH
  for:
  - evidence-2
  - what
  - whose
- id: s0
  call: '0x43ef8e0a13b45b948405239ceb1e08a80b57f205'
  fn: isOwner(address)(bool)
  args:
  - '0x155c34f979873d0f0feec5e1a136506441cf10b7'
  is: true
  says: owner 0 is flagged as an owner
  for:
  - action
  - what
  - whose
- id: s1
  call: '0x43ef8e0a13b45b948405239ceb1e08a80b57f205'
  fn: isOwner(address)(bool)
  args:
  - '0x1d30357954869d175ec67908413074bb48817b0e'
  is: true
  says: owner 1 is flagged as an owner
  for:
  - action
  - what
  - whose
- id: s2
  call: '0x43ef8e0a13b45b948405239ceb1e08a80b57f205'
  fn: isOwner(address)(bool)
  args:
  - '0x2b13be715c06b0f898fa8a37e7ac3ddd70e299a8'
  is: true
  says: owner 2 is flagged as an owner
  for:
  - action
  - what
  - whose
- id: s3
  call: '0x43ef8e0a13b45b948405239ceb1e08a80b57f205'
  fn: isOwner(address)(bool)
  args:
  - '0x56a6894a3deb51b1eac08c885483a88b9d959334'
  is: true
  says: owner 3 is flagged as an owner
  for:
  - action
  - what
  - whose
- id: s4
  call: '0x43ef8e0a13b45b948405239ceb1e08a80b57f205'
  fn: isOwner(address)(bool)
  args:
  - '0xb77bb1589cc457b03d8812f2d67f95b4faf49556'
  is: true
  says: owner 4 is flagged as an owner
  for:
  - action
  - what
  - whose
- id: s5
  call: '0x43ef8e0a13b45b948405239ceb1e08a80b57f205'
  fn: isOwner(address)(bool)
  args:
  - '0xcce99ccf6f085414363c2288a198cfeaa14a6414'
  is: true
  says: owner 5 is flagged as an owner
  for:
  - action
  - what
  - whose
- id: s6
  call: '0x43ef8e0a13b45b948405239ceb1e08a80b57f205'
  fn: isOwner(address)(bool)
  args:
  - '0xe13af7bc73a049768617dd45d4f1ed64f1526d1b'
  is: true
  says: owner 6 is flagged as an owner
  for:
  - action
  - what
  - whose
- id: c0
  code: '0x155c34f979873d0f0feec5e1a136506441cf10b7'
  is: empty
  says: owner 0 holds no code
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: n0
  nonce: '0x155c34f979873d0f0feec5e1a136506441cf10b7'
  is: 0
  says: owner 0 has sent 0 transactions
  for:
  - evidence-2
- id: c1
  code: '0x1d30357954869d175ec67908413074bb48817b0e'
  is: empty
  says: owner 1 holds no code
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: n1
  nonce: '0x1d30357954869d175ec67908413074bb48817b0e'
  is: 0
  says: owner 1 has sent 0 transactions
  for:
  - evidence-2
- id: c2
  code: '0x2b13be715c06b0f898fa8a37e7ac3ddd70e299a8'
  is: empty
  says: owner 2 holds no code
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: n2
  nonce: '0x2b13be715c06b0f898fa8a37e7ac3ddd70e299a8'
  is: 0
  says: owner 2 has sent 0 transactions
  for:
  - evidence-2
- id: c3
  code: '0x56a6894a3deb51b1eac08c885483a88b9d959334'
  is: empty
  says: owner 3 holds no code
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: n3
  nonce: '0x56a6894a3deb51b1eac08c885483a88b9d959334'
  is: 0
  says: owner 3 has sent 0 transactions
  for:
  - evidence-2
- id: c4
  code: '0xb77bb1589cc457b03d8812f2d67f95b4faf49556'
  is: empty
  says: owner 4 holds no code
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: n4
  nonce: '0xb77bb1589cc457b03d8812f2d67f95b4faf49556'
  is: 0
  says: owner 4 has sent 0 transactions
  for:
  - evidence-2
- id: c5
  code: '0xcce99ccf6f085414363c2288a198cfeaa14a6414'
  is: empty
  says: owner 5 holds no code
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: n5
  nonce: '0xcce99ccf6f085414363c2288a198cfeaa14a6414'
  is: 0
  says: owner 5 has sent 0 transactions
  for:
  - evidence-2
- id: c6
  code: '0xe13af7bc73a049768617dd45d4f1ed64f1526d1b'
  is: empty
  says: owner 6 holds no code
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: n6
  nonce: '0xe13af7bc73a049768617dd45d4f1ed64f1526d1b'
  is: 0
  says: owner 6 has sent 0 transactions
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
- who: r-43ef8e0a, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified wallet (0.2418 ETH): 3 of 7 fixed owners must sign with ECDSA; anyone may submit (the
    caller is checked only against the signed executor); the nonce is the only storage written; no ERC-1271. Locks
    once five owners take real code. Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the fixed owners lose; anyone (or the signed executor) sends execute (code/0x10c8ad8a6cfa5b3a4315336a43abda1584e4021c41df767baa36848d3aec970c.sol:69, executor check :84, card check executor), so a migrated owner sends it and its wallet vouches first (ecrecover :105, card check ecrec); the payout (:90, printed as .transfer) is CALL 0x13bc with gas from the signed arguments to the signed destination, no 0x08fc stipend; the contract-only check (:89, 0x1266) applies only when data is non-empty."
related: []
---

## What happens

This wallet pays out only when three of its seven fixed owners sign with ECDSA; anyone may submit, and the caller never counts as an owner. An owner whose account takes real code can no longer sign; an EIP-7702 delegation still works. Once five owners take real code, the 0.2418 ETH is locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0x43ef8e0a13b45b948405239ceb1e08a80b57f205#code) recovers each signature with ecrecover and requires owners in increasing order, three in all.
- [The wallet](https://etherscan.io/address/0x43ef8e0a13b45b948405239ceb1e08a80b57f205) holds 0.2418 ETH after 2 signed executions; none of its seven owners holds code.

## Reviewer notes

### Mechanism

Unverified code with the SimpleMultiSig layout (nonce slot 0, threshold slot 1, isOwner mapping slot 2, owner array slot 3, EIP-712 domain separator slot 4), read from the disassembly and the decompiler. Besides constant getters for its revert strings it exposes isOwner, DOMAIN_SEPARATOR, threshold, getOwners, nonce and execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256). execute checks the signature array lengths against threshold, requires the executor argument to be msg.sender or zero (who may send, not an approval), hashes the typed transaction with the nonce, calls precompile 1 with all remaining gas (GAS STATICCALL) for each signature and requires each recovered address to exceed the previous one and be flagged in isOwner, then increments the nonce and calls the destination. The nonce increment is the only storage write in the runtime code, so owners and threshold are fixed. At the block: threshold 3, seven owners (slot 3 = 7; isOwner true for each), all empty accounts with nonce 0; nonce 2; 0.2418 ETH. Under EIP-8151 an owner with real code recovers to nothing and fails the isOwner test; with five such owners only two can sign and the ETH is stuck.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code; recovered addresses are only compared with isOwner.
- Ruled out: a direct path for an owner: the only caller check compares msg.sender with the executor argument; signatures are always required (a call with three non-owner signatures reverts FAILED TO RECOVER SIGNATURES).
- Ruled out: a way to replace owners or threshold: the only storage write in the runtime is the nonce increment; no delegatecall or selfdestruct opcode.
- Ruled out: owners already with code: all seven owners are empty accounts at the block.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas, no fixed amount; no replay is listed for this address.
- Ruled out: that this card speaks for every copy: the other addresses running this code have their own owners and balances.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
