---
id: contract-bf88e907-wallets-fixed-signers
format: 2
title: Unused wallet with three fixed owners locks 0.58 ETH if two take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; two owners can first sign the funds out to another wallet.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf88e90783d1049acae742b181af3ebce0faef33'
  code: decompiled
  code_url: code/0x68609bd5ca97e83c25cb8e373e632f1c9ba3c2a3daa9981e33c0d9dda873727c.sol
  copies: 242
  family: cde8a592884a8b48d1442cb5cd9674e0
  upgradeable: 'no'
value:
  usd: 1047
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before a second owner moves its account to real code, have two owners sign a transfer of the funds to a
  wallet whose owners can change.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xbf88e90783d1049acae742b181af3ebce0faef33'
  has: 60806040526004361061003f5760003560e01c806342cde4e814610099578063a0ab9653146100c4578063aa5df9e21461039d578063affed0e014610418575b
  says: the dispatcher lists exactly four functions (threshold, execute, ownersArr, nonce); none sets owners
  for:
  - justification
  - what
- id: execsel
  selector: '0xbf88e90783d1049acae742b181af3ebce0faef33'
  fn: execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256)
  says: execute is the only paying function
  for:
  - notes
- id: executor
  bytecode: '0xbf88e90783d1049acae742b181af3ebce0faef33'
  has: 3373ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614806104d95750600073ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff16145b61
  says: execute compares msg.sender only with the executor argument (or accepts a zero executor)
  for:
  - what
- id: thrloop
  bytecode: '0xbf88e90783d1049acae742b181af3ebce0faef33'
  has: '60015481101561087157'
  says: execute loops over threshold (slot 1) signatures
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xbf88e90783d1049acae742b181af3ebce0faef33'
  has: 6020604051602081039080840390855afa15801561
  says: each signature is recovered by a STATICCALL to the precompile forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: order
  bytecode: '0xbf88e90783d1049acae742b181af3ebce0faef33'
  has: 8273ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161180156108575750600260008273ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002060009054906101000a900460ff165b61086057600080fd
  says: each recovered address must exceed the previous one and be flagged in the isOwner mapping (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: noncew
  bytecode: '0xbf88e90783d1049acae742b181af3ebce0faef33'
  has: '600160005401600081905550'
  says: execute increments the nonce in slot 0
  for:
  - notes
- id: thr
  call: '0xbf88e90783d1049acae742b181af3ebce0faef33'
  fn: threshold()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonce
  call: '0xbf88e90783d1049acae742b181af3ebce0faef33'
  fn: nonce()(uint256)
  is: 0
  says: no signed payout has ever run
  for:
  - evidence-2
  - what
- id: s3
  call: '0xbf88e90783d1049acae742b181af3ebce0faef33'
  fn: ownersArr(uint256)(address)
  args:
  - 3
  reverts: true
  says: 'there is no fourth owner: the wallet has three'
  for:
  - action
  - what
- id: no1271a
  selector: '0xbf88e90783d1049acae742b181af3ebce0faef33'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  selector: '0xbf88e90783d1049acae742b181af3ebce0faef33'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbf88e90783d1049acae742b181af3ebce0faef33'
  is: '580000000000000000'
  says: the wallet holds 0.58 ETH
  for:
  - what
  - whose
- id: s0
  call: '0xbf88e90783d1049acae742b181af3ebce0faef33'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0x219657cd8bc7afab3e4306a21fb4768c0d9e54b5'
  says: owner 0 at the block
  for:
  - action
  - whose
- id: c0
  code: '0x219657cd8bc7afab3e4306a21fb4768c0d9e54b5'
  is: empty
  says: owner 0 has no code
  for:
  - action
  - evidence-2
  - justification
- id: n0
  nonce: '0x219657cd8bc7afab3e4306a21fb4768c0d9e54b5'
  is: 0
  says: owner 0 has sent no transaction
  for:
  - evidence-2
- id: s1
  call: '0xbf88e90783d1049acae742b181af3ebce0faef33'
  fn: ownersArr(uint256)(address)
  args:
  - 1
  is: '0x229a1a7ea0f2c3389fde59f4b6ca0cf11a1f6be4'
  says: owner 1 at the block
  for:
  - action
  - whose
- id: c1
  code: '0x229a1a7ea0f2c3389fde59f4b6ca0cf11a1f6be4'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - evidence-2
  - justification
- id: n1
  nonce: '0x229a1a7ea0f2c3389fde59f4b6ca0cf11a1f6be4'
  is: 0
  says: owner 1 has sent no transaction
  for:
  - evidence-2
- id: s2
  call: '0xbf88e90783d1049acae742b181af3ebce0faef33'
  fn: ownersArr(uint256)(address)
  args:
  - 2
  is: '0x8a229863f89f0e2813c71bd78d7b588823957481'
  says: owner 2 at the block
  for:
  - action
  - whose
- id: c2
  code: '0x8a229863f89f0e2813c71bd78d7b588823957481'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - evidence-2
  - justification
- id: n2
  nonce: '0x8a229863f89f0e2813c71bd78d7b588823957481'
  is: 0
  says: owner 2 has sent no transaction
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
- who: r-bf88e907, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified SimpleMultiSig-style wallet (0.58 ETH, never paid out): 2 of 3 fixed owners must sign
    with ECDSA (threshold() = 2, ownersArr(3) reverts); the caller never counts as an owner. Locks once two owners
    take real code; owners that never sent a transaction are presumed live. Re-rated HIGH to INFORMATIONAL, PQ-17.
    Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the three owners lose; an owner, or anyone when the signed executor is zero, sends execute (code/0x68609bd5ca97e83c25cb8e373e632f1c9ba3c2a3daa9981e33c0d9dda873727c.sol:43, executor check at line 48, check executor) after calling the signing owners' wallets, which vouch for the signatures recovered with all gas and checked against isOwner (lines 60-64, checks ecrec, order); the payout goes to the signed destination (line 52)."
related: []
---

## What happens

This wallet pays out only when two of its three fixed owners sign with ECDSA; the caller never counts as an owner. It holds 0.58 ETH and has never paid out. An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code, the funds are locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xbf88e90783d1049acae742b181af3ebce0faef33#code) recovers each signature with ecrecover and requires owners in increasing order, two in all.
- [The wallet's state](https://etherscan.io/address/0xbf88e90783d1049acae742b181af3ebce0faef33): nonce zero; its three owners hold no code and have sent no transaction.

## Reviewer notes

### Mechanism

Unverified code with the SimpleMultiSig layout (nonce slot 0, threshold slot 1, isOwner mapping slot 2, ownersArr slot 3, domain separator slot 4); read from the disassembly. The dispatcher has four functions: threshold(), execute(uint8[],bytes32[],bytes32[],address,uint256,bytes,address,uint256), ownersArr(uint256), nonce(). execute requires the signature arrays to match threshold, requires the executor argument to be msg.sender or zero (a restriction on who sends, not an approval), hashes the transaction with the nonce, then for each of threshold signatures calls precompile 1 by STATICCALL with all remaining gas (retrying with a second hash form when the first recovery is not an owner) and requires the recovered address to exceed the previous one and be flagged in isOwner. It then increments the nonce, the only storage write at runtime, and calls the destination with the value and data. No function writes the owners or the threshold; there is no delegatecall or proxy slot.

### Checks

- Header facts: this address alone, at block 26,438,999; 242 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: a direct path for an owner: the only caller check compares msg.sender with the executor argument; it never replaces a signature.
- Ruled out: a way to replace owners or upgrade: the dispatcher has four functions and none sets owners or threshold; the only storage write is the nonce increment.
- Ruled out: owners already with code: all three owners are empty accounts at the block.
- Ruled out: breaks by itself (gas): the recovery forwards all remaining gas, no fixed amount.
- Ruled out: a path closed for good: the wallet has never paid out, but its owners are empty accounts, presumed live, that can still sign.
- Ruled out: the 241 other addresses running this code: this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
