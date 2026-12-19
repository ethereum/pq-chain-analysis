---
id: diytoken-ae324909-signed-shortcut-lost
format: 2
title: 'Uninitialized DIYToken: signed permit and delegation stop for real code'
status: confirmed
severity: INFORMATIONAL
justification: Only the signed ways stop, and only for an account that takes real code; direct approve and delegate
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  name: DIYToken
  code: verified
  code_url: https://etherscan.io/address/0xae324909529fc67a4de3d2afd7778222e15e6480#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve and delegate directly once their accounts take real code.
evidence_level: source
checks:
- id: code
  code: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  is: contract
  bytes: 17635
  says: this address holds 17,635 bytes of DIYToken contract code
  for:
  - notes
- id: contract-name
  source: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  file: contracts/DIYToken.sol
  line: 10
  has: contract DIYToken is ERC20TaxTokenU, PausableUpgradeable {
  says: the verified source names the contract DIYToken
  for:
  - notes
- id: impl-slot
  storage: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the EIP-1967 implementation slot is zero: this address is not a proxy'
  for:
  - notes
- id: admin-slot
  storage: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is zero
  for:
  - notes
- id: beacon-slot
  storage: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 beacon slot is zero
  for:
  - notes
- id: init-slot
  storage: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the Initializable flag in storage slot 0 is zero: this address was never initialized'
  for:
  - what
- id: init-var
  source: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol'
  line: 21
  has: bool private _initialized;
  says: Initializable stores its initialization flag first, in storage slot 0
  for:
  - notes
- id: name-empty
  call: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  fn: name()(string)
  is: ''
  says: the token name is empty at this address
  for:
  - notes
- id: symbol-empty
  call: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  fn: symbol()(string)
  is: ''
  says: the token symbol is empty at this address
  for:
  - notes
- id: supply-zero
  call: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  fn: totalSupply()(uint256)
  is: 0
  says: 'no tokens exist at this address: the total supply is zero'
  for:
  - evidence-3
- id: owner-zero
  call: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address at the block
  for:
  - evidence-3
- id: basis-fee-zero
  call: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  fn: basisFeePoint()(uint16)
  is: 0
  says: the fee base point is zero, its value before the initializer sets it to 10,000
  for:
  - notes
- id: deadblocks-zero
  call: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  fn: antiBotDeadBlocks()(uint256)
  is: 0
  says: the anti-bot window is zero, its value before the initializer sets it to 2
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xae324909529fc67a4de3d2afd7778222e15e6480'
  is: 0
  says: the address holds no ETH at the block
  for:
  - notes
- id: init-open
  call: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  data: '0x8a4d9316000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000a5465737420546f6b656e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000354535400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: initialize still succeeds from a plain address at the block
  for:
  - evidence-3
  - what
- id: init-mint
  source: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  file: contracts/DIYToken.sol
  line: 38
  has: _mint(_msgSender(), initialSupply);
  says: the initializer mints the initial supply to its caller
  for:
  - evidence-3
  - what
- id: init-add-auth
  source: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  file: contracts/DIYToken.sol
  line: 39
  has: addAuthorized(_msgSender());
  says: the initializer authorizes its caller
  for:
  - evidence-3
  - what
- id: init-owner
  source: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 34
  has: _setOwner(_msgSender());
  says: the initializer sets the owner to its caller
  for:
  - evidence-3
  - what
- id: mint-reverts
  call: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  fn: mint(address,uint256)
  args:
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: mint reverts from an outside address at the block
  for:
  - notes
- id: authmint-reverts
  call: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  fn: authMint(uint8,address,uint256)
  args:
  - 0
  - '0x000000000000000000000000000000000000dead'
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: caller is not authorized
  says: authMint reverts from an outside address at the block
  for:
  - notes
- id: mint-only-owner
  source: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  file: contracts/DIYToken.sol
  line: 62
  has: function mint(address _to, uint256 _amount) public onlyOwner {
  says: mint is restricted to the owner
  for:
  - notes
- id: authmint-only-authorized
  source: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  file: contracts/DIYToken.sol
  line: 70
  has: function authMint(uint8 _type, address _to, uint256 _amount) public onlyAuthorized {
  says: authMint is restricted to an authorized caller
  for:
  - notes
- id: only-owner-guard
  source: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  file: '@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol'
  line: 48
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner requires the caller to be the stored owner
  for:
  - notes
- id: only-authorized-guard
  source: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  file: contracts/libraries/AuthorizableU.sol
  line: 21
  has: require(isAuthorized[msg.sender] || owner() == msg.sender, "caller is not authorized");
  says: onlyAuthorized requires an authorized caller or the owner
  for:
  - notes
- id: add-auth-owner
  source: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  file: contracts/libraries/AuthorizableU.sol
  line: 36
  has: function addAuthorized(address _toAdd) public onlyOwner {
  says: only the owner can add an authorized address
  for:
  - notes
- id: permit-fn
  selector: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the ECDSA permit function
  for:
  - what
- id: permit-recover
  source: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 62
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 63
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered address to equal the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 137
  - 138
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { _approve(_msgSender(),
    spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - justification
  - what
- id: bysig-fn
  selector: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has delegateBySig
  for:
  - evidence-2
  - what
- id: bysig-recover
  source: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 155
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-2
  - what
- id: bysig-delegates
  source: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  line: 162
  has: return _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-2
  - what
- id: delegate-body
  source: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 139
  - 140
  has: function delegate(address delegatee) public virtual { return _delegate(_msgSender(), delegatee);
  says: delegate delegates the caller's own votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery calls the ecrecover precompile
  for:
  - what
- id: ecrecover-zero
  source: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 171
  - 173
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }
  says: a zero recovery is treated as an invalid signature
  for:
  - action
  - justification
  - what
- id: throw
  source: '0xae324909529fc67a4de3d2afd7778222e15e6480'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 24
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts when ecrecover returns nothing
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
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
- who: r-ae324909-2, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DIYToken (verified source): permit recovers the signer with ECDSA and requires it to equal the holder,
    and delegateBySig recovers the signer with ECDSA and delegates its votes, while approve and delegate act for
    the caller directly; under EIP-8151 both signed paths stop for holders whose accounts take real code (an EIP-7702
    delegation keeps working). PQ-19 INFORMATIONAL migration notice: nothing is locked. The token was never initialized
    (Initializable slot 0, name/symbol empty, totalSupply 0, owner zero, fee settings unset) and initialize still
    succeeds from a plain address, minting the initial supply to its caller and setting it as owner, so it is a
    dormant deployment anyone can set up; it is not a proxy, holds no ETH, neither ERC-1271 selector is in the code,
    and the study''s runs table records no other runner. The author had settled it not-affected; the refuter objected
    that initialize is open and mints supply, so I rewrote the draft as a dormant PQ-19 notice with checks and re-submitted
    (--correct); a fresh refuter agreed.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: DIYToken's permit and delegateBySig recover ECDSA signers with no ERC-1271 branch, approve and delegate are direct twins, and the uninitialized token is open to initialize; stated so."
  claims: "565bb5d063fafb986adbcf70cd5920982ab661cc5a95d72ff74d08f081eea698"
related: []
---

## What happens

DIYToken lets a holder approve a spender by ECDSA-signed permit and set a delegate by signed delegateBySig; direct approve and delegate also work. A holder whose account takes real code loses both signed paths; the token was never initialized and anyone can still call initialize.

## Evidence

- [permit](https://etherscan.io/address/0xae324909529fc67a4de3d2afd7778222e15e6480#code) recovers the signer with ECDSA and requires it to equal the holder; no ERC-1271 selector is in the code.
- [delegateBySig](https://etherscan.io/address/0xae324909529fc67a4de3d2afd7778222e15e6480#code) recovers the signer with ECDSA and delegates its votes; delegate does the same for the caller.
- [initialize](https://etherscan.io/address/0xae324909529fc67a4de3d2afd7778222e15e6480#code) still succeeds from a plain address and mints the initial supply to its caller.

## Reviewer notes

### Mechanism

DIYToken (contracts/DIYToken.sol) inherits OpenZeppelin ERC20PermitUpgradeable and ERC20VotesUpgradeable. permit (draft-ERC20PermitUpgradeable.sol lines 47-70) builds the EIP-712 digest, recovers the signer with ECDSAUpgradeable.recover (line 62) and requires signer == owner (line 63) before setting the allowance; delegateBySig (ERC20VotesUpgradeable.sol lines 143-163) recovers the signer the same way (line 155) and calls _delegate(signer, delegatee) (line 162). ECDSAUpgradeable.tryRecover calls ecrecover (ECDSAUpgradeable.sol line 170); a zero result returns InvalidSignature (lines 171-173) and recover reverts "ECDSA: invalid signature" (line 24). Under EIP-8151 ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers), so permit and delegateBySig revert for such a holder; no ERC-1271 selector is in the runtime code. approve (ERC20Upgradeable.sol lines 137-138) and delegate (ERC20VotesUpgradeable.sol lines 139-140) act for the caller directly. At block 26,438,999 it was never initialized: the Initializable flag in slot 0 is zero, name and symbol are empty, totalSupply is 0, the owner is zero and the fee settings are unset; initialize (DIYToken.sol lines 30-45) still succeeds from a plain address and mints the initial supply to its caller, sets it as owner and authorizes it. It is not a proxy (EIP-1967 slots zero), holds no ETH, and the study's runs table records no other runner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with real code: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy), and permit asks no account.
- Ruled out: a fixed or capped gas amount: ECDSA recovery calls ecrecover with all remaining gas (ecrecover).
- Ruled out: a signature rechecked after another party acted on it: permit and delegateBySig are checked in the same call that uses them.
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation, admin and beacon slots are zero, and the study's runs table records no proxy, copy, delegatecaller or 7702 runner for this code.
- Ruled out: closed for good: initialize is still open (init-open) and mints the initial supply to its caller (init-mint), so this is a dormant deployment, not a locked one.
- Ruled out: a second signed path: the code has permit and delegateBySig only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
