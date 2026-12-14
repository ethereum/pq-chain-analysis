---
id: uniswapv2pair-7be5fe07-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit only; approve from the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7be5fe07995635ee6670ab56f50799ad0343a7d9'
  name: UniswapV2Pair
  code: verified
  code_url: https://etherscan.io/address/0x7be5fe07995635ee6670ab56f50799ad0343a7d9#code
  copies: 4
  family: cf770809b267dcf5e150d23a6dcce2e5
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with approve from your own account before moving it to real code.
evidence_level: bytecode
checks:
- id: supply
  call: '0x7be5fe07995635ee6670ab56f50799ad0343a7d9'
  says: the pool's token supply is held by someone (nonzero)
  fn: totalSupply()(uint256)
  is: 199800199801
  for:
  - what
- id: ok
  call: '0x7be5fe07995635ee6670ab56f50799ad0343a7d9'
  says: permit accepts a valid signature of an owner with no code
  data: '0xd505accf0000000000000000000000008d0686e8976bfc295f2d89ada0b4fde58b60ff0c000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b419236e6de2d62040bf4fa097b28368efdc7b7c692c96583c34dce200568b2c31022e41878fcac161d0d6e0e1c84486f7b1dd0357c6aa4d324ab3b93425cbfa3'
  is: ''
  for:
  - evidence-1
  - what
- id: ok-code
  call: '0x7be5fe07995635ee6670ab56f50799ad0343a7d9'
  says: permit still accepts a valid signature when the owner address holds code that answers the ERC-1271 magic
    value
  data: '0xd505accf0000000000000000000000008d0686e8976bfc295f2d89ada0b4fde58b60ff0c000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b419236e6de2d62040bf4fa097b28368efdc7b7c692c96583c34dce200568b2c31022e41878fcac161d0d6e0e1c84486f7b1dd0357c6aa4d324ab3b93425cbfa3'
  override:
    '0x8d0686e8976bfc295f2d89ada0b4fde58b60ff0c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: ''
  for:
  - notes
- id: bad
  call: '0x7be5fe07995635ee6670ab56f50799ad0343a7d9'
  says: permit refuses a signature made by another key
  data: '0xd505accf0000000000000000000000008d0686e8976bfc295f2d89ada0b4fde58b60ff0c000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b375a43da7b5a92191f462e9f27b9fdf78434aec490a2c906954f1be3d9eefc1c6757376f4b57cd1a57daf0ca9aece0ff6ccadbba5bdafa9a3cddf3f079623dcf'
  reverts: true
  for:
  - notes
- id: bad-code
  call: '0x7be5fe07995635ee6670ab56f50799ad0343a7d9'
  says: permit refuses another key's signature even when the owner holds code answering the ERC-1271 magic value
  data: '0xd505accf0000000000000000000000008d0686e8976bfc295f2d89ada0b4fde58b60ff0c000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b375a43da7b5a92191f462e9f27b9fdf78434aec490a2c906954f1be3d9eefc1c6757376f4b57cd1a57daf0ca9aece0ff6ccadbba5bdafa9a3cddf3f079623dcf'
  reverts: true
  override:
    '0x8d0686e8976bfc295f2d89ada0b4fde58b60ff0c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: approve
  call: '0x7be5fe07995635ee6670ab56f50799ad0343a7d9'
  says: the holder's own approve call works
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1000'
  from: '0x8d0686e8976bfc295f2d89ada0b4fde58b60ff0c'
  is: true
  for:
  - notes
- id: approve-code
  call: '0x7be5fe07995635ee6670ab56f50799ad0343a7d9'
  says: the holder's own approve call works when its account holds code
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1000'
  override:
    '0x8d0686e8976bfc295f2d89ada0b4fde58b60ff0c':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  from: '0x8d0686e8976bfc295f2d89ada0b4fde58b60ff0c'
  is: true
  for:
  - action
  - justification
  - what
- id: name
  source: '0x7be5fe07995635ee6670ab56f50799ad0343a7d9'
  file: UniswapV2Pair.sol
  line: 468
  has: contract UniswapV2Pair is UniswapV2ERC20 {
  says: the verified source declares this contract's name
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x7be5fe07, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: header/evidence-1: card says code verified, but dossier facts show unverified; should say bytecode
    and not cite verified source; what-2: ''never asked to vouch'' is backed only by stub runs; the bytecode selector-absent
    check (no ERC-1271) should be added; title/contract: name() reads SoneSwap LP Token V1, card says unnamed (the
    card was edited after this answer)'
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works. The first refuter doubted the verified header and wanted the contract name
    stated; the header facts are the tool''s and the reviewer re-reads them.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit live (supply 199800199801, ok accepts valid sig); bad-code reverts with ERC-1271 stub at owner; approve and approve-code from holder return true"
  claims: "8396e8e0e1b1195ff23d24ef825261aefb450982f21306024010c0e18c0242f7"
related: []
---

## What happens

The token's total supply is nonzero and permit accepts a valid owner signature. Code at the owner is never asked to vouch for a signature; approve from the holder still works.

## Evidence

- [Contract code](https://etherscan.io/address/0x7be5fe07995635ee6670ab56f50799ad0343a7d9#code) on the explorer.

## Reviewer notes

### Mechanism

ok accepts a valid signature; bad and bad-code refuse another key's signature with and without code at the owner that returns the ERC-1271 magic value, so the stub is never asked. approve and approve-code show the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ok-code: an owner with code is accepted with a valid ECDSA signature today; no ERC-1271 branch appears in bad-code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
