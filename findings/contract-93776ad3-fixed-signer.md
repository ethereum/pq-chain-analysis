---
id: contract-93776ad3-fixed-signer
format: 2
title: WETH price feed stops updating once either fixed signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: "If either of its two keys takes real code, readers lose the fresh price and can't make it vouch; nothing replaces it."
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
unfixed: third-party
action: Deploy a new feed with new signer keys, and move its readers to it, before either signer account takes real
  code.
evidence_level: bytecode
checks:
- id: market-no-launch
  bytecode: "0xbe81dfb3c8c7be4464cec6aafba34839bd816262"
  has: "02317ed9"
  absent: true
  says: "the launched market's code never asks the registry for launch prices"
  for:
  - notes
- id: market-no-economics
  bytecode: "0xbe81dfb3c8c7be4464cec6aafba34839bd816262"
  has: "69ce342d"
  absent: true
  says: "nor for its other price function"
  for:
  - notes
- id: market-no-read
  bytecode: "0xbe81dfb3c8c7be4464cec6aafba34839bd816262"
  has: "a087a87e"
  absent: true
  says: "nor any feed's read function"
  for:
  - notes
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
- id: "who-sends"
  tx: "0xde4583e87a1c6195c908a01677fe80e033d5b55ac7c012bfd8ddaa85bad13b98"
  to: "0x93776ad37af2c9eb25f42024963563caf8846169"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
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
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: readers of the feed hold the key's signature and lose the fresh price; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "131de797160676fe664ae19dd4c24ce1b1fd05eb68164efb9dbe792d917aab2b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the feed needs both of two constant keys, so either one with real code stops it; readers lose the price, can not make it vouch, and no function changes the signers"
  claims: "ae1968c74b739c94f80e3596ff0a9f52a3bc08bf489ebcb6586b0d5acfb0a02f"
related: []
---

## What happens

This WETH/USD feed takes a new price only with signatures from two keys fixed in its code; the feed is live. If either key's account takes real code, the price stops updating for good and the feed's readers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [runtime code](https://etherscan.io/address/0x93776ad37af2c9eb25f42024963563caf8846169#code) holds both signer addresses as constants and calls the ecrecover precompile.

## Reviewer notes

### Mechanism

Unverified. Selector 0xb9b00d50 (no CALLER opcode anywhere in the runtime) checks chain id, deadline, observation time, sequence, price bounds and deviation, then recovers signatures with a STATICCALL to 0x01 forwarding all gas (offset 4081) and compares the results with PUSH32 constants 0xd477e076... (offsets 931, 2510) and 0x7b3d934d... (offsets 1261, 2703); on success it writes price, time and sequence (SSTOREs at 994-1061). The only SSTOREs are on that path, so no function changes the signers; there is no owner, proxy slot or upgrade. read(address) returns the price, its time and a stale flag (older than one day) for WETH only. Amended text: readers of the feed send the key's signature and lose the fresh price when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

Who reads it. Search: every contract's code and storage changes to block 26,700,000, and the calls it received. No contract holds this address in its code or in a storage slot of its own. Four calls of read(address) are on record, none in a trade: two by the launch registry 0x3ad48113, one by its successor 0x3bf9ef11, one by the token factory 0x2dc4f507 at its one launch (block 26,627,778). A launch fixes the opening price once; the market it creates never asks for the price again. A stale feed stops new launches and locks no funds (the census on #6070).

### Checks

- Header facts: this address alone, at block 26,438,999; 87 addresses run this code.
- Ruled out: an ERC-1271 path: the code has no 0x1626ba7e selector and compares the recovered addresses only with the two constants.
- Ruled out: a pause or owner setter: the runtime has no CALLER check and no owner() function.
- Ruled out: locked funds: the feed holds no ETH or tokens; 87 copies of this code exist.
- Ruled out: replay 0x98dc8746 as evidence: it is a batch that updates several copies checking the same two signers, so its revert with code at a signer does not isolate this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-24: justification corrected: the feed needs two keys, and either one stops it.
- 2026-12-28: #6070: its readers were searched and named; only token launches read it, and no funds wait on it.
