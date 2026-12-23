---
id: pendleaurawstethankreth-b5cd0900-signed-shortcut-lost
format: 2
title: Permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; the holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5cd090010d4735f18306eb680d898ef9f36f044'
  name: PendleAuraWstethAnkreth
  code: verified
  code_url: https://etherscan.io/address/0xb5cd090010d4735f18306eb680d898ef9f36f044#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Approve spenders by calling approve from the account itself before moving that account to real code; do
  not rely on permit.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb5cd090010d4735f18306eb680d898ef9f36f044'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 53
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers its signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: live
  call: '0xb5cd090010d4735f18306eb680d898ef9f36f044'
  says: a permit signed by the owner's own key executes at the block
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000005ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b423d76f6da280f6e4615392e15e4f8fcefc150ca9ede17b229ba187e8cdcccdf50c4e9f562e759b1d73bfd1434586a539adfa4eac318cad68d430b47523a5678'
  is: 0x
  for:
  - what
- id: bad
  call: '0xb5cd090010d4735f18306eb680d898ef9f36f044'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x1111111111111111111111111111111111111111'
  - '5'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x423d76f6da280f6e4615392e15e4f8fcefc150ca9ede17b229ba187e8cdcccdf'
  - '0x50c4e9f562e759b1d73bfd1434586a539adfa4eac318cad68d430b47523a5678'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a signature that is not the owner's is refused
  for:
  - notes
- id: stub
  call: '0xb5cd090010d4735f18306eb680d898ef9f36f044'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3333333333333333333333333333333333333333'
  - '0x1111111111111111111111111111111111111111'
  - '5'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x423d76f6da280f6e4615392e15e4f8fcefc150ca9ede17b229ba187e8cdcccdf'
  - '0x50c4e9f562e759b1d73bfd1434586a539adfa4eac318cad68d430b47523a5678'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: with code at the owner that answers the ERC-1271 magic value, the same call is refused the same way
  for:
  - what
- id: approve
  call: '0xb5cd090010d4735f18306eb680d898ef9f36f044'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '5'
  from: '0x2222222222222222222222222222222222222222'
  is: true
  says: approve works when the account calls it directly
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
- who: r-0xb5cd0900, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit or signed route is ECDSA-only (no ERC-1271 branch: a same-call
    differential with and without code at the owner) while the direct call (approve, delegate or vote) still works;
    the card states its live or dormant state from the guards read; unverified code stays a candidate at bytecode
    level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit ECDSA.recover then require(signer == owner) (PendleERC20Permit.sol:53-54); live permit succeeds, ERC-1271 stub owner still reverts, direct approve works"
  claims: "32bab212f7b9c1cad8b101dfb55fccbbfac4947c3b4cc2c35465a48e9365d01e"
related: []
---

## What happens

The permit function recovers its signer with ECDSA only and requires the result to equal the owner. An owner whose account takes real code can no longer sign a permit, but approve still works from it; an EIP-7702 delegation is not affected.

## Evidence

- [permit](https://etherscan.io/address/0xb5cd090010d4735f18306eb680d898ef9f36f044#code) recovers the signer with ECDSA and compares it with the owner.

## Reviewer notes

### Mechanism

ecdsa: permit recovers the signer with ECDSA and requires it to equal the owner; the function carries no pause or sale guard. live: a permit signed by a throwaway key for its own address succeeds at the block. bad and stub: the same call with a signature that does not belong to the owner reverts, with and without code that answers the ERC-1271 magic value at the owner, so no ERC-1271 branch is asked. approve: approve works from an account directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the stub check reverts the same as the check without code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
