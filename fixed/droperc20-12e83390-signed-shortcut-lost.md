---
id: droperc20-12e83390-signed-shortcut-lost
format: 2
title: DropERC20 holders whose accounts take real code lose permit and delegation
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed ways, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12e83390aff33394d31ec7d6876f5ffcca9d8002'
  name: DropERC20
  code: verified
  code_url: https://etherscan.io/address/0xfe06ed60058d57faa90c29def3705dff4fcf5165#code
  proxy_of: '0xfe06ed60058d57faa90c29def3705dff4fcf5165'
  copies: 2
  family: b1a2e7d90f84bce4ba2542b056b1f48c
  upgradeable: 'no'
  admin: '0xa1c43d574cfa65a681ce0698126aa9b26e4df308'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  calls keep working.
evidence_level: source
checks:
- id: clone-code
  code: '0x12e83390aff33394d31ec7d6876f5ffcca9d8002'
  is: contract
  bytes: 45
  says: this address is an EIP-1167 clone contract
  for:
  - notes
- id: clone-target
  bytecode: '0x12e83390aff33394d31ec7d6876f5ffcca9d8002'
  has: fe06ed60058d57faa90c29def3705dff4fcf5165
  says: the clone runtime code fixes the delegatecall target
  for:
  - evidence-3
  - upgradeable
  - what
- id: no-upgrade-slot
  storage: '0x12e83390aff33394d31ec7d6876f5ffcca9d8002'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: no-upgrade
  selector: '0xfe06ed60058d57faa90c29def3705dff4fcf5165'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo selector
  for:
  - upgradeable
- id: no-upgrade2
  selector: '0xfe06ed60058d57faa90c29def3705dff4fcf5165'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgradeToAndCall selector
  for:
  - upgradeable
- id: permit-selector
  selector: '0xfe06ed60058d57faa90c29def3705dff4fcf5165'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation exposes permit
  for:
  - what
- id: permit-body
  source: '0xfe06ed60058d57faa90c29def3705dff4fcf5165'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 47
  has: function permit(
  says: permit is defined in this OpenZeppelin file
  for:
  - what
- id: permit-recover
  source: '0xfe06ed60058d57faa90c29def3705dff4fcf5165'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xfe06ed60058d57faa90c29def3705dff4fcf5165'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered signer to equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0xfe06ed60058d57faa90c29def3705dff4fcf5165'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 65
  has: _approve(owner, spender, value);
  says: permit sets the holder's allowance on a match
  for:
  - what
- id: permit-ok
  call: '0x12e83390aff33394d31ec7d6876f5ffcca9d8002'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001c2cfc14f1339394ee7b3183625ad55c995dcc98b1d35635deba895c5f4b3b329f3300e06d793f9aa2463c3d18f9abcf512b5ae0bf911f33eaca8dc36307faedd2'
  is: 0x
  says: a valid ECDSA permit signature succeeds on this clone
  for:
  - what
- id: approve-body
  source: '0xfe06ed60058d57faa90c29def3705dff4fcf5165'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-3
  - what
- id: approve-ok
  call: '0x12e83390aff33394d31ec7d6876f5ffcca9d8002'
  from: '0x000000000000000000000000000000000000dead'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  is: true
  says: a direct approve call from an arbitrary address succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: bysig-selector
  selector: '0xfe06ed60058d57faa90c29def3705dff4fcf5165'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation exposes delegateBySig
  for:
  - what
- id: bysig-body
  source: '0xfe06ed60058d57faa90c29def3705dff4fcf5165'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 139
  has: function delegateBySig(
  says: delegateBySig is defined here
  for:
  - what
- id: bysig-recover
  source: '0xfe06ed60058d57faa90c29def3705dff4fcf5165'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 148
  - 153
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: bysig-nonce
  source: '0xfe06ed60058d57faa90c29def3705dff4fcf5165'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 154
  has: 'require(nonce == _useNonce(signer), "ERC20Votes: invalid nonce");'
  says: delegateBySig consumes the recovered signer's nonce
  for:
  - what
- id: bysig-delegate
  source: '0xfe06ed60058d57faa90c29def3705dff4fcf5165'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 155
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-2
  - justification
  - what
- id: bysig-ok
  call: '0x12e83390aff33394d31ec7d6876f5ffcca9d8002'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000001b2d89417c6ff46b3c79a4c6f88cd58c1b29f27b65657233397418e70a5ff8d3a6465d9097b0f9f4c922749d625e6a28abbc5efcffe7b00d902f9534321a2c2601'
  is: 0x
  says: a valid ECDSA delegateBySig signature succeeds on this clone
  for:
  - what
- id: delegate-body
  source: '0xfe06ed60058d57faa90c29def3705dff4fcf5165'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 132
  - 134
  has: _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's own votes without a signature
  for:
  - action
  - evidence-3
  - what
- id: delegate-ok
  call: '0x12e83390aff33394d31ec7d6876f5ffcca9d8002'
  from: '0x000000000000000000000000000000000000dead'
  fn: delegate(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  is: 0x
  says: a direct delegate call from an arbitrary address succeeds
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ecdsa-precompile
  source: '0xfe06ed60058d57faa90c29def3705dff4fcf5165'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSAUpgradeable.recover calls the ecrecover precompile
  for:
  - what
- id: no-1271
  bytecode: '0xfe06ed60058d57faa90c29def3705dff4fcf5165'
  has: 1626ba7e
  absent: true
  says: the implementation code has no ERC-1271 selector
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xfe06ed60058d57faa90c29def3705dff4fcf5165'
  has: 20c13b0b
  absent: true
  says: the implementation code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: name
  call: '0x12e83390aff33394d31ec7d6876f5ffcca9d8002'
  fn: name()(string)
  is: Lol
  says: the clone's token name is Lol, so it is initialized
  for:
  - evidence-3
  - what
- id: supply
  call: '0x12e83390aff33394d31ec7d6876f5ffcca9d8002'
  fn: totalSupply()(uint256)
  is: 0
  says: the clone's total supply is zero at the block
  for:
  - evidence-3
  - what
- id: domain
  call: '0x12e83390aff33394d31ec7d6876f5ffcca9d8002'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x8fb707eec4afd8d41c7884609940a5bcb66197181fd9a18145fc6c93e4146c32'
  says: the clone's EIP-712 domain separator is set
  for:
  - what
- id: admin-role
  call: '0x12e83390aff33394d31ec7d6876f5ffcca9d8002'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xa1c43d574cfa65a681ce0698126aa9b26e4df308'
  says: the sole DEFAULT_ADMIN_ROLE member is the admin address
  for:
  - admin
  - what
- id: admin-count
  call: '0x12e83390aff33394d31ec7d6876f5ffcca9d8002'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the DEFAULT_ADMIN_ROLE has one member
  for:
  - what
- id: admin-nonce
  nonce: '0xa1c43d574cfa65a681ce0698126aa9b26e4df308'
  is: 46
  says: the admin account is an EOA that has sent transactions
  for:
  - notes
- id: claim-conditions
  source: '0xfe06ed60058d57faa90c29def3705dff4fcf5165'
  file: contracts/drop/DropERC20.sol
  lines:
  - 231
  - 233
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: setClaimConditions is restricted to DEFAULT_ADMIN_ROLE
  for:
  - what
- id: no-claim
  call: '0x12e83390aff33394d31ec7d6876f5ffcca9d8002'
  fn: getActiveClaimConditionId()(uint256)
  reverts_with: no active mint condition
  says: no claim condition is active at the block
  for:
  - what
- id: claim-condition
  call: '0x12e83390aff33394d31ec7d6876f5ffcca9d8002'
  fn: claimCondition()(uint256,uint256)
  is:
  - 0
  - 0
  says: 'claimCondition reads (0, 0) at the block: no claim phase is set'
  for:
  - evidence-3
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
- who: r-12e83390, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: initialized EIP-1167 DropERC20 clone (implementation 0xfe06ed60058d57faa90c29def3705dff4fcf5165)
    permit and delegateBySig recover with ECDSA (no ERC-1271 path) beside direct approve and delegate; totalSupply
    0 and claimCondition (0,0) at block; admin EOA can set claim conditions. First refuter objected that ''no tokens
    minted yet'' and ''no claim condition'' were unbacked; corrected to supply zero + claimCondition (0,0) with
    checks and re-refuted'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: the initialized DropERC20 clone has zero supply and claimCondition (0,0), its permit and delegateBySig recover with ECDSA and compare to the holder with no ERC-1271 path, direct approve and delegate work, and the admin can set claim conditions. All 33 checks pass."
  claims: "993c39b5f87f39fc0c4a8d64df9d0880ace13a5e1b232839eb8d71945ae825ea"
related: []
---

## What happens

This initialized DropERC20 has zero supply and no claim condition; its admin can set one. A holder can approve or delegate by ECDSA permit or delegateBySig, or call approve and delegate directly. An account with real code loses the signed paths; a 7702 delegation still works, and nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0xfe06ed60058d57faa90c29def3705dff4fcf5165#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0xfe06ed60058d57faa90c29def3705dff4fcf5165#code) recovers the signer with ECDSA and delegates that signer's votes; the code never asks the signer's account.
- [approve](https://etherscan.io/address/0xfe06ed60058d57faa90c29def3705dff4fcf5165#code) and delegate act for the caller without a signature; this [clone](https://etherscan.io/address/0x12e83390aff33394d31ec7d6876f5ffcca9d8002) is initialized with zero supply and no claim condition set.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone whose runtime code fixes the implementation 0xfe06ed60058d57faa90c29def3705dff4fcf5165. permit (draft-ERC20PermitUpgradeable.sol lines 47-66) builds the EIP-712 digest, recovers the signer with ECDSAUpgradeable.recover (line 62; ecrecover precompile at ECDSAUpgradeable.sol line 169), requires signer == owner (line 63) and sets the allowance with _approve (line 65). approve (ERC20Upgradeable.sol lines 141-145) sets the caller's own allowance. delegateBySig (ERC20VotesUpgradeable.sol lines 139-156) recovers the signer with ECDSAUpgradeable.recover (lines 148-153), checks the nonce (line 154) and delegates that signer's votes (line 155); delegate (lines 132-134) delegates _msgSender()'s votes. Neither signed path calls the holder's account, and the implementation has no ERC-1271 selector. Under EIP-8151 ecrecover returns no address once the recovered account has real code, so permit and delegateBySig revert for that holder; an EIP-7702 delegation still recovers. The clone is initialized (name Lol, DOMAIN_SEPARATOR set, DEFAULT_ADMIN_ROLE held only by the admin) with totalSupply 0 and no active claim condition; that admin can set claim conditions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 or code test on the signed paths: neither isValidSignature selector is in the implementation bytecode, and permit and delegateBySig call ECDSAUpgradeable.recover directly.
- Ruled out: A fixed gas amount on the recovery: ECDSAUpgradeable.recover calls ecrecover with no gas cap in the source; the dossier holds no replay of this address, so no sender-gas-limit claim is made.
- Ruled out: Another signed function: ECDSAUpgradeable.recover is called only at draft-ERC20PermitUpgradeable.sol line 62 and ERC20VotesUpgradeable.sol line 148 in the verified source.
- Ruled out: Relayed ERC-2771 calls: _msgSender() takes an address appended by a trusted forwarder; this contract recovers no signature there, and whether a forwarder is set is only in initialize's logs.
- Ruled out: Locked funds: permit only sets an allowance and delegateBySig only sets voting delegation; approve and delegate calls from 0x000000000000000000000000000000000000dead succeed at the block, so the direct paths stay open.
- Ruled out: An unused copy: the clone is initialized (name Lol, DOMAIN_SEPARATOR set, admin role assigned) with totalSupply 0 and no active claim condition; the admin is an EOA with nonce 46 and can set claim conditions. Facts are read at this address; other copies are separate rows.
- Ruled out: Not upgradeable: the clone runtime fixes the target 0xfe06ed60058d57faa90c29def3705dff4fcf5165 in its bytecode, the EIP-1967 implementation slot is empty, and the implementation has no upgrade selector.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
