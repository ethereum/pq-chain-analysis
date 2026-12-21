---
id: contract-cb13e91f-fixed-signer
format: 2
title: Resolver's five fixed owner keys stop signing once they take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; the five fixed owners still call directly.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb13e91f957de7fb5f77a7e933fe04bc464f895d'
  code: decompiled
  code_url: code/0x18d07f8b5875cae838d3a68418e91d558a15b88723b7252944a90d139169b296.sol
  copies: 2
  family: 48bbcd767bb92dd5e8e8d6fc663c3757
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Keep one owner signing from an EOA or EIP-7702 account, or deploy anew with new owners, before all five
  take real code.
evidence_level: bytecode
checks:
- id: own-55dc
  bytecode: '0xcb13e91f957de7fb5f77a7e933fe04bc464f895d'
  has: 7f00000000000000000000000055dcad916750c19c4ec69d65ff0317767b36ce90
  says: owner 0x55dcad91 is a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: own-315b
  bytecode: '0xcb13e91f957de7fb5f77a7e933fe04bc464f895d'
  has: 7f000000000000000000000000315b47a8c3780434b153667588db4ca628526e20
  says: owner 0x315b47a8 is a constant in the code
  for:
  - justification
  - what
- id: own-1739
  bytecode: '0xcb13e91f957de7fb5f77a7e933fe04bc464f895d'
  has: 7f0000000000000000000000001739b308d2232f9987975298c4459b5e51fa272e
  says: owner 0x1739b308 is a constant in the code
  for:
  - justification
  - what
- id: own-49bc
  bytecode: '0xcb13e91f957de7fb5f77a7e933fe04bc464f895d'
  has: 7f00000000000000000000000049bcbc58848ac642b48f3d824d8b728a1045d08b
  says: owner 0x49bcbc58 is a constant in the code
  for:
  - justification
  - what
- id: own-1d80
  bytecode: '0xcb13e91f957de7fb5f77a7e933fe04bc464f895d'
  has: 7f0000000000000000000000001d80acdcae2257329557ae12c1d1fc21361def30
  says: owner 0x1d80acdc is a constant in the code
  for:
  - justification
  - what
- id: rec-owner
  bytecode: '0xcb13e91f957de7fb5f77a7e933fe04bc464f895d'
  has: 610b5a90611155
  says: the isValidSignature path sends the recovered address to the owner routine at 0x1155
  for:
  - evidence-1
  - what
- id: caller-owner
  bytecode: '0xcb13e91f957de7fb5f77a7e933fe04bc464f895d'
  has: '33611155'
  says: owner functions send CALLER to the same owner routine
  for:
  - evidence-1
  - justification
  - what
- id: no-impl
  storage: '0xcb13e91f957de7fb5f77a7e933fe04bc464f895d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no EIP-1967 implementation
  for:
  - justification
- id: isowner-55dc
  call: '0xcb13e91f957de7fb5f77a7e933fe04bc464f895d'
  data: '0x2f54bf6e00000000000000000000000055dcad916750c19c4ec69d65ff0317767b36ce90'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x55dcad91 is an owner
  for:
  - action
  - justification
  - what
- id: isowner-315b
  call: '0xcb13e91f957de7fb5f77a7e933fe04bc464f895d'
  data: '0x2f54bf6e000000000000000000000000315b47a8c3780434b153667588db4ca628526e20'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x315b47a8 is an owner
  for:
  - action
  - evidence-2
- id: isowner-1739
  call: '0xcb13e91f957de7fb5f77a7e933fe04bc464f895d'
  data: '0x2f54bf6e0000000000000000000000001739b308d2232f9987975298c4459b5e51fa272e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x1739b308 is an owner
  for:
  - action
- id: isowner-49bc
  call: '0xcb13e91f957de7fb5f77a7e933fe04bc464f895d'
  data: '0x2f54bf6e00000000000000000000000049bcbc58848ac642b48f3d824d8b728a1045d08b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x49bcbc58 is an owner
  for:
  - action
- id: isowner-1d80
  call: '0xcb13e91f957de7fb5f77a7e933fe04bc464f895d'
  data: '0x2f54bf6e0000000000000000000000001d80acdcae2257329557ae12c1d1fc21361def30'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x1d80acdc is an owner
  for:
  - action
- id: tx-rec
  tx: '0x65ec0dcc2119e03afce939f3c7c180373a4b5464b7ea8d4c25974cef044aae29'
  ok: true
  says: a call in which this contract recovered owner 0x315b47a8
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-cb13e91f, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified contract: its ERC-1271 check accepts a signature only from one of five owners written
    in the code, with no setter or upgrade; signing stops only once all five take code; the owners still call its
    functions directly; it holds 0 ETH and dust, so not a wallet card. Moved to fixed-signer, INFORMATIONAL PQ-17
    (candidate). Refuter agreed.'
related: []
---

## What happens

It answers ERC-1271 by recovering an ECDSA signature and accepting one of five owners fixed in its code. An owner whose account takes real code stops signing; EIP-7702 delegations keep working. Signing ends once all five do; owners still call it directly.

## Evidence

- [Runtime code](https://etherscan.io/address/0xcb13e91f957de7fb5f77a7e933fe04bc464f895d#code) checks the recovered address and callers against the same five constant owners.
- [A signed call](https://etherscan.io/tx/0x65ec0dcc2119e03afce939f3c7c180373a4b5464b7ea8d4c25974cef044aae29) recovered owner 0x315b47a8.

## Reviewer notes

### Mechanism

Selector 0x1626ba7e (isValidSignature) requires a 65-byte signature, recovers it, then jumps to the owner routine at 0x1156, which compares the address with five PUSH32 constants (0x55dcad91, 0x315b47a8, 0x1739b308, 0x49bcbc58, 0x1d80acdc) and returns 0x1626ba7e or 0xffffffff. Every owner-gated function (token approve 0x7e5465ba, WETH unwrap and send 0xc12ea3ca, token sweep 0xd824d791, swaps 0x06bb5402 and 0x1f3177ba) pushes CALLER and jumps to the same routine, so each owner also acts by a direct call. No storage holds the owners, there is no setter, no EIP-1967 slot and no upgrade function. All five owners have no code at the block. The ERC-1271 act (an off-chain order signed for this contract) has no direct-call equivalent, so it is a fixed signer rather than a lost shortcut.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: A lock of funds: the owner functions take CALLER, not a signature, and send tokens to the caller or ETH to an address the owner names.
- Ruled out: An upgrade path: the EIP-1967 implementation slot is empty and the code has no upgrade function; the old card said only one owner, the code holds five.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
