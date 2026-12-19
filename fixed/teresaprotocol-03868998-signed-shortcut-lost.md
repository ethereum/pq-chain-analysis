---
id: teresaprotocol-03868998-signed-shortcut-lost
format: 2
title: Permit signatures fail for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only an ECDSA signature by the owner; direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0386899813e10678b33a525e17d6a4f03ed3d3bd'
  name: TeresaProtocol
  code: verified
  code_url: https://etherscan.io/address/0x0386899813e10678b33a525e17d6a4f03ed3d3bd#code
  copies: 3
  family: 2b08a188c32072ad4de59e10f9e6c88f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, before moving the account to real code.
evidence_level: source
checks:
- id: permitrec
  source: '0x0386899813e10678b33a525e17d6a4f03ed3d3bd'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permitcmp
  source: '0x0386899813e10678b33a525e17d6a4f03ed3d3bd'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 62
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: permitdeadline
  source: '0x0386899813e10678b33a525e17d6a4f03ed3d3bd'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 51
  has: if (block.timestamp > deadline) {
  says: permit reverts after its deadline
  for:
  - notes
- id: permitok
  call: '0x0386899813e10678b33a525e17d6a4f03ed3d3bd'
  says: permit with a valid signature by its owner executes
  data: '0xd505accf000000000000000000000000e05fcc23807536bee418f142d19fa0d21bb0cff700000000000000000000000000000000000000000000000000000000000b0b0100000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c8a38f7a2bda64076f923f7ae451d297849403c23eb415690646e980c98ca582a1e50a35bfca7fdfbb378d4475d4a94711162525e8449053400f9ebc9721b43ad'
  is: 0x
  for:
  - what
- id: stubok
  call: '0x0000000000000000000000000000000000057001'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x00'
  is: '0x1626ba7e'
  override:
    '0x0000000000000000000000000000000000057001':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the stub code at the test owner answers the ERC-1271 magic value
  for:
  - what
- id: permitstub
  call: '0x0386899813e10678b33a525e17d6a4f03ed3d3bd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000057001'
  - '0x00000000000000000000000000000000000b0b01'
  - '1000'
  - '4102444800'
  - '28'
  - '0x8a38f7a2bda64076f923f7ae451d297849403c23eb415690646e980c98ca582a'
  - '0x1e50a35bfca7fdfbb378d4475d4a94711162525e8449053400f9ebc9721b43ad'
  reverts_with: '0x4b800e460000000000000000000000005793466e9be54ea8b025c8ab0ec7ca8ab14398990000000000000000000000000000000000000000000000000000000000057001'
  override:
    '0x0000000000000000000000000000000000057001':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'permit for an owner holding the stub code reverts: the stub is not asked'
  for:
  - what
- id: permitnostub
  call: '0x0386899813e10678b33a525e17d6a4f03ed3d3bd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000057001'
  - '0x00000000000000000000000000000000000b0b01'
  - '1000'
  - '4102444800'
  - '28'
  - '0x8a38f7a2bda64076f923f7ae451d297849403c23eb415690646e980c98ca582a'
  - '0x1e50a35bfca7fdfbb378d4475d4a94711162525e8449053400f9ebc9721b43ad'
  reverts_with: '0x4b800e460000000000000000000000005793466e9be54ea8b025c8ab0ec7ca8ab14398990000000000000000000000000000000000000000000000000000000000057001'
  says: the same permit with no code at the owner reverts identically
  for:
  - what
- id: approveok
  call: '0x0386899813e10678b33a525e17d6a4f03ed3d3bd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000b0b01'
  - '5'
  is: 'true'
  from: '0x0000000000000000000000000000000000057001'
  override:
    '0x0000000000000000000000000000000000057001':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: approve works from an account with code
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
- who: r-0x03868998, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers the signer with ECDSA and compares it to the owner with
    no ERC-1271 branch (a stub at the owner is not asked), the direct approve works; a reviewer rejected the first
    card (delegateBySig described as an owner comparison) and the author narrowed it to permit.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and reverts unless signer == owner (ERC20Permit.sol:59-62); stub/no-stub reverts are identical, approve works from code, permitok shows the path is live."
  claims: "e0b1d7413667fee114b817404862142ab8a1c779fa8a8ca91783699933f01b4b"
related: []
---

## What happens

permit recovers the signer with ECDSA and reverts unless it equals the owner; a valid signature executes today. An owner with code that answers ERC-1271 is not asked: permit reverts the same with or without that code. Direct approve works from an account with code.

## Evidence

- [permit](https://etherscan.io/address/0x0386899813e10678b33a525e17d6a4f03ed3d3bd#code) recovers the signer with ECDSA and reverts unless it equals the owner.

## Reviewer notes

### Mechanism

permitrec and permitcmp: permit recovers with ECDSA and compares to owner. permitstub vs permitnostub: identical revert with and without ERC-1271-answering code (stubok) at the named owner. permitok: a valid signature executes. approveok: the direct call works from an account with code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: permitdeadline: the only guard besides the nonce; permitok shows the path runs today.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
