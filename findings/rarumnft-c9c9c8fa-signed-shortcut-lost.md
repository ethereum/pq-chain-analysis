---
id: rarumnft-c9c9c8fa-signed-shortcut-lost
format: 2
title: Rarum NFT holders whose accounts take real code lose signed approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder that moves to real code; the direct approval call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9c9c8fa8a0893e39ab8707349d0f0598fe780ed'
  name: RarumNFT
  project: rarum
  code: verified
  code_url: https://etherscan.io/address/0xc9c9c8fa8a0893e39ab8707349d0f0598fe780ed#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders to call setApprovalForAll themselves once their accounts take real code; their signed permits
  stop counting.
evidence_level: source
checks:
- id: permit
  source: '0xc9c9c8fa8a0893e39ab8707349d0f0598fe780ed'
  file: contracts/RarumNFT_Permit.sol
  lines:
  - 26
  - 35
  has: public onlyOperator {
  says: permit can be called only by an operator role holder
  for:
  - what
- id: recover
  source: '0xc9c9c8fa8a0893e39ab8707349d0f0598fe780ed'
  file: contracts/RarumNFT_Permit.sol
  lines:
  - 56
  - 61
  has: 'require(signer == owner, "RarumNFT_Permit: invalid signature");'
  says: the ECDSA-recovered signer must equal the holder, then the approval for all is set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xc9c9c8fa8a0893e39ab8707349d0f0598fe780ed'
  file: contracts/ERC1155/ERC1155Upgradeable.sol
  lines:
  - 111
  - 115
  has: _operatorApprovals[_msgSender()][operator] = approved;
  says: setApprovalForAll sets the same approval for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-tx
  tx: '0xa908115b698fcdde0bd753286975a6bf7e100c08d91664aee12fb56d60fe0399'
  to: '0xc9c9c8fa8a0893e39ab8707349d0f0598fe780ed'
  ok: true
  says: a holder called setApprovalForAll directly and it succeeded
  for:
  - evidence-2
  - what
- id: op-count
  call: '0xc9c9c8fa8a0893e39ab8707349d0f0598fe780ed'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '1'
  says: the operator role has one member
  for:
  - what
- id: op-member
  call: '0xc9c9c8fa8a0893e39ab8707349d0f0598fe780ed'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0'
  is: '0x9f08BFD816f4F3baE31dEE2e2f4119dcf25824AD'
  says: the operator is 0x9f08bfd8
  for:
  - what
- id: op-eoa
  code: '0x9f08bfd816f4f3bae31dee2e2f4119dcf25824ad'
  is: empty
  says: the operator account has no code
  for:
  - what
- id: op-nonce
  nonce: '0x9f08bfd816f4f3bae31dee2e2f4119dcf25824ad'
  min: 774
  says: the operator account has sent transactions
  for:
  - what
- id: role-admin
  call: '0xc9c9c8fa8a0893e39ab8707349d0f0598fe780ed'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the operator role's admin is the default admin role
  for:
  - what
- id: admin-member
  call: '0xc9c9c8fa8a0893e39ab8707349d0f0598fe780ed'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x9f08BFD816f4F3baE31dEE2e2f4119dcf25824AD'
  says: the default admin is the same account
  for:
  - what
- id: grant
  source: '0xc9c9c8fa8a0893e39ab8707349d0f0598fe780ed'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 138
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: a role's admin can grant the role
  for:
  - what
- id: team
  source: '0xc9c9c8fa8a0893e39ab8707349d0f0598fe780ed'
  file: contracts/RarumNFT.sol
  line: 29
  has: __EIP712_init("https://rarum.io", "1");
  says: the signing domain names Rarum
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c9c9c8fa, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RarumNFT (Nissan Xplay): an operator-only permit sets a holder''s approval for all tokens on the
    holder''s ECDSA signature only, no ERC-1271; a holder whose account takes real code loses it and keeps setApprovalForAll.
    INFORMATIONAL PQ-19; live (no pause guard; one live key holds the operator and admin roles). Project rarum from
    the verified EIP712 domain line. Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (RarumNFT_Permit.sol:56-57) is ECDSA-only, no ERC-1271; setApprovalForAll (ERC1155Upgradeable.sol:111) stays; live: one EOA operator, nonce 774, no pause on permit"
  claims: "f2db31ff0b7521ec346b619e8d27fa5cc5346569280c39f002ce0e42d3aa5cc6"
related: []
---

## What happens

Rarum's operator can set a holder's approval for all tokens with the holder's ECDSA signature; no ERC-1271 path. It is live: one operator holds the role; its admin may grant it. A holder whose account takes real code loses it (an EIP-7702 delegation still works) but can still call setApprovalForAll.

## Evidence

- [permit](https://etherscan.io/address/0xc9c9c8fa8a0893e39ab8707349d0f0598fe780ed#code) recovers the signer with ECDSA and requires it to equal the holder.
- A holder sets the same approval by a [direct setApprovalForAll call](https://etherscan.io/tx/0xa908115b698fcdde0bd753286975a6bf7e100c08d91664aee12fb56d60fe0399).

## Reviewer notes

### Mechanism

permit (RarumNFT_Permit.sol, lines 26-64) is callable only by an OPERATOR_ROLE holder (line 35). It checks the deadline and a per-owner nonce, hashes an EIP-712 Permit struct, recovers the signer with ECDSAUpgradeable.recover(hash, v, r, s) and requires it to equal owner (lines 56-57), then sets the operator approval for all of owner's tokens. No ERC-1271 call exists. The pause flag gates only transfers, not permit. At the block OPERATOR_ROLE has one member, 0x9f08bfd8..., an account without code with nonce 774; the role's admin is DEFAULT_ADMIN_ROLE, held by the same account, which can grant the operator role through grantRole. setApprovalForAll (ERC1155Upgradeable.sol line 111) sets the same approval for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 56-57).
- Ruled out: a closed path: permit is not gated by pause, and the operator role holder is a live account without code (nonce 774).
- Ruled out: a proxy or unused implementation: the address is a direct deployment that was initialized (name() returns Nissan Xplay) and has recent transfers.
- Ruled out: a break by itself: the recovery forwards all gas through the precompile call in OpenZeppelin's ECDSA library; no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
