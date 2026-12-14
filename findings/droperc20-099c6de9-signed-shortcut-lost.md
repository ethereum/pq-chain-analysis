---
id: droperc20-099c6de9-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose signed approvals and delegation
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; approve and delegate by direct call still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x099c6de9d51349331e65399f1c9d82aca866cc89'
  name: DropERC20
  code: verified
  code_url: https://etherscan.io/address/0x099c6de9d51349331e65399f1c9d82aca866cc89#code
  copies: 36
  family: 5cbdc6447b85e9a81aa5bb7a342ea615
  upgradeable: config-only
  admin: '0x41218ba5f936c014405df4c0c8701ce38c180244'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve and delegate directly once their accounts take real code; permit and delegateBySig
  then fail.
evidence_level: source
checks:
- id: clone
  bytecode: '0x099c6de9d51349331e65399f1c9d82aca866cc89'
  has: 73d3a6a3f851ec843df96860aeb2086267b47249e85af4
  says: the address is a minimal clone that delegate-calls the fixed implementation 0xd3a6a3f8
  for:
  - upgradeable
  - what
- id: name
  source: '0xd3a6a3f851ec843df96860aeb2086267b47249e8'
  file: contracts/prebuilts/drop/DropERC20.sol
  line: 35
  has: contract DropERC20 is
  says: the verified implementation is DropERC20
  for:
  - name
- id: ctype
  call: '0x099c6de9d51349331e65399f1c9d82aca866cc89'
  fn: contractType()(bytes32)
  is: '0x44726f7045524332300000000000000000000000000000000000000000000000'
  says: the clone reports contract type DropERC20
  for:
  - name
- id: permit
  source: '0xd3a6a3f851ec843df96860aeb2086267b47249e8'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegatebysig
  source: '0xd3a6a3f851ec843df96860aeb2086267b47249e8'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 182
  - 189
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates its votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xd3a6a3f851ec843df96860aeb2086267b47249e8'
  file: lib/openzeppelin-contracts-upgradeable/contracts/utils/cryptography/ECDSAUpgradeable.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover with no ERC-1271 call
  for:
  - evidence-1
  - what
- id: approve
  source: '0xd3a6a3f851ec843df96860aeb2086267b47249e8'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 141
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: a holder can approve by a direct call
  for:
  - action
  - justification
  - what
- id: delegate
  source: '0xd3a6a3f851ec843df96860aeb2086267b47249e8'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20VotesUpgradeable.sol
  lines:
  - 166
  - 167
  has: _delegate(_msgSender(), delegatee);
  says: a holder can delegate by a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x099c6de9d51349331e65399f1c9d82aca866cc89'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - evidence-2
  - what
- id: conditions
  call: '0x099c6de9d51349331e65399f1c9d82aca866cc89'
  fn: claimCondition()(uint256,uint256)
  is:
  - '0'
  - '0'
  says: no claim phase has ever been set
  for:
  - evidence-2
  - what
- id: noactive
  call: '0x099c6de9d51349331e65399f1c9d82aca866cc89'
  fn: getActiveClaimConditionId()(uint256)
  reverts: true
  says: no claim phase is active
  for:
  - what
- id: setcond
  source: '0xd3a6a3f851ec843df96860aeb2086267b47249e8'
  file: contracts/prebuilts/drop/DropERC20.sol
  lines:
  - 206
  - 207
  has: return hasRole(DEFAULT_ADMIN_ROLE, _msgSender());
  says: the default admin can set claim phases
  for:
  - upgradeable
  - what
- id: admincount
  call: '0x099c6de9d51349331e65399f1c9d82aca866cc89'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: one account holds the default admin role
  for:
  - admin
  - what
- id: admin
  call: '0x099c6de9d51349331e65399f1c9d82aca866cc89'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x41218ba5F936C014405DF4C0c8701cE38C180244'
  says: the default admin is 0x41218ba5
  for:
  - admin
  - what
- id: adminlive
  nonce: '0x41218ba5f936c014405df4c0c8701ce38c180244'
  is: 16
  says: the admin key has sent transactions
  for:
  - what
- id: admincode
  code: '0x41218ba5f936c014405df4c0c8701ce38c180244'
  is: empty
  says: the admin is a plain key account
  for:
  - what
- id: noupgrade
  selector: '0xd3a6a3f851ec843df96860aeb2086267b47249e8'
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo
  for:
  - upgradeable
- id: noupgrade2
  selector: '0xd3a6a3f851ec843df96860aeb2086267b47249e8'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation has no upgradeToAndCall
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-099c6de9, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit and delegateBySig on a DropERC20 clone, direct
    approve and delegate open; dormant (supply 0), the refuter agrees with no objections. Stays a candidate: whose
    not established.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "11f8c264c34089d58d976ad10855b9920b07086e3cb6bfd85603b43b4fd099b9"
related: []
---

## What happens

This token clone accepts ECDSA signatures for permit and delegateBySig. A holder whose account takes real code can no longer sign these, but can still call approve and delegate directly. The path is dormant: no tokens exist and no claim phase was ever set, but a live admin can open one.

## Evidence

- [permit](https://etherscan.io/address/0xd3a6a3f851ec843df96860aeb2086267b47249e8#code) and delegateBySig recover the signer with ECDSA and accept it only if it matches, with no other way to ask a holder with code.
- The [token](https://etherscan.io/address/0x099c6de9d51349331e65399f1c9d82aca866cc89#readProxyContract) has a total supply of zero and no claim phase.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal clone that delegates every call to thirdweb's DropERC20 implementation 0xd3a6a3f8 (address fixed in the clone's code). permit (ERC20PermitUpgradeable, lines 56-75) recovers the signer with ECDSAUpgradeable.recover and requires it to equal owner before _approve. delegateBySig (ERC20VotesUpgradeable, lines 173-190) recovers the signer the same way and delegates its votes. ECDSAUpgradeable.tryRecover calls ecrecover (line 139) with no ERC-1271 fallback. approve (ERC20Upgradeable line 141) and delegate (ERC20VotesUpgradeable line 166) do the same acts by a direct call, so a holder that moves to real code loses only the signed shortcut. At the block totalSupply is 0, claimCondition is (0, 0) and getActiveClaimConditionId reverts with DropNoActiveCondition: no tokens were ever claimed and no phase was set. The only mint path is claim, which needs a phase; the single DEFAULT_ADMIN_ROLE holder, an EOA with nonce 16, can set one through setClaimConditions.

### Checks

- Header facts: this address alone, at block 26,438,999; 36 addresses run this code.
- Ruled out: an ERC-1271 path: permit and delegateBySig call ECDSAUpgradeable.recover only, which calls ecrecover (line 139).
- Ruled out: an unused implementation: this address is an initialized clone (name 'can', contractType DropERC20, an admin set), not the implementation.
- Ruled out: a fixed gas amount: the recovery is a Solidity ecrecover that forwards all gas.
- Ruled out: a signature another party holds and checks later: a permit or delegation acts at once and is not rechecked.
- Ruled out: an upgrade path: the clone's implementation is fixed in its code and the implementation has no upgradeTo or upgradeToAndCall selector.

### Questions

- The address is a 44-byte PUSH0 minimal clone of 0xd3a6a3f851ec843df96860aeb2086267b47249e8 (bytecode check `clone`), but the scaffold read no proxy_of and no call or storage slot returns the implementation: should the reader record proxy_of and code_url from the implementation?
- Whose money: the token has no supply at the block, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
