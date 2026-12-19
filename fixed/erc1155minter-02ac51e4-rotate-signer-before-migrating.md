---
id: erc1155minter-02ac51e4-rotate-signer-before-migrating
format: 2
title: Minter signer must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: A voucher counts when its recovered signer holds the minter role; the role can be granted to another
  account first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x02ac51e421d480f88183e154b81c4aac78084b3b'
  name: ERC1155Minter
  code: verified
  code_url: https://etherscan.io/address/0x86a30746d6e4b3e96be8364f162eb1e146ebbe4c#code
  proxy_of: '0x86a30746d6e4b3e96be8364f162eb1e146ebbe4c'
  copies: 55
  family: 4a0d5a62dec4a6bf9eee225d93c566ec
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the minter role to another account before the holder's account takes real code.
evidence_level: source
checks:
- id: name-line
  source: '0x86a30746d6e4b3e96be8364f162eb1e146ebbe4c'
  file: contracts/token/ERC1155/ERC1155Minter.sol
  line: 31
  has: contract ERC1155Minter is
  says: the contract declaration line names ERC1155Minter
  for:
  - name
- id: clone
  bytecode: '0x02ac51e421d480f88183e154b81c4aac78084b3b'
  has: 86a30746d6e4b3e96be8364f162eb1e146ebbe4c
  says: this address's runtime code embeds the implementation address (an EIP-1167 clone)
  for:
  - notes
- id: lazy-fn
  source: '0x86a30746d6e4b3e96be8364f162eb1e146ebbe4c'
  file: contracts/token/ERC1155/ERC1155Minter.sol
  lines:
  - 80
  - 189
  has: function lazyMint(
  says: the whole lazyMint function, header to closing brace
  for:
  - evidence-1
  - what
- id: recover-call
  source: '0x86a30746d6e4b3e96be8364f162eb1e146ebbe4c'
  file: contracts/token/ERC1155/ERC1155Minter.sol
  line: 92
  has: address signer = _recover(voucher, _signature);
  says: lazyMint takes the signer from the voucher signature
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x86a30746d6e4b3e96be8364f162eb1e146ebbe4c'
  file: contracts/token/ERC1155/ERC1155Minter.sol
  line: 287
  has: _signer = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: has-role
  source: '0x86a30746d6e4b3e96be8364f162eb1e146ebbe4c'
  file: contracts/token/ERC1155/ERC1155Minter.sol
  line: 102
  has: hasRole(MINTER_ROLE, signer)
  says: lazyMint requires the recovered signer to hold MINTER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: role-const
  source: '0x86a30746d6e4b3e96be8364f162eb1e146ebbe4c'
  file: contracts/token/ERC1155/ERC1155Minter.sol
  line: 43
  has: bytes32 internal constant MINTER_ROLE =
  says: MINTER_ROLE is a constant
  for:
  - what
- id: grant-log
  logs: '0x02ac51e421d480f88183e154b81c4aac78084b3b'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  from: 16726606
  to: 16726606
  has: d6f2788d420282d8e817922b5ff674981bd8d081
  says: a RoleGranted log of the minter role names 0xd6f2788d420282d8e817922b5ff674981bd8d081 in block 16726606
  for:
  - what
- id: holder-role
  call: '0x02ac51e421d480f88183e154b81c4aac78084b3b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xd6f2788d420282d8e817922b5ff674981bd8d081'
  is: true
  says: the account holds the minter role at the block
  for:
  - what
- id: holder-code
  code: '0xd6f2788d420282d8e817922b5ff674981bd8d081'
  is: empty
  says: the account has no code at the block
  for:
  - what
- id: holder-nonce
  nonce: '0xd6f2788d420282d8e817922b5ff674981bd8d081'
  is: 282
  says: the account has sent 282 transactions
  for:
  - what
- id: admin-of-role
  call: '0x02ac51e421d480f88183e154b81c4aac78084b3b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role of the minter role is the zero role
  for:
  - what
- id: holder-admin
  call: '0x02ac51e421d480f88183e154b81c4aac78084b3b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd6f2788d420282d8e817922b5ff674981bd8d081'
  is: true
  says: the account holds the zero role at the block
  for:
  - what
- id: grant-fn
  source: '0x86a30746d6e4b3e96be8364f162eb1e146ebbe4c'
  file: contracts/access/AccessControl.sol
  lines:
  - 159
  - 162
  has: function grantRole(
  says: 'grantRole header and its modifier: onlyRole(getRoleAdmin(role))'
  for:
  - action
  - what
- id: grant-guard
  call: '0x02ac51e421d480f88183e154b81c4aac78084b3b'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: grantRole reverts for a caller that does not hold the admin role
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000000000000000000000000000000000000000000002'
  for:
  - action
  - justification
  - what
- id: grant-ok
  call: '0x02ac51e421d480f88183e154b81c4aac78084b3b'
  from: '0xd6f2788d420282d8e817922b5ff674981bd8d081'
  reverts: false
  says: the same call from the account does not revert
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000000000000000000000000000000000000000000002'
  for:
  - action
  - justification
  - what
- id: mint-fn
  source: '0x86a30746d6e4b3e96be8364f162eb1e146ebbe4c'
  file: contracts/token/ERC1155/ERC1155Minter.sol
  line: 210
  has: function mint(
  says: header of the direct mint
  for:
  - notes
- id: mint-guard
  source: '0x86a30746d6e4b3e96be8364f162eb1e146ebbe4c'
  file: contracts/token/ERC1155/ERC1155Minter.sol
  line: 215
  has: ) external onlyRole(MINTER_ROLE) {
  says: the direct mint requires the minter role
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x02ac51e4, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A voucher counts when its recovered signer holds the minter role; the role
    can be granted to another account first. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: lazyMint (lines 80-189) recovers the signer with ecrecover (92, 287) and requires hasRole(MINTER_ROLE, signer) (102), with no ERC-1271 branch; the grantee is a code-less EOA holding minter and admin roles, and grantRole is guarded by the admin role. The card states what it reads and leaves live/dormant and other holders as open questions of a candidate."
  claims: "17d9af1d903126c03e8dcc53b0b39d6b9554abe13d2f8237e6b6ae25a33e6aa7"
related: []
---

## What happens

lazyMint recovers a voucher's signer with ecrecover and requires that signer to hold the minter role. An account granted that role in block 16726606 holds it at the block, has no code and has sent 282 transactions. That account also holds the admin role, which grantRole requires.

## Evidence

- [lazyMint](https://etherscan.io/address/0x86a30746d6e4b3e96be8364f162eb1e146ebbe4c#code) recovers the voucher signer with ecrecover and requires the minter role.

## Reviewer notes

### Mechanism

lazy-fn is the whole signed function; recover-call takes the signer from the voucher signature, ecrecover is the recovery, has-role compares the recovered address with the minter role. grant-log, holder-role, holder-code and holder-nonce read one account that holds the role. grant-fn, grant-ok and grant-guard show who may grant the role. mint-fn and mint-guard show a direct mint for a role holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 55 addresses run this code.
- Ruled out: The recovered address is checked with hasRole alone: lazy-fn is the whole function body (lines 80-189) and ecrecover (line 287) feeds has-role; no ERC-1271 branch was claimed, the card says only what these lines show.
- Ruled out: mint-fn and mint-guard: a direct mint exists for a role holder.

### Questions

- The voucher's end time, unit price and quantity are caller inputs, so whether a given voucher passes lazyMint's guards is not read.
- Only the account granted in block 16726606 was read; other holders of the role are not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
