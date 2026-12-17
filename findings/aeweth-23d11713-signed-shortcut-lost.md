---
id: aeweth-23d11713-signed-shortcut-lost
format: 2
title: 'Uninitialized aeWETH: permit stops for accounts with real code'
status: confirmed
severity: INFORMATIONAL
justification: Uninitialized but anyone can mint by depositing ETH; a holder with real code loses only permit, while
  approve works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  name: aeWETH
  code: verified
  code_url: https://etherscan.io/address/0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a#code
  copies: 6
  family: 2de4323936651b1fa2b06311a8f49092
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell users of this contract that permit stops once their account takes real code; a direct approve call
  keeps working.
evidence_level: source
checks:
- id: code
  code: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  is: contract
  bytes: 6961
  says: the address holds 6,961 bytes of verified aeWETH code
  for:
  - notes
- id: not-proxy
  storage: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is zero, so this address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo function
  for:
  - notes
- id: name-empty
  call: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  fn: name()(string)
  is: ''
  says: name() returns an empty string at the block
  for:
  - evidence-2
  - what
- id: symbol-empty
  call: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  fn: symbol()(string)
  is: ''
  says: symbol() returns an empty string at the block
  for:
  - evidence-2
  - what
- id: decimals-zero
  call: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  fn: decimals()(uint8)
  is: 0
  says: decimals() returns zero at the block
  for:
  - notes
- id: supply-zero
  call: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply() returns zero at the block
  for:
  - evidence-2
  - what
- id: gateway-zero
  call: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  fn: l2Gateway()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no gateway is set at the block
  for:
  - notes
- id: l1-zero
  call: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  fn: l1Address()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no L1 address is set at the block
  for:
  - notes
- id: init-slot
  storage: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  slot: '0x0'
  is: 1
  says: slot 0 holds the constructor-set initialized flag 1
  for:
  - evidence-2
  - what
- id: init-reverts
  call: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  fn: initialize(string,string,uint8,address,address)()
  args:
  - X
  - X
  - 18
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize reverts, so the contract can never be set up here
  for:
  - evidence-2
  - justification
  - what
- id: permit-live
  call: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000bEEF'
  - 123
  - 2000000000
  - 28
  - '0x2b75764928ffdeb15de9c00d4d0aad5e108081a46d3f8618ae9e10dce378cef1'
  - '0x0cb117b5741ba09890bf19a6f6f0fa445472b965d14307a4bbbe832b0ec416ba'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  reverts: false
  says: a valid ECDSA permit succeeds at the block, so permit is live here
  for:
  - what
- id: approve-live
  call: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a direct approve call succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-live
  call: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  fn: deposit()()
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  reverts: false
  says: deposit() is callable without initialization at the block
  for:
  - evidence-3
  - justification
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
- id: no1271
  bytecode: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271old
  bytecode: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - evidence-1
- id: approve-sel
  selector: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  fn: approve(address,uint256)
  says: the runtime code has the approve function
  for:
  - evidence-2
  - what
- id: permit-body
  source: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  file: contracts/tokenbridge/libraries/draft-ERC20PermitUpgradeable.sol
  line: 59
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: permit-recover
  source: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  file: contracts/tokenbridge/libraries/draft-ERC20PermitUpgradeable.sol
  line: 76
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  file: contracts/tokenbridge/libraries/draft-ERC20PermitUpgradeable.sol
  line: 77
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  file: contracts/tokenbridge/libraries/draft-ERC20PermitUpgradeable.sol
  line: 79
  has: _approve(owner, spender, value);
  says: permit sets the allowance after the check
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  file: node_modules/@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  file: contracts/tokenbridge/libraries/ERC20Upgradeable.sol
  lines:
  - 141
  - 145
  has: address owner = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-body
  source: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  file: contracts/tokenbridge/libraries/aeWETH.sol
  lines:
  - 50
  - 52
  has: function deposit() external payable override { depositTo(msg.sender); }
  says: deposit is payable and mints to the caller
  for:
  - evidence-3
  - what
- id: deposit-mint
  source: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  file: contracts/tokenbridge/libraries/aeWETH.sol
  line: 59
  has: _mint(account, msg.value);
  says: depositTo mints the ETH sent as tokens
  for:
  - evidence-3
  - justification
  - what
- id: mint-supply
  source: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  file: contracts/tokenbridge/libraries/ERC20Upgradeable.sol
  lines:
  - 268
  - 281
  has: _totalSupply += amount;
  says: _mint increases total supply and credits the recipient
  for:
  - evidence-3
  - what
- id: init-ctor
  source: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  file: contracts/tokenbridge/libraries/aeERC20.sol
  lines:
  - 30
  - 33
  has: constructor() initializer {
  says: the constructor runs the initializer modifier at deployment
  for:
  - evidence-2
  - what
- id: init-mod
  source: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  file: contracts/tokenbridge/libraries/aeERC20.sol
  lines:
  - 35
  - 39
  has: function _initialize( string memory name_, string memory symbol_, uint8 decimals_ ) internal initializer
    {
  says: the internal initializer has the initializer modifier
  for:
  - evidence-2
  - what
- id: init-require
  source: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  file: node_modules/@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol
  lines:
  - 83
  - 98
  has: (isTopLevelCall && _initialized < 1) || (!AddressUpgradeable.isContract(address(this)) && _initialized ==
    1)
  says: the initializer reverts once the contract has code and slot 0 is set
  for:
  - evidence-2
  - what
- id: init-body
  source: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  file: contracts/tokenbridge/libraries/aeWETH.sol
  line: 33
  has: L2GatewayToken._initialize(name_, symbol_, decimals_, l2Gateway_, l1Address_);
  says: initialize calls the internal initializer
  for:
  - notes
- id: l2-init
  source: '0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a'
  file: contracts/tokenbridge/libraries/L2GatewayToken.sol
  line: 58
  has: aeERC20._initialize(name_, symbol_, decimals_);
  says: the gateway initializer calls aeERC20._initialize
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
- who: r-23d11713, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: aeWETH at 0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a: an uninitialized logic/template contract
    at the block. Its constructor consumed the initializer (slot 0 is 1; initialize reverts already initialized),
    name and symbol are empty, decimals 0, l2Gateway and l1Address are zero, totalSupply is 0, and it holds no ETH.
    It is not a proxy and no proxy, clone, delegatecall or 7702 account runs its code; the study table counts five
    direct deployments by other deployers. The signed path is live and not closed: permit recovers the named owner
    with ECDSA and no ERC-1271 path exists, a valid permit succeeds at the block, deposit() is callable and mints
    tokens for ETH sent, and approve sets the same allowance directly. LOW -> INFORMATIONAL PQ-19, liveness: a holder
    whose account takes real code loses permit, while an EIP-7702 delegation keeps working and direct approve still
    works. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims match the checks: permit recovers with ECDSA and requires equality with the named owner, approve sets the caller's allowance directly, initialize reverts, name/symbol/supply are empty/zero, deposit is callable and mints, and no ERC-1271 selector exists."
  claims: "4c62dae904d0e8f3c6f4c16c957a47d681ab538038a29e09c246446c84cd2bd9"
related: []
---

## What happens

Uninitialized aeWETH: initialize reverts, name and symbol are empty, supply is zero. Anyone can deposit ETH to mint tokens; permit checks the holder's ECDSA signature. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and direct approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a#code) recovers the signer with ECDSA and requires it to equal the named owner; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a#code) sets the caller's own allowance directly. At the block initialize reverts, name and symbol are empty, and totalSupply is zero.
- [deposit](https://etherscan.io/address/0x23d1171380e3cbaa161f6eb31e3a3c6b548a467a#code) accepts ETH and mints tokens to the caller, so anyone can become a holder here.

## Reviewer notes

### Mechanism

aeWETH is an Arbitrum L2 gateway token built on aeERC20. permit (draft-ERC20PermitUpgradeable.sol lines 59-80) builds the EIP-712 digest, recovers the signer with ECDSAUpgradeable.recover (line 76, calling ecrecover at ECDSAUpgradeable.sol line 152), requires signer == owner (line 77) and sets the allowance (line 79). approve (ERC20Upgradeable.sol lines 141-145) sets the caller's own allowance with no signature. aeERC20's constructor runs the initializer modifier (aeERC20.sol lines 30-33), setting slot 0 to 1 at deployment. initialize (aeWETH.sol lines 26-34) calls L2GatewayToken._initialize and aeERC20._initialize (aeERC20.sol lines 35-43), whose initializer modifier requires _initialized < 1 once the contract has code (Initializable.sol lines 83-98), so initialize reverts with 'Initializable: contract is already initialized'. At the block name and symbol are empty, decimals 0, l2Gateway and l1Address zero, totalSupply 0, and the address holds no ETH. deposit (aeWETH.sol lines 50-60) is payable and calls _mint(account, msg.value), so anyone can mint tokens here, and a valid permit succeeds at the block. Neither ERC-1271 selector is in the runtime code, so a holder with real code is never asked through ERC-1271; under EIP-8151 ecrecover returns nothing for it, permit reverts, and an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: An ERC-1271 path for holders with real code: neither isValidSignature selector is in the runtime code, and permit never calls the holder's account.
- Ruled out: Another signed function: permit is the only function outside the ECDSA library that recovers a signature; deposit, withdraw, transfer and approve take no signature.
- Ruled out: A fixed gas amount: ECDSAUpgradeable.tryRecover calls the ecrecover builtin at line 152 with no gas operand, so nothing fails for everyone at activation.
- Ruled out: A closed or unused address: the constructor consumes the initializer, so initialize reverts and the contract can never be named or given a gateway; but deposit() is callable and mints tokens for ETH sent, permit succeeds with a valid signature at the block, and approve sets the allowance directly. This address is not a proxy; the study's runs table counts five other direct deployments by other deployers and no proxy, clone, delegatecaller or 7702 account running it at the block.
- Ruled out: A signature checked later: permit recovers and uses the signature in the same call, so this is a notice, not a rated finding.
- Ruled out: Value at stake or a lost exit: totalSupply is 0 and the address holds no ETH; approve sets the same allowance by a direct call, so nothing is locked and this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
