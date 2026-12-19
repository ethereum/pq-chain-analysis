---
id: contract-d66a39c9-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose this token's signed approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder who moves its own account to real code; approve still works, so nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd66a39c92a72d33803cb54df775c9a63fffb10f5'
  code: bytecode
  code_url: https://etherscan.io/address/0xd66a39c92a72d33803cb54df775c9a63fffb10f5#code
  copies: 2
  family: ec0fcbe51ee7ecc97d7d11b80634f2b5
  upgradeable: 'no'
  admin: '0xbb4802f6819080663b7058366354c02f1a2f28f2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops for accounts with real code and that a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: code
  code: '0xd66a39c92a72d33803cb54df775c9a63fffb10f5'
  is: contract
  bytes: 24292
  says: the address holds the 24,292-byte runtime code read here
  for:
  - what
- id: sel-permit
  selector: '0xd66a39c92a72d33803cb54df775c9a63fffb10f5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - what
- id: sel-approve
  selector: '0xd66a39c92a72d33803cb54df775c9a63fffb10f5'
  fn: approve(address,uint256)
  says: the code dispatches approve
  for:
  - what
- id: deadline
  bytecode: '0xd66a39c92a72d33803cb54df775c9a63fffb10f5'
  has: 5b8342111561304857
  says: permit's body starts by reverting when block.timestamp is past the deadline
  for:
  - what
- id: permit-cmp
  bytecode: '0xd66a39c92a72d33803cb54df775c9a63fffb10f5'
  has: 8973ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146131ad57
  says: permit continues only when the address ecrecover returns equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-tail
  bytecode: '0xd66a39c92a72d33803cb54df775c9a63fffb10f5'
  has: 5b6131b88a8a8a61379156
  says: after the match permit calls _approve(owner, spender, value)
  for:
  - evidence-1
  - what
- id: approve-direct
  bytecode: '0xd66a39c92a72d33803cb54df775c9a63fffb10f5'
  has: 5b60006116d733848461379156
  says: approve calls the same _approve with the caller as owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xd66a39c92a72d33803cb54df775c9a63fffb10f5'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - what
- id: no1271-shifted
  bytecode: '0xd66a39c92a72d33803cb54df775c9a63fffb10f5'
  has: 0b135d3f
  absent: true
  says: the shifted form of the ERC-1271 selector is not in the code either
  for:
  - what
- id: allgas
  bytecode: '0xd66a39c92a72d33803cb54df775c9a63fffb10f5'
  has: 855afa15801561547657
  says: the ecrecover STATICCALL forwards all remaining gas
  for:
  - notes
- id: supply
  call: '0xd66a39c92a72d33803cb54df775c9a63fffb10f5'
  fn: totalSupply()(uint256)
  is: '1000000000000000'
  says: the token has a nonzero supply at the block (raw units), so it is in use at its own address
  for:
  - what
- id: owner
  call: '0xd66a39c92a72d33803cb54df775c9a63fffb10f5'
  fn: owner()(address)
  is: '0xbb4802f6819080663b7058366354c02f1a2f28f2'
  says: the owner at the block is the deployer, a live key; its owner-only functions do not touch the permit path
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d66a39c9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (candidate): Holders whose accounts take real code lose
    this token''s signed approvals. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-cmp and permit-tail show permit approves only when ecrecover equals the owner argument, approve-direct reaches the same _approve (0x3791) with CALLER, and no 1271 selector is present"
  claims: "6c9570460627d67c590bf09c07c7df9b8755a6917901ade5e83da27c1da99d88"
related: []
---

## What happens

This token sets an allowance from a holder's ECDSA signature (permit), live at the block, and never asks an account with code through ERC-1271. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd66a39c92a72d33803cb54df775c9a63fffb10f5#code) sets an allowance when the recovered signer equals the holder; approve sets one for the caller.

## Reviewer notes

### Mechanism

No verified source; read from the runtime bytecode (24,292 bytes, solc 0.7.5 metadata). permit (0xd505accf, dispatch at 0x1201) jumps to 0x2fd2: reverts if block.timestamp > deadline, hashes the permit typehash with owner, spender, value and the owner's nonce (mapping at slot 5, incremented at 0x4b83), builds the EIP-712 digest from a domain separator computed from immutables and chainid (no storage), recovers with ecrecover (STATICCALL forwarding all gas at 0x5465), requires the recovered address to equal the owner argument (0x310d-0x313f), then calls _approve(owner, spender, value) at 0x31ad. _approve (0x3791) requires owner and spender to be nonzero and writes the allowance mapping at slot 1. approve (0x095ea7b3) calls the same _approve with CALLER (0x16ca). The path reads no flag, window, cap or pause: its only storage read is the nonce. The token has a nonzero supply at the block, and its owner is the deployer 0xbb4802f6819080663b7058366354c02f1a2f28f2; no owner-only function reaches permit or _approve.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x0b135d3f appears in the runtime code, and the permit path makes no call but the ecrecover precompile.
- Ruled out: a fixed gas amount to the precompile: the STATICCALL is given GAS (all remaining gas).
- Ruled out: a pause or switch on permit: the path from 0x1201 to the allowance write reads only the nonce mapping; trading and wallet limits apply to transfers, not to _approve.
- Ruled out: a stored or fixed signer: the recovered address is compared with the owner argument, so this is the holder's own signature with a direct twin (approve), not a trusted key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
