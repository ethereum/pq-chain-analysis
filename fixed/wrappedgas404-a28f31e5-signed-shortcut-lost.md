---
id: wrappedgas404-a28f31e5-signed-shortcut-lost
format: 2
title: Permit signature is checked with ecrecover and approve is a direct call
status: confirmed
severity: INFORMATIONAL
justification: Permit compares an ecrecover result with the owner; the direct approve call is declared in the token.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa28f31e5f0134645ac771468a3e312219cdaa201'
  name: WrappedGas404
  code: verified
  code_url: https://etherscan.io/address/0xa28f31e5f0134645ac771468a3e312219cdaa201#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0xa28f31e5f0134645ac771468a3e312219cdaa201'
  file: contracts/WrappedGas404.sol
  has: contract WrappedGas404 is ERC20 {
  says: the contract declaration
  line: 6
  for:
  - name
- id: permit-hdr
  source: '0xa28f31e5f0134645ac771468a3e312219cdaa201'
  file: solady/src/tokens/ERC20.sol
  has: function permit(
  says: the permit function header
  line: 303
  for:
  - what
- id: permit-body
  source: '0xa28f31e5f0134645ac771468a3e312219cdaa201'
  file: solady/src/tokens/ERC20.sol
  has: let t := staticcall(gas(), 1, 0, 0x80, 0x20, 0x20)
  says: the whole permit body calls precompile address 1
  lines:
  - 303
  - 372
  for:
  - evidence-1
  - justification
  - what
- id: doc
  source: '0xa28f31e5f0134645ac771468a3e312219cdaa201'
  file: solady/src/tokens/ERC20.sol
  has: The `permit` function uses the ecrecover precompile (0x1).
  says: the source names precompile 1 ecrecover
  line: 14
  for:
  - what
- id: compare
  source: '0xa28f31e5f0134645ac771468a3e312219cdaa201'
  file: solady/src/tokens/ERC20.sol
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts unless the result of the precompile call equals the owner argument
  line: 357
  for:
  - evidence-1
  - justification
  - what
- id: act
  source: '0xa28f31e5f0134645ac771468a3e312219cdaa201'
  file: solady/src/tokens/ERC20.sol
  has: sstore(keccak256(0x2c, 0x34), value)
  says: permit stores the value as the spender's allowance
  line: 366
  for:
  - what
- id: deadline
  source: '0xa28f31e5f0134645ac771468a3e312219cdaa201'
  file: solady/src/tokens/ERC20.sol
  has: if gt(timestamp(), deadline) {
  says: permit reverts when the block time is above the deadline
  line: 318
  for:
  - notes
- id: nonce
  source: '0xa28f31e5f0134645ac771468a3e312219cdaa201'
  file: solady/src/tokens/ERC20.sol
  has: let nonceValue := sload(nonceSlot)
  says: permit loads the owner's nonce
  line: 330
  for:
  - notes
- id: approve-hdr
  source: '0xa28f31e5f0134645ac771468a3e312219cdaa201'
  file: solady/src/tokens/ERC20.sol
  has: function approve(address spender, uint256 amount)
  says: the direct approve header
  line: 172
  for:
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0xa28f31e5f0134645ac771468a3e312219cdaa201'
  file: solady/src/tokens/ERC20.sol
  has: sstore(keccak256(0x0c, 0x34), amount)
  says: approve stores the amount as the allowance of the spender over the caller's tokens
  line: 179
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0xa28f31e5f0134645ac771468a3e312219cdaa201'
  has: 1626ba7e
  absent: true
  says: the runtime holds no 1626ba7e bytes (the ERC-1271 selector)
  for:
  - what
- id: supply
  call: '0xa28f31e5f0134645ac771468a3e312219cdaa201'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply reads 0
  for:
  - what
- id: nonce0
  call: '0xa28f31e5f0134645ac771468a3e312219cdaa201'
  fn: nonces(address)(uint256)
  args:
  - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0'
  says: a throwaway key's nonce reads 0
  for:
  - notes
- id: valid
  call: '0xa28f31e5f0134645ac771468a3e312219cdaa201'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000006400000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b2ac411920438594023034fa38a79240c508ed94c4afbd06455177c4d4ef9347655cd0167a1d7826989f6b3d45b4590a1a98c5ddab2e40247558913d795b00f0f'
  is: 0x
  says: permit with a valid signature from the throwaway key returns
  for:
  - what
- id: changed
  call: '0xa28f31e5f0134645ac771468a3e312219cdaa201'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000006500000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b2ac411920438594023034fa38a79240c508ed94c4afbd06455177c4d4ef9347655cd0167a1d7826989f6b3d45b4590a1a98c5ddab2e40247558913d795b00f0f'
  reverts_with: '0xddafbaef'
  says: permit with a changed value reverts
  for:
  - what
- id: stub-bad
  call: '0xa28f31e5f0134645ac771468a3e312219cdaa201'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000006500000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b2ac411920438594023034fa38a79240c508ed94c4afbd06455177c4d4ef9347655cd0167a1d7826989f6b3d45b4590a1a98c5ddab2e40247558913d795b00f0f'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0xddafbaef'
  says: with the owner holding code that returns the ERC-1271 magic value, the same changed call reverts the same
    way
  for:
  - what
- id: approve-code
  call: '0xa28f31e5f0134645ac771468a3e312219cdaa201'
  fn: approve(address,uint256)(bool)
  args:
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  - 100
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: approve called from an address holding code returns true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xa28f31e5, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit compares an ecrecover result with the owner; the direct approve call
    is declared in the token.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit ecrecover compare (ERC20.sol:357) and direct approve (:172,:179) are read; valid permit returns on the node, so the signed path is live; no ERC-1271 branch."
  claims: "e7bebce8981061a43110dc814984f72216dd752d7de0f2cf238f86d9fb1ba2e1"
related: []
---

## What happens

Permit calls the ecrecover precompile and reverts unless the result equals the owner argument; it then stores the spender's allowance. The token declares approve; called from an address holding code it returns true. Total supply reads 0; a valid permit returns, a changed value reverts.

## Evidence

- [permit](https://etherscan.io/address/0xa28f31e5f0134645ac771468a3e312219cdaa201#code) calls the precompile at line 351 and compares the result with the owner at line 357.
- [approve](https://etherscan.io/address/0xa28f31e5f0134645ac771468a3e312219cdaa201#code) is declared at line 172 and stores the allowance at line 179.

## Reviewer notes

### Mechanism

permit-hdr, permit-body, doc, compare and act show the signed path; deadline and nonce show its guards; valid and changed show it runs for a valid signature; stub-bad shows an owner address holding code that returns the magic value is not asked; approve-hdr, approve-act and approve-code show the direct twin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no1271 reads no 1626ba7e bytes and stub-bad reverts the same with a code-holding owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
