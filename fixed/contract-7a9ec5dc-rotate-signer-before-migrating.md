---
id: contract-7a9ec5dc-rotate-signer-before-migrating
format: 2
title: Signed call checks the signature against a stored promo signer
status: candidate
severity: INFORMATIONAL
justification: The stored key's signature passes; code answering ERC-1271 at its address does not make another signature
  pass.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14'
  code: bytecode
  code_url: https://etherscan.io/address/0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfdfdb1ed2cef145554034b65af11410dffe95d61'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
evidence_level: bytecode
checks:
- id: own
  call: '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14'
  data: '0x66d7e2150000000000000000000000001111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4844868b55853e2955ea6bfb53c66996d9735caed4a90438d1167d40fe3330b46500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001abababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000006afd11df000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000004146bc5e21d2eb4e589552ec52cf682a2ceec2619ac28bdc2cbed89e72232b6e572614076a10502c784b14111f284e50c329888853a08e1b4000f0a40b9876a8d41b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  says: with a key in the promo signer slot and the payer's token allowance to the contract set, the call returns
    for that key's signature
  override:
    '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x000000000000000000000000fdb3059dc256f485ab76b35421496b6b0a2ef9b9'
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x16314d48103bd8b7483075d9450b2076484380fe4fe9eda8264710ea4e667e73': '0x000000000000000000000000000000000000000000000000000000e8d4a51000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14'
  data: '0x66d7e2150000000000000000000000001111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4844868b55853e2955ea6bfb53c66996d9735caed4a90438d1167d40fe3330b46500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001abababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000006afd11df0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041cae4fe2601307279c9e68d786fd736c68c70f55b112b75e5c4533ce4f271e6c718fc9dd333b3d932f8e8d194fe2d0fad6ba80c8ca956dcf9efa6e68c0da560fd1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  says: the same call with another key's signature reverts with 0xc1ed23a1
  override:
    '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x000000000000000000000000fdb3059dc256f485ab76b35421496b6b0a2ef9b9'
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x16314d48103bd8b7483075d9450b2076484380fe4fe9eda8264710ea4e667e73': '0x000000000000000000000000000000000000000000000000000000e8d4a51000'
  reverts_with: '0xc1ed23a1'
  for:
  - evidence-1
  - what
- id: no-allowance
  call: '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14'
  data: '0x66d7e2150000000000000000000000001111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4844868b55853e2955ea6bfb53c66996d9735caed4a90438d1167d40fe3330b46500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001abababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000006afd11df000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000004146bc5e21d2eb4e589552ec52cf682a2ceec2619ac28bdc2cbed89e72232b6e572614076a10502c784b14111f284e50c329888853a08e1b4000f0a40b9876a8d41b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  says: the same call without the allowance reverts with 0x2a1b2dd8
  override:
    '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x000000000000000000000000fdb3059dc256f485ab76b35421496b6b0a2ef9b9'
  reverts_with: '0x2a1b2dd8'
  for:
  - evidence-1
  - what
- id: zero
  call: '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14'
  data: '0x66d7e2150000000000000000000000001111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4844868b55853e2955ea6bfb53c66996d9735caed4a90438d1167d40fe3330b46500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001abababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000006afd11df000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000004146bc5e21d2eb4e589552ec52cf682a2ceec2619ac28bdc2cbed89e72232b6e572614076a10502c784b14111f284e50c329888853a08e1b4000f0a40b9876a8d41b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  says: with the allowance set and the promo signer slot left as at the block, the call reverts with 0xc1ed23a1
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x16314d48103bd8b7483075d9450b2076484380fe4fe9eda8264710ea4e667e73': '0x000000000000000000000000000000000000000000000000000000e8d4a51000'
  reverts_with: '0xc1ed23a1'
  for:
  - evidence-2
  - what
- id: stub
  call: '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14'
  data: '0x66d7e2150000000000000000000000001111111111111111111111111111111111111111000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4844868b55853e2955ea6bfb53c66996d9735caed4a90438d1167d40fe3330b46500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001abababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000006afd11df0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041cae4fe2601307279c9e68d786fd736c68c70f55b112b75e5c4533ce4f271e6c718fc9dd333b3d932f8e8d194fe2d0fad6ba80c8ca956dcf9efa6e68c0da560fd1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  says: another key's signature still reverts when the promo signer address holds code that answers the ERC-1271
    magic value
  override:
    '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x000000000000000000000000fdb3059dc256f485ab76b35421496b6b0a2ef9b9'
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x16314d48103bd8b7483075d9450b2076484380fe4fe9eda8264710ea4e667e73': '0x000000000000000000000000000000000000000000000000000000e8d4a51000'
    '0xfdb3059dc256f485ab76b35421496b6b0a2ef9b9':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0xc1ed23a1'
  for:
  - justification
- id: allowance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14'
  is: '0'
  says: the token allowance from the payer address to the contract reads 0 at the block
  for:
  - what
- id: allowance-slot
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14'
  override:
    '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48':
      stateDiff:
        '0x16314d48103bd8b7483075d9450b2076484380fe4fe9eda8264710ea4e667e73': '0x000000000000000000000000000000000000000000000000000000e8d4a51000'
  is: '1000000000000'
  says: with that storage slot set the allowance reads 1,000,000,000,000
  for:
  - what
- id: promo
  call: '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14'
  fn: promoSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the promo signer reads the zero address at the block
  for:
  - evidence-2
  - what
- id: promo-slot
  call: '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14'
  fn: promoSigner()(address)
  override:
    '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x0000000000000000000000006666666666666666666666666666666666666666'
  is: '0x6666666666666666666666666666666666666666'
  says: with slot 7 overridden to a throwaway address, promoSigner() returns that same address
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: setter-selector
  selector: '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14'
  fn: setPromoSigner(address)
  says: the runtime code has the selector of setPromoSigner(address)
  for:
  - notes
- id: owner
  call: '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14'
  fn: owner()(address)
  is: '0xfdfdb1ed2cef145554034b65af11410dffe95d61'
  says: owner() returns this address
  for:
  - what
- id: owner-code
  code: '0xfdfdb1ed2cef145554034b65af11410dffe95d61'
  is: contract
  says: the address owner() returns holds code
  for:
  - notes
- id: setter-owner
  call: '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14'
  data: '0xe01c089e0000000000000000000000001111111111111111111111111111111111111111'
  from: '0xfdfdb1ed2cef145554034b65af11410dffe95d61'
  is: 0x
  says: setPromoSigner(address) called from the owner() address does not revert
  for:
  - evidence-2
  - what
- id: setter-stranger
  call: '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14'
  data: '0xe01c089e0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0xe2517d3f'
  says: the same call from another address reverts with 0xe2517d3f
  for:
  - what
- id: no-1271
  bytecode: '0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector 0x1626ba7e is not in the runtime code
  for:
  - justification
- id: owner-safe
  call: '0xfdfdb1ed2cef145554034b65af11410dffe95d61'
  fn: getOwners()(address[])
  is:
  - '0x483a4244fbb789d7f8159b0d3fbfd2a3c66d8356'
  - '0xc545f06fa83fed74a0321df4dbe72c4cb666d454'
  - '0x3eb1708faf0bd596a54f4aeaea1fe88f027e95f7'
  says: the owner address reports three owner addresses
  for:
  - what
- id: owner-threshold
  call: '0xfdfdb1ed2cef145554034b65af11410dffe95d61'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner address reports a threshold of 2
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x7a9ec5dc, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored key''s signature passes; code answering ERC-1271 at its address
    does not make another signature pass. (candidate); the refuter was agree, with no objections.'
- who: "reader-92"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: own/other pair (calldata identical except the signature bytes, checked) with promo-slot override shows pass for the stored key and revert 0xc1ed23a1 for another; zero/promo read the signer as zero and the call reverting; setter-owner/setter-stranger and owner() show who can call the setter; owner-safe/owner-threshold back three owners and threshold 2; stub plus no-1271 back the ERC-1271 sentence. The card states what it reads (signer zero, call reverts) and leaves the money and setter effects as open questions of a candidate."
  claims: "05c1f37b21b6a2a226b2771f96eb5e22a226b5c22088d26e2540e3ec8db8bdd5"
related: []
---

## What happens

With a key in the promo signer slot and the payer's allowance set, selector 0x66d7e215 passes for that key's signature and reverts for another's. The promo signer reads zero, and the call reverts. The owner, reporting three owners and threshold 2, can call setPromoSigner(address); a stranger cannot.

## Evidence

- [Code page](https://etherscan.io/address/0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14#code): unverified; with the allowance set, a key in the promo signer slot passes and another key reverts.
- [Code page](https://etherscan.io/address/0x7a9ec5dc2e5a29f733a28b7705cb4bb4ae2fda14#code): the promo signer reads the zero address and the call reverts; owner() can call the setter.

## Reviewer notes

### Mechanism

own and other differ only in the signature; no-allowance differs from own only in the allowance slot; zero differs from own only in the promo signer slot; stub differs from other only in code at the promo signer address; setter-owner and setter-stranger differ only in the caller; promo-slot differs from promo only by overriding slot 7 with a throwaway address, which promoSigner() then returns.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stub shows another key's signature reverts with code answering the magic value at the stored address, and no-1271 shows the selector 0x1626ba7e absent.
- Ruled out: A guard before the signature: own returns with the allowance and the promo signer slot set.

### Questions

- What the call moves, and whose money it is, is not read here. Other signed entries of this code are unread.
- What setPromoSigner writes was not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
