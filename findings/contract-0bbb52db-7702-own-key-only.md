---
id: contract-0bbb52db-7702-own-key-only
format: 2
title: Smart-account logic's funds lock if the account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x0bbb52dba8e31e194d955d2fb292f171c2a95733"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0bbb52dba8e31e194d955d2fb292f171c2a95733#code
  proxy_of:
  copies: 23
  family: '0x9fcb6d93a1f4d1a4d201fe0a1d4a32f9c528d9f92042aa810c869663b0e856bf'
  upgradeable:
  admin:
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x0bbb52dba8e31e194d955d2fb292f171c2a95733'
  is: delegation
  target: '0xa0f98bdc784f37dc5a3fe1ff218d3bcb118f2e4c'
  says: the account's code is an EIP-7702 delegation to the logic at 0xa0f98bdc
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x0bbb52dba8e31e194d955d2fb292f171c2a95733'
  is: 1
  says: 'the account''s transaction nonce is 1: an EOA key holder has signed for it'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0bbb52dba8e31e194d955d2fb292f171c2a95733'
  is: '2000000000000000'
  says: the account holds 0.002 ETH
  for:
  - evidence-3
- id: sel1271
  selector: '0xa0f98bdc784f37dc5a3fe1ff218d3bcb118f2e4c'
  fn: isValidSignature(bytes32,bytes)
  says: the logic has the ERC-1271 isValidSignature function
  for:
  - evidence-1
  - what
- id: entrypoint
  bytecode: '0xa0f98bdc784f37dc5a3fe1ff218d3bcb118f2e4c'
  has: 7f0000000000000000000000004337084d9e255ff0702461cf8895ce9e3b5ff10873ffffffffffffffffffffffffffffffffffffffff1633
  says: the EntryPoint v0.8 address pushed and masked next to CALLER, the caller check of the user operation path
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0xa0f98bdc784f37dc5a3fe1ff218d3bcb118f2e4c'
  has: 6020604051035173ffffffffffffffffffffffffffffffffffffffff163073ffffffffffffffffffffffffffffffffffffffff1614
  says: the ecrecover result loaded from memory, masked, and compared by EQ with ADDRESS, the address the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: entry
  bytecode: '0xa0f98bdc784f37dc5a3fe1ff218d3bcb118f2e4c'
  has: 80639265bb9d1461019457
  says: the dispatch of the logic's call entry 0x9265bb9d
  for:
  - evidence-2
  - what
- id: router
  bytecode: '0xa0f98bdc784f37dc5a3fe1ff218d3bcb118f2e4c'
  has: 7f00000000000000000000000068e8643dd25dad80392300e8a14f527e2b8ae53b73ffffffffffffffffffffffffffffffffffffffff16630db39b9389
  says: the fixed router 0x68e8643d pushed with selector 0x0db39b93, the call the entry makes before its batch
  for:
  - evidence-2
  - what
- id: cosign
  bytecode: '0x68e8643dd25dad80392300e8a14f527e2b8ae53b'
  has: 61042760015f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff16828989610b80565b61043333828787610b8056
  says: the router runs its signature check (0x0b80) once for the signer in slot 1 and once for CALLER
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: rtcode
  code: '0x68e8643dd25dad80392300e8a14f527e2b8ae53b'
  is: contract
  bytes: 8900
  says: the router's code at the block is 8,900 bytes, the same as read
  for:
  - notes
- id: rtsigner
  call: '0x68e8643dd25dad80392300e8a14f527e2b8ae53b'
  fn: signer()(address)
  is: '0x0743e2e052600e3d1654ccf62eb0286a3d56d658'
  says: the router's stored signer at the block is 0x0743e2e052600e3d1654ccf62eb0286a3d56d658
  for:
  - notes
- id: rtowner
  call: '0x68e8643dd25dad80392300e8a14f527e2b8ae53b'
  fn: owner()(address)
  is: '0x1d2440612571006cfae090a9c8198a4a4e9b0a61'
  says: the router's owner at the block is 0x1d2440612571006cfae090a9c8198a4a4e9b0a61
  for:
  - notes
- id: rtoperator
  call: '0x68e8643dd25dad80392300e8a14f527e2b8ae53b'
  fn: operator()(address)
  is: '0x1d2440612571006cfae090a9c8198a4a4e9b0a61'
  says: the router's operator at the block is the same address as its owner
  for:
  - notes
- id: rtpaused
  call: '0x68e8643dd25dad80392300e8a14f527e2b8ae53b'
  fn: paused()(bool)
  is: false
  says: the router is not paused at the block
  for:
  - notes
- id: rtsig
  bytecode: '0x68e8643dd25dad80392300e8a14f527e2b8ae53b'
  has: '61042760015f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff16828989610b8056'
  says: the router's batch entry loads its stored signer (slot 1) and calls its signature check 0xb80 with it (pc 0x3fb-0x426)
  for:
  - notes
- id: rtcaller
  bytecode: '0x68e8643dd25dad80392300e8a14f527e2b8ae53b'
  has: '61043333828787610b8056'
  says: the router then calls the same check with CALLER (the account) (pc 0x428-0x432)
  for:
  - evidence-2
  - what
  - notes
- id: rtown
  bytecode: '0x68e8643dd25dad80392300e8a14f527e2b8ae53b'
  has: '610e5a610d20565b73ffffffffffffffffffffffffffffffffffffffff16610e7861078a565b73ffffffffffffffffffffffffffffffffffffffff1614610ed757'
  says: the router's owner-only functions check CALLER against owner (slot 0), else revert 0x118cdaa7 (pc 0xe53-0xe93)
  for:
  - notes
- id: rtop
  bytecode: '0x68e8643dd25dad80392300e8a14f527e2b8ae53b'
  has: '60035f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166104ff610d20565b73ffffffffffffffffffffffffffffffffffffffff161461054c57'
  says: rescueETH checks CALLER against operator (slot 3), else reverts 0xd0769d8e (pc 0x4c0-0x51a)
  for:
  - notes
- id: rtsweep
  bytecode: '0x68e8643dd25dad80392300e8a14f527e2b8ae53b'
  has: '61057760025f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1647610d27565b'
  says: rescueETH sends the router's own ETH (SELFBALANCE) to the address in slot 2 (pc 0x54d-0x577)
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-ef70-759a-9b5e-e504d578ee1a, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the logic compares the recovery with ADDRESS (pc 0x701-0x735) and the router checks one signature against its signer and one against CALLER; its operator only pauses and sweeps its own funds"
  claims: "78bdc09d15c5be5edac17d5ea8804d16c932652bf840a2fa424efa854f0f8969"
related: []
---

## What happens

This account runs unverified account logic through an EIP-7702 delegation, which keeps working. It accepts a user operation or signature only when it recovers the account itself, and its call path needs the account's signature too. As real code it could neither sign nor send, so what it holds locks.

## Evidence

- The [logic's code](https://etherscan.io/address/0xa0f98bdc784f37dc5a3fe1ff218d3bcb118f2e4c#code) accepts a user operation or an ERC-1271 signature only when it recovers the account itself.
- Its [call path](https://etherscan.io/address/0xa0f98bdc784f37dc5a3fe1ff218d3bcb118f2e4c#code) runs a batch only after a fixed router checks the account's own signature, beside the router's signer.
- The [account](https://etherscan.io/address/0x0bbb52dba8e31e194d955d2fb292f171c2a95733) delegates to this logic, has nonce 1 and holds 0.002 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0xa0f98bdc784f37dc5a3fe1ff218d3bcb118f2e4c, a minimal ERC-4337 account. validateUserOp (0x19822f7c) runs only for the EntryPoint v0.8 (pc 0x322-0x371), and validateUserOp and isValidSignature (0x1626ba7e) use one helper that ecrecovers (STATICCALL pc 0x6ee) and compares the result with ADDRESS (pc 0x701-0x735). The only entry that makes calls, 0x9265bb9d, is open to any transaction: before a deadline (pc 0x4a6) it calls the immutable router 0x68e8643dd25dad80392300e8a14f527e2b8ae53b (selector 0x0db39b93, pc 0x4e1-0x554), then runs the batch of calls (pc 0x740-0x81c). The router (unverified) hashes chain id, CALLER and the arguments, and checks one signature against its stored signer (slot 1) and one against CALLER (pc 0x3fb-0x432, compare at 0xc08); the account's own key is needed and the router's signer only co-signs. The logic has no SLOAD or SSTORE. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks. 23 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xa0f98bdc784f37dc5a3fe1ff218d3bcb118f2e4c)
- the delegate 0xa0f98bdc784f37dc5a3fe1ff218d3bcb118f2e4c is not a proxy running the EIP-1967 slot: the code that runs is the delegate's
- Sourcify/Blockscout/Routescan for 0x0bbb52dba8e31e194d955d2fb292f171c2a95733: not verified
- Sourcify/Blockscout/Routescan for 0xa0f98bdc784f37dc5a3fe1ff218d3bcb118f2e4c: not verified
- value at block 26,650,000: 0.00 ETH = $3
- Etherscan's getsourcecode for both returned no source at 2026-12-18.
- Bytecode read at the block: each checked byte sequence occurs once.
- Router at the block: 8,900 bytes, owner and operator 0x1d2440612571006cfae090a9c8198a4a4e9b0a61, signer 0x0743e2e052600e3d1654ccf62eb0286a3d56d658, not paused. Operator can only pause it and sweep its own funds; its owner can set signer, operator and fee address; neither moves account funds.
- Ruled out: another key, owner or module in the logic: no SLOAD, SSTORE or DELEGATECALL; its calls are the EntryPoint prefund, the router call and the batch.
- Ruled out: a fixed gas amount: the ecrecover call forwards GAS.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.
- 2026-12-19: #3550: second reading from the delegate's bytecode: every value-moving path accepts only a recovery equal to the account or the account's own call, which settles the replay question as the confirmed PQ-20 cards settled it; the router read at the block: owner and operator 0x1d244061..., signer 0x0743e2e0..., not paused; its operator can only pause it and sweep its own funds; `copies` (23) is the finder's scan count and stays unconfirmed until its list is published.
