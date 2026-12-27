---
id: singletonpaymasterv8-61168640-rotate-signer-before-migrating
format: 2
title: Paymaster signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the admin, an account with no code, can add
  a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  name: SingletonPaymasterV8
  code: verified
  code_url: https://etherscan.io/address/0x61168640c3deff5b1ff7d4e0b10201365ce32555#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have the admin add a new signer with addSigner and remove the old one before that signer's account takes
  real code.
evidence_level: source
checks:
- id: modes
  source: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  file: contracts/singleton/SingletonPaymasterV7.sol
  lines:
  - 117
  - 119
  has: if (mode != ERC20_MODE && mode != VERIFYING_MODE) {
  says: only verifying mode and ERC-20 mode are accepted
  for:
  - what
- id: recover-v
  source: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  file: contracts/singleton/SingletonPaymasterV7.sol
  line: 150
  has: address recoveredSigner = ECDSA.recover(hash, signature);
  says: verifying mode recovers the paymaster signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match-v
  source: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  file: contracts/singleton/SingletonPaymasterV7.sol
  lines:
  - 152
  - 153
  has: bool isSignatureValid = signers[recoveredSigner];
  says: verifying mode fails unless the recovered address is a stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover-e
  source: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  file: contracts/singleton/SingletonPaymasterV7.sol
  line: 176
  has: address recoveredSigner = ECDSA.recover(hash, cfg.signature);
  says: ERC-20 mode recovers the paymaster signature with ECDSA
  for:
  - evidence-1
  - what
- id: match-e
  source: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  file: contracts/singleton/SingletonPaymasterV7.sol
  lines:
  - 178
  - 179
  has: bool isSignatureValid = signers[recoveredSigner];
  says: ERC-20 mode fails unless the recovered address is a stored signer
  for:
  - evidence-1
  - what
- id: ecr-zero
  source: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 144
  has: if (signer == address(0)) {
  says: a zero recovery is an invalid signature
  for:
  - what
- id: ecr-throw
  source: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 167
  has: revert ECDSAInvalidSignature();
  says: recover reverts on an invalid signature
  for:
  - what
- id: no1271
  bytecode: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  says: the runtime code has no ERC-1271 isValidSignature selector
  has: 1626ba7e
  absent: true
  for:
  - what
- id: add
  source: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  file: contracts/singleton/base/MultiSigner.sol
  lines:
  - 48
  - 51
  has: function addSigner(address _signer) public onlyAdminOrManager {
  says: an admin or manager adds a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  file: contracts/singleton/base/MultiSigner.sol
  lines:
  - 43
  - 46
  has: function removeSigner(address _signer) public onlyAdminOrManager {
  says: an admin or manager removes a signer
  for:
  - action
- id: gate
  source: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  file: contracts/singleton/base/ManagerAccessControl.sol
  line: 21
  has: if (!hasRole(DEFAULT_ADMIN_ROLE, msg.sender) && !hasRole(ManagerAccessControl.MANAGER_ROLE, msg.sender))
    {
  says: the setters need the admin or manager role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  fn: signers(address)(bool)
  args:
  - '0x65eba8f07b3380c9abf4e385ea3e228770e37859'
  is: 'true'
  says: 0x65eba8f0 is a stored signer
  for:
  - action
  - evidence-2
- id: sadmin
  call: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x65eba8f07b3380c9abf4e385ea3e228770e37859'
  is: 'true'
  says: 0x65eba8f0 holds the admin role
  for:
  - action
  - evidence-2
  - justification
- id: smgr
  call: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0x65eba8f07b3380c9abf4e385ea3e228770e37859'
  is: 'true'
  says: 0x65eba8f0 holds the manager role
  for:
  - evidence-2
- id: scode
  code: '0x65eba8f07b3380c9abf4e385ea3e228770e37859'
  is: empty
  says: 0x65eba8f0 has no code
  for:
  - action
  - evidence-2
  - justification
- id: snonce
  nonce: '0x65eba8f07b3380c9abf4e385ea3e228770e37859'
  is: 188
  says: 0x65eba8f0 has sent 188 transactions
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  is: '0'
  says: the paymaster holds no ETH
  for:
  - what
- id: ep
  call: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  fn: entryPoint()(address)
  args: []
  is: '0x4337084D9E255Ff0702461CF8895CE9E3b5Ff108'
  says: the paymaster's EntryPoint
  for:
  - what
- id: deposit
  call: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  fn: getDeposit()(uint256)
  args: []
  is: '0'
  says: the paymaster has no EntryPoint deposit
  for:
  - what
- id: ep-bal
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  fn: balanceOf(address)(uint256)
  args:
  - '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  is: '0'
  says: the EntryPoint holds no deposit for the paymaster
  for:
  - what
- id: deposit-src
  source: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  file: contracts/singleton/base/BasePaymaster.sol
  lines:
  - 26
  - 28
  has: function deposit() public payable {
  says: anyone can fund the paymaster's deposit
  for:
  - notes
- id: ep-aa31
  ref: https://github.com/eth-infinitism/account-abstraction/blob/4cbc06072cdc19fd60f285c5997f4f7f57a588de/contracts/core/EntryPoint.sol#L625-L627
  says: the EntryPoint refuses a paymaster whose deposit does not cover the operation
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x65eba8f07b3380c9abf4e385ea3e228770e37859'
  is: []
  says: the admin and manager can add a signer with a direct call
  for:
  - notes
- id: signer-remove-owner
  call: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  fn: removeSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x65eba8f07b3380c9abf4e385ea3e228770e37859'
  is: []
  says: the admin and manager can remove a signer with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0x61168640c3deff5b1ff7d4e0b10201365ce32555'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xe2517d3f0000000000000000000000001111111111111111111111111111111111111111241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  says: anyone else is refused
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
- who: r-61168640, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SingletonPaymasterV8 0x61168640 (verified, not a proxy). Both validation modes recover the paymaster
    signature with OpenZeppelin ECDSA and fail it unless the recovered address is stored in signers. Under EIP-8151
    a zero recovery makes ECDSA revert, so the operation is not sponsored. There is no ERC-1271 path. addSigner
    and removeSigner need DEFAULT_ADMIN_ROLE or MANAGER_ROLE. At block 26,438,999, 0x65eba8f0 is a stored signer,
    holds both roles, has no code and has nonce 188. Dormant: the contract holds no ETH and its deposit at EntryPoint
    0x4337084d is zero. deposit() is public. Rated INFORMATIONAL as migration notice PQ-17 (rotate-signer-before-migrating),
    confirmed; whose null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned reads establish ECDSA-only sponsorship, a live admin able to rotate signers, and dormant status from zero deposits; no duplicate is filed."
  claims: "04c9f0432b593fb791fbc67e82f791c1c5e34ca6cdea4f2ee7b665f55989c385"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers a stored signer; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds"
  claims: "37ef00280e30f36b7f8a4eaad1d3381023eb31b916becc621080917ab4ac7130"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Covered: addSigner/removeSigner behind admin-or-manager role; 0x65eba8f0 (nonce 188) succeeds by direct call, stranger refused (new checks ok); unfixed removed correctly"
  claims: "0402ff329e34b1b1ea672a47e74c14321305367a5c867c62e8d48d9dcf7d390c"
related: []
---

## What happens

This paymaster pays for user operations only when a stored signer signs them with ECDSA; it is dormant, holding no ETH and no deposit. If a signer's account takes real code once it is funded, sponsoring stops until an admin or manager adds another: the recovery runs before any code of the signer.

## Evidence

- [_validateVerifyingMode and _validateERC20Mode](https://etherscan.io/address/0x61168640c3deff5b1ff7d4e0b10201365ce32555#code) recover the paymaster signature with ECDSA and fail it unless the recovered address is a stored signer.
- [addSigner](https://etherscan.io/address/0x61168640c3deff5b1ff7d4e0b10201365ce32555#code) needs the admin or manager role; signer 0x65eba8f0, an account with no code, holds both roles.

## Reviewer notes

### Mechanism

validatePaymasterUserOp accepts only verifying mode or ERC-20 mode (SingletonPaymasterV7.sol, lines 117-119). Both hash the operation, recover the paymaster signature with OpenZeppelin ECDSA (lines 150, 176) and set the failure bit unless signers[recovered] is true (lines 152-153, 178-179); ERC-20 mode also skips its token prefund pull on a failed signature (lines 182-184). Under EIP-8151 ecrecover returns zero for a signer with real code; OpenZeppelin ECDSA then reverts with ECDSAInvalidSignature (ECDSA.sol, lines 143 and 167), so the validation reverts and the operation is not sponsored. addSigner and removeSigner (MultiSigner.sol, lines 43-51) are open to holders of DEFAULT_ADMIN_ROLE or MANAGER_ROLE (ManagerAccessControl.sol, line 21). At block 26,438,999 the address 0x65eba8f0 is a stored signer and holds both roles, and has no code. The paymaster's EntryPoint is 0x4337084d; its deposit there is zero and it holds no ETH. deposit() is public (BasePaymaster.sol, lines 26-28), and the EntryPoint refuses a paymaster whose deposit does not cover the operation, so the contract pays for nothing until someone deposits. The contract is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: validation only looks up the recovered address (lines 150-153, 176-179), and the runtime code has no isValidSignature selector 0x1626ba7e (no1271).
- Ruled out: a break with nobody migrating: the recovery goes through OpenZeppelin ECDSA with all remaining gas.
- Ruled out: a closed path: the admin 0x65eba8f0 has no code and anyone can fund the deposit with deposit() (sadmin, scode, deposit-src).
- Ruled out: a dead admin: 0x65eba8f0 has sent 188 transactions (snonce).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: covered under the census session's ruling on #5704 (AGENTS.md ruling 1 of 2026-12-23): a live admin replaces signers by a direct call behind a role check; unfixed no-vouch removed.
