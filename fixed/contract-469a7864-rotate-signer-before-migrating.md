---
id: contract-469a7864-rotate-signer-before-migrating
format: 2
title: Batch signer key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the allocator's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x469a78647279144531c4fe62dc3ace646d736129'
  code: bytecode
  code_url: https://etherscan.io/address/0x469a78647279144531c4fe62dc3ace646d736129#code
  copies: 1
  admin: '0x75e732608bc17b23d01f01728562ee844196dcc3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Call setAllocator with a new key before the allocator's account moves to real code.
evidence_level: bytecode
checks:
- id: exec
  selector: '0x469a78647279144531c4fe62dc3ace646d736129'
  fn: execute((uint256,uint256,(address,uint256,bytes)[]),bytes)
  says: the contract has the execute function that takes a batch and a signature
  for:
  - what
- id: recover
  bytecode: '0x469a78647279144531c4fe62dc3ace646d736129'
  has: 60015afa
  says: a staticcall to address 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0x469a78647279144531c4fe62dc3ace646d736129'
  has: '60015416870361063857'
  says: the recovered address is compared with the address in storage slot 1 and the call is rejected on a mismatch
  for:
  - evidence-1
  - justification
  - what
- id: allocator
  call: '0x469a78647279144531c4fe62dc3ace646d736129'
  fn: allocator()(address)
  is: '0x39ace7E33C2d8C720ac7B843fb3444188E88311E'
  says: the stored allocator is this address
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x469a78647279144531c4fe62dc3ace646d736129'
  fn: owner()(address)
  is: '0x75e732608Bc17B23D01f01728562Ee844196DCC3'
  says: the contract's owner is this address
  for:
  - action
  - justification
- id: setter
  bytecode: '0x469a78647279144531c4fe62dc3ace646d736129'
  has: 83163303610374578216928315610150575050816001549182167f4e3123fc91bb6cde75bc667648d10519e3afe023d4e18072a6968167e116b0d88580a36001600160a01b0319161760015580f3
  says: setAllocator requires the caller to be the owner, rejects the zero address, emits its event and writes slot
    1
  for:
  - action
  - justification
- id: owner-eoa
  code: '0x75e732608bc17b23d01f01728562ee844196dcc3'
  is: empty
  says: the owner is an ordinary account with no code
  for:
  - action
  - justification
- id: allocator-eoa
  code: '0x39ace7e33c2d8c720ac7b843fb3444188e88311e'
  is: empty
  says: the allocator is an ordinary account with no code today
  for:
  - what
- id: no1271
  selector: '0x469a78647279144531c4fe62dc3ace646d736129'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - what
- id: no1271-legacy
  selector: '0x469a78647279144531c4fe62dc3ace646d736129'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 call either
  for:
  - what
- id: use-tx
  tx: '0xf3268d15585db021b2e13076ab267b2fcea86d000f20f30d9443644d926fed80'
  to: '0x469a78647279144531c4fe62dc3ace646d736129'
  ok: true
  says: the owner's setRecipient call succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-469a7864, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: 'agree: card does not say whose funds batches move (contract holds $0)'
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Batch signer key must be rotated before its account takes real code. Accepts a signed batch in execute
    when the signature recovers to the stored allocator address. If the allocator''s account takes real code, its
    signature stops recovering and execute rejects every batch; an EIP-7702 delegation keeps working. Call setAllocator
    with a new key before the allocator''s account moves to real code. INFORMATIONAL PQ-17 (candidate), kept from
    the old entry. Refuter agree.'
related: []
---

## What happens

Accepts a signed batch in execute when the signature recovers to the stored allocator address. If the allocator's account takes real code, its signature stops recovering and execute rejects every batch; an EIP-7702 delegation keeps working.

## Evidence

- The [unverified code](https://etherscan.io/address/0x469a78647279144531c4fe62dc3ace646d736129#code) calls the ecrecover precompile and compares the result with the allocator in storage.
- [The owner called setRecipient](https://etherscan.io/tx/0xf3268d15585db021b2e13076ab267b2fcea86d000f20f30d9443644d926fed80) on 2026-11-10, so the contract is in use.

## Reviewer notes

### Mechanism

Unverified, 4,000 bytes, solc 0.8.20 (read from bytecode, no decompiler output). execute(0x90f266f8) hashes an EIP-712 style digest (0x1901 prefix), STATICCALLs address 1 with all gas (PUSH1 1, GAS, STATICCALL at offset 0x53b), rejects a zero result, requires result == storage slot 1 (allocator), marks a nonce used (slot 2 mapping) and runs the batch. setAllocator(0xbf83f2a2) requires CALLER == slot 0 (owner), rejects the zero address, emits an event and writes slot 1. Under EIP-8151 an allocator account with real code recovers nothing, so the zero-result branch reverts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code, and its only STATICCALL is the one to address 1.
- Ruled out: a fixed-gas recovery: the staticcall forwards all gas (GAS opcode), so PQ-14 does not apply.
- Ruled out: key already a contract: the allocator and the owner both have empty code at the block.
- Ruled out: a signature already held and acted on later (PQ-15): the signed batch is executed in the same call that checks it.
- Ruled out: a second recovery path or delegatecall: the only DELEGATECALL byte is in the compiler metadata tail; the scanner counts 0 delegatecalls and 1 recovery.
- Ruled out: a direct path without signature: the code has two CALLs, the transferFrom in depositErc20 (offset 0x1f7) and the batch call in execute (0x601); the one selector I could not name, 0x1a583161, only hashes a batch. Read from bytecode, not verified source.

### Questions

- Who holds the allocator key, and what does the contract hold besides ETH and priced tokens (it holds none of those at the block)? Verified source would settle both.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
