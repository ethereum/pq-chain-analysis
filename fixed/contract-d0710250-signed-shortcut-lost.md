---
id: contract-d0710250-signed-shortcut-lost
format: 2
title: Uniswap V2-style pair permit stops for LP holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd071025068fd30e39c3ec4dca3ccb03fc57b0e32'
  code: bytecode
  code_url: https://etherscan.io/address/0xd071025068fd30e39c3ec4dca3ccb03fc57b0e32#code
  copies: 5
  family: f2a01e8436552ac31c536ddfd1196bc4
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; an EIP-7702 delegation keeps permit.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xd071025068fd30e39c3ec4dca3ccb03fc57b0e32'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the runtime code
  for:
  - what
- id: permit-rejects
  call: '0xd071025068fd30e39c3ec4dca3ccb03fc57b0e32'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  says: a permit whose signature does not recover to the owner named in the call is refused
  reverts_with: 'UniswapV2: INVALID_SIGNATURE'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xd071025068fd30e39c3ec4dca3ccb03fc57b0e32'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd071025068fd30e39c3ec4dca3ccb03fc57b0e32'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - what
- id: supply
  call: '0xd071025068fd30e39c3ec4dca3ccb03fc57b0e32'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the tokens outstanding at the block
  for:
  - what
- id: bal0
  call: '0xd071025068fd30e39c3ec4dca3ccb03fc57b0e32'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: 1,000 LP units are locked at the zero address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d0710250, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Uniswap V2-style pair permit stops for LP holders whose accounts take real code. This Uniswap
    V2-style pair lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder
    whose account takes real code loses permit; approve still works. Its only LP units are the 1,000 locked at the
    zero address: it is idle, and anyone can add liquidity again. Tell holders whose accounts take real code to
    call approve directly; an EIP-7702 delegation keeps permit. INFORMATIONAL PQ-19 (candidate), re-rated from the
    old LOW entry. Refuter agreed.'
related: []
---

## What happens

This Uniswap V2-style pair lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses permit; approve still works. Its only LP units are the 1,000 locked at the zero address: it is idle, and anyone can add liquidity again.

## Evidence

- [permit](https://etherscan.io/address/0xd071025068fd30e39c3ec4dca3ccb03fc57b0e32#code) refuses a signature that does not recover to the owner; approve needs none.

## Reviewer notes

### Mechanism

Unverified code. The runtime code has the EIP-2612 permit selector; an eth_call of permit with a signature that does not recover to the named owner reverts with 'UniswapV2: INVALID_SIGNATURE', so permit recovers a signer and compares it with the owner. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit refuses that owner; an EIP-7702 delegation still recovers. approve(address,uint256) called directly by an account returns true with no signature, so the same allowance stays reachable.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: selector 0x1626ba7e is absent from the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
