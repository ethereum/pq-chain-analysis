---
id: synthetixdepositcontract-d62595c3-rotate-signer-before-migrating
format: 2
title: 'Synthetix deposit: CoW traders must be replaced before taking real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once a trader takes real code; the live 4-of-7 Safe can revoke and grant the trader role.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd62595c3c23b690baee0935e107a209cb1dbd37b'
  name: SynthetixDepositContract
  label: 'Synthetix: Deposit'
  code: verified
  code_url: https://etherscan.io/address/0xff6611190b48cc920ef3c5dcbd356bf2c20d731f#code
  proxy_of: '0xff6611190b48cc920ef3c5dcbd356bf2c20d731f'
  copies: 5
  family: 86cb27da6f656bf2d5a3c678c88509ae
  upgradeable: 'yes'
value:
  usd: 851500
  whose: users
  basis: held
activity:
  txs_90d: 505
impact: liveness
action: From Safe 0xeb3107117fead7de89cd14d463d340a2e6917769, revoke the trader role and grant it to a key without
  real code first.
evidence_level: source
checks:
- id: rec
  source: '0xff6611190b48cc920ef3c5dcbd356bf2c20d731f'
  file: src/SynthetixDepositContract.sol
  line: 1023
  has: address signer = ECDSA.recover(orderDigest, eoaSignature);
  says: isValidSignature recovers the order's embedded signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xff6611190b48cc920ef3c5dcbd356bf2c20d731f'
  file: src/SynthetixDepositContract.sol
  lines:
  - 1024
  - 1026
  has: if (!hasRole(AUTHORIZED_TRADER_ROLE, signer)) {
  says: the recovered address must hold the trader role, else the check reverts
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xff6611190b48cc920ef3c5dcbd356bf2c20d731f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 181
  - 184
  has: if (signer == address(0)) {
  says: an empty recovery, what EIP-8151 returns for an account with real code, is an invalid signature
  for:
  - evidence-1
  - what
- id: zero-rev
  source: '0xff6611190b48cc920ef3c5dcbd356bf2c20d731f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 206
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover then reverts
  for:
  - evidence-1
  - what
- id: cow-only
  source: '0xff6611190b48cc920ef3c5dcbd356bf2c20d731f'
  file: src/SynthetixDepositContract.sol
  lines:
  - 983
  - 985
  has: if (order.receiver != address(this)) {
  says: the signed order must pay its USDT back to this contract
  for:
  - what
- id: trader-n
  call: '0xd62595c3c23b690baee0935e107a209cb1dbd37b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x5af19f65766b7b4ab49e6318b496ad7e726f614e5f7a647d40540ff77312d3f2'
  is: '0'
  says: no account holds the trader role at the block
  for:
  - what
- id: trader-admin
  call: '0xd62595c3c23b690baee0935e107a209cb1dbd37b'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x5af19f65766b7b4ab49e6318b496ad7e726f614e5f7a647d40540ff77312d3f2'
  is: '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  says: the trader role's admin is MANAGER_ROLE
  for:
  - evidence-2
- id: grant
  source: '0xff6611190b48cc920ef3c5dcbd356bf2c20d731f'
  file: src/SynthetixDepositContract.sol
  lines:
  - 1160
  - 1163
  has: grantRole(AUTHORIZED_TRADER_ROLE, _trader);
  says: grantAuthorizedTraderRole grants the trader role (owner or manager only, through grantRole)
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0xff6611190b48cc920ef3c5dcbd356bf2c20d731f'
  file: src/SynthetixDepositContract.sol
  lines:
  - 1166
  - 1169
  has: revokeRole(AUTHORIZED_TRADER_ROLE, _trader);
  says: revokeAuthorizedTraderRole removes a trader
  for:
  - action
  - evidence-2
  - justification
- id: grant-rule
  source: '0xff6611190b48cc920ef3c5dcbd356bf2c20d731f'
  file: src/SynthetixDepositContract.sol
  lines:
  - 719
  - 728
  has: _checkRole(getRoleAdmin(role));
  says: a role other than owner or manager is granted by the owner or the role's admin
  for:
  - evidence-2
- id: mgr
  call: '0xd62595c3c23b690baee0935e107a209cb1dbd37b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0'
  is: '0xEb3107117FEAd7de89Cd14D463D340A2E6917769'
  says: the manager is Safe 0xeb310711
  for:
  - action
  - evidence-2
  - justification
- id: mgr-n
  call: '0xd62595c3c23b690baee0935e107a209cb1dbd37b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  is: '1'
  says: it is the only manager
  for:
  - evidence-2
- id: own
  call: '0xd62595c3c23b690baee0935e107a209cb1dbd37b'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xb19546dff01e856fb3f010c267a7b1c60363cf8a4664e21cc89c26224620214e'
  - '0'
  is: '0xEb3107117FEAd7de89Cd14D463D340A2E6917769'
  says: the same Safe holds OWNER_ROLE
  for:
  - evidence-2
  - justification
- id: own-n
  call: '0xd62595c3c23b690baee0935e107a209cb1dbd37b'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xb19546dff01e856fb3f010c267a7b1c60363cf8a4664e21cc89c26224620214e'
  is: '1'
  says: it is the only owner
  for:
  - evidence-2
- id: safe-ver
  call: '0xeb3107117fead7de89cd14d463d340a2e6917769'
  fn: VERSION()(string)
  is: 1.3.0
  says: 0xeb310711 is a Safe 1.3.0
  for:
  - evidence-2
- id: safe-thr
  call: '0xeb3107117fead7de89cd14d463d340a2e6917769'
  fn: getThreshold()(uint256)
  is: '4'
  says: the Safe needs 4 owner approvals
  for:
  - evidence-2
  - justification
- id: safe-own
  call: '0xeb3107117fead7de89cd14d463d340a2e6917769'
  fn: getOwners()(address[])
  is:
  - '0xEc99e3197f794487be7F2A5e4f1a586504262b19'
  - '0xb9C0e8e336F0B7ede716d18B57cb2104c9858228'
  - '0x8117a2708aD8C7AD4a58b2A0E1a53902A4431778'
  - '0x1C8236B406911A376369e33D39189F1b4B39F27D'
  - '0x599e835cbFC903eF09f3Dd5E08D1cF63c32AF8d8'
  - '0x347c3190bD015FBD0e47fb90AA4917138A8A32FE'
  - '0x01c46B12a16933BD38E2Cd8A5fa567CED7F48F70'
  says: the Safe has seven owners
  for:
  - evidence-2
- id: safe-nonce
  call: '0xeb3107117fead7de89cd14d463d340a2e6917769'
  fn: nonce()(uint256)
  is: '3370'
  says: 'the Safe has executed 3,370 transactions: it is live'
  for:
  - justification
- id: sim-grant
  call: '0xd62595c3c23b690baee0935e107a209cb1dbd37b'
  data: '0x3235ab0c0000000000000000000000001111111111111111111111111111111111111111'
  from: '0xeb3107117fead7de89cd14d463d340a2e6917769'
  is: 0x
  says: the Safe granting the trader role to a new account succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: sim-revoke
  call: '0xd62595c3c23b690baee0935e107a209cb1dbd37b'
  data: '0xe76c55c00000000000000000000000001111111111111111111111111111111111111111'
  from: '0xeb3107117fead7de89cd14d463d340a2e6917769'
  is: 0x
  says: the Safe revoking the trader role succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: sim-grant-other
  call: '0xd62595c3c23b690baee0935e107a209cb1dbd37b'
  data: '0x3235ab0c0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: any other account granting the role reverts
  for:
  - evidence-2
- id: cow-weth
  call: '0xd62595c3c23b690baee0935e107a209cb1dbd37b'
  fn: getCowAllowance(address)(uint256)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: CoW's vault relayer may spend all of the contract's WETH
  for:
  - evidence-3
  - what
- id: cow-usdt
  call: '0xd62595c3c23b690baee0935e107a209cb1dbd37b'
  fn: getCowAllowance(address)(uint256)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: and all of its USDT
  for:
  - evidence-3
  - what
- id: weth-sup
  call: '0xd62595c3c23b690baee0935e107a209cb1dbd37b'
  fn: isCollateralSupported(address)(bool)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: true
  says: WETH is enabled collateral, so it can be sold in a signed order
  for:
  - what
- id: bal-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd62595c3c23b690baee0935e107a209cb1dbd37b'
  is: '779533447735'
  says: the contract holds 779,533 USDT
  for:
  - evidence-3
- id: bal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd62595c3c23b690baee0935e107a209cb1dbd37b'
  is: '40300637619297299800'
  says: and 40.3 WETH
  for:
  - evidence-3
- id: dep
  source: '0xff6611190b48cc920ef3c5dcbd356bf2c20d731f'
  file: src/SynthetixDepositContract.sol
  line: 368
  has: token.safeTransferFrom(msg.sender, address(this), item.amount);
  says: deposits take users' tokens into the contract
  for:
  - whose
- id: dep-bal
  source: '0xff6611190b48cc920ef3c5dcbd356bf2c20d731f'
  file: src/SynthetixDepositContract.sol
  lines:
  - 343
  - 344
  has: int256 newUserBalance = _userBalance[beneficiary][item.token] + int256(item.amount);
  says: each deposit is credited to the beneficiary's balance
  for:
  - whose
- id: disburse
  source: '0xff6611190b48cc920ef3c5dcbd356bf2c20d731f'
  file: src/SynthetixDepositContract.sol
  lines:
  - 540
  - 541
  has: function disburseWithdrawals(uint256[] calldata _requestIds) external onlyRole(TELLER_ROLE) nonReentrant
    {
  says: withdrawals are paid by a teller's direct call, with no signature check
  for:
  - whose
- id: upg
  source: '0xff6611190b48cc920ef3c5dcbd356bf2c20d731f'
  file: src/SynthetixDepositContract.sol
  lines:
  - 1254
  - 1256
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(OWNER_ROLE) {
  says: the owner, the Safe, can upgrade the code
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d62595c3, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SynthetixDepositContract (EIP-1967 proxy of 0xff66...731f; users'' deposits: 779,533 USDT, 40.3
    WETH, matching recorded deposits). isValidSignature approves CoW orders selling collateral for USDT only when
    OZ ECDSA recovers a trader-role holder; no ERC-1271 to the signer; CoW''s vault relayer has max allowance on
    both tokens. Re-rated LOW -> INFORMATIONAL PQ-17 rotate notice, impact liveness. Dormant: no trader-role holder
    at the block; the live 4-of-7 Safe 0xeb31...7769 (owner and manager, nonce 3,370) can grant and revoke it. Not
    PQ-19: neither a trader nor the Safe can make the sale directly. Withdrawals take no signature. Refuter agreed
    with no objection; on its two wording points the reader made the title plural (''CoW traders'', since none holds
    the role) and the action explicit (grant the role to a key without real code), and resubmitted ACCEPTED.'
related: []
---

## What happens

CoW orders that sell this contract's collateral for USDT pass only with an ECDSA signature of a trader-role holder; no account holds that role at the block. A trader with real code makes the check revert; an EIP-7702 delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xff6611190b48cc920ef3c5dcbd356bf2c20d731f#code) recovers the order's embedded signature with ECDSA and requires the trader role.
- [grantAuthorizedTraderRole and revokeAuthorizedTraderRole](https://etherscan.io/address/0xff6611190b48cc920ef3c5dcbd356bf2c20d731f#code) let the 4-of-7 Safe, sole owner and manager, replace a trader.
- [The contract](https://etherscan.io/address/0xd62595c3c23b690baee0935e107a209cb1dbd37b#code) holds 779,533 USDT and 40.3 WETH and lets CoW's vault relayer spend all of both.

## Reviewer notes

### Mechanism

The address is an EIP-1967 UUPS proxy of SynthetixDepositContract 0xff661119; the OWNER_ROLE holder upgrades it (lines 1254-1255). isValidSignature (lines 956-1030) is the ERC-1271 check CoW Protocol calls for orders this contract owns: the order must sell enabled collateral for USDT paid back to this contract, match the digest, and carry an embedded signature that OpenZeppelin ECDSA.recover (line 1023) recovers to a holder of AUTHORIZED_TRADER_ROLE (1024). Under EIP-8151 a trader whose account has real code recovers to zero, ECDSA.recover reverts (ECDSA.sol 181-184, 206), and its orders no longer settle; an EIP-7702 delegation still recovers. At the block no account holds the trader role, so the swap path is idle, but CoW's vault relayer is approved without limit for WETH and USDT and the Safe 0xeb310711 (OWNER_ROLE and MANAGER_ROLE, 4 of 7, nonce 3,370) can name a trader at any time through grantAuthorizedTraderRole (1160-1163) and remove one through revokeAuthorizedTraderRole (1166-1169); both succeed from the Safe at the block. Deposits (line 368, Permit2 optional) and withdrawals (relayer request, watcher votes, teller disbursement, 540-575) use role-gated direct calls and no signature of this contract.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: path closed for good: the trader role is empty at the block, but the live Safe can grant it (simulated), so the signed path can reopen.
- Ruled out: an ERC-1271 path for a trader with code: isValidSignature only recovers with ECDSA and checks the role (lines 1023-1024).
- Ruled out: a direct path for the same swap: the contract has no function that places or pre-signs a CoW order; CoW settles only on this signature.
- Ruled out: deposits and withdrawals: they take no signature of this contract; the optional Permit2 deposit is Permit2's own check, and a direct transferFrom deposit stays open (line 368).
- Ruled out: a break with nobody migrating: OpenZeppelin ECDSA.recover calls the precompile with all gas; no fixed gas amount.
- Ruled out: the earlier LOW rating: a key holder must move its own account to real code before anything breaks, so this is a migration notice (INFORMATIONAL).
- Ruled out: copies: the family has 5 addresses; in the study's data one other holds about $218; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
