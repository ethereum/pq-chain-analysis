---
id: treasure-53443101-rotate-signer-before-migrating
format: 2
title: 'Treasure: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53443101de18dcc234e6c16b9210627446bd862b'
  name: Treasure
  code: verified
  code_url: https://etherscan.io/address/0x53443101de18dcc234e6c16b9210627446bd862b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe4798b782b83dcd132318b087ea2014269b669fe'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setKey before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x53443101de18dcc234e6c16b9210627446bd862b'
  file: contracts/Treasure.sol
  line: 81
  has: address recovered = msgSigner(_msg, signature);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x53443101de18dcc234e6c16b9210627446bd862b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x53443101de18dcc234e6c16b9210627446bd862b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x53443101de18dcc234e6c16b9210627446bd862b'
  file: contracts/Treasure.sol
  line: 82
  has: require(recovered == _key, "Bad password");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x53443101de18dcc234e6c16b9210627446bd862b'
  file: contracts/Treasure.sol
  line: 56
  has: function setKey
  says: setKey changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: key-mint
  source: '0x53443101de18dcc234e6c16b9210627446bd862b'
  file: contracts/Treasure.sol
  line: 88
  has: uint256 tokenId = _keyContract.mint(msg.sender);
  says: mint ends by asking the key contract to mint, so a revert there undoes the whole call
  for:
  - what
  - evidence-2
  - notes
- id: key-contract
  call: '0x53443101de18dcc234e6c16b9210627446bd862b'
  fn: _keyContract()(address)
  is: '0x08f14d014f97927283f7dc7782b90ef5cd5ce8e8'
  says: the key contract at the block
  for:
  - what
  - evidence-2
  - notes
- id: minter-condition
  source: '0x08f14d014f97927283f7dc7782b90ef5cd5ce8e8'
  file: contracts/KeyContract.sol
  line: 52
  has: 'require(hasRole(MINTER_ROLE, _msgSender()), "ERC721: must have minter role to mint");'
  says: the key contract mints only for a holder of the minter role
  for:
  - what
  - evidence-2
  - notes
- id: minter-now
  call: '0x08f14d014f97927283f7dc7782b90ef5cd5ce8e8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x53443101de18dcc234e6c16b9210627446bd862b'
  is: false
  says: Treasure does not hold the minter role at the block
  for:
  - what
  - evidence-2
  - notes
- id: pause-condition
  source: '0x08f14d014f97927283f7dc7782b90ef5cd5ce8e8'
  file: '@openzeppelin/contracts/token/ERC721/ERC721Pausable.sol'
  line: 26
  has: 'require(!paused(), "ERC721Pausable: token transfer while paused");'
  says: the key contract refuses every mint and transfer while paused
  for:
  - what
  - evidence-2
  - notes
- id: paused-now
  call: '0x08f14d014f97927283f7dc7782b90ef5cd5ce8e8'
  fn: paused()(bool)
  is: true
  says: the key contract is paused at the block
  for:
  - what
  - evidence-2
  - notes
- id: grant-setter
  source: '0x08f14d014f97927283f7dc7782b90ef5cd5ce8e8'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 135
  - 136
  has: 'function grantRole(bytes32 role, address account) public virtual { require(hasRole(_roles[role].adminRole, _msgSender()), "AccessControl: sender must be an admin to grant");'
  says: an admin of the key contract can grant the minter role
  for:
  - what
  - evidence-3
  - notes
- id: unpause-setter
  source: '0x08f14d014f97927283f7dc7782b90ef5cd5ce8e8'
  file: contracts/KeyContract.sol
  lines:
  - 107
  - 108
  has: 'function unpause() public virtual { require(hasRole(PAUSER_ROLE, _msgSender()), "ERC721PresetMinterPauserAutoId: must have pauser role to unpause");'
  says: a holder of the pauser role can unpause the key contract
  for:
  - what
  - evidence-3
  - notes
- id: key-admin
  call: '0x08f14d014f97927283f7dc7782b90ef5cd5ce8e8'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xe4798b782b83dcd132318b087ea2014269b669fe'
  says: Treasure's owner is the key contract's admin
  for:
  - what
  - evidence-3
  - notes
- id: key-pauser
  call: '0x08f14d014f97927283f7dc7782b90ef5cd5ce8e8'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - 0
  is: '0xe4798b782b83dcd132318b087ea2014269b669fe'
  says: Treasure's owner holds the key contract's pauser role
  for:
  - what
  - evidence-3
  - notes
- id: token-setter
  source: '0x53443101de18dcc234e6c16b9210627446bd862b'
  file: contracts/Treasure.sol
  lines:
  - 52
  - 53
  has: function setTokenContract(KeyContract _contractAddress) public onlyOwner { _keyContract = _contractAddress;
  says: the owner can point Treasure at another key contract
  for:
  - what
  - evidence-3
  - notes
- id: owner
  call: '0x53443101de18dcc234e6c16b9210627446bd862b'
  fn: owner()(address)
  is: '0xe4798b782b83dcd132318b087ea2014269b669fe'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xe4798b782b83dcd132318b087ea2014269b669fe'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0xe4798b782b83dcd132318b087ea2014269b669fe'
  min: 1
  says: the owner's account has sent transactions, so it can reopen mint
  for:
  - what
  - action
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint compares the ECDSA-recovered address with the stored _key (Treasure.sol:81-82), no 1271 selector in code, and onlyOwner setKey (line 56) is held by a live owner account"
  claims: "52f63fa4f0ad404fb4209380acd72c30730a38736f07ebc1f4d9fc5fe1559a8b"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint compares the ECDSA-recovered address with stored _key (Treasure.sol:81-82), no 1271 selector; onlyOwner setKey (line 56); key contract paused, owner holds its admin/pauser roles"
  claims: "6caee13f43d39c8e3d0879e894602de6ed53b4ac730a13b5d68b9579c5325a07"
related: []
---

## What happens

Treasure checks the stored signer's ECDSA signature for mint, but mint is shut at the block: its key token contract is paused and does not let Treasure mint. The owner, who runs that contract too, can reopen it; then a signer that takes real code breaks mints. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x53443101de18dcc234e6c16b9210627446bd862b#code) recovers the signature with ECDSA against the stored signer, then has the key contract mint.
- The [key contract](https://etherscan.io/address/0x08f14d014f97927283f7dc7782b90ef5cd5ce8e8#code) mints only for a minter and while unpaused; at the block it is paused and Treasure is no minter.
- The owner [0xe479…69fe](https://etherscan.io/address/0xe4798b782b83dcd132318b087ea2014269b669fe), an account without code, can grant the role and unpause, swap the key contract, or replace the signer (setKey).

## Reviewer notes

### Mechanism

mint (contracts/Treasure.sol, line 75) recovers a signer on line 81 and tests it on line 82 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setKey (contracts/Treasure.sol, line 56) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint (line 88) calls the key contract 0x08f1…e8e8, whose mint requires the minter role (KeyContract.sol, line 52) and no pause (ERC721Pausable.sol, line 26). At the block Treasure holds no minter role and the key contract is paused. The owner, an account without code that has sent transactions, holds that contract's admin and pauser roles (grantRole, AccessControl.sol line 135; unpause, KeyContract.sol line 107) and can point Treasure at another key contract with setTokenContract (line 52); the path is not closed for good.
- Ruled out: No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#517) states the paused key contract that refuses Treasure's mints and the owner's way to reopen it; migration notice and rating stand.
