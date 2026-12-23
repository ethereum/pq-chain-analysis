---
id: sesh-9c9679f2-signed-shortcut-lost
format: 2
title: Permit recovers an ECDSA signer and compares it with the owner
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers a signer with ECDSA and compares it with the owner; the direct approve is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  name: SESH
  code: verified
  code_url: https://etherscan.io/address/0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4#code
  copies: 2
  family: 7ec5c840867d13074ef44faec587220e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  file: contracts/SESH.sol
  has: contract SESH is ERC20, ERC20Permit, Shared {
  says: the contract declaration line
  line: 12
  for:
  - name
- id: permit-head
  source: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: function permit(
  says: header of permit
  line: 44
  for:
  - evidence-1
- id: permit-body
  source: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer from v, r, s with ECDSA
  lines:
  - 44
  - 67
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }
  says: permit reverts when the recovered signer differs from the owner argument
  lines:
  - 62
  - 64
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: _approve(owner, spender, value);
  says: permit approves the spender for the owner
  line: 66
  for:
  - what
- id: permit-deadline
  source: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: if (block.timestamp > deadline) {
  says: permit refuses a deadline before the block time
  line: 53
  for:
  - notes
- id: permit-nonce
  source: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: _useNonce(owner)
  says: permit uses the owner's nonce
  line: 57
  for:
  - notes
- id: ecrecover
  source: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: address signer = ecrecover(hash, v, r, s);
  says: the library's recovery line
  line: 142
  for:
  - notes
- id: approve-head
  source: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: header of the direct approve
  line: 132
  for:
  - evidence-2
  - justification
  - what
- id: approve-act
  source: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  has: _approve(owner, spender, value);
  says: approve approves the spender for the caller
  line: 134
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector does not appear in the runtime code
  for:
  - what
- id: no-delegate-by-sig
  selector: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: delegateBySig is absent from the runtime code
  for:
  - notes
- id: supply
  call: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  fn: totalSupply()(uint256)
  is: 240000000000000000
  says: total supply reads 240000000000000000
  for:
  - what
- id: nonce-owner
  call: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  fn: nonces(address)(uint256)
  args:
  - '0x40F69d73924f3d7aaABCae1Af260650D6b3ABdaE'
  is: 0
  says: the throwaway owner's nonce reads 0
  for:
  - notes
- id: valid
  call: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  data: '0xd505accf00000000000000000000000040f69d73924f3d7aaabcae1af260650d6b3abdae000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b1ccf4dc94cc456d5303eacd7eae0d706ba21b9e964b786e5ba255f859aac4a7e2d75e27e7b715f5858aeb1d06f0f95e131b60aece33a13c548b46d1346caf539'
  is: 0x
  says: permit with a valid signature from a throwaway key returns without reverting
  for:
  - notes
- id: changed
  call: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  data: '0xd505accf00000000000000000000000040f69d73924f3d7aaabcae1af260650d6b3abdae000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000003e9000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b1ccf4dc94cc456d5303eacd7eae0d706ba21b9e964b786e5ba255f859aac4a7e2d75e27e7b715f5858aeb1d06f0f95e131b60aece33a13c548b46d1346caf539'
  reverts_with: '0x4b800e46'
  says: the same call with a changed value reverts with the invalid-signer error
  for:
  - notes
- id: stub-without
  call: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  data: '0xd505accf0000000000000000000000002222222222222222222222222222222222222222000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b576e439c0e334e4cca1c7f4247867b0bf708b816bdd108267fa153d399bbfc0d7728510ec43476b397303db5af5f5983f8c7b5940be27d46e6e9efa516063a7e'
  reverts_with: '0x4b800e46'
  says: permit for an owner address with no code and a signature by another key reverts with the invalid-signer
    error
  for:
  - what
- id: stub-with
  call: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  data: '0xd505accf0000000000000000000000002222222222222222222222222222222222222222000000000000000000000000333333333333333333333333333333333333333300000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000ffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b576e439c0e334e4cca1c7f4247867b0bf708b816bdd108267fa153d399bbfc0d7728510ec43476b397303db5af5f5983f8c7b5940be27d46e6e9efa516063a7e'
  reverts_with: '0x4b800e46'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same call with ERC-1271-answering code at the owner address reverts with the same error
  for:
  - what
- id: approve-call
  call: '0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - 1000
  from: '0x2222222222222222222222222222222222222222'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve returns true when called from an address that holds code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x9c9679f2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-138, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers a signer with ECDSA and compares it with the owner; the
    direct approve is declared.; the refuter was agree, with no objections.'
- who: "reader-138"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:44-67) recovers with ECDSA.recover, reverts if signer != owner, then _approve; approve (ERC20.sol:132-134) is declared and SESH.sol overrides neither; selector 1626ba7e absent."
  claims: "cd7a64c046a7c4d1992c0c96e4379c8e15dce4b928933900c47e4ebff739c02c"
related: []
---

## What happens

SESH's permit recovers a signer with ECDSA, reverts if it differs from the owner, else approves. The ERC-1271 selector is absent from its code; a bad-signature call reverts alike with or without ERC-1271-answering code at the owner. Direct approve is declared. Total supply reads 240000000000000000.

## Evidence

- [permit](https://etherscan.io/address/0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4#code) recovers the signer with ECDSA and reverts when it differs from the owner.
- [approve](https://etherscan.io/address/0x9c9679f2ebea7329e1f0fe829160e3e3812b06b4#code) is declared on the same contract.

## Reviewer notes

### Mechanism

permit-body recovers the signer, permit-cmp compares it with the owner argument, permit-act approves; approve-head and approve-act show the direct twin; no1271 shows the ERC-1271 selector absent; stub-with and stub-without show one differential.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: delegateBySig: no-delegate-by-sig shows its selector absent.
- Ruled out: Valid and changed calls: valid returns, changed reverts; permit-deadline and permit-nonce show the other guards, nonce-owner reads 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
