---
id: vault-0ae6c19f-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ae6c19f8094302ed875df80701e808496f358ed'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0x776b7480652993524bae2af958d5ca4dd4292184#code
  proxy_of: '0x776b7480652993524bae2af958d5ca4dd4292184'
  copies: 10
  family: 6f291ecded6a07cd07f00d09f937c0b0
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: clone-code
  code: '0x0ae6c19f8094302ed875df80701e808496f358ed'
  is: contract
  bytes: 45
  says: this address is a 45-byte contract, not the full Vault implementation
  for:
  - notes
- id: clone-target
  bytecode: '0x0ae6c19f8094302ed875df80701e808496f358ed'
  has: 363d3d373d3d3d363d73776b7480652993524bae2af958d5ca4dd4292184
  says: the clone's runtime code delegates to the Vault implementation
  for:
  - notes
- id: permit-fn
  selector: '0x776b7480652993524bae2af958d5ca4dd4292184'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x776b7480652993524bae2af958d5ca4dd4292184'
  fn: approve(address,uint256)
  says: the implementation has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x776b7480652993524bae2af958d5ca4dd4292184'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 49
  - 72
  has: function permit(
  says: permit is defined in ERC20PermitUpgradeable
  for:
  - evidence-1
  - what
- id: recover
  source: '0x776b7480652993524bae2af958d5ca4dd4292184'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x776b7480652993524bae2af958d5ca4dd4292184'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered signer must equal the permit owner
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0x776b7480652993524bae2af958d5ca4dd4292184'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x776b7480652993524bae2af958d5ca4dd4292184'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 150
  - 154
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x776b7480652993524bae2af958d5ca4dd4292184'
  has: 1626ba7e
  absent: true
  says: the implementation bytecode has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x776b7480652993524bae2af958d5ca4dd4292184'
  has: 20c13b0b
  absent: true
  says: the implementation bytecode has no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x0ae6c19f8094302ed875df80701e808496f358ed'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares are outstanding at the block
  for:
  - evidence-3
  - what
- id: inventory
  call: '0x0ae6c19f8094302ed875df80701e808496f358ed'
  fn: getInventory()((uint8,address,address,uint256,uint256)[])
  is: []
  says: the vault's inventory is empty at the block
  for:
  - evidence-3
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0ae6c19f8094302ed875df80701e808496f358ed'
  is: 0
  says: the vault holds no ETH at the block
  for:
  - notes
- id: weth-balance
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0ae6c19f8094302ed875df80701e808496f358ed'
  is: 0
  says: the vault holds no WETH at the block
  for:
  - notes
- id: paused
  call: '0x46ba78754baae4219071a250f43d38e27a91338a'
  fn: isVaultPaused()(bool)
  is: true
  says: the configManager pause flag is on at the block
  for:
  - evidence-3
  - what
- id: pause-read
  source: '0x776b7480652993524bae2af958d5ca4dd4292184'
  file: contracts/core/Vault.sol
  line: 72
  has: require(!configManager.isVaultPaused(), VaultPaused());
  says: the vault's pause guard reads the configManager pause flag
  for:
  - evidence-3
  - what
- id: deposit-paused
  source: '0x776b7480652993524bae2af958d5ca4dd4292184'
  file: contracts/core/Vault.sol
  lines:
  - 130
  - 136
  has: nonReentrant whenNotPaused
  says: deposit is guarded by the whenNotPaused modifier
  for:
  - evidence-3
  - what
- id: config-owner
  call: '0x46ba78754baae4219071a250f43d38e27a91338a'
  fn: owner()(address)
  is: '0x9a99252a76f7b40cbf2002a8db2977c85fa306df'
  says: the configManager owner is the operator Safe
  for:
  - notes
- id: pause-setter
  source: '0x46ba78754baae4219071a250f43d38e27a91338a'
  file: contracts/core/ConfigManager.sol
  line: 347
  has: function setVaultPaused(bool _isVaultPaused) external onlyOwner {
  says: only the configManager owner can change the vault pause flag
  for:
  - notes
- id: safe-version
  call: '0x9a99252a76f7b40cbf2002a8db2977c85fa306df'
  fn: VERSION()(string)
  is: 1.4.1
  says: the configManager owner is a Safe multisig, version 1.4.1
  for:
  - notes
- id: safe-owners
  call: '0x9a99252a76f7b40cbf2002a8db2977c85fa306df'
  fn: getOwners()(address[])
  is:
  - '0xc1149cda92b99cd17ce66d82e599707f91d24bca'
  - '0x320849ec0adffcd6fb0212b59a2ec936cdef5fca'
  - '0xe07dd61b77e7b1056e5215ba1a6b003428f384c0'
  - '0xa3e78ab6f120c730d6f3939c0dc6dcd0e3da7278'
  - '0xed04754e1396819b7492ff63d38250ea3bc66439'
  - '0xe63f21774280388d2717691d91f981543f711d22'
  - '0xadd772750c42a30129a8bad695fac87fce389eac'
  - '0x5012c645ad7de348147fb9d99b6b8d8949748e17'
  - '0x2e7af6ae90e7581c111f52a058d5f5f206bfbbf6'
  says: the Safe has nine owners
  for:
  - notes
- id: safe-threshold
  call: '0x9a99252a76f7b40cbf2002a8db2977c85fa306df'
  fn: getThreshold()(uint256)
  is: 4
  says: the Safe needs four owner signatures to act
  for:
  - notes
- id: vault-owner
  call: '0x0ae6c19f8094302ed875df80701e808496f358ed'
  fn: vaultOwner()(address)
  is: '0xf661b7e42080dbd912c3a7492159f6ea10169e7c'
  says: the vault owner is 0xF661b7E42080DBd912c3a7492159F6eA10169E7C
  for:
  - notes
- id: owner-admin
  call: '0x0ae6c19f8094302ed875df80701e808496f358ed'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf661b7e42080dbd912c3a7492159f6ea10169e7c'
  is: true
  says: the vault owner holds the default admin role
  for:
  - notes
- id: owner-nonce
  nonce: '0xf661b7e42080dbd912c3a7492159f6ea10169e7c'
  is: 5
  says: the vault owner is a live account with a transaction history
  for:
  - notes
- id: owner-code
  code: '0xf661b7e42080dbd912c3a7492159f6ea10169e7c'
  is: empty
  says: the vault owner is an account without code
  for:
  - notes
- id: operator
  call: '0x0ae6c19f8094302ed875df80701e808496f358ed'
  fn: operator()(address)
  is: '0x9a99252a76f7b40cbf2002a8db2977c85fa306df'
  says: the vault operator is the same Safe as the configManager owner
  for:
  - notes
- id: vault-config
  call: '0x0ae6c19f8094302ed875df80701e808496f358ed'
  fn: getVaultConfig()(bool,uint8,uint8,address,address[],uint16)
  is:
  - true
  - 0
  - 2
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - []
  - 5000
  says: the vault allows deposits and uses WETH as its principal token
  for:
  - notes
- id: name
  call: '0x0ae6c19f8094302ed875df80701e808496f358ed'
  fn: name()(string)
  is: 'Prime Target APR Private Club #02'
  says: the clone is initialized with its own share-token name
  for:
  - notes
- id: init-slot
  storage: '0x0ae6c19f8094302ed875df80701e808496f358ed'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the clone's initializer version slot reads 1
  for:
  - notes
- id: impl-name
  call: '0x776b7480652993524bae2af958d5ca4dd4292184'
  fn: name()(string)
  is: ''
  says: the implementation was never initialized (empty name)
  for:
  - notes
- id: impl-supply
  call: '0x776b7480652993524bae2af958d5ca4dd4292184'
  fn: totalSupply()(uint256)
  is: 0
  says: the implementation itself has no shares
  for:
  - notes
- id: impl-owner
  call: '0x776b7480652993524bae2af958d5ca4dd4292184'
  fn: vaultOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the implementation has no owner set
  for:
  - notes
- id: deposit-log
  logs: '0x0ae6c19f8094302ed875df80701e808496f358ed'
  topic: '0xc6aafc21f601c016a9b2eb0b269eb49d7f18fbd5725c47cbe344d659b282db1e'
  from: 22934515
  to: 22934515
  count: 1
  has: 14542ba12a337c00000
  says: the vault's creation emitted VaultDeposit with the minted shares
  for:
  - notes
- id: withdraw-log
  logs: '0x0ae6c19f8094302ed875df80701e808496f358ed'
  topic: '0x56741ee4f0b636a5cf844e218935f170a75a5ab5157d796b98dc5f24c4ffe5df'
  from: 22939076
  to: 22939076
  count: 1
  has: 14542ba12a337c00000
  says: the vault's owner withdrew all shares in one VaultWithdraw event
  for:
  - notes
- id: withdraw-tx
  tx: '0x3218b81e25ac6d0db9f74dc7396916b4c702be7b9c600a374e448f643b6b1dba'
  to: '0x0ae6c19f8094302ed875df80701e808496f358ed'
  ok: true
  says: the vault owner's withdraw transaction succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0ae6c19f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-133, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; PQ-19 card: initialized EIP-1167 Vault clone (used once, deposit/withdrawal)
    permit uses ECDSA against holder with no ERC-1271, direct approve stays open; deposits paused at block (configManager
    Safe 4-of-9, allowDeposit true), supply zero, inventory empty'
- who: "reader-133"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok; Vault clone permit uses ECDSA.recover against owner with no ERC-1271 selectors, approve is direct; clone initialized, paused at block with zero supply and empty inventory."
  claims: "137619027637fb219178b1199e65df2af368335f605612c8e108eaf71b12be4a"
related: []
---

## What happens

The vault is an ERC-20 share token: a holder can approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation still works. At the block deposits are paused, no shares exist and its inventory is empty.

## Evidence

- [permit](https://etherscan.io/address/0x776b7480652993524bae2af958d5ca4dd4292184#code) recovers the signer with ECDSA and requires it to equal the owner; the code never asks the owner's account.
- [approve](https://etherscan.io/address/0x776b7480652993524bae2af958d5ca4dd4292184#code) sets the caller's own allowance without a signature.
- [This vault](https://etherscan.io/address/0x0ae6c19f8094302ed875df80701e808496f358ed) is paused at the block, with no shares outstanding and an empty inventory.

## Reviewer notes

### Mechanism

Vault inherits ERC20PermitUpgradeable. permit(owner, spender, value, deadline, v, r, s) (ERC20PermitUpgradeable.sol, lines 49-72) builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 66), which calls the ecrecover precompile (ECDSA.sol, line 148); it reverts unless signer == owner (line 67), then calls _approve(owner, spender, value) (line 71). approve (ERC20Upgradeable.sol, lines 150-154) sets the caller's own allowance without a signature. No other function in the verified source recovers a signature, and no ERC-1271 selector is in the implementation bytecode. Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover reverts and permit fails for that owner; an EIP-7702 delegation still recovers. This address is an EIP-1167 clone of the implementation, initialized (name 'Prime Target APR Private Club #02', initializer version 1); its VaultDeposit is at block 22,934,515 and its VaultWithdraw at 22,939,076. At the block totalSupply() is 0, getInventory() is empty, its ETH balance is 0, and configManager.isVaultPaused() is true. The pause can be changed only by the configManager owner, the 4-of-9 Safe 0x9A99252A76f7B40Cbf2002a8dB2977C85fA306DF (also the vault operator), and the vault owner 0xF661b7E42080DBd912c3a7492159F6eA10169E7C is an EOA holding the default admin role; the vault is dormant, not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation bytecode, and permit has no such branch (no-1271, no-1271-legacy).
- Ruled out: another signed function: the only recovery call in the verified source is permit's ECDSA.recover; Vault.sol adds no other signature check.
- Ruled out: an uninitialized implementation or unused copy: this address is an initialized EIP-1167 clone with its own name, owner and history (VaultDeposit at block 22,934,515, VaultWithdraw at 22,939,076); the implementation 0x776b7480652993524bae2af958d5ca4dd4292184 has an empty name, zero supply and no owner.
- Ruled out: a path closed for good: the pause flag is true at the block, but setVaultPaused is onlyOwner and the owner is the live 4-of-9 Safe 0x9A99252A76f7B40Cbf2002a8dB2977C85fA306DF; allowDeposit is true, so once unpaused deposits mint shares and permit applies to holders.
- Ruled out: a second exit or a pause on permit: permit has no pause guard, and approve sets the caller's own allowance directly.
- Ruled out: a fixed gas amount: the recovery is the Solidity ecrecover builtin, which forwards all gas; no constant gas limit is set.
- Ruled out: a replay of a real transaction: the dossier carries no replay record (scan is empty), and none is cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
