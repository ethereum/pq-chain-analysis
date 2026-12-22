---
id: tokendistributor-04c74e8a-rotate-signer-before-migrating
format: 2
title: Token claims stop if the distributor's signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the admin can grant the role to a
  new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04c74e8a11c669acfb7ee01012bbf5cf1e57a10d'
  name: TokenDistributor
  code: verified
  code_url: https://etherscan.io/address/0xb76d9fbfd8d9f6b946ee7ea5bb12deaf80e33997#code
  proxy_of: '0xb76d9fbfd8d9f6b946ee7ea5bb12deaf80e33997'
  copies: 8
  family: 380decde88ebc8d34d6e0d8c5d34a102
  upgradeable: 'yes'
  admin: '0x1a859ed04819c696d36d7533dc20dc79efa7ba9f'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Grant the signer role to a new key and revoke the old one before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb76d9fbfd8d9f6b946ee7ea5bb12deaf80e33997'
  file: src/TokenDistributor.sol
  line: 166
  has: ecrecover(
  says: the claim signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xb76d9fbfd8d9f6b946ee7ea5bb12deaf80e33997'
  file: src/TokenDistributor.sol
  lines:
  - 92
  - 95
  has: hasRole(SIGNER_ROLE, signer)
  says: the recovered address must hold SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: withdraw
  source: '0xb76d9fbfd8d9f6b946ee7ea5bb12deaf80e33997'
  file: src/TokenDistributor.sol
  lines:
  - 187
  - 192
  has: function withdrawToken(
  says: the default admin can withdraw any token the contract holds
  for:
  - whose
- id: grant
  source: '0xb76d9fbfd8d9f6b946ee7ea5bb12deaf80e33997'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role's admin grants a role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0xb76d9fbfd8d9f6b946ee7ea5bb12deaf80e33997'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  line: 158
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role's admin revokes a role
  for:
  - action
  - evidence-2
- id: roleadmin
  call: '0x04c74e8a11c669acfb7ee01012bbf5cf1e57a10d'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminrole
  call: '0x04c74e8a11c669acfb7ee01012bbf5cf1e57a10d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x62dc8374e0a3c91c8265be64a689bf69036a1690'
  is: true
  says: 0x62dc…1690 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: adminowner
  call: '0x1a859ed04819c696d36d7533dc20dc79efa7ba9f'
  fn: owner()(address)
  is: '0x62dc8374e0a3c91c8265be64a689bf69036a1690'
  says: the same account owns the ProxyAdmin
  for:
  - notes
- id: admincode
  code: '0x62dc8374e0a3c91c8265be64a689bf69036a1690'
  is: empty
  says: the admin is an account without code
  for:
  - notes
- id: signer
  call: '0x04c74e8a11c669acfb7ee01012bbf5cf1e57a10d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xde710df497f9c3c1fc6b26b810b5590aa14e2658'
  is: true
  says: the key recovered in recent claims holds SIGNER_ROLE
  for:
  - what
- id: signercode
  code: '0xde710df497f9c3c1fc6b26b810b5590aa14e2658'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: paused
  call: '0x04c74e8a11c669acfb7ee01012bbf5cf1e57a10d'
  fn: paused()(bool)
  is: false
  says: claims are open at the block
  for:
  - what
- id: token
  call: '0x04c74e8a11c669acfb7ee01012bbf5cf1e57a10d'
  fn: distributeToken()(address)
  is: '0x95cef13441be50d20ca4558cc0a27b601ac544e5'
  says: the distributed token
  for:
  - what
- id: tokensym
  call: '0x95cef13441be50d20ca4558cc0a27b601ac544e5'
  fn: symbol()(string)
  is: MANTA
  says: the distributed token is MANTA
  for:
  - what
- id: bal
  call: '0x95cef13441be50d20ca4558cc0a27b601ac544e5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x04c74e8a11c669acfb7ee01012bbf5cf1e57a10d'
  is: 13078617310520586663094
  says: the distributor holds about 13,078.6 MANTA
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x04c74e8a11c669acfb7ee01012bbf5cf1e57a10d'
  is: 0
  says: the distributor holds no ETH
  for:
  - notes
- id: lasttx
  tx: '0xde0ac78e543086be2d6195fa264a5881b1e8525ca7c2e3ba48d7f738649beaa2'
  to: '0x04c74e8a11c669acfb7ee01012bbf5cf1e57a10d'
  ok: true
  says: a batch claim to this address succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-04c74e8a, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Manta TokenDistributor proxy: claimToken pays MANTA only on ECDSA signatures from a SIGNER_ROLE
    key with no ERC-1271 path; the admin, a live plain account, can grant the role to a new key and revoke the old
    one first, and can already pause or withdraw. A key-rotation notice: re-rated from the study''s LOW to INFORMATIONAL
    (PQ-17). whose operator backed by withdrawToken (mixed would also be defensible: unpaid rewards). Refuter agreed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "80c3ec5666fdffbad332f441ce90744574e768f4421d05f445905316ce594447"
related: []
---

## What happens

This distributor pays MANTA claims signed with ECDSA by a key that holds its signer role; it is not paused and holds about 13,079 MANTA. If that key's account moves to real code, claims stop until the admin grants the role to a new key; an EIP-7702 delegation keeps working.

## Evidence

- [claimToken](https://etherscan.io/address/0xb76d9fbfd8d9f6b946ee7ea5bb12deaf80e33997#code) recovers the signature with ecrecover and requires the recovered address to hold the signer role.
- The [admin](https://etherscan.io/address/0x62dc8374e0a3c91c8265be64a689bf69036a1690) holds the role that grants and revokes the signer role.
- A [batch claim](https://etherscan.io/tx/0xde0ac78e543086be2d6195fa264a5881b1e8525ca7c2e3ba48d7f738649beaa2) through this signed path succeeded on this address.

## Reviewer notes

### Mechanism

claimToken (TokenDistributor.sol, lines 67-107) recovers the signer of an EIP-712-style hash of receiver, owner digest and total amount with ecrecover (lines 165-176), requires it non-zero and holding SIGNER_ROLE (lines 89-95), then sends the unclaimed difference of distributeToken to the receiver. batchClaimToken loops over claimToken. SIGNER_ROLE's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin returns zero), so a DEFAULT_ADMIN_ROLE holder can grantRole/revokeRole it (AccessControlUpgradeable lines 143, 158). At block 26,438,999 the proxy is not paused, distributeToken is MANTA (0x95ce…44e5), the proxy holds 13,078.6 MANTA and no ETH. The signer recovered in recent claims, 0xde71…2658, holds SIGNER_ROLE, has no code and nonce 0 (it only signs off chain). 0x62dc…1690, owner of the ProxyAdmin, holds DEFAULT_ADMIN_ROLE; it has no code and nonce 0, so it is presumed live. The admin can also pause and withdraw any token with withdrawToken (lines 187-193).

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: claimToken has none (lines 80-95).
- Ruled out: a voucher checked later (PQ-15): the claim is a reward payout in which the receiver gives nothing irreversible for the signature, and the admin can already pause or withdraw the tokens without migrating, so migrating adds nothing.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover with all gas (line 166); no replay of this code is listed.
- Ruled out: the 7 other addresses running this code are not reviewed here; this card is this address's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
