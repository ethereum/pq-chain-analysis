---
id: contract-0bbb52db-7702-own-key-only
format: 2
title: Smart-account logic's funds lock if the account moves to real code
status: candidate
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
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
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

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0xa0f98bdc784f37dc5a3fe1ff218d3bcb118f2e4c, a minimal ERC-4337 account. validateUserOp (0x19822f7c) runs only for the immutable EntryPoint v0.8 (pc 0x322-0x371), and validateUserOp and isValidSignature (0x1626ba7e) both use one helper that ecrecovers (STATICCALL pc 0x6ee) and compares the result with ADDRESS (pc 0x701-0x735). The only entry that makes calls, 0x9265bb9d, has no caller check: before a deadline (pc 0x4a6) it calls the immutable router 0x68e8643dd25dad80392300e8a14f527e2b8ae53b (selector 0x0db39b93, pc 0x4e1-0x554), then runs the batch of calls (pc 0x740-0x81c). The router (unverified) hashes chain id, CALLER (the account) and the arguments, and requires recovery to equal its stored signer (slot 1, set by its owner) and, again, CALLER (pc 0x3fb-0x432, the compare at pc 0xc08); so the account's own key is needed, and the router's signer only co-signs. The logic has no SLOAD or SSTORE. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks. 23 accounts delegate to this logic; this card covers this account only.

### Checks

- eth_getCode at block 26,650,000: 23 bytes (an EIP-7702 delegation to 0xa0f98bdc784f37dc5a3fe1ff218d3bcb118f2e4c)
- the delegate 0xa0f98bdc784f37dc5a3fe1ff218d3bcb118f2e4c is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x0bbb52dba8e31e194d955d2fb292f171c2a95733: not verified
- Sourcify/Blockscout/Routescan for 0xa0f98bdc784f37dc5a3fe1ff218d3bcb118f2e4c: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $3
- Etherscan's getsourcecode for the delegate and for the router 0x68e8643d returned no source at 2026-12-18.
- Bytecode read (disassembly of the delegate's runtime code at the block, and of the router's code fetched at the latest block on 2026-12-18): each checked byte sequence occurs once in its code.
- Ruled out: another key, owner or module in the logic: it has no SLOAD, SSTORE or DELEGATECALL; its only calls are the EntryPoint prefund, the router call and the batch.
- Ruled out: a fixed gas amount: the ecrecover call forwards GAS.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: drafted from the #3423 delegate scan.

### Questions

- No real transaction of this account has been replayed with the delegate's code placed at the account.
- The router's code was read at the latest block, not at the card's block, and its signature check was read from bytecode only.
- The router's owner can change the co-signer (setSigner); whether the router's operator can do anything else with an account was not read.
