---
id: erc20coreinitializable-01a5dfd3-rotate-signer-before-migrating
format: 2
title: Signed mints by a key the owner makes minter fail if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: the owner has made no key minter; if a minter key later takes real code, the owner can
  grant the role anew.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  name: ERC20CoreInitializable
  code: verified
  code_url: https://etherscan.io/address/0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9#code
  copies: 66
  family: e967a9e4f1cdb2b5bbd101ee9d13d0c3
  admin: '0xd3c5e200f351e4c3635ac6556bba699da736d5fb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a key granted the minter role moves its account to real code, grant the role to a new key with grantRoles.
evidence_level: source
checks:
- id: created
  code: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  at: 22383418
  is: empty
  says: the token had no code before block 22,383,419
  for:
  - evidence-3
  - justification
  - what
- id: ro1
  logs: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  topic: '0x715ad5ce61fc9595c7b415289d59cf203f23a94fa06f04af7e489a0a76e1fe26'
  from: 22383419
  to: 22385418
  count: 0
  says: no RolesUpdated in blocks 22,383,419 to 22,385,418
  for:
  - evidence-3
  - justification
  - what
- id: ro2
  logs: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  topic: '0x715ad5ce61fc9595c7b415289d59cf203f23a94fa06f04af7e489a0a76e1fe26'
  from: 22853999
  to: 22855998
  count: 0
  says: no RolesUpdated in blocks 22,853,999 to 22,855,998
  for:
  - evidence-3
  - justification
  - what
- id: ro3
  logs: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  topic: '0x715ad5ce61fc9595c7b415289d59cf203f23a94fa06f04af7e489a0a76e1fe26'
  from: 23077098
  to: 23077098
  count: 0
  says: no RolesUpdated in block 23,077,098
  for:
  - evidence-3
  - justification
  - what
- id: ro4
  logs: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  topic: '0x715ad5ce61fc9595c7b415289d59cf203f23a94fa06f04af7e489a0a76e1fe26'
  from: 24105152
  to: 24105152
  count: 0
  says: no RolesUpdated in block 24,105,152
  for:
  - evidence-3
  - justification
  - what
- id: ot1
  logs: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  topic: '0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0'
  from: 22383419
  to: 22385418
  count: 1
  has: d3c5e200f351e4c3635ac6556bba699da736d5fb
  says: the one OwnershipTransferred in blocks 22,383,419 to 22,385,418 sets the owner 0xd3c5...d5fb
  for:
  - evidence-3
  - justification
  - what
- id: ot2
  logs: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  topic: '0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0'
  from: 22853999
  to: 22855998
  count: 0
  says: no OwnershipTransferred in blocks 22,853,999 to 22,855,998
  for:
  - evidence-3
  - justification
  - what
- id: ot3
  logs: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  topic: '0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0'
  from: 23077098
  to: 23077098
  count: 0
  says: no OwnershipTransferred in block 23,077,098
  for:
  - evidence-3
  - justification
  - what
- id: ot4
  logs: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  topic: '0x8be0079c531659141344cd1fd0a4f28419497f9722a3daafe3b4186f6b6457e0'
  from: 24105152
  to: 24105152
  count: 0
  says: no OwnershipTransferred in block 24,105,152
  for:
  - evidence-3
  - justification
  - what
- id: n1
  nonce: '0xd3c5e200f351e4c3635ac6556bba699da736d5fb'
  at: 22383419
  is: 140
  says: the owner's nonce at block 22,383,419
  for:
  - evidence-3
  - justification
  - what
- id: n2
  nonce: '0xd3c5e200f351e4c3635ac6556bba699da736d5fb'
  at: 22385418
  is: 144
  says: the owner's nonce at block 22,385,418
  for:
  - evidence-3
  - justification
  - what
- id: n3
  nonce: '0xd3c5e200f351e4c3635ac6556bba699da736d5fb'
  at: 22853998
  is: 144
  says: the owner's nonce at block 22,853,998
  for:
  - evidence-3
  - justification
  - what
- id: n4
  nonce: '0xd3c5e200f351e4c3635ac6556bba699da736d5fb'
  at: 22855998
  is: 150
  says: the owner's nonce at block 22,855,998
  for:
  - evidence-3
  - justification
  - what
- id: n5
  nonce: '0xd3c5e200f351e4c3635ac6556bba699da736d5fb'
  at: 23077097
  is: 150
  says: the owner's nonce at block 23,077,097
  for:
  - evidence-3
  - justification
  - what
- id: n6
  nonce: '0xd3c5e200f351e4c3635ac6556bba699da736d5fb'
  at: 23077098
  is: 151
  says: the owner's nonce at block 23,077,098
  for:
  - evidence-3
  - justification
  - what
- id: n7
  nonce: '0xd3c5e200f351e4c3635ac6556bba699da736d5fb'
  at: 24105151
  is: 151
  says: the owner's nonce at block 24,105,151
  for:
  - evidence-3
  - justification
  - what
- id: n8
  nonce: '0xd3c5e200f351e4c3635ac6556bba699da736d5fb'
  at: 24105152
  is: 152
  says: the owner's nonce at block 24,105,152
  for:
  - evidence-3
  - justification
  - what
- id: oc1
  code: '0xd3c5e200f351e4c3635ac6556bba699da736d5fb'
  at: 22385418
  is: empty
  says: the owner has no code at block 22,385,418
  for:
  - evidence-3
  - justification
  - what
- id: oc2
  code: '0xd3c5e200f351e4c3635ac6556bba699da736d5fb'
  at: 22855998
  is: empty
  says: the owner has no code at block 22,855,998
  for:
  - evidence-3
  - justification
  - what
- id: oc3
  code: '0xd3c5e200f351e4c3635ac6556bba699da736d5fb'
  at: 23077098
  is: empty
  says: the owner has no code at block 23,077,098
  for:
  - evidence-3
  - justification
  - what
- id: oc4
  code: '0xd3c5e200f351e4c3635ac6556bba699da736d5fb'
  at: 24105152
  is: empty
  says: the owner has no code at block 24,105,152
  for:
  - evidence-3
  - justification
  - what
- id: emitupd
  source: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  file: lib/solady/src/auth/OwnableRoles.sol
  lines:
  - 74
  - 76
  has: log3(0, 0, _ROLES_UPDATED_EVENT_SIGNATURE, shr(96, mload(0x0c)), updated)
  says: granting or removing roles logs RolesUpdated
  for:
  - evidence-3
  - justification
  - what
- id: ecdsa
  source: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  file: src/core/token/ERC20Base.sol
  lines:
  - 168
  - 174
  has: ).recover(signature);
  says: mintWithSignature recovers the request's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: hook
  source: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  file: src/core/token/ERC20Base.sol
  lines:
  - 176
  - 177
  has: _beforeMintWithSignature(to, amount, data, signer);
  says: the recovered signer is passed to the mint callback before tokens are minted
  for:
  - evidence-1
  - what
- id: nodata
  source: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 72
  - 75
  has: InvalidSignature()
  says: recover reverts when the precompile returns no address
  for:
  - what
- id: role
  source: '0xc467e67867f585fa0370e8f0e89dbac8f9091f15'
  file: src/module/token/minting/MintableERC20.sol
  lines:
  - 154
  - 156
  has: hasAllRoles(_signer, Role._MINTER_ROLE)
  says: the mint module accepts the request only if its signer holds the minter role
  for:
  - evidence-1
  - justification
  - what
- id: installed
  call: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000280000000000000000000000000c467e67867f585fa0370e8f0e89dbac8f9091f150000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000136372b0700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000027ce7cf070000000000000000000000000000000000000000000000000000000089c154b5000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002cea943ee000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000d29a3628000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000e2cea83793fcdb08470a04eac3fc4fb0c571e5130000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000198074eed000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004cca5dcb6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000735d05380000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000009cd237070000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000024c297cbd000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002'
  says: getInstalledModules lists the mint module 0xc467...1f15 with the signed-mint callback 0x89c154b5
  data: '0x3e429396'
  for:
  - evidence-1
  - what
- id: grant
  source: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  file: lib/solady/src/auth/OwnableRoles.sol
  line: 202
  has: function grantRoles(address user, uint256 roles) public payable virtual onlyOwner
  says: the owner grants roles
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: revoke
  source: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  file: lib/solady/src/auth/OwnableRoles.sol
  line: 208
  has: function revokeRoles(address user, uint256 roles) public payable virtual onlyOwner
  says: the owner revokes roles
  for:
  - evidence-2
- id: owner
  call: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  fn: owner()(address)
  is: '0xd3c5e200f351e4c3635ac6556bba699da736d5fb'
  says: the owner that grants and revokes roles
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  code: '0xd3c5e200f351e4c3635ac6556bba699da736d5fb'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xd3c5e200f351e4c3635ac6556bba699da736d5fb'
  is: 152
  says: the owner has sent 152 transactions
  for:
  - evidence-3
  - justification
  - what
- id: ownerroles
  call: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  fn: hasAllRoles(address,uint256)(bool)
  args:
  - '0xd3c5e200f351e4c3635ac6556bba699da736d5fb'
  - '1'
  is: 'false'
  says: the owner itself holds no minter role
  for:
  - notes
- id: supply
  call: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token's supply is zero
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  is: '0'
  says: the token holds no ETH
  for:
  - notes
- id: directmint
  source: '0xc467e67867f585fa0370e8f0e89dbac8f9091f15'
  file: src/module/token/minting/MintableERC20.sol
  line: 141
  has: hasAllRoles(msg.sender, Role._MINTER_ROLE)
  says: a minter can mint by a direct call, without the signed terms
  for:
  - notes
- id: clone
  bytecode: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  has: 73a6b59721ac0cad7a4f502914b5872b6782a090855af4
  says: the clone delegates to 0xa6b5...9085
  for:
  - notes
- id: clonesize
  code: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  is: contract
  bytes: 44
  says: the address holds a 44-byte minimal clone
  for:
  - notes
- id: implowner
  call: '0xa6b59721ac0cad7a4f502914b5872b6782a09085'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation itself has no owner
  for:
  - notes
- id: required
  source: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  file: src/core/token/ERC20Base.sol
  lines:
  - 110
  - 111
  has: 'mode: CallbackMode.REQUIRED'
  says: the signed-mint callback is required
  for:
  - notes
- id: window
  source: '0xc467e67867f585fa0370e8f0e89dbac8f9091f15'
  file: src/module/token/minting/MintableERC20.sol
  lines:
  - 223
  - 225
  has: revert MintableRequestOutOfTimeWindow();
  says: a request is valid only inside its signed time window
  for:
  - notes
- id: uid
  source: '0xc467e67867f585fa0370e8f0e89dbac8f9091f15'
  file: src/module/token/minting/MintableERC20.sol
  lines:
  - 227
  - 231
  has: _mintableStorage().uidUsed[_req.uid] = true;
  says: each request uid is used once
  for:
  - notes
- id: pay
  source: '0xc467e67867f585fa0370e8f0e89dbac8f9091f15'
  file: src/module/token/minting/MintableERC20.sol
  line: 254
  has: SafeTransferLib.safeTransferFrom(_currency, _owner, saleConfig.primarySaleRecipient, _price);
  says: the caller pays the price to the sale recipient
  for:
  - notes
- id: renounce
  source: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  file: lib/solady/src/auth/OwnableRoles.sol
  line: 214
  has: function renounceRoles(uint256 roles) public payable virtual
  says: a holder can renounce its own roles
  for:
  - notes
- id: allgas
  source: '0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9'
  file: lib/solady/src/utils/ECDSA.sol
  line: 63
  has: gas(), // Amount of gas left for the transaction.
  says: recover forwards all remaining gas to the precompile
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-01a5dfd3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC20CoreInitializable 0x01a5dfd3 is a 44-byte clone of 0xa6b5...9085. mintWithSignature recovers
    the signer of an EIP-712 request with Solady ECDSA.recover, which reverts when the precompile returns no data.
    The installed MintableERC20 module 0xc467...1f15 then requires hasAllRoles(signer, MINTER_ROLE), checks the
    time window and the one-time uid, and takes payment. The owner 0xd3c5...d5fb, a plain account with no code (nonce
    152), can grant and revoke the minter role and holds none itself. So a signed mint needs the ECDSA signature
    of a key the owner has granted the role; a key whose account takes real code fails, while an EIP-7702 delegation
    keeps working. Whether anyone holds the minter role is not established, and the card does not call the path
    live. Supply is 0 and ETH is 0 at block 26438999. Rating: INFORMATIONAL PQ-17 migration notice, confirmed. A
    refuter objected; the author corrected the card, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks establish ECDSA-only minter authorization, a dormant signed path, owner-controlled role rotation, and no duplicate finding."
  claims: "d503e8c4fc81d9d74f69256d6852fa1f84098b713a6234a6504cca4668e9ff9d"
related: []
---

## What happens

It mints tokens for requests signed with ECDSA by a key holding its minter role. The owner has granted that role to no key since the token was created: signed mints wait for it to grant one. If that key's account takes real code, its signed mints fail; EIP-7702 delegation still works.

## Evidence

- [mintWithSignature](https://etherscan.io/address/0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9#code) recovers the request's signer with ECDSA; the installed mint module requires that signer to hold the minter role.
- The [owner](https://etherscan.io/address/0xd3c5e200f351e4c3635ac6556bba699da736d5fb), a plain account, can grant and revoke the minter role with grantRoles and revokeRoles.
- [Granting a role](https://etherscan.io/address/0x01a5dfd34354eb4ecbeb12f6a4e69b06b9f700b9#code) is owner-only and logs an event; the token logged none in any block where the owner's nonce rose since its creation.

## Reviewer notes

### Mechanism

The address is a 44-byte minimal clone that delegates every call to 0xa6b5...9085 (ERC20CoreInitializable). mintWithSignature hashes the request (to, amount, data) as EIP-712 and recovers the signer with Solady ECDSA.recover, which reverts InvalidSignature when the precompile returns no data. It then runs the required beforeMintWithSignatureERC20 callback by delegatecall into the installed MintableERC20 module 0xc467...1f15, which reverts unless hasAllRoles(signer, MINTER_ROLE) on the token, checks the signed time window and single-use uid, and takes the price from the caller for the sale recipient. grantRoles is onlyOwner and logs RolesUpdated; a holder can renounce its own. The token had no code at block 22,383,418; the owner 0xd3c5...d5fb, set in block 22,383,419, has no code at blocks 22,385,418, 22,855,998, 23,077,098, 24,105,152 and 26,438,999, and its nonce rose from 140 to 152 only within blocks 22,383,419-22,385,418, 22,853,999-22,855,998, 23,077,098 and 24,105,152. In those blocks the token logged no RolesUpdated and no OwnershipTransferred beyond the one at creation, so the owner has granted no role: the signed path is dormant. Under EIP-8151 a key granted it whose account takes real code recovers nothing, so recover reverts and its signed mints fail; the owner can grant the role to another key.

### Checks

- Header facts: this address alone, at block 26,438,999; 66 addresses run this code.
- Ruled out: an ERC-1271 path for a minter key with code: mintWithSignature recovers with ECDSA only (ERC20Base lines 172-174).
- Ruled out: the same act by a direct call: a minter key's account can call mint itself (module line 141), but that mints without the signed time window, uid and payment from the buyer, so it is a different act.
- Ruled out: an unused implementation: this address is an initialized clone with its own owner and name; the implementation it runs has owner zero.
- Ruled out: the holders' permit path (Solady permit, ECDSA): a separate signed shortcut for token holders, not this notice; the supply is zero at the block.
- Ruled out: a gas budget fixed in code: recover forwards all gas to the precompile (ECDSA lines 60-70).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
