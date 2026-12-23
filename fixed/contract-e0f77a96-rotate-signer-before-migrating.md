---
id: contract-e0f77a96-rotate-signer-before-migrating
format: 2
title: Token payouts and deposits stop if the signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the admin can then grant the signer role to a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0f77a96655e3042af67bf2239ad8cb045d4afe0'
  code: bytecode
  code_url: https://etherscan.io/address/0xe0f77a96655e3042af67bf2239ad8cb045d4afe0#code
  proxy_of: '0x0b4226cf5694142d0cc08d3f48b561e37242d2ec'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key, and revoke the old one, before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: role-check
  bytecode: '0x0b4226cf5694142d0cc08d3f48b561e37242d2ec'
  has: 7fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70
  says: the signature check pushes SIGNER_ROLE before the hasRole lookup and reverts with 'invalid signature' otherwise
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x0b4226cf5694142d0cc08d3f48b561e37242d2ec'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a staticcall to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: prefix
  bytecode: '0x0b4226cf5694142d0cc08d3f48b561e37242d2ec'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed hash uses the eth_sign prefix
  for:
  - what
- id: transfer
  bytecode: '0x0b4226cf5694142d0cc08d3f48b561e37242d2ec'
  has: 63a9059cbb
  says: the code sends tokens with ERC-20 transfer
  for:
  - what
- id: transferfrom
  bytecode: '0x0b4226cf5694142d0cc08d3f48b561e37242d2ec'
  has: 6323b872dd
  says: the code pulls tokens with ERC-20 transferFrom
  for:
  - what
- id: no1271
  selector: '0x0b4226cf5694142d0cc08d3f48b561e37242d2ec'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 isValidSignature in the implementation
  for:
  - what
- id: grant-sel
  selector: '0x0b4226cf5694142d0cc08d3f48b561e37242d2ec'
  fn: grantRole(bytes32,address)
  says: grantRole(bytes32,address) exists
  for:
  - action
  - justification
- id: revoke-sel
  selector: '0x0b4226cf5694142d0cc08d3f48b561e37242d2ec'
  fn: revokeRole(bytes32,address)
  says: revokeRole(bytes32,address) exists
  for:
  - action
- id: signer-count
  call: '0xe0f77a96655e3042af67bf2239ad8cb045d4afe0'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '1'
  says: one account holds the signer role
  for:
  - evidence-2
  - what
- id: signer-holds
  call: '0xe0f77a96655e3042af67bf2239ad8cb045d4afe0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x1bc7c0c7fc89418df72f8a9a16c9cf0e0b6edaf3'
  is: 'true'
  says: 0x1bc7c0c7 holds the signer role
  for:
  - evidence-2
  - justification
- id: signer-code
  code: '0x1bc7c0c7fc89418df72f8a9a16c9cf0e0b6edaf3'
  is: empty
  says: the signer account has no code
  for:
  - evidence-2
- id: role-admin
  call: '0xe0f77a96655e3042af67bf2239ad8cb045d4afe0'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the signer role
  for:
  - action
  - justification
- id: admin-count
  call: '0xe0f77a96655e3042af67bf2239ad8cb045d4afe0'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: one account holds the default admin role
  for:
  - evidence-2
- id: admin-holds
  call: '0xe0f77a96655e3042af67bf2239ad8cb045d4afe0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb0a4b450da822c7f752a386f5c35ab482d539ab1'
  is: 'true'
  says: 0xb0a4b450, a live account, holds the default admin role
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e0f77a96, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Proxy of unverified implementation 0x0b4226cf, the other copy of 0x4457ccc5''s code (read from
    bytecode and a decompile): a withdrawal pays only on an ECDSA signature recovering the one holder of the signer
    role, a key account, no ERC-1271; the admin 0xb0a4b450, a live key account, can grant and revoke the role. Not
    paused, no ETH. INFORMATIONAL PQ-17 (row added at LOW); a candidate on unverified code. The refuter agrees.'
- who: "reader-29"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes on the node and backs its claims. The implementation has both signed selectors, the 'invalid signature' revert and an all-gas recover, and a live default admin can rotate the single code-less signer, so INFORMATIONAL PQ-17 with liveness impact and a rotate action follows the rules."
  claims: "69c482757f20623bef2d750e58518ad83895c239e79326decdf17dc0cc6e0eb0"
related: []
---

## What happens

This proxy pays out tokens, and takes token deposits, only on an ECDSA signature from an account that holds its signer role. If that account takes real code, its signatures stop counting and both paths stop; an EIP-7702 delegation keeps working.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x0b4226cf5694142d0cc08d3f48b561e37242d2ec#code) recovers the signer and requires it to hold the signer role, else "invalid signature".
- The [proxy](https://etherscan.io/address/0xe0f77a96655e3042af67bf2239ad8cb045d4afe0#readProxyContract) has one signer-role holder, an account with no code, and one admin.

## Reviewer notes

### Mechanism

Unverified implementation 0x0b4226cf (UUPS, AccessControlEnumerable, Pausable). Selector 0x92eb62c0 checks that a request id was neither executed nor blocked, hashes chain id, this address and the arguments, applies the eth_sign prefix, recovers with OpenZeppelin ECDSA (precompile call with all gas), requires hasRole(SIGNER_ROLE, recovered) else 'invalid signature', marks the request and sends tokens with safeTransfer. Selector 0xabe3a77d does the same over a hash that includes msg.sender and then pulls tokens from the caller with safeTransferFrom. SIGNER_ROLE's admin role is DEFAULT_ADMIN_ROLE, held at the block by 0xb0a4b450 (an account with no code), which can grant and revoke the signer role. The contract is not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with code: the implementation has no isValidSignature selector (0x1626ba7e).
- Ruled out: A fixed gas amount for the recovery: the precompile call passes GAS, so it gets all remaining gas.
- Ruled out: Unset key: the signer role has one holder, an account with no code at the block.
- Ruled out: Paused for good: paused() is false at the block.

### Questions

- Which project runs this proxy, and is it still used? The implementation is unverified and the dossier has no use leads; the admin and the signer are plain accounts, and the signer has never sent a transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
