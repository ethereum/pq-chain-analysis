---
id: contract-b8eab4a0-7702-own-key-only
format: 2
title: Account logic accepts a signature that recovers to the account itself
status: candidate
severity: INFORMATIONAL
justification: Accepts its own key's signature and refuses another's; real code would stop that under EIP-8151.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8eab4a005b692f3dbc1dc11103d743c8bf870e2'
  code: bytecode
  code_url: https://etherscan.io/address/0xb8eab4a005b692f3dbc1dc11103d743c8bf870e2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic with another key, before giving the account real code.
evidence_level: bytecode
checks:
- id: sel
  selector: '0xb8eab4a005b692f3dbc1dc11103d743c8bf870e2'
  fn: isValidSignature(bytes32,bytes)
  says: the code has the isValidSignature selector
  for:
  - evidence-1
  - what
- id: own
  call: '0x17312804b0c02c4730ca6eb9855587cc414794d4'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x5e97d4ac6991c5313879571abf924d70d7e0bcfd11fe2af5df71ec5049d2d2cf037a84593270fcc9cf8955a5ab7a9bbc1edd9be6053332694cb40e03fffc8f421b'
  is: '0x1626ba7e'
  override:
    '0x17312804b0c02c4730ca6eb9855587cc414794d4':
      code: '0xef0100b8eab4a005b692f3dbc1dc11103d743c8bf870e2'
  says: 'account given the delegation: its own key''s signature returns the magic value'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: other
  call: '0x17312804b0c02c4730ca6eb9855587cc414794d4'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x9cabcdab7118845d6177de46f7c60446e4c59c7c8d05c2a0f65e8797331d21117690e1d8dc089538079585b0f6839ec6db21569d49ab728ceaa60f241e928da71c'
  is: '0x00000000'
  override:
    '0x17312804b0c02c4730ca6eb9855587cc414794d4':
      code: '0xef0100b8eab4a005b692f3dbc1dc11103d743c8bf870e2'
  says: 'same account: another key''s signature returns zero'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stub
  call: '0x17312804b0c02c4730ca6eb9855587cc414794d4'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x9cabcdab7118845d6177de46f7c60446e4c59c7c8d05c2a0f65e8797331d21117690e1d8dc089538079585b0f6839ec6db21569d49ab728ceaa60f241e928da71c'
  is: '0x00000000'
  override:
    '0x17312804b0c02c4730ca6eb9855587cc414794d4':
      code: '0xef0100b8eab4a005b692f3dbc1dc11103d743c8bf870e2'
    '0x4465efad62ca79049788c15c53664f554ea6093a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'same, with code answering the magic value at the other key''s address: still zero'
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb8eab4a005b692f3dbc1dc11103d743c8bf870e2'
  is: '0'
  says: the address's ETH balance reads 0
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0xb8eab4a0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: Accepts its own key''s signature and refuses another''s; real code would
    stop that under EIP-8151. (candidate); the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own/other/stub differentials on the delegated account (only the signer changes; stub sits at the other signature's recovered address 0x4465\u2026) back every sentence; sel backs the selector."
  claims: "fc1cc9f98ec36784c307a7cfa82d72123a64a732c44696ffd2a6f004904c71b4"
related: []
---

## What happens

The code has an ERC-1271 isValidSignature function. An account given the delegation answers the magic value for a signature by its own key and zero for one other key's, even when the other key's address holds code that answers the magic value.

## Evidence

- [Code page](https://etherscan.io/address/0xb8eab4a005b692f3dbc1dc11103d743c8bf870e2#code) with the isValidSignature selector; the account's own key passes, another key's does not.

## Reviewer notes

### Mechanism

own: an account given the delegation returns the magic value for a signature over a hash by its own key. other: the same call with another key's signature returns zero. stub: the same, with code that answers the magic value at the other key's address, still returns zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: balance: the address's ETH balance reads 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
