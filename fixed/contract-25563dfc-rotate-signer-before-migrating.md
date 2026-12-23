---
id: contract-25563dfc-rotate-signer-before-migrating
format: 2
title: Claim signer must be replaced before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop once the trusted signer's account has real code; the owner can add another signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25563dfc1aa8310d1321b0d9d405e632ea9cb824'
  code: bytecode
  code_url: https://etherscan.io/address/0x25563dfc1aa8310d1321b0d9d405e632ea9cb824#code
  copies: 2
  family: ac030ec6fedaa08f145b0b98abc4d0c1
  upgradeable: 'no'
  admin: '0x504003683ea10a33bb7f62849f373b008c0fddcb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signer with addSigner before the current signer account moves to real code.
evidence_level: bytecode
checks:
- id: claimfn
  selector: '0x25563dfc1aa8310d1321b0d9d405e632ea9cb824'
  fn: claim(uint256,uint256,uint256,uint256,uint256,uint256,bytes)
  says: the signed claim function is in the code
  for:
  - evidence-1
  - what
- id: add
  selector: '0x25563dfc1aa8310d1321b0d9d405e632ea9cb824'
  fn: addSigner(address,bool)
  says: the code has addSigner, which sets the signers list
  for:
  - action
  - evidence-1
  - justification
- id: signer
  call: '0x25563dfc1aa8310d1321b0d9d405e632ea9cb824'
  fn: signers(address)(bool)
  args:
  - '0x504003683ea10a33bb7f62849f373b008c0fddcb'
  is: 'true'
  says: the owner's address is a trusted signer at the block
  for:
  - action
  - evidence-1
  - what
- id: owner
  call: '0x25563dfc1aa8310d1321b0d9d405e632ea9cb824'
  fn: owner()(address)
  is: '0x504003683ea10a33bb7f62849f373b008c0fddcb'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownereoa
  code: '0x504003683ea10a33bb7f62849f373b008c0fddcb'
  is: empty
  says: the owner is a live account with no code that can call owner functions
  for:
  - action
  - justification
- id: no1271
  bytecode: '0x25563dfc1aa8310d1321b0d9d405e632ea9cb824'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: replaycode
  replay: '0x149deb576be1d0eee5900cb3e9369ca8fb7cb40a2a1e67a16e1bff6f6e624dc1'
  run: eip8151_signer_code
  ok: false
  says: a real claim on a copy of this code reverts when the signer's account has real code
  for:
  - justification
  - what
- id: replaydeleg
  replay: '0x149deb576be1d0eee5900cb3e9369ca8fb7cb40a2a1e67a16e1bff6f6e624dc1'
  run: eip8151_signer_delegated
  ok: true
  says: the same claim succeeds when the signer holds an EIP-7702 delegation
  for:
  - what
- id: signer-on
  call: '0x25563dfc1aa8310d1321b0d9d405e632ea9cb824'
  fn: signers(address)(bool)
  args:
  - '0x504003683ea10a33bb7f62849f373b008c0fddcb'
  is: 'true'
  says: the owner is a listed signer
  for:
  - what
- id: notpaused
  call: '0x25563dfc1aa8310d1321b0d9d405e632ea9cb824'
  fn: paused()(bool)
  is: 'false'
  says: claims are not paused
  for:
  - what
- id: token
  storage: '0x25563dfc1aa8310d1321b0d9d405e632ea9cb824'
  slot: '0x4'
  is: '0x00000000000000000000000005ee6db30f62e9c469a4796f319521b750a1003c'
  says: the payout token is set
  for:
  - what
- id: tokbal
  call: '0x05ee6db30f62e9c469a4796f319521b750a1003c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x25563dfc1aa8310d1321b0d9d405e632ea9cb824'
  is: '99649260000000000000000'
  says: the address holds its payout token
  for:
  - what
- id: ownerlive
  nonce: '0x504003683ea10a33bb7f62849f373b008c0fddcb'
  min: 93
  says: the owner EOA keeps sending transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-25563dfc, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification/what: the contract is dormant (no call in 90 days, last claim recovery in Feb 2026,
    owner still live); the card should state the dormancy (the card was edited after this answer)'
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified claim contract: claim pays only on an ECDSA signature from an address on its signer
    list (no ERC-1271); the owner (live, also the listed signer) can add signers, so rotate first. Re-rated from
    LOW to INFORMATIONAL PQ-17. The refuter''s objection is answered: the card now states the state at the block
    (claims open, 99,649 of its payout token held, signer the owner) for this address, not only the copy 0x8397aefe
    whose replay backs the revert; the 90-day count on the card shows it is little used, and no check can back ''last
    claim Feb 2026''. Stays a candidate (bytecode only).'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every node check re-runs as claimed (claim and addSigner present, owner is a listed signer and a live EOA, not paused, token set and held, no ERC-1271); the stored, owner-replaceable signer fits PQ-17, and an INFORMATIONAL migration notice is right because the owner-signer can already withdraw the tokens. It stays a candidate while the question about whose money it is remains open."
  claims: "5405fa46cdcc276f0cfa2635ace185db4112790f8fa74a9bcdafd9fd1620a2a5"
related: []
---

## What happens

This contract pays claims only on an ECDSA signature by an address on its signer list. If the signer's account moves to real code, claims revert; an EIP-7702 delegation keeps working. Claims are open, it holds 99,649 of its payout token, and its signer is the owner, a live account.

## Evidence

- [Bytecode](https://etherscan.io/address/0x25563dfc1aa8310d1321b0d9d405e632ea9cb824#code): claim recovers the signer with ECDSA and checks the signers list, which the owner sets with addSigner.

## Reviewer notes

### Mechanism

Unverified code. claim(uint256,uint256,uint256,uint256,uint256,uint256,bytes) (0x821b340c) hashes its arguments (getMessageHash), recovers the signer via getMessageSigner (0xd1bcd20f: 65-byte signature, ecrecover with all gas, GAS then STATICCALL) and requires signers(recovered) (0x736c0d5b, a mapping set by the owner-only addSigner(address,bool), 0x3d6ef74a, Ownable error 0x118cdaa7). At the block the owner is 0x504003683ea10a33bb7f62849f373b008c0fddcb, an account with no code, and it is itself on the signer list. A replay of a claim on the copy 0x8397aefe141484337f7527b45877d32ad3fa494f (same code) reverts when the signer has real code and succeeds with an EIP-7702 delegation. The contract is not paused at the block and holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the bytecode.
- Ruled out: a fixed gas amount: the recovery's STATICCALL is preceded by GAS.
- Ruled out: a direct path for the signer: claim is the only payout path besides owner-only withdrawals; the signer cannot make a claim on a user's behalf by a direct call (decompiled reading).
- Ruled out: copy 0x8397aefe141484337f7527b45877d32ad3fa494f runs the same code with its own state and value; it is its own row.

### Questions

- Whose money do claims pay out (the code transfers a token by transfer; which token and who funds it is not established)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
