---
id: contract-e0e294ba-fixed-signer
format: 2
title: ERC-1271 signing stops once both fixed owner keys take real code
status: candidate
severity: INFORMATIONAL
justification: Owner keys are constants with no setter; the owners can still sweep tokens directly, so nothing locks.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0e294ba477c9a08e8fdf4062a232dc90b0054a9'
  code: decompiled
  code_url: code/0x4969af0781a9a75aeda87dda508b3b15a1ef3f0a06e9534e5066520168ab8d03.sol
  copies: 2
  family: b14467b41205dbdb92f491b52bde834d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep at least one of the two owner keys free of real code (an EIP-7702 delegation is fine) while this contract's
  signatures are used.
evidence_level: bytecode
checks:
- id: erc
  selector: '0xe0e294ba477c9a08e8fdf4062a232dc90b0054a9'
  fn: isValidSignature(bytes32,bytes)
  says: the contract answers ERC-1271
  for:
  - what
- id: ecr
  bytecode: '0xe0e294ba477c9a08e8fdf4062a232dc90b0054a9'
  has: 60015afa
  says: the code calls the ecrecover precompile with all gas
  for:
  - evidence-1
  - what
- id: keya
  call: '0xe0e294ba477c9a08e8fdf4062a232dc90b0054a9'
  fn: isOwner(address)(bool)
  args:
  - '0x55dcad916750c19c4ec69d65ff0317767b36ce90'
  is: 'true'
  says: 0x55dcad91 is an owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: keyb
  call: '0xe0e294ba477c9a08e8fdf4062a232dc90b0054a9'
  fn: isOwner(address)(bool)
  args:
  - '0x315b47a8c3780434b153667588db4ca628526e20'
  is: 'true'
  says: 0x315b47a8 is an owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad
  call: '0xe0e294ba477c9a08e8fdf4062a232dc90b0054a9'
  data: '0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041abababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababababab1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: a signature by another key is refused
  for:
  - what
- id: sweepok
  call: '0xe0e294ba477c9a08e8fdf4062a232dc90b0054a9'
  data: '0xe53b2017000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  from: '0x315b47a8c3780434b153667588db4ca628526e20'
  is: 0x
  says: an owner can sweep a token directly
  for:
  - justification
  - what
- id: sweepno
  call: '0xe0e294ba477c9a08e8fdf4062a232dc90b0054a9'
  data: '0xe53b2017000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  from: '0x0000000000000000000000000000000000000123'
  reverts_with: '0x5fc483c5'
  says: anyone else is refused
  for:
  - justification
- id: keyacode
  code: '0x55dcad916750c19c4ec69d65ff0317767b36ce90'
  is: empty
  says: 0x55dcad91 has no code today
  for:
  - action
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe0e294ba477c9a08e8fdf4062a232dc90b0054a9'
  is: '0'
  says: it holds no ETH
  for:
  - what
- id: h1271
  bytecode: '0xe0e294ba477c9a08e8fdf4062a232dc90b0054a9'
  has: 60006101ca6100f985858561099f565b
  says: isValidSignature pushes the isOwner return (0x1ca) and the recover return (0xf9), then jumps to the recover
    routine 0x99f
  for:
  - what
- id: tail
  bytecode: '0xe0e294ba477c9a08e8fdf4062a232dc90b0054a9'
  has: 5b61062256
  says: at 0xf9 the recovered address goes to isOwner (0x622)
  for:
  - what
- id: isowner
  bytecode: '0xe0e294ba477c9a08e8fdf4062a232dc90b0054a9'
  has: 5b60007f00000000000000000000000055dcad916750c19c4ec69d65ff0317767b36ce90
  says: isOwner at 0x622 compares with owner A, then owner B
  for:
  - what
- id: recov
  bytecode: '0xe0e294ba477c9a08e8fdf4062a232dc90b0054a9'
  has: 6020600060808360015afa5060005191505b
  says: the recover routine's only call is the ecrecover precompile
  for:
  - notes
- id: keybcode
  code: '0x315b47a8c3780434b153667588db4ca628526e20'
  is: empty
  says: owner B has no code
  for:
  - action
  - what
- id: settle
  bytecode: '0xe0e294ba477c9a08e8fdf4062a232dc90b0054a9'
  has: a88800cd213da5ae406ce248380802bd53b47647
  says: a function accepts only the 1inch Settlement as caller (a Fusion resolver)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-e0e294ba-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified contract: its ERC-1271 check accepts either of two owner keys written in the code (0x55dcad91,
    0x315b47a8), so signing stops only once both take code; another contract consumes the signatures and no function
    lets an owner do that act directly (PQ-17, not PQ-19); the owners sweep directly, so nothing locks. Moved to
    fixed-signer, INFORMATIONAL PQ-17 (candidate). The first refuter''s objection was applied; a second round agreed.'
related: []
---

## What happens

isValidSignature approves a hash only for an ECDSA signature by an owner key fixed in the code. Either owner can sign; signing stops only once both owner accounts take real code. Owners still sweep tokens directly. It holds no ETH.

## Evidence

- The [bytecode](https://etherscan.io/address/0xe0e294ba477c9a08e8fdf4062a232dc90b0054a9#code) holds both owner keys as constants and recovers with the ecrecover precompile.

## Reviewer notes

### Mechanism

isValidSignature(bytes32,bytes) takes a 65-byte signature, calls the ecrecover precompile with all gas (PUSH1 1, GAS, STATICCALL) and returns 0x1626ba7e when isOwner accepts the recovered address, else 0xffffffff. isOwner returns true for 0x55dcad91 and 0x315b47a8, both immutables. The sweep function 0xe53b2017 sends a token's whole balance to the caller and accepts either owner, refusing anyone else. No function replaces the owners.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 route for an owner with code: the contract recovers with ECDSA only.
- Ruled out: PQ-19: the owners can sweep directly, but they cannot approve an order hash by a call, so the signed act has no direct twin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
