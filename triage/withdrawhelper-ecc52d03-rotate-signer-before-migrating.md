---
id: withdrawhelper-ecc52d03-rotate-signer-before-migrating
format: 2
title: Manifest Finance withdrawals stall if LayerZero's DVN signers take real code
status: candidate
severity: INFORMATIONAL
justification: Relayers submit DVN signatures; DVN signers with code cannot vouch, and the admin or its delegate sets a new DVN config.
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
impact: funds-locked
action: Have the admin set a new LayerZero delegate or DVN config before any DVN signer account takes real code.
evidence_level: source
sources:
- who: "skylenet:T-01a298e4-d3b8-7645-98fa-91541c8e8c43"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews: []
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
---

## What happens

Manifest Finance's hub WithdrawHelper registers a spoke user's USH withdrawal from a LayerZero message, then an operator pays USDC or USDe. Four required DVNs, recovered with ECDSA, verify it. If DVN signers' accounts take real code, spoke withdrawals stall until the admin sets a new config.

## Evidence

- [WithdrawHelper](https://etherscan.io/address/0xecc52d03ac824bbcf6cd3d82ca2b3ede200aa8b5#code) registers a spoke withdrawal from `_lzReceive` and pays it in `completeWithdraw`.
- [ReceiveUln302](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#code) requires each of four required DVNs' verifications; each DVN recovers its signers with ECDSA.
- The [endpoint](https://etherscan.io/address/0x1a44076050125825900e736c501f859c50fe728c#code) lets the hub's delegate set a new DVN config with `setConfig`, and the admin can set a new delegate.

## Reviewer notes

### Mechanism

On a spoke chain a user redeems USH and the spoke helper sends a LayerZero message to this hub. `_lzReceive` (line 233) decodes the withdraw id, user, input amount and output token and stores them (line 265). `completeWithdraw` (line 353, onlyRole OPERATOR_ROLE line 355) then checks the stored withdrawal, bounds the payout by the registered input amount (line 388) and transfers USDC or USDe to the user (line 397). A local hub withdrawal uses `initiateWithdraw` (line 287) and needs no message.

The endpoint accepts the message only after the receive library checks each required DVN's verification (ReceiveUlnBase line 98): for the spoke chain the config needs four required DVNs (0x38027580, 0x589dedbd, 0xa4fe5a5b, 0xa59ba433). Each DVN recovers its quorum of signers with `ECDSA.tryRecover` (MultiSig line 91 or 104) and requires the recovered signer in its committee. Under EIP-8151 a signer with real code recovers no address, so that DVN cannot verify until its committee or the hub's DVN config is replaced. Spoke users' withdrawals then cannot be registered, and `completeWithdraw` reverts with WithdrawNotFound, until the admin sets a new delegate (line 220) or the delegate calls `setConfig` on the endpoint (EndpointV2 line 356, MessageLibManager line 307).

The hub's admin role is held by the Safe 0xdf590d17 (four owners, threshold 1) and by the delegate contract 0xc107a41a, which also holds the upgrader role (BaseHelper line 146); the delegate can call `setConfig` directly. The hub holds the protocol's liquidity that pays USH redemptions: $23 in USDC at the block; users' USH is not a priced token.

### Checks

- Read at block 26,680,000: proxy 0xecc52d03 (EIP-1967 implementation 0x4fcc5ddc), upgradeable yes, admin 0xdf590d17, endpoint 0x1a4407…, delegate 0xc107a41a, not paused; the receive library for the spoke chain (eid 30106) is 0xc02ab4… with four required DVNs and no optional DVN.
- Each required DVN recovers its signers with ECDSA.tryRecover; their quorums are 2 of 2, 2 of 3, 1 of 1 and 1 of 2 (`quorum1`-`quorum4`, `size1`-`size4`).
- The admin Safe can call `setDelegate`; the delegate contract can call `setConfig` directly on the endpoint, and holds the upgrader role.
- Value counts only ETH and priced tokens; the hub holds USDC worth $23.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26680000.
