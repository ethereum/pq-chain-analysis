---
id: contract-3e2ea17a-rotate-signer-before-migrating
format: 2
title: Signed token payouts stop if the one signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code; the admin can grant the signer role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3e2ea17ab054c6e966a6a222c2706f4f9eef8b2f'
  code: bytecode
  code_url: https://etherscan.io/address/0x3e2ea17ab054c6e966a6a222c2706f4f9eef8b2f#code
  proxy_of: '0xcd4c7e2e8d2a15192be238bba43181d9cdf87e7b'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa3d54fe2ba4381b717a5a1d09ab0e64e1d2a8ead'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: bytecode
checks:
- id: signed-fn
  bytecode: '0xcd4c7e2e8d2a15192be238bba43181d9cdf87e7b'
  has: 6392eb62c0
  says: the dispatcher has the signed payout function 0x92eb62c0
  for:
  - what
- id: ecrec
  bytecode: '0xcd4c7e2e8d2a15192be238bba43181d9cdf87e7b'
  has: 600060018787878760405160008152602001604052604051612ad99493929190614631565b6020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: role-check
  bytecode: '0xcd4c7e2e8d2a15192be238bba43181d9cdf87e7b'
  has: 7fe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f7082610fdc56
  says: the recovered signer is checked with hasRole against SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0xcd4c7e2e8d2a15192be238bba43181d9cdf87e7b'
  has: 7f696e76616c6964207369676e6174757265
  says: a signer without the role makes the call revert with "invalid signature"
  for:
  - evidence-1
  - what
- id: xfer
  bytecode: '0xcd4c7e2e8d2a15192be238bba43181d9cdf87e7b'
  has: 63a9059cbb
  says: the payout is an ERC-20 transfer
  for:
  - what
- id: no-1271
  selector: '0xcd4c7e2e8d2a15192be238bba43181d9cdf87e7b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path
  for:
  - what
- id: grant
  selector: '0xcd4c7e2e8d2a15192be238bba43181d9cdf87e7b'
  fn: grantRole(bytes32,address)
  says: a role admin can grant a role
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  selector: '0xcd4c7e2e8d2a15192be238bba43181d9cdf87e7b'
  fn: revokeRole(bytes32,address)
  says: a role admin can revoke a role
  for:
  - action
  - evidence-2
- id: signer-count
  call: '0x3e2ea17ab054c6e966a6a222c2706f4f9eef8b2f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 1
  says: one account holds the signer role
  for:
  - what
- id: signer
  call: '0x3e2ea17ab054c6e966a6a222c2706f4f9eef8b2f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0'
  is: '0x1bc7c0c7fc89418df72f8a9a16c9cf0e0b6edaf3'
  says: the signer is 0x1bc7...daf3
  for:
  - what
- id: signer-eoa
  code: '0x1bc7c0c7fc89418df72f8a9a16c9cf0e0b6edaf3'
  is: empty
  says: the signer account has no code
  for:
  - notes
- id: role-admin
  call: '0x3e2ea17ab054c6e966a6a222c2706f4f9eef8b2f'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x3e2ea17ab054c6e966a6a222c2706f4f9eef8b2f'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0xa3d54fe2ba4381b717a5a1d09ab0e64e1d2a8ead'
  says: the default admin is 0xa3d5...8ead
  for:
  - action
  - admin
  - evidence-2
  - justification
- id: admin-count
  call: '0x3e2ea17ab054c6e966a6a222c2706f4f9eef8b2f'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one account holds the default admin role
  for:
  - admin
  - evidence-2
- id: admin-nonce
  nonce: '0xa3d54fe2ba4381b717a5a1d09ab0e64e1d2a8ead'
  min: 49
  says: the admin account has sent transactions; it is live
  for:
  - justification
- id: paused
  call: '0x3e2ea17ab054c6e966a6a222c2706f4f9eef8b2f'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: recipient
  call: '0x3e2ea17ab054c6e966a6a222c2706f4f9eef8b2f'
  fn: withdrawalRecipient()(address)
  is: '0xfec4d430669f8cef90fb9475ee15cb19efc095fa'
  says: the maintainer's unsigned withdrawal goes to this stored recipient only
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3e2ea17a, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified payout proxy: signed payouts (0x92eb62c0) need an ECDSA signature from the one SIGNER_ROLE
    holder (codeless); the live admin can grant the role to a new key first. INFORMATIONAL PQ-17, candidate from
    bytecode. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ECDSA recovery and hasRole(SIGNER_ROLE) with no 1271; the node shows one EOA signer, one live default admin able to grant and revoke, and not paused"
  claims: "ee05887c9d71c4344c82fb248efc26971943ce9961f06eb8521f724f7715c9a0"
related: []
---

## What happens

This proxy pays out ERC-20 tokens it holds on a request signed with ECDSA by the one account that holds its signer role. If that account moves to real code before it is replaced, signed payouts stop; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0xcd4c7e2e8d2a15192be238bba43181d9cdf87e7b#code) recovers the signer with ECDSA and reverts with "invalid signature" unless it holds the signer role.
- The [admin](https://etherscan.io/address/0xa3d54fe2ba4381b717a5a1d09ab0e64e1d2a8ead) holds the role that grants and revokes the signer role.

## Reviewer notes

### Mechanism

The proxy runs unverified UUPS code at 0xcd4c...7e7b. Function 0x92eb62c0 (token, recipient, amount, two bytes16 ids, signature) is nonReentrant and whenNotPaused, refuses a request id already executed or blocked, hashes chainid, the contract's address and the arguments, wraps the hash as an Ethereum signed message, recovers the signer with OpenZeppelin ECDSA (precompile 0x01, all gas forwarded) and calls hasRole(SIGNER_ROLE, signer); on failure it reverts with "invalid signature". It then marks the id executed and transfers the token with SafeERC20. AccessControlEnumerable: SIGNER_ROLE's admin role is DEFAULT_ADMIN_ROLE, held by one EOA, which can grantRole and revokeRole; the same role gates upgradeToAndCall. At block 26,438,999 the signer role has one member, an EOA that has never sent a transaction, and the contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code has no isValidSignature(bytes32,bytes) selector, and the role check takes the recovered address only.
- Ruled out: a direct path for the same act: withdrawToken(address,uint256), gated by MAINTAINER_ROLE (held by the admin), moves tokens without a signature, but only to the stored withdrawal recipient 0xfec4...95fa; payouts to any other recipient need the signature.
- Ruled out: a dormant path: paused() is false and the signer role is set at the block.
- Ruled out: the implementation 0xcd4c...7e7b alone: its rows were settled as removed; this proxy is the initialized address.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS, so the sender-gas-limits row of this address is a separate question.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
