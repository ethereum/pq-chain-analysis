---
id: contract-968de1a8-rotate-signer-before-migrating
format: 2
title: Unused plasma contract needs a plain-account operator key to sign blocks
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the operator's account takes real code; the owner can set another operator.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x968de1a8ee18a1ec4723cb9262a0ae0c8708fe1f'
  code: bytecode
  code_url: https://etherscan.io/address/0x968de1a8ee18a1ec4723cb9262a0ae0c8708fe1f#code
  copies: 2
  family: 60847f23fa1c2513e8525727cf400eab
  admin: '0x1f8ce8d75d59c4ccceb6fcf26a7a55a7ec1505b0'
value:
  usd: 1805
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set an operator with setOperator whose key stays a plain account, and replace it before it takes real code.
evidence_level: bytecode
checks:
- id: fallback
  bytecode: '0x968de1a8ee18a1ec4723cb9262a0ae0c8708fe1f'
  has: '60066000905490610100'
  says: unknown selectors go to the fixed delegate in slot 6
  for:
  - notes
- id: slot7
  storage: '0x968de1a8ee18a1ec4723cb9262a0ae0c8708fe1f'
  slot: '0x7'
  is: '0x0000000000000000000000001f8ce8d75d59c4ccceb6fcf26a7a55a7ec1505b0'
  says: the owner
  for:
  - action
  - justification
- id: ownercode
  code: '0x1f8ce8d75d59c4ccceb6fcf26a7a55a7ec1505b0'
  is: empty
  says: the owner is a plain account
  for:
  - action
  - justification
- id: bsop
  bytecode: '0xbde98bce4a4ca1f93c984388a00578b966a5bdb2'
  has: 600080600160008473ffffffffffffffffffffffffffffffffffffffff16
  says: block submission looks up the recovered signer in the operator mapping
  for:
  - evidence-1
  - justification
  - what
- id: bsprefix
  bytecode: '0xbde98bce4a4ca1f93c984388a00578b966a5bdb2'
  has: 19457468657265756d205369676e6564204d6573736167653a0a
  says: block headers are signed as Ethereum signed messages
  for:
  - evidence-1
  - what
- id: setop
  selector: '0x968de1a8ee18a1ec4723cb9262a0ae0c8708fe1f'
  fn: setOperator(address,uint256)
  says: the owner sets operators
  for:
  - action
  - justification
- id: blocks
  call: '0x968de1a8ee18a1ec4723cb9262a0ae0c8708fe1f'
  fn: lastBlockNumber()(uint256)
  is: 0
  says: 0 blocks submitted
  for:
  - what
- id: deps
  call: '0x968de1a8ee18a1ec4723cb9262a0ae0c8708fe1f'
  fn: depositCounter()(uint256)
  is: 0
  says: 0 deposits
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x968de1a8ee18a1ec4723cb9262a0ae0c8708fe1f'
  is: '1000000000000000000'
  says: ETH held
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-968de1a8-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified plasma contract (near-copy of 0xc71d3638): no block, no deposit, 1 ETH; its ETH leaves
    only through exits from blocks the operator signs, and the live owner can set or replace the operator with setOperator.
    Moved to rotate-signer-before-migrating, PQ-17, INFORMATIONAL (the old upgrade-only claim was wrong: slot 6
    is set once). Candidate: how the 1 ETH arrived and who the operator is stay questions. Second-round refuter
    agreed with no objection.'
related: []
---

## What happens

This plasma contract holds 1 ETH but has no deposit and no submitted block, so nothing can exit yet. Blocks need an operator's ECDSA signature; an operator whose account takes real code cannot submit them.

## Evidence

- [Block storage](https://etherscan.io/address/0xbde98bce4a4ca1f93c984388a00578b966a5bdb2#code) recovers the block signer and requires it to be an operator.

## Reviewer notes

### Mechanism

Value leaves the plasma contract through exits of outputs in submitted blocks. Block storage accepts a block only when the recovered signer of its Ethereum-signed header is in its operator mapping; the contract's owner (a plain account) sets operators with setOperator. No block and no deposit exist here, so the 1 ETH cannot exit until the owner appoints an operator who submits blocks. Unknown selectors go to a fixed delegate in slot 6.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the old claim of a key replaceable only by upgrade: the operator is replaced by setOperator.

### Questions

- How did the 1 ETH arrive without a deposit (funding transaction), and who is the operator in block storage 0xbde98bce4a4ca1f93c984388a00578b966a5bdb2 (setOperator logs)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
