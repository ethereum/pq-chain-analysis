---
id: bridgedgensyntoken-c542dde7-signed-shortcut-lost
format: 2
title: Gensyn GEN permit and signed delegation stop for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit and signed delegation; direct calls
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc542dde79dfac21179b9b431e8b063fbf8c54f27'
  name: BridgedGensynToken
  project: gensyn
  code: verified
  code_url: https://etherscan.io/address/0x39335cf152bdfdff88a32a5b2d7061134afd6544#code
  proxy_of: '0x39335cf152bdfdff88a32a5b2d7061134afd6544'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and signed delegation stop once their account takes real code; approve and delegate
  still work.
evidence_level: source
checks:
- id: permit
  source: '0x39335cf152bdfdff88a32a5b2d7061134afd6544'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegsig
  source: '0x39335cf152bdfdff88a32a5b2d7061134afd6544'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 177
  - 184
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the address recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x39335cf152bdfdff88a32a5b2d7061134afd6544'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0x39335cf152bdfdff88a32a5b2d7061134afd6544'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 158
  - 160
  has: _delegate(account, delegatee);
  says: delegate moves the caller's votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x39335cf152bdfdff88a32a5b2d7061134afd6544'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the implementation code
  for:
  - action
  - evidence-1
  - what
- id: team
  source: '0x39335cf152bdfdff88a32a5b2d7061134afd6544'
  file: src/GensynToken.sol
  line: 20
  has: '@author Gensyn'
  says: the verified source names Gensyn as its author
  for:
  - project
  - what
- id: supply
  call: '0xc542dde79dfac21179b9b431e8b063fbf8c54f27'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no token exists at the block
  for:
  - what
- id: mint
  source: '0x39335cf152bdfdff88a32a5b2d7061134afd6544'
  file: src/BridgedGensynToken.sol
  lines:
  - 38
  - 39
  has: function mint(address _to, uint256 _amount) external onlyRole(MINTER_ROLE)
  says: only a MINTER_ROLE holder can mint
  for:
  - what
- id: roleadmin
  call: '0xc542dde79dfac21179b9b431e8b063fbf8c54f27'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE administers MINTER_ROLE
  for:
  - what
- id: grant
  source: '0x39335cf152bdfdff88a32a5b2d7061134afd6544'
  file: lib/openzeppelin-contracts-upgradeable/contracts/access/AccessControlUpgradeable.sol
  lines:
  - 142
  - 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a role's admin can grant it
  for:
  - what
- id: adminrole
  call: '0xc542dde79dfac21179b9b431e8b063fbf8c54f27'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xfd20925d472a9b6e26c909bc3fa36bd0935c9459'
  is: 'true'
  says: the timelock 0xfd20925d holds DEFAULT_ADMIN_ROLE at the block
  for:
  - what
- id: proposer
  call: '0xfd20925d472a9b6e26c909bc3fa36bd0935c9459'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x90442673dae1b1572a3d994a4d795c8977a97ecd'
  is: 'true'
  says: the Safe 0x90442673 can propose operations to the admin timelock
  for:
  - what
- id: delay
  call: '0xfd20925d472a9b6e26c909bc3fa36bd0935c9459'
  fn: getMinDelay()(uint256)
  args: []
  is: '604800'
  says: the admin timelock is live with a seven-day delay
  for:
  - what
- id: threshold
  call: '0x90442673dae1b1572a3d994a4d795c8977a97ecd'
  fn: getThreshold()(uint256)
  args: []
  is: '3'
  says: the proposer Safe needs 3 owner signatures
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
- who: r-c542dde7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-118, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL migration notice, dormant: Gensyn UUPS proxy, zero supply but a timelock holding
    DEFAULT_ADMIN_ROLE (proposer a 3-of-5 Safe) can grant MINTER_ROLE; permit and delegateBySig ECDSA only, approve
    and delegate direct; refuter agrees'
- who: "reader-118"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit and delegateBySig recover with ECDSA only (no 1271 selector), approve and delegate are direct (ERC20Upgradeable:143, VotesUpgradeable:158); supply 0, dormant but admin-restartable; no duplicates."
  claims: "1ee5fbfd89793b811ea4ffd4ea853a60914a3b0fb0fef394395a62797c07a148"
related: []
---

## What happens

Gensyn's bridged GEN token lets a holder approve a spender or delegate votes with an ECDSA signature. A holder whose account takes real code loses both; an EIP-7702 delegation keeps working, and direct approve and delegate stay open. No token exists yet; the admin timelock can grant the minter role.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x39335cf152bdfdff88a32a5b2d7061134afd6544#code) recover the signer with ECDSA only; approve and delegate act for the caller directly.

## Reviewer notes

### Mechanism

The EIP-1967 proxy runs BridgedGensynToken (GensynToken with OpenZeppelin ERC20Permit, ERC20Votes, AccessControl, UUPS). permit (ERC20PermitUpgradeable lines 64-66) recovers the EIP-712 signer with ECDSA.recover and reverts unless it equals owner; delegateBySig (VotesUpgradeable lines 177-184) recovers the signer and delegates its votes. Neither has an ERC-1271 branch. Under EIP-8151 recovery returns nothing for an account with real code, so such a holder loses both; approve (ERC20Upgradeable 143-145) and delegate (VotesUpgradeable 158-160) act for msg.sender. At the block totalSupply is 0: the proxy was initialized and reinitialized (version 2), which burned the initial supply. mint (BridgedGensynToken 38-41) needs MINTER_ROLE, whose admin role is DEFAULT_ADMIN_ROLE; grantRole (AccessControlUpgradeable 142-143) lets that admin grant it. DEFAULT_ADMIN_ROLE is held by a TimelockController 0xfd20925d (min delay 604,800 s) whose proposer is a Safe 1.4.1 (3 of 5 owners) 0x90442673. So the signed paths are dormant, and the admin can open them by granting the minter role (the deployment plan names a LayerZero mint-burn adapter). DEFAULT_ADMIN_ROLE also authorises UUPS upgrades.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: the selector 1626ba7e is absent from the implementation code, and permit and delegateBySig have none in source.
- Ruled out: path closed for good: supply is 0, but the live admin timelock (proposed by a 3-of-5 Safe) can grant MINTER_ROLE, after which tokens can be minted.
- Ruled out: breaks by itself: ECDSA.recover forwards all gas to the precompile; no fixed gas amount; the dossier lists no replays.
- Ruled out: current minter holders: RoleGranted logs in the 2,000 blocks from deployment (24,701,511) show only DEFAULT_ADMIN_ROLE granted to the timelock; later grants were not enumerated, and the card does not say no minter exists.
- Ruled out: another Gensyn token card (BridgedGensynTokenV2 at 0x4d7078dd) covers a different address and implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
