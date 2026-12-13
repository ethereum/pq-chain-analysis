---
id: vaultv0-bdfeefc7-signed-shortcut-lost
format: 2
title: VaultV0 permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves to real code loses the signed path; approve stays; no shares exist yet.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbdfeefc7a83de75e906ba29c3f4a6028ea2ced6c'
  name: VaultV0
  code: verified
  code_url: https://etherscan.io/address/0xbdfeefc7a83de75e906ba29c3f4a6028ea2ced6c#code
  copies: 7
  family: 9a53fdf15259451fdfc9c474eeefa42d
  upgradeable: 'no'
  admin: '0x0e8c0470773c65498f438cac380648b314399a46'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve instead of permit once the holder's account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xbdfeefc7a83de75e906ba29c3f4a6028ea2ced6c'
  file: contracts/VaultV0.sol
  line: 23
  has: contract VaultV0 is ERC4626
  says: the contract is named VaultV0 and is an ERC4626 vault
  for:
  - notes
- id: ec
  source: '0xbdfeefc7a83de75e906ba29c3f4a6028ea2ced6c'
  file: node_modules/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: req
  source: '0xbdfeefc7a83de75e906ba29c3f4a6028ea2ced6c'
  file: node_modules/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner
  says: permit requires the recovered address to be the owner
  for:
  - evidence-1
  - what
- id: stub
  call: '0xbdfeefc7a83de75e906ba29c3f4a6028ea2ced6c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x6666666666666666666666666666666666666666'
  - '1'
  - '4102444800'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: INVALID_SIGNER
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x631626ba7e60e01b60005260206000f3'
  says: an owner with code that answers the ERC-1271 magic value is refused
  for:
  - action
  - justification
  - what
- id: nostub
  call: '0xbdfeefc7a83de75e906ba29c3f4a6028ea2ced6c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x6666666666666666666666666666666666666666'
  - '1'
  - '4102444800'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: INVALID_SIGNER
  says: the same call with no code at the owner is refused alike
  for:
  - justification
  - what
- id: approve
  call: '0xbdfeefc7a83de75e906ba29c3f4a6028ea2ced6c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x6666666666666666666666666666666666666666'
  - '1'
  from: '0x5555555555555555555555555555555555555555'
  is: 'true'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x631626ba7e60e01b60005260206000f3'
  says: an owner with code approves directly
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xbdfeefc7a83de75e906ba29c3f4a6028ea2ced6c'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no shares exist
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
- who: r-0xbdfeefc7, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: ECDSA-only permit (no ERC-1271 branch: a same-call differential with and
    without code at the owner) while the direct approve still works; the card states its live or dormant state from
    guards read; unverified code stays a candidate at bytecode level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner (solmate ERC20.sol:130,154); stub and nostub revert INVALID_SIGNER alike, approve works for code owner, totalSupply 0 states the dormant path."
  claims: "b762ac7472eeb937ea112e8a5622622a35eb9377cf2eb4371f71f0d955581b1e"
related: []
---

## What happens

VaultV0 accepts a permit only when ecrecover returns the owner; it never asks an account with real code through ERC-1271. A holder whose account takes real code can no longer sign a permit but can still call approve. An EIP-7702 delegation keeps recovering. The path is dormant: no shares exist.

## Evidence

- [permit](https://etherscan.io/address/0xbdfeefc7a83de75e906ba29c3f4a6028ea2ced6c#code) recovers the signer with ecrecover and requires it to equal the owner.

## Reviewer notes

### Mechanism

ec and req: permit recovers with ecrecover and requires the owner. stub and nostub: the same permit call reverts the same way whether or not the owner has code that answers ERC-1271. approve: a holder with code approves directly. supply: no shares exist.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: An ERC-1271 branch: stub and nostub revert alike, so none is asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
