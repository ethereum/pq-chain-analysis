---
id: contract-ba043908-rotate-signer-before-migrating
format: 2
title: Goldfinch UID mints and burns stop if the signer account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer account moves to real code; the owner can swap the signer role first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xba0439088dc1e75f58e0a7c107627942c15cbb41'
  project: goldfinch
  code: bytecode
  code_url: https://etherscan.io/address/0xba0439088dc1e75f58e0a7c107627942c15cbb41#code
  proxy_of: '0xeff0ca007ab1fff5b6b6861871d765444bc518c3'
  copies: 2
  family: e9c599b82135d58b3d644596a81054ec
  upgradeable: 'yes'
  admin: '0x229db88850b319bd4ca751490f3176f511823372'
value:
  usd: 36
  basis: held
activity:
  txs_90d: 372
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer account moves to real code.
evidence_level: bytecode
checks:
- id: src
  ref: https://github.com/goldfinch-eng/mono/blob/bb251675d8a28d046f4d4763e1cf8874ee7c2723/packages/protocol/contracts/protocol/core/UniqueIdentity.sol#L143-L160
  says: the signer modifier recovers the signature with ECDSAUpgradeable.recover and requires hasRole(SIGNER_ROLE,
    recovered)
  for:
  - evidence-1
  - what
- id: team
  ref: https://github.com/goldfinch-eng/mono/blob/bb251675d8a28d046f4d4763e1cf8874ee7c2723/packages/protocol/deployments/mainnet/UniqueIdentity.json#L2
  says: Goldfinch's own repository lists this address as its mainnet UniqueIdentity
  for:
  - project
- id: fns
  selector: '0xeff0ca007ab1fff5b6b6861871d765444bc518c3'
  fn: mintTo(address,uint256,uint256,bytes)
  says: the implementation has the signed mint function
  for:
  - evidence-1
  - what
- id: role-signer
  call: '0xba0439088dc1e75f58e0a7c107627942c15cbb41'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 1
  is: '0x125cde169191c6c6c5e71c4a814bb7f7b8ee2e3f'
  says: the signer role's second member is the account 0x125c...
  for:
  - evidence-2
  - what
- id: signer-key
  call: '0xba0439088dc1e75f58e0a7c107627942c15cbb41'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x125cde169191c6c6c5e71c4a814bb7f7b8ee2e3f'
  is: true
  says: that account holds the signer role
  for:
  - justification
  - what
- id: signer-eoa
  code: '0x125cde169191c6c6c5e71c4a814bb7f7b8ee2e3f'
  is: empty
  says: the account 0x125c... has no code, so it is a plain account
  for:
  - what
- id: signer-contract
  code: '0xbeb28978b2c755155f20fd3d09cb37e300a6981f'
  is: contract
  says: the role's other member, 0xbeb2..., is a contract
  for:
  - what
- id: no-1271
  bytecode: '0xeff0ca007ab1fff5b6b6861871d765444bc518c3'
  has: 1626ba7e
  absent: true
  says: the implementation never mentions the ERC-1271 selector
  for:
  - what
- id: owner-admin
  call: '0xba0439088dc1e75f58e0a7c107627942c15cbb41'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0xb19546dff01e856fb3f010c267a7b1c60363cf8a4664e21cc89c26224620214e'
  says: the signer role's admin is the owner role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-fns
  selector: '0xeff0ca007ab1fff5b6b6861871d765444bc518c3'
  fn: grantRole(bytes32,address)
  says: the implementation has grantRole, which the owner role uses to install a new signer
  for:
  - action
  - justification
  - what
- id: signer-count
  call: '0xba0439088dc1e75f58e0a7c107627942c15cbb41'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 2
  says: the signer role has two members
  for:
  - what
- id: owner-count
  call: '0xba0439088dc1e75f58e0a7c107627942c15cbb41'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xb19546dff01e856fb3f010c267a7b1c60363cf8a4664e21cc89c26224620214e'
  is: 1
  says: the owner role has one member
  for:
  - evidence-2
- id: owner-member
  call: '0xba0439088dc1e75f58e0a7c107627942c15cbb41'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xb19546dff01e856fb3f010c267a7b1c60363cf8a4664e21cc89c26224620214e'
  - 0
  is: '0x229db88850b319bd4ca751490f3176f511823372'
  says: the owner role's member is 0x229d...
  for:
  - evidence-2
- id: owner-contract
  code: '0x229db88850b319bd4ca751490f3176f511823372'
  is: contract
  says: the owner role's member is a contract
  for:
  - evidence-2
- id: unpaused
  call: '0xba0439088dc1e75f58e0a7c107627942c15cbb41'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ba043908, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: no signed mint or burn since 2026-06-27 (block 25410490); the 372 calls in 90 days
    are reads by the Go contract; the card should say the signed path has been idle for 143 days but the owner could
    restart it (the card was edited after this answer)'
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Goldfinch UniqueIdentity (unverified implementation, source taken from Goldfinch''s public repo
    at a pinned commit): a mint or burn needs an ECDSA signature from an account with the signer role (no ERC-1271);
    the owner role, held by one contract, swaps the signer. A migration notice (PQ-17), re-rated from the old LOW
    to INFORMATIONAL; a candidate. The refuter objected only on dormancy (the latest signed mint looks to be from
    June 2026 on Blockscout logs); no node check can back that, so the card claims nothing and its notes say so.
    whose stays empty.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pinned onlySigner does ECDSA recover + hasRole(SIGNER_ROLE); deployed impl is that code plus a sweep fn; role reads, no 1626ba7e, owner-admin grantRole all hold."
  claims: "9cc0dd89a0e00932b675db320912c6282a0a0ef356ead7c58fb98c42c67a9c76"
related: []
---

## What happens

Goldfinch's UID contract accepts a mint or burn signed with ECDSA by an account with the signer role. The role has one plain account and one contract, never asked through ERC-1271. If that account takes real code, mints and burns stop until the owner swaps it; EIP-7702 delegation still works.

## Evidence

- [onlySigner](https://github.com/goldfinch-eng/mono/blob/bb251675d8a28d046f4d4763e1cf8874ee7c2723/packages/protocol/contracts/protocol/core/UniqueIdentity.sol#L143-L160) recovers the signature with ECDSA and requires the signer role.
- [Role members](https://etherscan.io/address/0xba0439088dc1e75f58e0a7c107627942c15cbb41#readProxyContract): the signer role's admin is the owner role, held by one contract.

## Reviewer notes

### Mechanism

mint, mintTo and burn (UniqueIdentity.sol lines 78-126; selectors present in the implementation) use the onlySigner modifiers (lines 143-188): they hash account, id, expiry, contract, nonce and chain id, recover the signer with ECDSAUpgradeable.recover and require hasRole(SIGNER_ROLE, recovered). No ERC-1271 call exists in the code. The signer role has two members at the block: a plain account (0x125cde16..., which signed a real mint, tx 0xbed00cb8..., by my own recomputation of the signed hash) and a contract. The owner role (one contract, also the proxy admin) is the role's admin and can grantRole/revokeRole. The implementation is not verified on Etherscan, Sourcify or Blockscout: the source read is the team's public repository, matched to the chain by selectors and by role reads.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a call without a signature: mint, mintTo and burn all sit behind the signer modifiers in the repository source; the implementation is unverified, so this rests on that source and the selectors.
- Ruled out: ERC-1271 for signers with code: neither selector 0x1626ba7e nor 0x20c13b0b appears anywhere in the implementation's bytecode.
- Ruled out: a shared key: SIGNER_ROLE is read only by the two signature modifiers in the source; the pauser is a separate role.
- Ruled out: dormancy: the contract is not paused (paused() is false at the block); the card states no activity beyond that. [check: unpaused]
- Ruled out: dormancy: Blockscout logs show the latest signed mint in June 2026 and no mint or burn after it, but no node check backs that (the gateway reads 2,000 blocks of logs), so the card does not claim it; the owner Safe could restart the path either way.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: re-read for issue #6132: the mechanical pass's probed role bytes32 did not match SIGNER_ROLE's own hash, which is why grantRole reverted; the owner role (one live contract) administers SIGNER_ROLE and can grant/revoke it, as this card already documents. Holds.
