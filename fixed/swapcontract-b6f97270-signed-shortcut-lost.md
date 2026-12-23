---
id: swapcontract-b6f97270-signed-shortcut-lost
format: 2
title: SwapContract users lose the signed deposit path if its validator takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the validator's account takes real code; it can call updateSwapLimits or the admin
  replace its key.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  name: SwapContract
  code: verified
  code_url: https://etherscan.io/address/0xb6f9727051e9a027cde50795533ce9403fb3e110#code
  copies: 1
  upgradeable: 'no'
  admin: '0x340bfd9b91a3c7cfee7ca1f8972e82c5f061ab2f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the admin replace the validator key with grantRole, or the validator call updateSwapLimits, before
  its account takes real code.
evidence_level: source
checks:
- id: src-deposit-sig
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  lines:
  - 1304
  - 1310
  has: function depositWithSignature( uint256 amountToSend, address newAddress, address signedAddress, uint256 [3]
    memory signedSwapLimits, bytes memory signature ) external
  says: depositWithSignature takes the signed address, signed swap limits and a signature
  for:
  - evidence-1
  - what
- id: src-recover
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  line: 1321
  has: address validatorAddress = ECDSA.recover(ECDSA.toEthSignedMessageHash(hashedParams), signature);
  says: depositWithSignature recovers the signer with ECDSA from the signed limits
  for:
  - evidence-1
  - what
- id: src-validator-check
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  line: 1322
  has: 'require(isValidator(validatorAddress), "swapContract: Invalid swap limits validator");'
  says: the recovered signer must be a validator
  for:
  - evidence-1
  - what
- id: src-isvalidator
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  lines:
  - 1478
  - 1480
  has: function isValidator(address account) public view returns (bool) { return hasRole(VALIDATOR_ROLE, account);
    }
  says: isValidator checks membership of the stored VALIDATOR_ROLE
  for:
  - evidence-1
  - what
- id: src-ecrecover
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  line: 196
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: src-zero
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  lines:
  - 196
  - 199
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: an empty recovery is treated as an invalid signature
  for:
  - what
- id: src-revert
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  lines:
  - 46
  - 51
  has: 'else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature"); }'
  says: ECDSA.recover reverts with invalid signature on an empty recovery
  for:
  - what
- id: src-recover-reverts
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  lines:
  - 125
  - 129
  has: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) { (address recovered,
    RecoverError error) = tryRecover(hash, signature); _throwError(error); return recovered; }
  says: ECDSA.recover reverts when tryRecover returns an error
  for:
  - what
- id: src-direct
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  lines:
  - 1506
  - 1509
  has: function updateSwapLimits(address account, uint256[3] memory _swapLimits) external onlyOwnerAndValidator
    { swapLimits[account] = _swapLimits; swapLimitsSaved[account] = true; }
  says: updateSwapLimits writes the swap limits and saved flag directly
  for:
  - evidence-2
  - what
- id: src-modifier
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  lines:
  - 1260
  - 1266
  has: modifier onlyOwnerAndValidator() { require( hasRole(DEFAULT_ADMIN_ROLE, _msgSender()) || hasRole(VALIDATOR_ROLE,
    _msgSender()), "Caller is not in owner or validator role" ); _; }
  says: only the owner or the validator can call updateSwapLimits
  for:
  - action
  - evidence-2
  - justification
  - what
- id: src-saved
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  lines:
  - 1330
  - 1331
  has: swapLimits[sender] = swapLimitsNew; swapLimitsSaved[sender] = true;
  says: depositWithSignature stores the limits and marks them saved
  for:
  - evidence-2
- id: src-deposit
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  lines:
  - 1344
  - 1347
  has: function deposit( uint256 amountToSend, address newAddress ) external
  says: deposit takes only an amount and a new address, with no signature
  for:
  - evidence-2
- id: src-deposit-saved
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  line: 1354
  has: 'require(swapLimitsSaved[sender], "swapContract: Swap limits not saved");'
  says: deposit needs saved swap limits
  for:
  - evidence-2
- id: src-grant
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  lines:
  - 1070
  - 1072
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
    _grantRole(role, account); }
  says: grantRole lets the role's admin add a member
  for:
  - action
  - evidence-3
  - justification
  - what
- id: src-revoke
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  lines:
  - 1083
  - 1085
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
    _revokeRole(role, account); }
  says: revokeRole lets the role's admin remove a member
  for:
  - action
  - evidence-3
  - justification
  - what
- id: src-renounce
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  lines:
  - 1101
  - 1105
  has: 'function renounceRole(bytes32 role, address account) public virtual override { require(account == _msgSender(),
    "AccessControl: can only renounce roles for self"); _revokeRole(role, account); }'
  says: a role holder can remove its own role
  for:
  - action
- id: validator-member
  call: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - 0
  is: '0x3a6b1dbf58b0d816fe4ab16f973a064c01602217'
  says: the only VALIDATOR_ROLE member at the block is 0x3a6b1dbf58b0d816fe4ab16f973a064c01602217
  for:
  - evidence-3
  - what
- id: validator-count
  call: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  is: 1
  says: one account holds VALIDATOR_ROLE at the block
  for:
  - evidence-3
  - what
- id: validator-is
  call: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  fn: isValidator(address)(bool)
  args:
  - '0x3a6b1dbf58b0d816fe4ab16f973a064c01602217'
  is: true
  says: the validator address holds VALIDATOR_ROLE at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: validator-code
  code: '0x3a6b1dbf58b0d816fe4ab16f973a064c01602217'
  is: empty
  says: the validator account has no code at the block
  for:
  - action
  - evidence-3
  - justification
- id: validator-nonce
  nonce: '0x3a6b1dbf58b0d816fe4ab16f973a064c01602217'
  is: 0
  says: the validator account has sent no transactions at the block
  for:
  - action
  - justification
  - what
- id: admin-member
  call: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x340bfd9b91a3c7cfee7ca1f8972e82c5f061ab2f'
  says: the only DEFAULT_ADMIN_ROLE member at the block is 0x340bfd9b91a3c7cfee7ca1f8972e82c5f061ab2f
  for:
  - action
  - admin
  - evidence-3
  - justification
  - what
- id: admin-count
  call: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one account holds DEFAULT_ADMIN_ROLE at the block
  for:
  - evidence-3
  - what
- id: admin-has
  call: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x340bfd9b91a3c7cfee7ca1f8972e82c5f061ab2f'
  is: true
  says: the admin address holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - admin
  - evidence-3
  - justification
  - what
- id: admin-code
  code: '0x340bfd9b91a3c7cfee7ca1f8972e82c5f061ab2f'
  is: empty
  says: the admin account has no code at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: admin-nonce
  nonce: '0x340bfd9b91a3c7cfee7ca1f8972e82c5f061ab2f'
  says: the admin account has sent 13 transactions at the block, so its key is live
  is: 13
  for:
  - action
  - justification
  - what
- id: role-admin
  call: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE is the admin of VALIDATOR_ROLE
  for:
  - action
  - admin
  - evidence-3
  - justification
  - what
- id: direct-call
  call: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  fn: updateSwapLimits(address,uint256[3])()
  args:
  - '0x000000000000000000000000000000000000beef'
  - - 1
    - 1
    - 1
  from: '0x3a6b1dbf58b0d816fe4ab16f973a064c01602217'
  is: 0x
  says: the validator can call updateSwapLimits directly at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: direct-denied
  call: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  fn: updateSwapLimits(address,uint256[3])()
  args:
  - '0x000000000000000000000000000000000000beef'
  - - 1
    - 1
    - 1
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: Caller is not in owner or validator role
  says: an account without the owner or validator role cannot call updateSwapLimits
  for:
  - notes
- id: token-address
  call: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  fn: tokenAddress()(address)
  is: '0x41ab1b6fcbb2fa9dced81acbdec13ea6315f2bf2'
  says: the swap token is 0x41ab1b6fcbb2fa9dced81acbdec13ea6315f2bf2
  for:
  - what
- id: token-symbol
  call: '0x41ab1b6fcbb2fa9dced81acbdec13ea6315f2bf2'
  fn: symbol()(string)
  is: XDC
  says: the swap token's symbol is XDC
  for:
  - what
- id: token-balance
  call: '0x41ab1b6fcbb2fa9dced81acbdec13ea6315f2bf2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  is: 0
  says: the contract holds 0 XDC of its swap token at the block
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  is: 0
  says: the contract holds 0 ETH at the block
  for:
  - notes
- id: swap-enabled
  call: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  fn: swapEnabledArray()(bool[3])
  is:
  - true
  - false
  - false
  says: swap ratio 0 is enabled at the block
  for:
  - what
- id: swap-ratio
  call: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  fn: swapRatios(uint256)(uint128)
  args:
  - 0
  is: 1
  says: swap ratio 0 is 1 at the block
  for:
  - what
- id: no-1271
  bytecode: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: no-proxy
  storage: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: src-hash
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  line: 1320
  has: bytes32 hashedParams = keccak256(abi.encodePacked(signedAddress, signedSwapLimits));
  says: the signed message binds the sender address and the signed swap limits
  for:
  - evidence-1
  - what
- id: src-transfer
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  line: 1333
  has: TransferHelper.safeTransferFrom(address(tokenAddress), sender, address(this), amountToPay);
  says: depositWithSignature pulls the swap token from the sender into the contract
  for:
  - what
- id: src-grant-body
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  lines:
  - 1138
  - 1143
  has: function _grantRole(bytes32 role, address account) private { if (!hasRole(role, account)) { _roles[role].members[account]
    = true; emit RoleGranted(role, account, _msgSender()); } }
  says: grantRole sets the member flag that hasRole reads
  for:
  - action
  - evidence-3
  - justification
  - what
- id: src-revoke-body
  source: '0xb6f9727051e9a027cde50795533ce9403fb3e110'
  file: SwapContract.sol
  lines:
  - 1145
  - 1150
  has: function _revokeRole(bytes32 role, address account) private { if (hasRole(role, account)) { _roles[role].members[account]
    = false; emit RoleRevoked(role, account, _msgSender()); } }
  says: revokeRole clears the member flag that hasRole reads
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b6f97270, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to root issue signed-shortcut-lost (PQ-19, INFORMATIONAL): SwapContract takes XDC deposits
    with limits signed by its validator key. At block 26,438,999 the sole VALIDATOR_ROLE member 0x3a6b1dbf... has
    no code and nonce 0, the sole DEFAULT_ADMIN_ROLE member 0x340bfd9b... has no code and nonce 13 and administers
    VALIDATOR_ROLE, so grantRole and revokeRole can replace the validator. The validator can set the same limits
    directly with updateSwapLimits (owner or validator), so a validator whose account takes real code loses only
    the signed shortcut, not the act; an EIP-7702 delegation still works. No ERC-1271 path, no fixed gas, no replay;
    the contract holds 0 XDC and 0 ETH. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show depositWithSignature recovers ECDSA validator signature; validator can call updateSwapLimits directly, admin can replace key; no ERC-1271."
  claims: "06fe15c4223a952f999cc62453bd2a356cd0aaaa81744edfae0d6feb7e3572f6"
related: []
---

## What happens

SwapContract takes XDC deposits with limits signed by its validator key. If the validator's account takes real code, recovery returns nothing and signed deposits stop; an EIP-7702 delegation still works. The validator can set limits directly with updateSwapLimits; the admin can replace its key.

## Evidence

- [depositWithSignature](https://etherscan.io/address/0xb6f9727051e9a027cde50795533ce9403fb3e110#code) recovers the signer with ECDSA and requires the validator role.
- [updateSwapLimits](https://etherscan.io/address/0xb6f9727051e9a027cde50795533ce9403fb3e110#code) lets the validator or admin set a user's swap limits directly, and deposit then needs no signature.
- [grantRole](https://etherscan.io/address/0xb6f9727051e9a027cde50795533ce9403fb3e110#code) and revokeRole let the admin replace the validator key; the validator and admin accounts hold no code at the block.

## Reviewer notes

### Mechanism

depositWithSignature (SwapContract.sol, lines 1304-1335) recovers the signer over the signed address and limits with ECDSA.recover (line 1321) and requires isValidator (line 1322). ECDSA.tryRecover calls ecrecover (line 196), treats address(0) as InvalidSignature (lines 197-199), and ECDSA.recover reverts (lines 46-51, 125-129). isValidator is hasRole(VALIDATOR_ROLE, account) (lines 1478-1480). grantRole and revokeRole (lines 1070-1085) let the role's admin replace a validator; renounceRole (lines 1101-1105) lets a validator remove itself. At the block the sole validator is 0x3a6b1dbf58b0d816fe4ab16f973a064c01602217 and the sole admin 0x340bfd9b91a3c7cfee7ca1f8972e82c5f061ab2f, both without code (admin nonce 13, validator nonce 0). updateSwapLimits (lines 1506-1509, onlyOwnerAndValidator lines 1260-1266) lets the validator or owner write swapLimits and swapLimitsSaved directly; deposit (lines 1344-1367) then needs no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so depositWithSignature stops for a validator with real code; an EIP-7702 delegation still recovers. The validator keeps the act through updateSwapLimits, and the admin can replace the key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: depositWithSignature has none, and neither isValidSignature selector is in the code (no-1271, no-1271-legacy).
- Ruled out: PQ-15: the validator's signature is checked in the same call that uses it, and no other function recovers a signature.
- Ruled out: PQ-14: ECDSA.recover calls ecrecover with all gas (src-ecrecover); no fixed gas limit.
- Ruled out: PQ-18: the dossier lists no scan result or replay, and no recorded transaction fails at its sender's gas limit.
- Ruled out: a closed path: VALIDATOR_ROLE and DEFAULT_ADMIN_ROLE each have one member (validator-member, admin-member), both without code (validator-code, admin-code); the admin has sent 13 transactions (admin-nonce), and swap ratio 0 is enabled at ratio 1 (swap-enabled, swap-ratio).
- Ruled out: not an unused implementation: not a proxy (no-proxy), constructor state set (token, roles, swap enabled); the dossier lists no copy.
- Ruled out: old row's stored-key rotation: updateSwapLimits lets the validator do the same act by direct call (src-direct, src-modifier, direct-call); this is a lost signed shortcut.
- Ruled out: the validator has never sent a transaction (nonce 0), so it is presumed live; the admin has sent 13 (validator-nonce, admin-nonce).
- Ruled out: holdings: 0 XDC of its swap token (token-balance) and 0 ETH (eth-balance); other tokens were not read, so the card makes no claim that it holds nothing.
- Ruled out: activity: the dossier records 0 calls in 90 days and no last-activity date; the contract is dormant but enabled, with its roles set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
