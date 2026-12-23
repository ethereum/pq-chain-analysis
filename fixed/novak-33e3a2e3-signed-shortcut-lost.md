---
id: novak-33e3a2e3-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: The signed permit recovers with ECDSA and compares with the owner; a direct approve declares the
  same act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33e3a2e37c1b0acf480c4a9e5b788e01d0dca1f3'
  name: Novak
  code: verified
  code_url: https://etherscan.io/address/0x33e3a2e37c1b0acf480c4a9e5b788e01d0dca1f3#code
  copies: 4
  family: 50f4b9819c915fd112338e1cc248b7c1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: source
checks:
- id: name-line
  source: '0x33e3a2e37c1b0acf480c4a9e5b788e01d0dca1f3'
  file: novak.sol
  has: contract Novak is ERC20, ERC20Permit, Ownable {
  says: the contract declaration line
  line: 23
  for:
  - name
- id: permit-head
  source: '0x33e3a2e37c1b0acf480c4a9e5b788e01d0dca1f3'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: function permit(
  says: the permit function header
  line: 42
  for:
  - what
- id: permit-body
  source: '0x33e3a2e37c1b0acf480c4a9e5b788e01d0dca1f3'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA.recover
  lines:
  - 42
  - 65
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-recover
  source: '0x33e3a2e37c1b0acf480c4a9e5b788e01d0dca1f3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovery line calls ecrecover
  line: 148
  for:
  - notes
- id: permit-compare
  source: '0x33e3a2e37c1b0acf480c4a9e5b788e01d0dca1f3'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: if (signer != owner) {
  says: the recovered address is compared with owner
  line: 60
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x33e3a2e37c1b0acf480c4a9e5b788e01d0dca1f3'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  has: _approve(owner, spender, value);
  says: permit approves owner's allowance for spender
  line: 64
  for:
  - what
- id: approve-head
  source: '0x33e3a2e37c1b0acf480c4a9e5b788e01d0dca1f3'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  has: function approve(address spender, uint256 value)
  says: the direct approve header
  line: 120
  for:
  - evidence-2
- id: approve-act
  source: '0x33e3a2e37c1b0acf480c4a9e5b788e01d0dca1f3'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  has: _approve(owner, spender, value);
  says: approve calls the same internal approval
  lines:
  - 120
  - 124
  for:
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x33e3a2e37c1b0acf480c4a9e5b788e01d0dca1f3'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 selector
  for:
  - what
- id: permit-pass
  call: '0x33e3a2e37c1b0acf480c4a9e5b788e01d0dca1f3'
  data: '0xd505accf0000000000000000000000003bdfe0beb5cae5d340ee10c2788ae0ecd02b826c00000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b13f5f57dba577d729c42f39becabf220660ee3b564e8664a8b584fc8640d67193406581e35ce79f0b5c5404bbdbb85a183bf89c0f7af8e041cacb5dd899b33ee'
  is: 0x
  says: a permit signed by a throwaway key is accepted
  for:
  - what
- id: permit-bad
  call: '0x33e3a2e37c1b0acf480c4a9e5b788e01d0dca1f3'
  data: '0xd505accf0000000000000000000000003bdfe0beb5cae5d340ee10c2788ae0ecd02b826c00000000000000000000000000000000000000000000000000000000000000a100000000000000000000000000000000000000000000000000000000000003e9000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b13f5f57dba577d729c42f39becabf220660ee3b564e8664a8b584fc8640d67193406581e35ce79f0b5c5404bbdbb85a183bf89c0f7af8e041cacb5dd899b33ee'
  reverts_with: '0x4b800e46'
  says: the same signature with a changed value reverts
  for:
  - what
- id: transfer-auth-head
  source: '0x33e3a2e37c1b0acf480c4a9e5b788e01d0dca1f3'
  file: novak.sol
  has: function transferWithAuthorization(
  says: second signed function header
  line: 55
  for:
  - notes
- id: transfer-auth-compare
  source: '0x33e3a2e37c1b0acf480c4a9e5b788e01d0dca1f3'
  file: novak.sol
  has: 'require(signer == from, "EIP3009: invalid signature");'
  says: its recovered address is compared with from
  line: 86
  for:
  - notes
- id: cancel-auth-head
  source: '0x33e3a2e37c1b0acf480c4a9e5b788e01d0dca1f3'
  file: novak.sol
  has: function cancelAuthorization(
  says: third signed function header
  line: 96
  for:
  - notes
- id: cancel-auth-compare
  source: '0x33e3a2e37c1b0acf480c4a9e5b788e01d0dca1f3'
  file: novak.sol
  has: 'require(signer == authorizer, "EIP3009: invalid signature");'
  says: its recovered address is compared with authorizer
  line: 108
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
- who: r-0x33e3a2e3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: The signed permit recovers with ECDSA and compares with the owner; a direct
    approve declares the same act.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:42-65) recovers with ECDSA.recover, compares signer != owner (line 60), then _approve; approve (ERC20.sol:120-124) does the same act; no 1271 selector; permit-pass/bad ok."
  claims: "44176f2e2a78ef6273cde4bca2668ecb337e7d1051eaae6f759f01f99003ae1a"
related: []
---

## What happens

Its permit function recovers a signer with ECDSA, requires it to equal the owner, then approves the spender. The runtime code does not contain the ERC-1271 selector. A permit signed by a throwaway key passes at the block; with a changed value it reverts.

## Evidence

- [permit](https://etherscan.io/address/0x33e3a2e37c1b0acf480c4a9e5b788e01d0dca1f3#code) recovers the signer with ECDSA and compares it with the owner.
- [approve](https://etherscan.io/address/0x33e3a2e37c1b0acf480c4a9e5b788e01d0dca1f3#code) approves from the caller with the same internal approval.

## Reviewer notes

### Mechanism

permit-body shows permit recovering with ECDSA.recover; permit-compare compares the recovered address with owner; permit-approve approves. ecdsa-recover shows the library's recovery line. approve-act approves from the caller. no-1271 reads the runtime code for the ERC-1271 selector. permit-pass and permit-bad show the signed path accepted for a valid signature and refused for a changed value.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: transfer-auth-head and cancel-auth-head name two more signed functions; transfer-auth-compare and cancel-auth-compare show each comparing the recovered address with a named account. This card names permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
