---
id: rusd-a6538bc8-signed-shortcut-lost
format: 2
title: RealFi's rUSD has no supply; permit would stop for holders taking real code
status: confirmed
severity: INFORMATIONAL
justification: Nobody holds it at the block; if minting starts, holders moving to real code lose only permit, not
  approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa6538bc802677b5355af36d3d51a06a25cee015e'
  name: RUSD
  code: verified
  code_url: https://etherscan.io/address/0xa6538bc802677b5355af36d3d51a06a25cee015e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If minting starts, tell holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa6538bc802677b5355af36d3d51a06a25cee015e'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa6538bc802677b5355af36d3d51a06a25cee015e'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 60
  - 62
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xa6538bc802677b5355af36d3d51a06a25cee015e'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: a zero result from ecrecover is treated as an invalid signature, so recover reverts
  for:
  - evidence-1
  - what
- id: approve
  source: '0xa6538bc802677b5355af36d3d51a06a25cee015e'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-fn
  source: '0xa6538bc802677b5355af36d3d51a06a25cee015e'
  file: src/tokens/RUSD.sol
  lines:
  - 18
  - 20
  has: function mint(address to, uint256 amount) external onlyRole(VAULT_MANAGER_ROLE) {
  says: mint is open to accounts holding VAULT_MANAGER_ROLE
  for:
  - evidence-2
  - what
- id: vm-code
  code: '0x1eadbae28969cf1d6ed4a755ab4823df296b7949'
  is: contract
  says: 0x1ead...7949, which holds VAULT_MANAGER_ROLE, holds contract code at the block
  for:
  - what
- id: grant-fn
  source: '0xa6538bc802677b5355af36d3d51a06a25cee015e'
  file: lib/openzeppelin-contracts/contracts/access/AccessControl.sol
  line: 120
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a role's admin role can grant it
  for:
  - what
- id: token-name
  call: '0xa6538bc802677b5355af36d3d51a06a25cee015e'
  fn: name()(string)
  is: RealFi USD
  says: the token's name is RealFi USD
  for:
  - what
- id: supply
  call: '0xa6538bc802677b5355af36d3d51a06a25cee015e'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist
  for:
  - evidence-2
  - justification
  - what
- id: vm-role
  call: '0xa6538bc802677b5355af36d3d51a06a25cee015e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd1473398bb66596de5d1ea1fc8e303ff2ac23265adc9144b1b52065dc4f0934b'
  - '0x1eadbae28969cf1d6ed4a755ab4823df296b7949'
  is: true
  says: 0x1ead...7949 holds VAULT_MANAGER_ROLE
  for:
  - evidence-2
  - what
- id: vm-mint-sim
  call: '0xa6538bc802677b5355af36d3d51a06a25cee015e'
  from: '0x1eadbae28969cf1d6ed4a755ab4823df296b7949'
  data: '0x40c10f19000000000000000000000000b9e44a5ba6ec8aa4b2c31969ae91364af067eb8b0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: a mint of 1 unit from 0x1ead...7949 succeeds at the block
  for:
  - evidence-2
  - what
- id: admin-role
  call: '0xa6538bc802677b5355af36d3d51a06a25cee015e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb9e44a5ba6ec8aa4b2c31969ae91364af067eb8b'
  is: true
  says: 0xb9e4...eb8b holds DEFAULT_ADMIN_ROLE
  for:
  - what
- id: admin-eoa
  code: '0xb9e44a5ba6ec8aa4b2c31969ae91364af067eb8b'
  is: empty
  says: the admin is an account with no code
  for:
  - what
- id: role-admin
  call: '0xa6538bc802677b5355af36d3d51a06a25cee015e'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xd1473398bb66596de5d1ea1fc8e303ff2ac23265adc9144b1b52065dc4f0934b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers VAULT_MANAGER_ROLE
  for:
  - what
- id: grant-sim
  call: '0xa6538bc802677b5355af36d3d51a06a25cee015e'
  from: '0xb9e44a5ba6ec8aa4b2c31969ae91364af067eb8b'
  data: '0x2f2ff15dd1473398bb66596de5d1ea1fc8e303ff2ac23265adc9144b1b52065dc4f0934b000000000000000000000000b9e44a5ba6ec8aa4b2c31969ae91364af067eb8b'
  is: 0x
  says: a grantRole of VAULT_MANAGER_ROLE from the admin succeeds at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-a6538bc8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RUSD (RealFi USD) at 0xa6538bc8 is an OpenZeppelin 5 ERC20Permit token. permit recovers the owner
    with ECDSA.recover and reverts on any mismatch, including a zero recovery; there is no ERC-1271 path. approve
    gives the same allowance by a direct call. It is not upgradeable. At block 26438999 totalSupply is 0. VAULT_MANAGER_ROLE
    belongs to the unverified contract 0x1ead...7949, and a simulated mint from it succeeds. DEFAULT_ADMIN_ROLE
    belongs to 0xb9e4...eb8b, an account with no code, and a simulated grantRole from it succeeds. The token is
    dormant but can be started. Rated INFORMATIONAL, PQ-19 signed-shortcut-lost: holders whose accounts take real
    code lose permit but keep approve. An EIP-7702 delegation keeps permit working. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source confirms ECDSA-only permit and direct approve; pinned checks establish zero supply and live mint/admin roles, and brief.md lists no duplicates."
  claims: "38b7cc28beb3f904425236094c4b7728272b62f8f6d1186080462df49f45bbe2"
related: []
---

## What happens

This RealFi USD token has no supply at the block; a contract holding the mint role can mint, and the admin, an account with no code, can grant that role. Holders whose accounts then take real code would lose permit and keep approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xa6538bc802677b5355af36d3d51a06a25cee015e#code) accepts a signature only when ECDSA recovers the owner; approve sets the caller's allowance with no signature.
- [mint](https://etherscan.io/address/0xa6538bc802677b5355af36d3d51a06a25cee015e#code) needs VAULT_MANAGER_ROLE, held by 0x1ead...7949; totalSupply is 0.

## Reviewer notes

### Mechanism

RUSD (src/tokens/RUSD.sol) is OpenZeppelin 5 ERC20 with ERC20Burnable, ERC20Permit and AccessControl. permit (ERC20Permit lines 42-65) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA.recover (line 59) and reverts with ERC2612InvalidSigner unless it equals owner (lines 60-62). ECDSA.tryRecover calls ecrecover (ECDSA line 148) and turns a zero result into ECDSAInvalidSignature (lines 149-151), so under EIP-8151 a permit for an owner with real code reverts. There is no ERC-1271 branch. approve (ERC20 lines 120-124) sets the allowance of the caller with no signature, so such a holder keeps the same act by a direct call. State at the block: totalSupply is 0. mint (RUSD lines 18-20) is open to VAULT_MANAGER_ROLE, which contract 0x1eadbae28969cf1d6ed4a755ab4823df296b7949 holds; a mint of 1 unit from it succeeds in simulation. DEFAULT_ADMIN_ROLE, the admin of VAULT_MANAGER_ROLE, is held by 0xb9e44a5ba6ec8aa4b2c31969ae91364af067eb8b, an account with no code, and a grantRole from it succeeds in simulation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: permit has none (ERC20Permit lines 42-65).
- Ruled out: a rated issue: ECDSA.recover calls ecrecover with all remaining gas, and a permit is spent when submitted, so no other party holds a signature the token checks later.
- Ruled out: a closed path: the mint role is held by 0x1ead...7949, whose mint succeeds in simulation, and the admin can grant the role.
- Ruled out: a proxy or implementation: the address is not a proxy and runs its own code with its admin set in the constructor.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
