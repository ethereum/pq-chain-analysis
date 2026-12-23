---
id: withdrawhelper-ecc52d03-rotate-signer-before-migrating
format: 2
title: Manifest Finance withdrawals stall if LayerZero's DVN signers take real code
status: confirmed
severity: INFORMATIONAL
justification: Each DVN's admin submits its signers' signatures and can have them vouch; the admin can also set new DVNs.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-21
block: 26680000
contract:
  address: "0xecc52d03ac824bbcf6cd3d82ca2b3ede200aa8b5"
  name: "WithdrawHelper"
  project: manifest-finance
  label:
  code: verified
  code_url: https://etherscan.io/address/0xecc52d03ac824bbcf6cd3d82ca2b3ede200aa8b5#code
  proxy_of: "0x4fcc5ddc444b63029bd4d59b127e8ed58a8f3678"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xdf590d17a00694f1ec5e41a6d8aa4b727bedea1c"
value:
  usd: 23
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the admin set a new LayerZero delegate or DVN config before any DVN signer account takes real code.
evidence_level: source
sources:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "fixed: only each required DVN's admin sends the execute that checks its signers' signatures, so their operator can have them vouch in it; the admin Safe also replaces the delegate that sets the DVNs with setDelegate, a direct call that takes no signature from a DVN (#3442, #4544)."
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Covered: each DVN's admin submits its signers' signatures, and the admin Safe replaces the delegate by a direct call; every check re-ran on the node."
  claims: "d8e0979d2e3d57037f74b4e8d3939c17f445e20578321aae984bcb55e732a133"
related: []
checks:
- id: project
  source: "0x4fcc5ddc444b63029bd4d59b127e8ed58a8f3678"
  file: contracts/helpers/hub/WithdrawHelper.sol
  line: 20
  has: "@author Manifest Finance"
  says: the verified source names Manifest Finance as the author
  for: [project]
- id: initiate
  source: "0x4fcc5ddc444b63029bd4d59b127e8ed58a8f3678"
  file: contracts/helpers/hub/WithdrawHelper.sol
  line: 287
  has: "function initiateWithdraw(uint256 ushAmount, OutputToken outputToken, uint256 targetChainId)"
  says: a user on the hub starts a USH withdrawal
  for: [what, whose]
- id: sendush
  source: "0x4fcc5ddc444b63029bd4d59b127e8ed58a8f3678"
  file: contracts/helpers/hub/WithdrawHelper.sol
  line: 337
  has: "IERC20(_ush).safeTransferFrom(msg.sender, _receiver, ushAmount);"
  says: the user's USH goes to the hub while the payout is the hub's USDC or USDe
  for: [what, whose]
- id: lzreceive
  source: "0x4fcc5ddc444b63029bd4d59b127e8ed58a8f3678"
  file: contracts/helpers/hub/WithdrawHelper.sol
  line: 233
  has: "function _lzReceive("
  says: a spoke withdrawal arrives through LayerZero's lzReceive
  for: [what, evidence-1]
- id: register
  source: "0x4fcc5ddc444b63029bd4d59b127e8ed58a8f3678"
  file: contracts/helpers/hub/WithdrawHelper.sol
  line: 265
  has: "$.withdraws[withdrawId] = WithdrawData({"
  says: the message stores the user, input amount and output token for the withdrawal
  for: [what, evidence-1]
- id: complete
  source: "0x4fcc5ddc444b63029bd4d59b127e8ed58a8f3678"
  file: contracts/helpers/hub/WithdrawHelper.sol
  line: 353
  has: "function completeWithdraw(uint256 sourceChainId, bytes32 withdrawId, uint256 amount, address token, address user)"
  says: an operator completes the withdrawal for the user
  for: [what, evidence-1]
- id: op
  source: "0x4fcc5ddc444b63029bd4d59b127e8ed58a8f3678"
  file: contracts/helpers/hub/WithdrawHelper.sol
  line: 355
  has: "onlyRole(OPERATOR_ROLE)"
  says: only the operator role can complete a withdrawal
  for: [what, justification]
- id: check
  source: "0x4fcc5ddc444b63029bd4d59b127e8ed58a8f3678"
  file: contracts/helpers/hub/WithdrawHelper.sol
  line: 388
  has: "_validateOutputLimit(wd.inputAmount, amount, token, $);"
  says: the payout is bounded by the input amount the message registered
  for: [what, evidence-1]
- id: pay
  source: "0x4fcc5ddc444b63029bd4d59b127e8ed58a8f3678"
  file: contracts/helpers/hub/WithdrawHelper.sol
  line: 397
  has: "IERC20(token).safeTransfer(user, amount);"
  says: the contract transfers USDC or USDe to the user
  for: [what, evidence-1, justification]
- id: endpoint
  call: "0xecc52d03ac824bbcf6cd3d82ca2b3ede200aa8b5"
  fn: endpoint()(address)
  is: "0x1a44076050125825900e736c501f859c50fe728c"
  says: the hub reads LayerZero's endpoint as its verifier
  for: [what, evidence-2]
- id: delegate
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: delegates(address)(address)
  args: ["0xecc52d03ac824bbcf6cd3d82ca2b3ede200aa8b5"]
  is: "0xc107a41a3dce0f48e9e1dfedc05fbe3677565df8"
  says: the hub's endpoint delegate is 0xc107a41a
  for: [action, evidence-3]
- id: setdelegate
  source: "0x4fcc5ddc444b63029bd4d59b127e8ed58a8f3678"
  file: contracts/helpers/hub/WithdrawHelper.sol
  line: 220
  has: "function setDelegate(address _delegate) public override onlyRole(DEFAULT_ADMIN_ROLE) {"
  says: the admin sets the endpoint delegate
  for: [action, evidence-3]
- id: admin
  call: "0xecc52d03ac824bbcf6cd3d82ca2b3ede200aa8b5"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xdf590d17a00694f1ec5e41a6d8aa4b727bedea1c"]
  is: true
  says: the admin role is held by the Safe 0xdf590d17
  for: [admin, action, evidence-3]
- id: upgrader
  call: "0xecc52d03ac824bbcf6cd3d82ca2b3ede200aa8b5"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3", "0xc107a41a3dce0f48e9e1dfedc05fbe3677565df8"]
  is: true
  says: the delegate contract also holds the upgrader role
  for: [action, notes]
- id: upgrade
  source: "0x4fcc5ddc444b63029bd4d59b127e8ed58a8f3678"
  file: contracts/helpers/base/BaseHelper.sol
  line: 146
  has: "function _authorizeUpgrade(address newImplementation) internal view override onlyRole(UPGRADER_ROLE) {"
  says: the upgrader role upgrades the contract
  for: [action, notes]
- id: setconfig
  source: "0x1a44076050125825900e736c501f859c50fe728c"
  file: contracts/MessageLibManager.sol
  line: 307
  has: "function setConfig(address _oapp, address _lib, SetConfigParam[] calldata _params) external onlyRegistered(_lib) {"
  says: the delegate sets the OApp's receive config through the endpoint
  for: [action, evidence-3]
- id: auth
  source: "0x1a44076050125825900e736c501f859c50fe728c"
  file: contracts/EndpointV2.sol
  line: 356
  has: "if (msg.sender != _oapp && msg.sender != delegates[_oapp]) revert Errors.LZ_Unauthorized();"
  says: the endpoint accepts config calls from the OApp or its delegate
  for: [action, evidence-3]
- id: recvlib
  call: "0x1a44076050125825900e736c501f859c50fe728c"
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ["0xecc52d03ac824bbcf6cd3d82ca2b3ede200aa8b5", 30106]
  is: ["0xc02ab410f0734efa3f14628780e6e695156024c2", true]
  says: the receive library for the spoke chain is ReceiveUln302
  for: [what, evidence-2]
- id: uln
  call: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  fn: getUlnConfig(address,uint32)((uint64,uint8,uint8,uint8,address[],address[]))
  args: ["0xecc52d03ac824bbcf6cd3d82ca2b3ede200aa8b5", 30106]
  is: [12, 4, 0, 0, ["0x380275805876ff19055ea900cdb2b46a94ecf20d", "0x589dedbd617e0cbcb916a9223f4d1300c294236b", "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd", "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"], []]
  says: spoke messages need four required DVNs
  for: [what, evidence-2]
- id: checkverifiable
  source: "0xc02ab410f0734efa3f14628780e6e695156024c2"
  file: contracts/uln/ReceiveUlnBase.sol
  line: 98
  has: "if (!_verified(_config.requiredDVNs[i], _headerHash, _payloadHash, _config.confirmations)) {"
  says: the receive library requires each required DVN's verification
  for: [what, evidence-2]
- id: dvnrecover
  source: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: the first required DVN recovers each signer with ECDSA
  for: [what, evidence-2, justification]
- id: ecdsa
  source: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  file: "@openzeppelin/contracts/utils/cryptography/ECDSA.sol"
  line: 139
  has: "address signer = ecrecover(hash, v, r, s);"
  says: ECDSA.tryRecover calls ecrecover
  for: [what, evidence-2, justification]
- id: dvn2
  source: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: the second required DVN also recovers its signers with ECDSA
  for: [what, notes]
- id: dvn3
  source: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  file: contracts/uln/dvn/MultiSig.sol
  line: 104
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: the third required DVN also recovers its signers with ECDSA
  for: [what, notes]
- id: dvn4
  source: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  file: contracts/uln/dvn/MultiSig.sol
  line: 91
  has: "(address currentSigner, ECDSA.RecoverError error) = ECDSA.tryRecover(messageDigest, signature);"
  says: the fourth required DVN also recovers its signers with ECDSA
  for: [what, notes]
- id: quorum1
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: quorum()(uint64)
  is: 2
  says: the first required DVN needs two of its two signers
  for: [what, notes]
- id: quorum2
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: quorum()(uint64)
  is: 2
  says: the second required DVN needs two of its three signers
  for: [what, notes]
- id: quorum3
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: quorum()(uint64)
  is: 1
  says: the third required DVN needs its one signer
  for: [what, notes]
- id: quorum4
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: quorum()(uint64)
  is: 1
  says: the fourth required DVN needs one of its two signers
  for: [what, notes]
- id: size1
  call: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  fn: signerSize()(uint64)
  is: 2
  says: the first required DVN has two signers
  for: [notes]
- id: size2
  call: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  fn: signerSize()(uint64)
  is: 3
  says: the second required DVN has three signers
  for: [notes]
- id: size3
  call: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  fn: signerSize()(uint64)
  is: 1
  says: the third required DVN has one signer
  for: [notes]
- id: size4
  call: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  fn: signerSize()(uint64)
  is: 2
  says: the fourth required DVN has two signers
  for: [notes]
- id: live
  call: "0xecc52d03ac824bbcf6cd3d82ca2b3ede200aa8b5"
  fn: paused()(bool)
  is: false
  says: the hub is not paused, so the path is live
  for: [what]
- id: emergency
  source: "0x4fcc5ddc444b63029bd4d59b127e8ed58a8f3678"
  file: contracts/helpers/base/BaseHelper.sol
  line: 123
  has: "function emergencyWithdraw(address token, address to, uint256 amount) external onlyRole(EMERGENCY_ROLE) {"
  says: the emergency role moves the hub's tokens to any address with no message
  for: [notes]
- id: emergencyadmin
  call: "0xecc52d03ac824bbcf6cd3d82ca2b3ede200aa8b5"
  fn: getRoleAdmin(bytes32)(bytes32)
  args: ["0xbf233dd2aafeb4d50879c4aa5c81e96d92f6e6945c906a58f9f2d1c1631b4b26"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: the default admin role, which the admin Safe holds, grants the emergency role
  for: [notes]
- id: dvnexec1
  source: "0x380275805876ff19055ea900cdb2b46a94ecf20d"
  file: contracts/uln/dvn/DVN.sol
  line: 171
  has: "function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {"
  says: only the DVN's admin submits the verification its signers signed
  for: [what, justification, notes]
- id: dvnexec2
  source: "0x589dedbd617e0cbcb916a9223f4d1300c294236b"
  file: contracts/uln/dvn/DVN.sol
  line: 171
  has: "function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {"
  says: only the DVN's admin submits the verification its signers signed
  for: [what, justification, notes]
- id: dvnexec3
  source: "0xa4fe5a5b9a846458a70cd0748228aed3bf65c2cd"
  file: contracts/uln/dvn/DVN.sol
  line: 176
  has: "function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {"
  says: only the DVN's admin submits the verification its signers signed
  for: [what, justification, notes]
- id: dvnexec4
  source: "0xa59ba433ac34d2927232918ef5b2eaafcf130ba5"
  file: contracts/uln/dvn/DVN.sol
  line: 171
  has: "function execute(ExecuteParam[] calldata _params) external onlyRole(ADMIN_ROLE) {"
  says: only the DVN's admin submits the verification its signers signed
  for: [what, justification, notes]
- id: unregistered
  call: "0xecc52d03ac824bbcf6cd3d82ca2b3ede200aa8b5"
  fn: completeWithdraw(uint256,bytes32,uint256,address,address)()
  args: [1, "0x1111111111111111111111111111111111111111111111111111111111111111", 1000000, "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "0x000000000000000000000000000000000000beef"]
  from: "0xc40793e3d9e5c6b6ec9c499c7b6cab03543ea1b8"
  reverts_with: "0x66316056"
  says: the operator cannot pay a withdrawal no message registered (UserMismatch)
  for: [what, notes]
- id: setdelegate-ok
  call: "0xecc52d03ac824bbcf6cd3d82ca2b3ede200aa8b5"
  fn: setDelegate(address)()
  args: ["0xdf590d17a00694f1ec5e41a6d8aa4b727bedea1c"]
  from: "0xdf590d17a00694f1ec5e41a6d8aa4b727bedea1c"
  is: "0x"
  says: the Safe can set a new delegate at the block, by a direct call
  for: [action, justification, evidence-3, what]
- id: setdelegate-other
  call: "0xecc52d03ac824bbcf6cd3d82ca2b3ede200aa8b5"
  fn: setDelegate(address)()
  args: ["0xdf590d17a00694f1ec5e41a6d8aa4b727bedea1c"]
  from: "0x000000000000000000000000000000000000beef"
  reverts_with: "0xe2517d3f"
  says: another account cannot
  for: [notes]
- id: safe-threshold
  call: "0xdf590d17a00694f1ec5e41a6d8aa4b727bedea1c"
  fn: getThreshold()(uint256)
  is: 1
  says: one signature moves the admin Safe
  for: [notes]
- id: safe-owners
  call: "0xdf590d17a00694f1ec5e41a6d8aa4b727bedea1c"
  fn: getOwners()(address[])
  is: ["0x93db475b97d1e05c02cf8351e66ff99a6f6607d0", "0x59cbb8b4f3520e71cc0b1de3ccb86a4cb29fc394", "0x0aea8c0f43e103af182006f07cf3e5e9927fb4b0", "0x71f054055f48f524d85dbe11605aa1fe736b2d83"]
  says: the admin Safe has four owners
  for: [notes]
- id: delegate-delay
  call: "0xc107a41a3dce0f48e9e1dfedc05fbe3677565df8"
  fn: getMinDelay()(uint256)
  is: 60
  says: the delegate is a timelock with a delay of 60 seconds
  for: [notes]
- id: delegate-admin
  call: "0xc107a41a3dce0f48e9e1dfedc05fbe3677565df8"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xc107a41a3dce0f48e9e1dfedc05fbe3677565df8"]
  is: true
  says: the timelock holds its own admin role
  for: [notes]
- id: delegate-admin-safe
  call: "0xc107a41a3dce0f48e9e1dfedc05fbe3677565df8"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xdf590d17a00694f1ec5e41a6d8aa4b727bedea1c"]
  is: false
  says: the Safe does not hold it
  for: [notes]
- id: delegate-proposer
  call: "0xc107a41a3dce0f48e9e1dfedc05fbe3677565df8"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0xdf590d17a00694f1ec5e41a6d8aa4b727bedea1c"]
  is: true
  says: the Safe proposes calls to the timelock
  for: [notes]
- id: delegate-executor
  call: "0xc107a41a3dce0f48e9e1dfedc05fbe3677565df8"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0xdf590d17a00694f1ec5e41a6d8aa4b727bedea1c"]
  is: true
  says: the Safe executes them
  for: [notes]
- id: delegate-hub-admin
  call: "0xecc52d03ac824bbcf6cd3d82ca2b3ede200aa8b5"
  fn: hasRole(bytes32,address)(bool)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xc107a41a3dce0f48e9e1dfedc05fbe3677565df8"]
  is: true
  says: the timelock also holds the hub's default admin role
  for: [notes]
- id: usdcbal
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args: ["0xecc52d03ac824bbcf6cd3d82ca2b3ede200aa8b5"]
  is: 22033240
  says: the hub holds 22.03 USDC
  for: [notes]
- id: usdebal
  call: "0x4c9edd5852cd905f086c759e8383e09bff1e68b3"
  fn: balanceOf(address)(uint256)
  args: ["0xecc52d03ac824bbcf6cd3d82ca2b3ede200aa8b5"]
  is: 963849033493825700
  says: the hub holds 0.96 USDe
  for: [notes]
---

## What happens

Manifest Finance's hub WithdrawHelper registers a spoke user's USH withdrawal from a LayerZero message; an operator pays it. Four required DVNs, recovered with ECDSA, verify it. Each DVN's admin submits its signers' signatures, so a migrated signer can vouch; the admin can also set new DVNs.

## Evidence

- [WithdrawHelper](https://etherscan.io/address/0xecc52d03ac824bbcf6cd3d82ca2b3ede200aa8b5#code) registers a spoke withdrawal from `_lzReceive` and pays it in `completeWithdraw`.
- [ReceiveUln302](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#code) requires each of four required DVNs' verifications; each DVN recovers its signers with ECDSA.
- The [endpoint](https://etherscan.io/address/0x1a44076050125825900e736c501f859c50fe728c#code) lets the hub's delegate set a new DVN config with `setConfig`, and the admin can set a new delegate.

## Reviewer notes

### Mechanism

A spoke helper's LayerZero message reaches `_lzReceive` (line 233), which stores the withdrawal (line 265); the operator's `completeWithdraw` (lines 353-355) bounds the payout by it (line 388) and pays USDC or USDe (line 397). A hub withdrawal (`initiateWithdraw`, line 287) needs no message.

The receive library needs four required DVNs (0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433; ReceiveUlnBase line 98), each recovering its quorum with `ECDSA.tryRecover` (MultiSig line 91 or 104). Under EIP-8151 a signer with real code recovers no address unless its wallet vouches; each DVN's admin sends `execute`, so the signers' operator can have them vouch, and the committee or the hub's DVN config can be replaced. Spoke users' withdrawals then cannot be registered until the admin sets a new delegate (line 220) or the delegate calls `setConfig` (EndpointV2 line 356).

The Safe 0xdf590d17 (one of four owners signs) holds the admin role. The delegate 0xc107a41a is a timelock of 60 seconds that the Safe proposes to and executes; it holds the hub's admin and upgrader roles (BaseHelper line 146) and its own admin role. The hub holds the liquidity that pays redemptions; users' USH is not priced.

### Checks

- Proxy 0xecc52d03 (implementation 0x4fcc5ddc), admin 0xdf590d17, delegate 0xc107a41a, not paused; spoke eid 30106 uses 0xc02ab4… with four required DVNs.
- Each required DVN recovers its signers with ECDSA.tryRecover; their quorums are 2 of 2, 2 of 3, 1 of 1 and 1 of 2 (`quorum1`-`quorum4`, `size1`-`size4`).
- A withdrawal that no message registered is refused with UserMismatch (line 378), before the output limit (`unregistered`).
- Value counts only ETH and priced tokens; the hub holds $22 in USDC and $1 in USDe (`usdcbal`, `usdebal`).
- Nothing held here locks: the emergency role moves the hub's USDC with `emergencyWithdraw` (BaseHelper line 123, `emergency`), and the default admin role, which the admin Safe holds (`admin`), grants that role (`emergencyadmin`), so impact is liveness.
- Only each DVN's admin submits its signers' verification (`execute` is onlyRole(ADMIN_ROLE), `dvnexec*`), so the signers' operator sends the checking transaction and can have them vouch in it.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: confirmed by casparschwa; impact corrected from funds-locked to liveness (emergencyWithdraw), and sorted into fixed/: the admin's setDelegate replaces the delegate that sets the DVN config.
- 2026-12-22: casparschwa corrected the DVN submitter and the holdings; stays a candidate after a third check (Questions).
- 2026-12-22: #4544: the questions answered with checks (the UserMismatch error, the Safe's owners and threshold, the delegate's roles); confirmed and moved to fixed/: each DVN's admin sends its signers' signatures, and the Safe replaces the delegate by a direct call.
