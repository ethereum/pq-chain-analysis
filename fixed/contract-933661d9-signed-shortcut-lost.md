---
id: contract-933661d9-signed-shortcut-lost
format: 2
title: Token permit stops working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder that moves its account to real code loses permit; approve still works, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x933661d99992125bafa757bd959538b62a826ee9'
  code: bytecode
  code_url: https://etherscan.io/address/0x933661d99992125bafa757bd959538b62a826ee9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4ec27af8ce6aace9459677d46ca30d7e159e20fe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Approve spenders with a direct approve call, not permit, before moving the account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x933661d99992125bafa757bd959538b62a826ee9'
  fn: name()(string)
  is: Function
  says: the token answers name() with Function
  for:
  - notes
- id: permitok
  call: '0x933661d99992125bafa757bd959538b62a826ee9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xb09A136E65fA43f53f074A600707Ddb07D3258fe'
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  - 4102444800
  - 27
  - '0xebb14e6143afabd30f785e4ddd16ede0ee2f1731ed8d2d6efcb3d9be47b2196d'
  - '0x66559b87ded929b3aa4f37825c660da6355366a17850f77420664d8e27b6b235'
  is: ''
  says: permit with a valid ECDSA signature from a throwaway key executes
  for:
  - evidence-1
  - what
- id: permitplain
  call: '0x933661d99992125bafa757bd959538b62a826ee9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000057AB'
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  - 4102444800
  - 27
  - '0xebb14e6143afabd30f785e4ddd16ede0ee2f1731ed8d2d6efcb3d9be47b2196d'
  - '0x66559b87ded929b3aa4f37825c660da6355366a17850f77420664d8e27b6b235'
  reverts_with: '0x4b800e46'
  says: permit with a wrong signature and an owner without code reverts
  for:
  - notes
- id: permitstub
  call: '0x933661d99992125bafa757bd959538b62a826ee9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000057AB'
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  - 4102444800
  - 27
  - '0xebb14e6143afabd30f785e4ddd16ede0ee2f1731ed8d2d6efcb3d9be47b2196d'
  - '0x66559b87ded929b3aa4f37825c660da6355366a17850f77420664d8e27b6b235'
  override:
    '0x00000000000000000000000000000000000057ab':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  reverts_with: '0x4b800e46'
  says: the same call reverts the same way when the owner has code that answers the ERC-1271 magic value
  for:
  - evidence-1
  - justification
  - what
- id: approvestub
  call: '0x933661d99992125bafa757bd959538b62a826ee9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x00000000000000000000000000000000000057AB'
  override:
    '0x00000000000000000000000000000000000057ab':
      code: '0x7f1626ba7e000000000000000000000000000000000000000000000000000000005f5260205ff3'
  is: true
  says: approve called from an address with code succeeds
  for:
  - action
  - justification
  - what
- id: noerc1271
  selector: '0x933661d99992125bafa757bd959538b62a826ee9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the code
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x933661d9, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-87, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL candidate at bytecode level; reader correction after a reviewer rejection
    (unproven: no live/dormant/closed statement): a sentence that the signed path is live (a valid permit signature
    executes at the block) was added, backed by the valid-signature call; refuter agreed on the earlier draft.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permitok executes a valid ECDSA permit (live); permitstub reverts identically with ERC-1271 code at the owner (one variable); approvestub succeeds from code; noerc1271 selector absent."
  claims: "6bda18509c389f05e55faa01e2e528669b6147e1efbb891720ebca6996297135"
related: []
---

## What happens

The token's permit is accepted only when ECDSA recovery returns the owner; it has no ERC-1271 branch. A holder whose account takes real code cannot sign a permit under EIP-8151, but approve from such an account still works. The signed path is live: a valid permit signature executes at the block.

## Evidence

- [Contract code](https://etherscan.io/address/0x933661d99992125bafa757bd959538b62a826ee9#code) is unverified; a valid permit signature is accepted and the same owner with ERC-1271 code is refused.

## Reviewer notes

### Mechanism

permitok: permit with a valid ECDSA signature executes. permitplain and permitstub: the same call with a wrong signature reverts with the same data whether the owner address has no code or has code answering the ERC-1271 magic value. noerc1271: the final ERC-1271 selector is absent from the code. approvestub: approve from an address with code works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for owners with real code: noerc1271 shows its selector absent and permitstub shows the stub is not asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
