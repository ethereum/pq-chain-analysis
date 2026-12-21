---
id: vault-a66a4574-signed-shortcut-lost
format: 2
title: 'Uninitialized Vault: permit stops for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account takes real code loses permit; a direct approve call still sets the same
  allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0xa66a457442cb4ed38872bcb01d08418afa394c14#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops working for them.
evidence_level: source
checks:
- id: code
  code: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  is: contract
  bytes: 22268
  says: the address holds 22,268 bytes of verified Vault code
  for:
  - notes
- id: permit-sel
  selector: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - what
- id: approve-sel
  selector: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  fn: approve(address,uint256)
  says: the runtime code has the direct approve function
  for:
  - what
- id: no1271
  bytecode: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271old
  bytecode: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-upgrade
  selector: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - notes
- id: permit-recover
  source: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 67
  - 69
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance
  for:
  - what
- id: ecrecover
  source: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery calls the ecrecover precompile
  for:
  - what
- id: ecrecover-zero
  source: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 151
  has: if (signer == address(0)) {
  says: a zero recovery is treated as an invalid signature, so ECDSA.recover reverts when ecrecover returns nothing
  for:
  - action
  - justification
  - what
- id: throw
  source: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 178
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts with ECDSAInvalidSignature when ecrecover returns nothing
  for:
  - what
- id: approve-body
  source: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 150
  - 153
  has: address owner = _msgSender(); _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
  - what
- id: name-empty
  call: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  fn: name()(string)
  is: ''
  says: name() returns an empty string at the block
  for:
  - evidence-2
- id: symbol-empty
  call: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  fn: symbol()(string)
  is: ''
  says: symbol() returns an empty string at the block
  for:
  - evidence-2
- id: supply-zero
  call: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply() returns zero at the block
  for:
  - evidence-2
- id: owner-zero
  call: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  fn: vaultOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: vaultOwner() is the zero address at the block
  for:
  - evidence-2
- id: cm-zero
  call: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  fn: configManager()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: configManager() is the zero address at the block
  for:
  - evidence-2
- id: weth-zero
  call: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  fn: WETH()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: WETH() is the zero address at the block
  for:
  - notes
- id: factory-zero
  call: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  fn: vaultFactory()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: vaultFactory() is the zero address at the block
  for:
  - notes
- id: inventory-empty
  call: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  fn: getInventory()((uint8,address,address,uint256,uint256)[])
  is: []
  says: getInventory() returns an empty list at the block
  for:
  - notes
- id: init-slot
  storage: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 0
  says: the Initializable storage slot is zero, so initialize was never called
  for:
  - evidence-2
  - what
- id: init-storage
  source: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol'
  lines:
  - 76
  - 77
  has: INITIALIZABLE_STORAGE = 0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00
  says: the initializer flag lives at this namespaced storage slot
  for:
  - what
- id: init-write
  source: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol'
  line: 123
  has: $._initialized = 1;
  says: the initializer modifier sets the flag to 1 when initialize runs
  for:
  - what
- id: init-public
  source: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  file: contracts/core/Vault.sol
  lines:
  - 76
  - 78
  has: public initializer
  says: initialize is public and guarded only by the one-shot initializer modifier
  for:
  - what
- id: init-open
  call: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  fn: initialize((string,string,uint256,(bool,uint8,uint8,address,address[])),address,address,address)()
  args:
  - - X
    - X
    - 0
    - - false
      - 0
      - 0
      - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
      - []
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  reverts: false
  says: initialize succeeds from a plain address at the block, so anyone can still set the vault up
  for:
  - evidence-3
  - what
- id: permit-live
  call: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000bEEF'
  - 123
  - 2000000000
  - 27
  - '0xd78d418e5e5acb354074bbac2c0ebc25292345a95ee815279b202541a29a14a1'
  - '0x50d32d92d352a0f8192b0685bc20588f22f683abdc2f4f30ec55c6c004bf828e'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  reverts: false
  says: a valid ECDSA permit succeeds at the block, so permit is live here
  for:
  - notes
- id: approve-live
  call: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a direct approve call succeeds without a signature
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  is: 0
  says: the address holds no ETH at the block
  for:
  - evidence-3
- id: impl-slot
  storage: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero, so this address is not a proxy
  for:
  - notes
- id: admin-slot
  storage: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is zero
  for:
  - notes
- id: beacon-slot
  storage: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: 0
  says: the EIP-1967 beacon slot is zero
  for:
  - notes
- id: vault-init-body
  source: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  file: contracts/core/Vault.sol
  lines:
  - 84
  - 90
  has: __ERC20_init(params.name, params.symbol);
  says: initialize sets up the ERC-20 and permit base contracts
  for:
  - what
- id: deposit-mint
  source: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  file: contracts/core/Vault.sol
  line: 184
  has: _mint(_msgSender(), shares);
  says: deposit mints ERC-20 shares to the caller
  for:
  - what
- id: withdraw-burn
  source: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  file: contracts/core/Vault.sol
  line: 199
  has: _burn(_msgSender(), shares);
  says: withdraw burns the caller's ERC-20 shares
  for:
  - what
- id: vault-owner-set
  source: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  file: contracts/core/Vault.sol
  lines:
  - 93
  - 97
  has: vaultOwner = _owner;
  says: initialize sets the owner, config manager, factory and WETH
  for:
  - notes
- id: vault-delegate
  source: '0xa66a457442cb4ed38872bcb01d08418afa394c14'
  file: contracts/core/Vault.sol
  line: 603
  has: (success, returnData) = strategy.delegatecall(cData);
  says: the only delegatecall is to a strategy, not a proxy upgrade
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
- who: r-a66a4574, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Vault (ERC-20 share token) inherits ERC20PermitUpgradeable: permit recovers the owner with ECDSA
    and sets allowance, while direct approve sets the same allowance for the caller; under EIP-8151 permit stops
    for holders whose accounts take real code (an EIP-7702 delegation keeps working). Migration notice, PQ-19, INFORMATIONAL:
    nothing is locked. The vault was never initialized (Initializable slot 0, name/symbol empty, supply 0, owner/configManager/WETH/factory
    zero, inventory empty) and initialize still succeeds from a plain address, so it is a dormant notice anyone
    can set up; it is not a proxy (EIP-1967 slots zero, no upgradeTo) and holds no ETH. Refuter agreed; no correction
    made.'
- who: "reader-121"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Vault's permit is ECDSA-only with a direct approve beside it, and the uninitialized vault is open to initialize; the signed path is dormant and stated so."
  claims: "35aecd3b720e7a8449030a25dcf76708967c1d880b2e4a13c839799ee34efd8d"
related: []
---

## What happens

Vault is an ERC-20 share token whose permit lets a holder approve a spender by an ECDSA signature; a direct approve call also works. A holder whose account takes real code loses permit (an EIP-7702 delegation keeps it); the vault was never initialized and anyone can still call initialize.

## Evidence

- [permit](https://etherscan.io/address/0xa66a457442cb4ed38872bcb01d08418afa394c14#code) recovers the signer with ECDSA and requires it to equal the named owner; it never asks the holder's account.
- The [vault](https://etherscan.io/address/0xa66a457442cb4ed38872bcb01d08418afa394c14#readContract) was never initialized: no name, symbol, supply, owner or config manager.
- [initialize](https://etherscan.io/address/0xa66a457442cb4ed38872bcb01d08418afa394c14#code) still succeeds from a plain address, so anyone can set the vault up; the address holds no ETH.

## Reviewer notes

### Mechanism

Vault inherits ERC20PermitUpgradeable. permit (ERC20PermitUpgradeable.sol lines 49-72) builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 66), requires signer == owner (lines 67-69) and calls _approve(owner, spender, value) (line 71). ECDSA.tryRecover calls ecrecover (ECDSA.sol line 148) with no gas operand; a zero result returns InvalidSignature (lines 149-151) and ECDSA.recover reverts (lines 169-178). Under EIP-8151 ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers), so permit reverts for such a holder; neither ERC-1271 selector is in the runtime code. ERC20Upgradeable.approve (lines 150-153) calls _approve(_msgSender(), spender, value) with no signature. Vault.initialize (Vault.sol lines 76-113) is public with the initializer modifier; the Initializable namespaced slot (0xf0c5...6a00) is 0, so it was never called. At the block name and symbol are empty, totalSupply is 0, vaultOwner, configManager, WETH and vaultFactory are zero, and getInventory is empty; initialize still succeeds from a plain address. The vault holds no ETH, is not a proxy (EIP-1967 implementation, admin and beacon slots zero) and has no upgradeTo function. The signed path is checked and used in the same call, so this is a migration notice.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: neither isValidSignature selector is in the runtime code, and permit compares only ECDSA.recover with the named owner.
- Ruled out: Another signed function: permit is the only function that recovers a signature; deposit, withdraw, transfer and approve take none.
- Ruled out: A fixed gas amount: ECDSA.tryRecover calls ecrecover (ECDSA.sol line 148) with no gas operand, so nothing fails for everyone at activation.
- Ruled out: A signature rechecked later: permit checks and uses the signature in the same call, so this is a notice, not a rated finding.
- Ruled out: An address not in use: a standalone deployment, not implementation code behind proxies or clones (EIP-1967 implementation, admin and beacon slots zero; code not a delegation; no upgradeTo; study runs table: proxies_here 0, copies_direct 0, run_by_proxy 0, run_by_delegate 0, run_by_7702 0). It was never initialized, but initialize is open to anyone and a valid permit succeeds: dormant, not closed.
- Ruled out: The only DELEGATECALL is _delegateCallToStrategy (Vault.sol line 603), which runs strategy code chosen by an admin or automator; not a proxy or upgrade.
- Ruled out: Value at stake: totalSupply is 0 and the address holds no ETH; approve sets the same allowance directly, so nothing is locked and this is a migration notice.
- Ruled out: No holder exists at the block: totalSupply is 0; initialize is open to anyone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
