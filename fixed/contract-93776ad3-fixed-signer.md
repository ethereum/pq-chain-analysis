---
id: contract-93776ad3-fixed-signer
format: 2
title: WETH price feed stops updating once either fixed signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the two signers are constants nothing replaces.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x93776ad37af2c9eb25f42024963563caf8846169'
  code: decompiled
  code_url: code/0x328d5a429122ce29da203afc04d70904be07005219e4adf661d62d47a091a81d.sol
  copies: 87
  family: e2ef51e8c1f5faf9afd1f23645a54f0c
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 40
impact: liveness
action: Deploy a new feed with new signer keys, and move its readers to it, before either signer account takes real
  code.
evidence_level: bytecode
checks:
- id: sig-a
  bytecode: '0x93776ad37af2c9eb25f42024963563caf8846169'
  has: 7f000000000000000000000000d477e0762f8821388280fb353bef4150d7174beb
  says: signer 0xd477e076 is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-b
  bytecode: '0x93776ad37af2c9eb25f42024963563caf8846169'
  has: 7f0000000000000000000000007b3d934da7a73e7aeb5fe69963c311f702ab248c
  says: signer 0x7b3d934d is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x93776ad37af2c9eb25f42024963563caf8846169'
  has: 60015afa
  says: the code calls the ecrecover precompile with all gas
  for:
  - evidence-1
  - what
- id: sel-update
  bytecode: '0x93776ad37af2c9eb25f42024963563caf8846169'
  has: 63b9b00d50
  says: the signed update 0xb9b00d50 is in the dispatcher
  for:
  - what
- id: sel-read
  selector: '0x93776ad37af2c9eb25f42024963563caf8846169'
  fn: read(address)
  says: the feed exposes read(address)
  for:
  - what
- id: no-owner
  selector: '0x93776ad37af2c9eb25f42024963563caf8846169'
  fn: owner()
  absent: true
  says: there is no owner function
  for:
  - justification
- id: eoa-a
  code: '0xd477e0762f8821388280fb353bef4150d7174beb'
  is: empty
  says: signer A has no code
  for:
  - action
  - what
- id: eoa-b
  code: '0x7b3d934da7a73e7aeb5fe69963c311f702ab248c'
  is: empty
  says: signer B has no code
  for:
  - action
  - what
- id: read
  call: '0x93776ad37af2c9eb25f42024963563caf8846169'
  fn: read(address)(uint256,uint256,bool)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is:
  - '1823351109130000000000'
  - '1794963179'
  - 'false'
  says: the feed holds a fresh WETH price at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-93776ad3, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified WETH/USD price feed: new prices come only from two signers fixed in the code (plain
    accounts; recent signed updates), with no owner, setter or ERC-1271 path, so updates stop if either account
    takes code: a migration notice; who reads the feed is not established. Re-rated MEDIUM to INFORMATIONAL, PQ-17.
    Refuter agreed.'
related: []
---

## What happens

This WETH/USD feed takes a new price only with ECDSA signatures from two signer addresses written into its code. Both signers are plain accounts today and the feed is live; once either takes real code the price stops updating for good. An EIP-7702 delegation keeps working.

## Evidence

- The [runtime code](https://etherscan.io/address/0x93776ad37af2c9eb25f42024963563caf8846169#code) holds both signer addresses as constants and calls the ecrecover precompile.

## Reviewer notes

### Mechanism

Unverified. Selector 0xb9b00d50 (no CALLER opcode anywhere in the runtime) checks chain id, deadline, observation time, sequence, price bounds and deviation, then recovers signatures with a STATICCALL to 0x01 forwarding all gas (offset 4081) and compares the results with PUSH32 constants 0xd477e076... (offsets 931, 2510) and 0x7b3d934d... (offsets 1261, 2703); on success it writes price, time and sequence (SSTOREs at 994-1061). The only SSTOREs are on that path, so no function changes the signers; there is no owner, proxy slot or upgrade. read(address) returns the price, its time and a stale flag (older than one day) for WETH only.

### Checks

- Header facts: this address alone, at block 26,438,999; 87 addresses run this code.
- Ruled out: an ERC-1271 path: the code has no 0x1626ba7e selector and compares the recovered addresses only with the two constants.
- Ruled out: a pause or owner setter: the runtime has no CALLER check and no owner() function.
- Ruled out: locked funds: the feed holds no ETH or tokens; what readers of the price lose when it goes stale was not traced (87 copies of this code exist).
- Ruled out: replay 0x98dc8746 as evidence: it is a batch that updates several copies checking the same two signers, so its revert with code at a signer does not isolate this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
