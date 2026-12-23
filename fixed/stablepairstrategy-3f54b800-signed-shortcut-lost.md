---
id: stablepairstrategy-3f54b800-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit needs the precompile's result to equal owner; approve is a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3f54b80074e0b97a617f9871d8cee62ec82245df'
  name: StablePairStrategy
  code: verified
  code_url: https://etherscan.io/address/0x3aa53771d9d9fea1ab0df8659c6b00c0f8d6b2d6#code
  proxy_of: '0x3aa53771d9d9fea1ab0df8659c6b00c0f8d6b2d6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x89c56bd7ed04a22d87f9532eee457afedc74a26f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x3aa53771d9d9fea1ab0df8659c6b00c0f8d6b2d6'
  file: src/StablePairStrategy.sol
  says: the implementation source declares this contract name
  has: contract StablePairStrategy is
  line: 33
  for:
  - name
- id: impl
  storage: '0x3f54b80074e0b97a617f9871d8cee62ec82245df'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003aa53771d9d9fea1ab0df8659c6b00c0f8d6b2d6'
  says: the EIP-1967 implementation slot holds the implementation address
  for:
  - proxy_of
- id: permit-hdr
  source: '0x3aa53771d9d9fea1ab0df8659c6b00c0f8d6b2d6'
  file: lib/solady/src/tokens/ERC20.sol
  says: header of permit
  has: function permit(
  line: 389
  for:
  - what
- id: permit-body
  source: '0x3aa53771d9d9fea1ab0df8659c6b00c0f8d6b2d6'
  file: lib/solady/src/tokens/ERC20.sol
  says: the whole permit body calls the precompile at address 1 and mentions the ecrecover result
  has: If the ecrecover succeeds
  lines:
  - 389
  - 469
  for:
  - evidence-1
- id: permit-call
  source: '0x3aa53771d9d9fea1ab0df8659c6b00c0f8d6b2d6'
  file: lib/solady/src/tokens/ERC20.sol
  says: permit calls the precompile at address 1
  has: staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  line: 448
  for:
  - what
- id: permit-cmp
  source: '0x3aa53771d9d9fea1ab0df8659c6b00c0f8d6b2d6'
  file: lib/solady/src/tokens/ERC20.sol
  says: permit compares the returned address with owner
  has: if iszero(eq(mload(returndatasize()), owner)) {
  line: 454
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x3aa53771d9d9fea1ab0df8659c6b00c0f8d6b2d6'
  file: lib/solady/src/tokens/ERC20.sol
  says: permit stores value in the allowance slot
  has: sstore(keccak256(0x2c, 0x34), value)
  line: 463
  for:
  - notes
- id: approve-hdr
  source: '0x3aa53771d9d9fea1ab0df8659c6b00c0f8d6b2d6'
  file: lib/solady/src/tokens/ERC20.sol
  says: header of approve
  has: function approve(address spender, uint256 amount)
  line: 186
  for:
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0x3aa53771d9d9fea1ab0df8659c6b00c0f8d6b2d6'
  file: lib/solady/src/tokens/ERC20.sol
  says: approve stores amount in the allowance slot of the caller
  has: sstore(keccak256(0x0c, 0x34), amount)
  line: 203
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x3aa53771d9d9fea1ab0df8659c6b00c0f8d6b2d6'
  has: 1626ba7e
  absent: true
  says: selector 1626ba7e is absent from the implementation runtime code
  for:
  - justification
  - what
- id: no1271-sel
  selector: '0x3aa53771d9d9fea1ab0df8659c6b00c0f8d6b2d6'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the isValidSignature selector is absent from the implementation runtime code
  for:
  - notes
- id: supply
  call: '0x3f54b80074e0b97a617f9871d8cee62ec82245df'
  fn: totalSupply()(uint256)
  is: '0'
  says: totalSupply() reads 0
  for:
  - what
- id: run-ok
  call: '0x3f54b80074e0b97a617f9871d8cee62ec82245df'
  data: '0xd505accf000000000000000000000000e77d48b8dccf400ab9f94c24b9418aecb615d00500000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c5b57ed1871925ec2f0684f257662369a3a9a39d08cd7f4a4b2edd7b46ad913de18a7185dabc84d4bf64c1e18c03b752649986cab476594e4fd6dd39be2b58846'
  is: 0x
  says: permit with a valid signature of a throwaway key and deadline 4102444800 returns without reverting
  for:
  - what
- id: run-bad
  call: '0x3f54b80074e0b97a617f9871d8cee62ec82245df'
  data: '0xd505accf000000000000000000000000e77d48b8dccf400ab9f94c24b9418aecb615d00500000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c5b57ed1871925ec2f0684f257662369a3a9a39d08cd7f4a4b2edd7b46ad913ff18a7185dabc84d4bf64c1e18c03b752649986cab476594e4fd6dd39be2b58846'
  reverts_with: '0xddafbaef'
  says: the same call with one byte of r changed reverts with data 0xddafbaef
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x3f54b800, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit needs the precompile''s result to equal owner; approve is a direct
    call.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via precompile 1 and compares to owner (ERC20.sol:448,454); direct approve stores amount (203); run-ok/run-bad show permit live at the block; 1271 absent."
  claims: "e27b7d5f85ac4c35e327291aec9c45e70bf916305b6217ec1b7992f979f3b062"
related: []
---

## What happens

permit calls the precompile at address 1 and requires its result to equal owner. Selector 1626ba7e is absent. approve is declared and stores amount at line 203. totalSupply() reads 0; a valid signature passes and a changed r reverts.

## Evidence

- [permit](https://etherscan.io/address/0x3aa53771d9d9fea1ab0df8659c6b00c0f8d6b2d6#code) compares the precompile's result with owner.
- [approve](https://etherscan.io/address/0x3aa53771d9d9fea1ab0df8659c6b00c0f8d6b2d6#code) stores amount in the caller's allowance slot.

## Reviewer notes

### Mechanism

permit-hdr, permit-body, permit-call and permit-cmp show the signed path; permit-act shows it stores value; approve-hdr and approve-act show the direct twin; no1271 and no1271-sel show the selectors absent; run-ok and run-bad show permit runs at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no1271 and no1271-sel read the selectors absent from the implementation code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
