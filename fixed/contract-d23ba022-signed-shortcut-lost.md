---
id: contract-d23ba022-signed-shortcut-lost
format: 2
title: WETH wrapper holders whose accounts take real code lose signed transfers
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses signed transfers but keeps direct transfer and withdraw.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd23ba02253d078584ff5d1f6e850e97a6ce3e684'
  code: bytecode
  code_url: https://etherscan.io/address/0xd23ba02253d078584ff5d1f6e850e97a6ce3e684#code
  proxy_of: '0xf82c97b0f81cf979834b6479eb16a94a78e0c211'
  copies: 4
  family: ba86aea9941f42357465c591ded8e9ad
  upgradeable: 'yes'
  admin: '0xe8f6ce46c5e03d0cbb337c7f8607adcb86798853'
value:
  usd: 67816
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move or withdraw tokens by direct call before a holder's account takes real code; no token is outstanding
  now.
evidence_level: bytecode
checks:
- id: signer-is-field0
  bytecode: '0xf82c97b0f81cf979834b6479eb16a94a78e0c211'
  has: 610b77908b018b612ef7565b828a8a8a611d5a56
  says: a signed path decodes the struct's first address and passes it to the signature routine as the expected
    signer
  for:
  - evidence-1
  - justification
  - what
- id: invalid-sig
  bytecode: '0xf82c97b0f81cf979834b6479eb16a94a78e0c211'
  has: 4d49503731323a20494e56414c49445f5349474e4154555245
  says: 'the routine reverts with MIP712: INVALID_SIGNATURE when the recovered address differs'
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xd23ba02253d078584ff5d1f6e850e97a6ce3e684'
  fn: totalSupply()(uint256)
  is: 0
  says: no token is outstanding at the block
  for:
  - action
  - what
- id: under
  call: '0xd23ba02253d078584ff5d1f6e850e97a6ce3e684'
  fn: underlying()(address)
  is: '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  says: the token wraps WETH
  for:
  - what
- id: twp
  selector: '0xf82c97b0f81cf979834b6479eb16a94a78e0c211'
  fn: transferWithPermit((address,address,uint256,uint256,uint256),uint8,bytes32,bytes32)
  says: the implementation has a signed transfer
  for:
  - what
- id: direct-transfer
  selector: '0xf82c97b0f81cf979834b6479eb16a94a78e0c211'
  fn: transfer(address,uint256)
  says: a holder can transfer by direct call
  for:
  - action
  - justification
  - what
- id: direct-withdraw
  selector: '0xf82c97b0f81cf979834b6479eb16a94a78e0c211'
  fn: withdraw(uint256)
  says: a holder can withdraw by direct call
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d23ba022-b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the 37.58 WETH is backed by no token (supply 0); the operator (the EOA that owns the ProxyAdmin
    and holds DEFAULT_ADMIN_ROLE, which can grant MINTER_ROLE, mint and withdraw) controls it, so whose should be
    empty (not established) or operator, not users (the card was edited after this answer)'
- who: reader-26, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An upgradeable token proxy (unverified implementation 0xf82c97b0): its signed transfer accepts
    only a signature whose single ecrecover result equals the signed struct''s first address, the holder ("MIP712:
    INVALID_SIGNATURE" otherwise), with no ERC-1271 selector; transfer and withdraw stay open as direct calls. A
    holder whose account takes real code loses only the signed path: a migration notice (PQ-19), re-rated from the
    old LOW to INFORMATIONAL, a candidate on bytecode evidence. totalSupply is 0 at the block. The first author
    left a question; the reader sent it back with the first refuter''s bytecode reading, and a fresh author wrote
    this card. Its refuter objected to whose users: with no supply no holder has a claim on the 37.58 WETH held;
    the reader agreed and left whose empty. The PayId payment and other signed functions are not covered by this
    card.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transferWithPermit (0x589c158e) passes struct field 0 to the ecrecover routine and debits it; transfer and withdraw(0) from a holder succeed by direct call at the block"
  claims: "fb57d798e62e90fd52695f640773bd5b7d78fd6d2084d23dd4abde8361b2816b"
related: []
---

## What happens

This token wraps WETH and lets a holder move tokens with a signed message that someone else submits. The signature must recover to the holder; one whose account takes real code can no longer sign, but can still call transfer and withdraw. No token is outstanding at the block.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0xf82c97b0f81cf979834b6479eb16a94a78e0c211#code) checks the signed message's first address against the recovered signer.

## Reviewer notes

### Mechanism

Unverified implementation behind an EIP-1967 proxy. Its one ecrecover sits in a routine (0x1d5a) that reverts with 'MIP712: INVALID_SIGNATURE' unless the recovered address equals an address passed in. At the signed-transfer call site that address is the first field of the calldata struct (decoder 0x2ef7, offset 0), which is also the debited account; the second field is the recipient. transfer and withdraw remain for direct calls.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a role key behind the signed path: the expected signer passed to the recovery routine is the struct's first address, the holder debited.
- Ruled out: holders at stake: totalSupply is 0 at the block; the 37.58 WETH the address holds is not on a signed holder path.
- Ruled out: copies: 3 other addresses run this code; their state is their own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
