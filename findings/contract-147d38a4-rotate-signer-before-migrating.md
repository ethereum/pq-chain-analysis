---
id: contract-147d38a4-rotate-signer-before-migrating
format: 2
title: Owner-signed calls need the owner key rotated before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works while the owner account has no real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x147d38a4dbbe8632395579334428a75ad5bb44f1'
  code: bytecode
  code_url: https://etherscan.io/address/0x147d38a4dbbe8632395579334428a75ad5bb44f1#code
  proxy_of: '0x0207dcf3ef456552c9cea646c5ab3be8a14b546a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe01e6490f72062889776d3779915a549f5174946'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x147d38a4dbbe8632395579334428a75ad5bb44f1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000207dcf3ef456552c9cea646c5ab3be8a14b546a'
  says: the proxy's EIP-1967 implementation slot holds the implementation address
  for:
  - notes
- id: owner-read
  call: '0x147d38a4dbbe8632395579334428a75ad5bb44f1'
  fn: owner()(address)
  is: '0x9c2c7e507f5f43b30f88a38c232a5f3c81340249'
  says: owner() through the proxy returns this account
  for:
  - what
- id: owner-code
  code: '0x9c2c7e507f5f43b30f88a38c232a5f3c81340249'
  is: empty
  says: the owner account has no code
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x9c2c7e507f5f43b30f88a38c232a5f3c81340249'
  is: 1
  says: the owner account has sent 1 transaction
  for:
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x147d38a4dbbe8632395579334428a75ad5bb44f1'
  is: '0'
  says: the proxy's ETH balance reads 0
  for:
  - notes
- id: diff-valid
  call: '0x147d38a4dbbe8632395579334428a75ad5bb44f1'
  data: '0x779031a90000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416d9958e784104c7642da5ea8bd96b61c097cddf62862013dbb78a7024f8906a2278f24f5dd5596aa54a8f6c2b92f7140c20773e7b66f841a7e103029c75d94a51b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x147d38a4dbbe8632395579334428a75ad5bb44f1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000033': '0x00000000000000000000000074751fc1532d2b52c55bdcd0d59ea803925cc9ca'
  is: 0x
  says: with the owner slot set to a throwaway key's address, that key's signature is accepted (the call returns)
  for:
  - evidence-1
  - what
- id: diff-other-owner
  call: '0x147d38a4dbbe8632395579334428a75ad5bb44f1'
  data: '0x779031a90000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416d9958e784104c7642da5ea8bd96b61c097cddf62862013dbb78a7024f8906a2278f24f5dd5596aa54a8f6c2b92f7140c20773e7b66f841a7e103029c75d94a51b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x147d38a4dbbe8632395579334428a75ad5bb44f1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000033': '0x0000000000000000000000002222222222222222222222222222222222222222'
  reverts_with: Owner signature not valid.
  says: the same call with the owner slot set to another address reverts with that message
  for:
  - evidence-1
  - what
- id: diff-changed-arg
  call: '0x147d38a4dbbe8632395579334428a75ad5bb44f1'
  data: '0x779031a90000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000416d9958e784104c7642da5ea8bd96b61c097cddf62862013dbb78a7024f8906a2278f24f5dd5596aa54a8f6c2b92f7140c20773e7b66f841a7e103029c75d94a51b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x147d38a4dbbe8632395579334428a75ad5bb44f1':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000033': '0x00000000000000000000000074751fc1532d2b52c55bdcd0d59ea803925cc9ca'
  reverts_with: Owner signature not valid.
  says: the same signature with the first argument changed reverts with that message
  for:
  - what
- id: fn-present
  bytecode: '0x0207dcf3ef456552c9cea646c5ab3be8a14b546a'
  has: 779031a9
  says: the implementation's runtime code contains the selector of the signed function
  for:
  - notes
- id: sel-transfer
  selector: '0x0207dcf3ef456552c9cea646c5ab3be8a14b546a'
  fn: transferOwnership(address)
  says: the implementation carries the selector of transferOwnership(address)
  for:
  - what
- id: transfer-owner
  call: '0x147d38a4dbbe8632395579334428a75ad5bb44f1'
  data: '0xf2fde38b0000000000000000000000003333333333333333333333333333333333333333'
  from: '0x9c2c7e507f5f43b30f88a38c232a5f3c81340249'
  is: 0x
  says: transferOwnership(address) called from the owner returns
  for:
  - what
- id: transfer-other
  call: '0x147d38a4dbbe8632395579334428a75ad5bb44f1'
  data: '0xf2fde38b0000000000000000000000003333333333333333333333333333333333333333'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'Ownable: caller is not the owner'
  says: the same call from another caller reverts with that message
  for:
  - what
- id: owner-slot
  storage: '0x147d38a4dbbe8632395579334428a75ad5bb44f1'
  slot: '0x33'
  is: '0x0000000000000000000000009c2c7e507f5f43b30f88a38c232a5f3c81340249'
  says: storage slot 0x33 holds the same address owner() returns
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x147d38a4, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: 'agree: remark: path-closed, direct-path, breaks-by-itself not checkable (unverified code, no guard read);
    the card already states this limit under Questions'
- who: reader-141, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works while the owner account has no real code. (candidate); the refuter
    was agree, with these remarks the reader accepted as wording or stated limits: remark: path-closed, direct-path,
    breaks-by-itself not checkable (unverified code, no guard read); the card already states this limit under Questions.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each sentence is backed by passing checks (owner-read/code/nonce, diff-valid, diff-other-owner, transfer-owner/other); the unread guards stay a stated question of a candidate."
  claims: "a401d57439984d86b5d4de2ee78efdb2e906130070338f3f1d6993d5e4915f44"
related: []
---

## What happens

A throwaway key's signature is accepted when the owner slot holds that key's address, and refused with 'Owner signature not valid.' when it does not. The owner has no code and has sent 1 transaction. transferOwnership returns from the owner and reverts from another caller.

## Evidence

- [Proxy page](https://etherscan.io/address/0x147d38a4dbbe8632395579334428a75ad5bb44f1#code): calls signed by the owner slot's address return; other owners revert.

## Reviewer notes

### Mechanism

fn-present shows the signed function's selector in the implementation named by impl-slot. diff-valid, diff-other-owner and diff-changed-arg vary one input each. owner-read, owner-code and owner-nonce read the owner. owner-slot and owner-read show slot 0x33 equals owner(); transfer-owner and transfer-other show only the call's result by caller. eth-balance reads 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 branch: not read; the three differentials use an owner account with no code only.

### Questions

- The code is unverified: the signed function's other input guards (first argument, price, deadline) and what it does after the check were not read from source; the three differentials exercise one input set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
