---
id: noxrewardpool-f3154056-rotate-signer-before-migrating
format: 2
title: Reward pool refuses signed claims once a signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer's account takes real code; the admin multisig can revoke that key and grant
  a new one first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf31540565074a12e3327145592ab6118029880fd'
  name: NoxRewardPool
  code: verified
  code_url: https://etherscan.io/address/0xf31540565074a12e3327145592ab6118029880fd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Revoke the authorizer role from any signer key and grant it to a new key before that key's account moves
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf31540565074a12e3327145592ab6118029880fd'
  file: contracts/rewards/NoxRewardPool.sol
  line: 172
  has: address signer = ECDSA.recover(_hashTypedDataV4(structHash), signature);
  says: claimWithAuthorization recovers the signer of the EIP-712 claim with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xf31540565074a12e3327145592ab6118029880fd'
  file: contracts/rewards/NoxRewardPool.sol
  line: 173
  has: if (!hasRole(AUTHORIZER_ROLE, signer)) revert InvalidAuthorization();
  says: the recovered address must hold the authorizer role
  for:
  - evidence-1
  - justification
  - what
- id: proof
  source: '0xf31540565074a12e3327145592ab6118029880fd'
  file: contracts/rewards/NoxRewardPool.sol
  lines:
  - 133
  - 146
  has: if (!MerkleProof.verify(proof, root, leaf)) revert InvalidProof();
  says: claimWithProof pays against a finalized Merkle root without a signature
  for:
  - what
- id: insufficient
  source: '0xf31540565074a12e3327145592ab6118029880fd'
  file: contracts/rewards/NoxRewardPool.sol
  line: 194
  has: if (newClaimed > totalFunded) revert InsufficientFunding(amount, totalFunded - totalClaimed);
  says: a claim reverts when it exceeds what was funded
  for:
  - evidence-3
  - what
- id: grant
  source: '0xf31540565074a12e3327145592ab6118029880fd'
  file: node_modules/@openzeppelin/contracts/access/AccessControl.sol
  line: 122
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin grants it
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0xf31540565074a12e3327145592ab6118029880fd'
  file: node_modules/@openzeppelin/contracts/access/AccessControl.sol
  line: 137
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: the role's admin revokes it
  for:
  - action
  - evidence-2
  - justification
- id: role-admin
  call: '0xf31540565074a12e3327145592ab6118029880fd'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x1381e5b1e77e12f698fa66065ecf5b349af66ca6beef9d529ad744bdc18beec6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the authorizer role is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: safe-admin
  call: '0xf31540565074a12e3327145592ab6118029880fd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x3a52ea60f61036afbbec25f46a64485ac4477ccc'
  is: true
  says: the Safe holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
- id: safe-auth
  call: '0xf31540565074a12e3327145592ab6118029880fd'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x1381e5b1e77e12f698fa66065ecf5b349af66ca6beef9d529ad744bdc18beec6'
  - '0x3a52ea60f61036afbbec25f46a64485ac4477ccc'
  is: true
  says: the Safe holds AUTHORIZER_ROLE at the block
  for:
  - evidence-2
  - what
- id: grant-log
  logs: '0xf31540565074a12e3327145592ab6118029880fd'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x1381e5b1e77e12f698fa66065ecf5b349af66ca6beef9d529ad744bdc18beec6'
  - '0x0000000000000000000000003a52ea60f61036afbbec25f46a64485ac4477ccc'
  from: 25285820
  to: 25285979
  count: 1
  says: the deployer granted the authorizer role to the Safe shortly after deployment
  for:
  - evidence-2
- id: safe-code
  code: '0x3a52ea60f61036afbbec25f46a64485ac4477ccc'
  is: contract
  bytes: 171
  says: the Safe is an account with real code, not a delegation
  for:
  - what
- id: safe-threshold
  call: '0x3a52ea60f61036afbbec25f46a64485ac4477ccc'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs 3 signatures
  for:
  - what
- id: safe-owners
  call: '0x3a52ea60f61036afbbec25f46a64485ac4477ccc'
  fn: getOwners()(address[])
  is:
  - '0x53FBEf7d2FfB9f3ACC0d3D8DaBE08ebB2a8bfA06'
  - '0xaad6a96cEA6C6A2954D362D9E709CcA9179F5fb0'
  - '0x2eA056612c0Af0eDd7be7e3323a783B5E236E4ca'
  - '0xA59dfd0a41be4BAaaCFB6CD51CEA7221Bab6b941'
  - '0xB715D02F81523a51F12b22f0132cBAB845Ae1773'
  says: the Safe has five owners
  for:
  - what
- id: funded
  call: '0xf31540565074a12e3327145592ab6118029880fd'
  fn: totalFunded()(uint256)
  is: 0
  says: nothing was ever funded through fund()
  for:
  - evidence-3
  - what
- id: nox-balance
  call: '0x0a26c80be4e060e688d7c23addb92cbb5d2c9eca'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf31540565074a12e3327145592ab6118029880fd'
  is: 0
  says: the pool holds no NOX
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f3154056, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3 / key-state: the only known authorizer is a Safe contract, which can never produce an
    ECDSA signature, so the signed path is already unusable today; the card should say no ECDSA key holds the authorizer
    role, that the path is dormant until the admin Safe grants it to an EOA, and that such a key must be rotated
    before its account takes code (the card was edited after this answer)'
- who: reader-132, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NoxRewardPool pays NOX on a Merkle proof or on an ECDSA signature by an account holding AUTHORIZER_ROLE;
    no ERC-1271 path. The admin Safe grants and revokes the role, so it breaks only if an authorizer key migrates
    unprepared: a migration notice, PQ-17 INFORMATIONAL (was LOW), a candidate. Correction from the refuter''s objection:
    the only known authorizer is a 3-of-5 Safe, which cannot sign with ECDSA; the card now says so, with the deployer
    and Safe owners shown not to hold the role. Open question: whether any other account holds the role; Blockscout
    lists one grant (to the Safe, block 25,285,828), but the span is too wide for a re-runnable log check. The pool
    is unfunded and holds 0 NOX.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA.recover plus hasRole(AUTHORIZER_ROLE) (NoxRewardPool.sol:172-173), Safe holds authorizer and admin roles, totalFunded 0; note facts re-read with cast at block 26438999"
  claims: "6f1378b06cfc68b1f1c2dd15e3b383cdd8d5262adff2cf53f88873b712a00008"
related: []
---

## What happens

The pool pays NOX on a Merkle proof or on an ECDSA signature by an account with its authorizer role. A signer whose account takes real code stops counting; a 7702 delegation keeps working. The known authorizer is a 3-of-5 Safe, which cannot sign with ECDSA, and the pool is unfunded.

## Evidence

- [claimWithAuthorization](https://etherscan.io/address/0xf31540565074a12e3327145592ab6118029880fd#code) recovers the signer with ECDSA and pays only if it holds the authorizer role.
- The role was granted to [a Safe multisig](https://etherscan.io/address/0x3a52ea60f61036afbbec25f46a64485ac4477ccc) that also holds the admin role, which grants and revokes it.
- [totalFunded](https://etherscan.io/address/0xf31540565074a12e3327145592ab6118029880fd#readContract) is zero, so every claim reverts until someone funds the pool.

## Reviewer notes

### Mechanism

claimWithAuthorization (NoxRewardPool.sol 158-176) checks the deadline (168), hashes the EIP-712 Claim struct, recovers the signer with ECDSA.recover (172) and requires hasRole(AUTHORIZER_ROLE, signer) (173), then _settle pays from the funded balance (189-201) and reverts InsufficientFunding when totalClaimed + amount exceeds totalFunded (194). AUTHORIZER_ROLE's admin is DEFAULT_ADMIN_ROLE (getRoleAdmin is 0x00), so the admin grants and revokes signer keys (AccessControl 122, 137); a signer can also renounce (157). The deployer 0xb715...1773 received admin, pauser and governance at creation (block 25,285,820), granted all four roles to Safe 0x3a52...7ccc (1.4.1, threshold 3 of 5 owners) and renounced its own by block 25,285,979. At block 26,438,999 the Safe holds AUTHORIZER_ROLE and DEFAULT_ADMIN_ROLE; a Safe has real code and cannot produce an ECDSA signature, so a signed claim needs a key the Safe grants. totalFunded and totalClaimed are 0 and the pool's NOX balance is 0. The Merkle path (claimWithProof, 133-146) reads finalized roots from the root manager 0xfc2d...a9f0, where the same Safe holds the root authorizer role.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: claimWithAuthorization only calls ECDSA.recover and hasRole (lines 172-173).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls the ecrecover builtin (ECDSA.sol line 142), which forwards the gas it needs; no transaction to this pool in the dossier to replay.
- Ruled out: a rated rechecked-signature finding: an authorizer can renounce its role (AccessControl line 157) and the admin can revoke it (line 137), and each authorization carries a deadline (line 168), so the signer side can already void issued authorizations without migrating.
- Ruled out: path closed for good: the admin Safe is live (threshold 3 of 5, nonce 68) and can grant the role to a key and fund the pool via fund(), so the path is dormant, not closed.
- Ruled out: a separate signed-shortcut notice: contributors can also be paid through finalized Merkle roots, which the same Safe publishes in the root manager; the card names that path.
- Ruled out: an ECDSA key among the known accounts holding the authorizer role: the deployer and the Safe's owners do not hold it at the block (hasRole false); the Safe has code and cannot produce an ECDSA signature.

### Questions

- Does any account other than Safe 0x3a52ea60f61036afbbec25f46a64485ac4477ccc hold AUTHORIZER_ROLE (0x1381e5b1…beec6) at block 26,438,999? Blockscout's log index lists one RoleGranted for that role, to the Safe at block 25,285,828, but the span to block 26,438,999 is too wide for a re-runnable log check; the pool has no list of role holders. Until it is answered the card does not say the signed path is dormant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
