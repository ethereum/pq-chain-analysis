---
id: contract-0d1e2708-rotate-signer-before-migrating
format: 2
title: Account's signed calls stop if its owner key takes code without ERC-1271
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to code that does not answer ERC-1271; its direct calls keep working.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7#code
  proxy_of: "0xdbe66c2fae4f6a47082dfd6df93cd4a17b793e42"
  copies: 6
  family: "0x3599f0a8028dba7df2b10951c14cab3918a74889b7b7dd7398b2f069b83766a5"
  upgradeable:
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Change the owner by a signed request, or make the new code answer ERC-1271, before the owner's account takes real code.
evidence_level: trace
checks:
- id: impl-slot
  storage: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000dbe66c2fae4f6a47082dfd6df93cd4a17b793e42'
  says: the EIP-1967 slot names the logic 0xdbe66c2f
  for:
  - what
- id: inner-logic
  call: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  fn: logic()(address)
  is: '0xa40dD457422Fc22be05d1a9D1DD73Af616a2C016'
  says: the account names a second logic 0xa40dd457, which its logic delegates to
  for:
  - what
  - notes
- id: owner
  call: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  fn: owner()(address)
  is: '0x5addB9C41b71C3E16e371C7330913358BA4CcA41'
  says: the account stores one owner key, 0x5addb9c4
  for:
  - what
  - evidence-1
- id: owner-code
  code: '0x5addb9c41b71c3e16e371c7330913358ba4cca41'
  is: empty
  says: the owner's account has no code today
  for:
  - justification
- id: ecdsa-first-logic
  bytecode: '0xdbe66c2fae4f6a47082dfd6df93cd4a17b793e42'
  has: 5b91909161274282848361289e565b6127bd57803b156127b557
  says: the first logic's signature helper tries the ECDSA recovery first and tests the signer's code size only when it fails
  for:
  - what
  - evidence-1
- id: erc1271-logic
  bytecode: '0xdbe66c2fae4f6a47082dfd6df93cd4a17b793e42'
  has: 630b135d3f60e11b
  says: it then calls isValidSignature on a signer that has code (the selector is built by a shift)
  for:
  - what
  - justification
  - action
  - evidence-1
- id: ecdsa-first-module
  bytecode: '0x08c641fa636d2598e39d90a4e763598bb4853fda'
  has: 5b91909161210782846129ec565b5060048110156121b35715908161219d575b5061219557803b1561218d57
  says: the module's signature helper has the same order, ECDSA first and then the signer's code size
  for:
  - what
  - notes
- id: erc1271-module
  bytecode: '0x08c641fa636d2598e39d90a4e763598bb4853fda'
  has: 630b135d3f60e11b
  says: and the same isValidSignature call, built by a shift
  for:
  - what
  - notes
- id: no-1271-inner
  bytecode: '0xa40dd457422fc22be05d1a9d1dd73af616a2c016'
  has: 1626ba7e
  absent: true
  says: the second logic never names isValidSignature in its plain form
  for:
  - notes
- id: signed-call
  tx: '0xcf7d3352053f1103701ab7f5ac73ba51de8f73b822340a63c757c5cdf5c84af7'
  to: '0x9a370246c6384a6ca27aee4c9cf1459d874c9096'
  ok: true
  says: the owner's call through router 0x9a370246 succeeded; its call trace shows the account recovering the owner key
  for:
  - what
  - evidence-2
  - notes
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-rows.tsv#L1268
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for:
  - what
- id: family
  ref: https://github.com/ethereum/pq-chain-analysis/blob/cb450684de17c6136eb42531c929481fa893d39e/review/sweeps/post-snapshot-proxy-families.tsv#L86
  says: six accounts run this code, the family of this one
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: migrate-owner
  call: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  data: '0xce5494bb000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x5addb9c41b71c3e16e371c7330913358ba4cca41'
  reverts_with: '0x8444ea32'
  at: 26590000
  says: migrate from the owner passes the owner check and is refused only by the successor check
  for:
  - notes
- id: migrate-stranger
  call: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  data: '0xce5494bb000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x00000000000000000000000000000000dead1111'
  reverts_with: '0x30cd7471'
  at: 26590000
  says: migrate from any other address is refused by the owner check
  for:
  - notes
- id: owner-slot
  storage: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  slot: '0x5e13cf88e962784cfce2e9f2a13554b7867a5217fe5c03a1c5c3ee2222d21d00'
  is: '0x0000000000000000000000005addb9c41b71c3e16e371c7330913358ba4cca41'
  at: 26590000
  says: the owner sits in the namespaced slot that ends 21d00
  for:
  - notes
- id: registry-slot
  storage: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  slot: '0x5e13cf88e962784cfce2e9f2a13554b7867a5217fe5c03a1c5c3ee2222d21d01'
  is: '0x00000000000000000000000092e1189b02019427fd2b697b736b8c76fb3e4fe5'
  at: 26590000
  says: the slot that ends 21d01 holds the registry the upgrade paths consult
  for:
  - notes
- id: module-in-inner
  bytecode: '0xa40dd457422fc22be05d1a9d1dd73af616a2c016'
  has: 08c641fa
  says: the second logic embeds the fixed module 0x08c641fa that its fallback routes to
  for:
  - notes
- id: module-gate
  storage: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  slot: '0x244c09985b22786d4759ad579d507f85fa72404909209e441c50396ef6b71701'
  is: '0x000000000000000000000000737a5f685aa2564ef195b14f2fc8bdd59f9ac6fa'
  at: 26590000
  says: the module's caller gate names the account's sibling 0x737a5f68
  for:
  - notes
- id: no-1271-inner-shift
  bytecode: '0xa40dd457422fc22be05d1a9d1dd73af616a2c016'
  has: 0b135d3f
  absent: true
  says: nor in the shifted form; it checks no signature itself and routes to the modules
  for:
  - notes
- id: owner-change
  call: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  data: '0xd955ae4f0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000d1e270898cc4b82dc71a12ec157f7ea30ef5dd700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222222221b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000dead1111'
  reverts_with: '0x30cd7471'
  at: 26590000
  says: a signed owner change with made-up signatures passes the deadline, entry and nonce guards for a stranger and fails on the owner's signature
  for:
  - what
  - notes
- id: owner-writer
  bytecode: '0xdbe66c2fae4f6a47082dfd6df93cd4a17b793e42'
  has: 6108e76108e183600080516020612a328339815191525416612331565b9161213056
  says: handler 0xd955ae4f calls the routine at 0x2130, which stores the owner slot
  for:
  - notes
- id: nonce-slot
  storage: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  slot: '0x5e13cf88e962784cfce2e9f2a13554b7867a5217fe5c03a1c5c3ee2222d21d04'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  at: 26590000
  says: the nonce a signed request must carry reads zero at the block
  for:
  - notes
- id: twin-owner
  call: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  data: '0x130e246700000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5addb9c41b71c3e16e371c7330913358ba4cca41'
  is: 0x
  at: 26590000
  says: the owner's direct call 0x130e2467, the unsigned twin of the traced instruction, runs at the block
  for:
  - what
  - justification
  - evidence-3
- id: twin-other
  call: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  data: '0x130e246700000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000dead1111'
  reverts_with: '0x30cd7471'
  at: 26590000
  says: the same direct call from any other address is refused by the owner check
  for:
  - evidence-3
- id: number-slot
  storage: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  slot: '0x0293aba7bec37353d53347bcfaeff4db29d806b80ddd1222e6700c2d342c4600'
  is: '0x0000000001000000006b0f1f2300010000000000000000000000000000000001'
  at: 26590000
  says: the number both calls raise reads 1 in the low 64 bits of its slot at the block
  for:
  - notes
- id: replay-used
  call: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  data: '0x0256d69200000000000000000000000000000000000000000000000000000000000000600a29ec274bd13cfa4f90c5075540549e3e375d2da5e86c3872a3ddce63beb24400000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b10379f000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000d1e270898cc4b82dc71a12ec157f7ea30ef5dd7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e7000000000000000000000000fce31de779b0f91248a6c8519dece7699e53b6c400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bb419e7e681bb0fa5cd64241d7499b9a75c3864bf9945f9db72f04982d0faee14e4d6fb4ed4898dba752cd1abc9e52214594c99b6db3558034a978f8791ea1821c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5addb9c41b71c3e16e371c7330913358ba4cca41'
  reverts_with: '0x811ff142'
  at: 26536135
  says: the traced instruction, replayed at its own block from the owner, is refused because its number is no longer above the stored one
  for:
  - notes
- id: replay-stranger
  call: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  data: '0x0256d69200000000000000000000000000000000000000000000000000000000000000600a29ec274bd13cfa4f90c5075540549e3e375d2da5e86c3872a3ddce63beb24400000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b10379f000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000010000000000000000000000000d1e270898cc4b82dc71a12ec157f7ea30ef5dd7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e7000000000000000000000000fce31de779b0f91248a6c8519dece7699e53b6c400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bb419e7e681bb0fa5cd64241d7499b9a75c3864bf9945f9db72f04982d0faee14e4d6fb4ed4898dba752cd1abc9e52214594c99b6db3558034a978f8791ea1821c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000dead1111'
  reverts_with: '0x811ff142'
  at: 26536135
  says: the same replay from an unrelated address is refused by the same error, so the refusal is not caller-specific
  for:
  - notes
- id: pre-code
  code: '0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7'
  is: empty
  at: 26536134
  says: the account held no code one block before the traced transaction, which deploys it by CREATE2
  for:
  - notes
sources:
- who: "skylenet:T-01a25c2a-91a3-73fa-85c0-fa914438ea25 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a263b9-afa0-74db-b38b-7e89187341e5, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both helpers try ecrecover against the owner slot, then ERC-1271 for an owner with code; the signed owner change passes all earlier guards at the block and has no direct twin."
  claims: "4271f3fdfb25743e6205b6f70ffdac46268f7eb431c6d3cc94d696ede15cff35"
related: []
---

## What happens

This account changes its owner and runs relayed instructions on its stored owner's signature: ECDSA first, then ERC-1271 if the owner has code. The path is live. If the owner's account takes real code that does not answer ERC-1271, they stop; its direct calls and an EIP-7702 delegation keep working.

## Evidence

- The account's [logic](https://etherscan.io/address/0xdbe66c2fae4f6a47082dfd6df93cd4a17b793e42#code) recovers the stored owner 0x5addb9c4 with ecrecover and calls ERC-1271 only on an owner that has code.
- A [signed call](https://etherscan.io/tx/0xcf7d3352053f1103701ab7f5ac73ba51de8f73b822340a63c757c5cdf5c84af7) relayed through a router ran on the account with the owner's signature.
- The owner calls the [account](https://etherscan.io/address/0x0d1e270898cc4b82dc71a12ec157f7ea30ef5dd7#code) directly for the same setting, without a signature; another caller is refused.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified logic 0xdbe66c2f, which delegates unknown selectors to logic() (0xa40dd457) and on to seven fixed modules; only 0x08c641fa recovers signatures. State sits in namespaced slots: 21d00 the owner, 21d01 the registry, 21d03 the inner logic, 21d04 a nonce.

Every signature check, in the outer logic (0x2734) and in the module (0x20fa), recovers with ecrecover and compares with the owner slot; only if that fails and the owner has code does it call isValidSignature on the owner. Handler 0xd955ae4f is a signed owner change. For any caller it checks the deadline, the entry for this chain and account, the nonce and the new owner, then the current owner's signature (NotOwner), a list the module keeps and the new owner's signature, and stores the owner slot. Only the initializer also stores that slot, while it is empty. No direct call changes the owner, so the pattern is the stored-key one.

The other signed entries have owner-only direct twins. 0x0256d692 (the traced call) and 0x130e2467 raise a 64-bit number in slot 0293...4600 after the same checks; it moves no value, stores the number and emits an event. migrate(address), upgrade(bytes32) and 0xee9c8066 are direct; 0x537de56e and 0x4a10bd38 take a deadline and a signature. Under EIP-8151 the owner key of an account with real code is not recovered. Rows 122 to 126 run the same code.

### Checks

- Runtime code of both logics and the seven modules read at the block and disassembled; only the outer logic and 0x08c641fa hold an ecrecover call or either form of the ERC-1271 selector.
- Local EVM run of that code with a test key in the owner slot: 0xd955ae4f with both signatures valid stores the new owner and raises the nonce; a made-up signature passes when the owner has code that answers ERC-1271, and reverts NotOwner when its code does not answer.
- Local run of the traced calldata with the number at zero: the recovery returns the real owner, the handler stores 1 and emits one event.
- Probes at the block: 0xd955ae4f with made-up signatures reverts NotOwner; 0x130e2467 runs for the owner and reverts NotOwner for a stranger; migrate passes the owner check.
- Trace of 0xcf7d3352 read by the first reader (not re-run): the owner's router call deploys the account by CREATE2, then calls 0x0256d692.

### History

- 2026-12-09: scaffolded and judged from bytecode and one traced transaction (task #558).
- 2026-12-10: parithosh:01a25f3a (GLM) re-ran the guards on an archive node (task #1146): the logic changes only by the owner's migrate or upgrade; the signed path recovers the owner with no caller comparison; the traced transaction created the account and moved nothing through it.
- 2026-12-11: reading for #1733: both signature helpers fall back to ERC-1271 for an owner with code (selector built by a shift); 0xd955ae4f is a signed owner change; 0x0256d692 sets a number and has a direct twin. Card corrected; both questions settled.
