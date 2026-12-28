---
id: market-f706289d-on-behalf-signature
format: 2
title: A forged user signature withdraws a borrower's collateral from this market
status: confirmed
severity: HIGH
justification: Borrowers' collateral stays forgeable after they migrate, and nobody can change the signed check
  or move the escrows.
category: quantum-exposure
pattern: PQ-1
study: null
as_of: 2026-12-16
block: 26640000
contract:
  address: '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xf706289d0324a5e86c33ce54689a6f34cfd4b11f#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: null
  basis: escrow
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Deploy markets whose signed withdraw and borrow take ERC-1271 or a post-quantum scheme, and move borrowers
  to them.
evidence_level: bytecode
checks:
- id: code
  code: '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f'
  is: contract
  bytes: 15387
  says: the market is a contract of 15,387 bytes at the block
  for:
  - notes
- id: withdraw-fn
  source: "0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a"
  file: src/Market.sol
  line: 504
  has: function withdrawOnBehalf(address from, uint amount, uint deadline, uint8 v, bytes32 r, bytes32 s) public
    {
  says: withdrawOnBehalf takes a user, an amount and an ECDSA signature
  for:
  - what
  - evidence-1
- id: withdraw-recover
  source: "0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a"
  file: src/Market.sol
  line: 507
  has: address recoveredAddress = ecrecover(
  says: withdrawOnBehalf recovers the signer with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-from
  source: "0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a"
  file: src/Market.sol
  lines:
  - 530
  - 531
  has: require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER"); withdrawInternal(from,
    msg.sender, amount);
  says: the recovered signer must be the named user, and the withdrawal goes to the caller
  for:
  - what
  - evidence-1
  - justification
- id: pay-caller
  source: "0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a"
  file: src/Market.sol
  line: 473
  has: escrow.pay(to, amount);
  says: withdrawInternal pays from the user's escrow to the given recipient
  for:
  - what
  - evidence-1
- id: borrow-fn
  source: "0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a"
  file: src/Market.sol
  lines:
  - 456
  - 457
  has: require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER"); borrowInternal(from,
    msg.sender, amount);
  says: borrowOnBehalf accepts the named user's ECDSA signature and borrows for that user to the caller
  for:
  - what
  - evidence-2
  - justification
- id: borrow-recover
  source: "0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a"
  file: src/Market.sol
  line: 433
  has: address recoveredAddress = ecrecover(
  says: borrowOnBehalf recovers the signer with ecrecover
  for:
  - what
  - evidence-2
- id: dola-to-caller
  source: "0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a"
  file: src/Market.sol
  line: 407
  has: dola.transfer(to, amount);
  says: borrowInternal sends the market's DOLA to the recipient
  for:
  - what
  - evidence-2
- id: no-1271
  bytecode: '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
  - justification
- id: test-withdraw
  call: '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f'
  fn: withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '28'
  - '0x537dabc4d2926271c950e03dc7e7717d34380d09d8d1798a17a6d50f5cd7b1bf'
  - '0x03e4716f725b3470b31082276f75a777cad609c30e3515dd1fdd88b9a753d3aa'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: 0x
  override:
    '0xd49202dcc3d77b1c8adb2005757526c3fb519443':
      code: '0x60206000f3'
    '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000d49202dcc3d77b1c8adb2005757526c3fb519443'
  says: a withdrawal signed by a test key for its own address goes through, with a stub escrow for that address
  for:
  - what
  - evidence-3
  - notes
- id: test-withdraw-wrong
  call: '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f'
  fn: withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '28'
  - '0x537dabc4d2926271c950e03dc7e7717d34380d09d8d1798a17a6d50f5cd7b1bf'
  - '0x03e4716f725b3470b31082276f75a777cad609c30e3515dd1fdd88b9a753d3aa'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: INVALID_SIGNER
  override:
    '0xd49202dcc3d77b1c8adb2005757526c3fb519443':
      code: '0x60206000f3'
    '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000d49202dcc3d77b1c8adb2005757526c3fb519443'
  says: the same signature offered for another user is refused
  for:
  - what
  - notes
- id: test-borrow
  call: '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f'
  fn: borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '27'
  - '0xbe5e1d1e3416108a99477dae42a26d8587bc49220f893098ce2ca01b1b591b0a'
  - '0x01ce052902dded4edf06c21e52a39f305448f10496eb233c383267464281e97c'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: Borrowing is paused
  override:
    '0xd49202dcc3d77b1c8adb2005757526c3fb519443':
      code: '0x60206000f3'
    '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000d49202dcc3d77b1c8adb2005757526c3fb519443'
  says: a borrow signed by the test key passes the signature and stops at the pause
  for:
  - evidence-2
  - evidence-3
  - notes
- id: test-borrow-wrong
  call: '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f'
  fn: borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '27'
  - '0xbe5e1d1e3416108a99477dae42a26d8587bc49220f893098ce2ca01b1b591b0a'
  - '0x01ce052902dded4edf06c21e52a39f305448f10496eb233c383267464281e97c'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: INVALID_SIGNER
  override:
    '0xd49202dcc3d77b1c8adb2005757526c3fb519443':
      code: '0x60206000f3'
    '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000d49202dcc3d77b1c8adb2005757526c3fb519443'
  says: the same borrow signature offered for another user is refused
  for:
  - what
  - notes
- id: withdraw-max
  source: "0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a"
  file: src/Market.sol
  lines:
  - 571
  - 572
  has: require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER"); withdrawInternal(from,
    msg.sender, getWithdrawalLimitInternal(from));
  says: withdrawMaxOnBehalf withdraws the named user's whole limit to the caller on the same check
  for:
  - notes
- id: test-withdraw-max
  call: '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f'
  fn: withdrawMaxOnBehalf(address,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '1800000000'
  - '28'
  - '0x5e0536b04163b2d5c1d5db2237e45f648daa13b6a47cd1ec4d6fe72b2c563130'
  - '0x1bee726db073181383d37380e9c40569018dd611652093dedf697f483b2811f5'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: 0x
  override:
    '0xd49202dcc3d77b1c8adb2005757526c3fb519443':
      code: '0x60206000f3'
    '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000d49202dcc3d77b1c8adb2005757526c3fb519443'
  says: a full withdrawal signed by the test key goes through with the stub escrow
  for:
  - notes
- id: limit-guard
  source: "0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a"
  file: src/Market.sol
  line: 470
  has: require(limit >= amount, "Insufficient withdrawal limit");
  says: a withdrawal is capped by the user's withdrawal limit
  for:
  - notes
- id: deficit-guard
  source: "0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a"
  file: src/Market.sol
  line: 471
  has: require(dbr.deficitOf(from) == 0
  says: a withdrawal needs the user to have no DBR deficit
  for:
  - notes
- id: pause-guard
  source: "0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a"
  file: src/Market.sol
  line: 398
  has: require(!borrowPaused, "Borrowing is paused");
  says: borrowing stops while borrowPaused is set
  for:
  - notes
- id: paused
  call: '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f'
  fn: borrowPaused()(bool)
  is: 'true'
  says: borrowing is paused at the block
  for:
  - evidence-3
  - notes
- id: pause-who
  source: "0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a"
  file: src/Market.sol
  line: 222
  has: require(msg.sender == pauseGuardian || msg.sender == gov
  says: the pause guardian or governance can pause borrowing
  for:
  - notes
  - action
- id: unpause-who
  source: "0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a"
  file: src/Market.sol
  line: 224
  has: require(msg.sender == gov, "Only governance can unpause");
  says: governance alone unpauses borrowing
  for:
  - notes
- id: gov
  call: '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f'
  fn: gov()(address)
  is: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  says: governance is the timelock
  for:
  - notes
  - action
  - justification
- id: timelock-delay
  call: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  fn: delay()(uint256)
  is: '172800'
  says: the timelock waits two days
  for:
  - notes
- id: guardian
  call: '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f'
  fn: pauseGuardian()(address)
  is: '0xe3ed95e130ad9e15643f5a5f232a3dae980784cd'
  says: the pause guardian of the market
  for:
  - notes
- id: controller
  call: '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f'
  fn: borrowController()(address)
  is: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  says: the borrow controller the market asks
  for:
  - notes
- id: dola-held
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f'
  is: '0'
  says: the DOLA the market holds for borrowers
  for:
  - notes
- id: total-debt
  call: '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f'
  fn: totalDebt()(uint256)
  is: '0'
  says: the debt booked in the market
  for:
  - notes
- id: collateral
  call: '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f'
  fn: collateral()(address)
  is: '0x62c6e813b9589c3631ba0cdb013acdb8544038b7'
  says: the collateral token of the market
  for:
  - notes
- id: collateral-symbol
  call: '0x62c6e813b9589c3631ba0cdb013acdb8544038b7'
  fn: symbol()(string)
  is: PT-USDe-27NOV2025
  says: the collateral token's symbol
  for:
  - notes
- id: no-upgrade
  selector: '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f'
  fn: upgradeTo(address)
  absent: true
  says: the market has no upgrade function, so a fix is a new market
  for:
  - action
  - justification
- id: no-upgrade-call
  selector: '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: nor an upgrade-and-call function
  for:
  - action
  - justification
- id: deposit-escrow
  source: "0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a"
  file: src/Market.sol
  line: 288
  has: collateral.transferFrom(msg.sender, address(escrow), amount);
  says: a deposit goes into the escrow of the user it is made for, so each escrow holds that user's own collateral
  for:
  - notes
- id: value-fn
  source: "0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a"
  file: src/Market.sol
  line: 323
  has: return collateralBalance * oracle.viewPrice(address(collateral), collateralFactorBps) / 1 ether;
  says: getCollateralValue prices a user's escrow balance at the market oracle's dollar price
  for:
  - notes
- id: escrow-impl-fixed
  source: "0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a"
  file: src/Market.sol
  line: 37
  has: address public immutable escrowImplementation;
  says: the escrow code every borrower's escrow clones is fixed when the market is deployed
  for:
  - justification
  - notes
- id: escrow-impl
  call: '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f'
  fn: escrowImplementation()(address)
  is: '0xc06053fcad0a0df7cc32289a135bbea9030c010f'
  says: the escrow implementation of this market
  for:
  - justification
  - notes
- id: escrow-no-upgrade
  selector: '0xc06053fcad0a0df7cc32289a135bbea9030c010f'
  fn: upgradeTo(address)
  absent: true
  says: the escrow implementation has no upgrade function
  for:
  - justification
- id: escrow-no-upgrade-call
  selector: '0xc06053fcad0a0df7cc32289a135bbea9030c010f'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: nor an upgrade-and-call function
  for:
  - justification
- id: no-escrows
  nonce: '0xf706289d0324a5e86c33ce54689a6f34cfd4b11f'
  is: 1
  says: the market's nonce is 1, so it never created an escrow
  for:
  - notes
- id: escrow-create
  source: "0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a"
  file: src/Market.sol
  line: 242
  has: instance := create2(0, ptr, 0x37, user)
  says: the market creates an escrow with create2, which raises its nonce
  for:
  - notes
- id: timelock-admin
  call: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  fn: admin()(address)
  is: '0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6'
  says: the timelock acts for the GovernorMills contract
  for:
  - notes
- id: gov-vote-sig
  source: '0xbeccb6bb0aa4ab551966a7e4b97cec74bb359bf6'
  file: contracts/token/GovernorMills.sol
  line: 385
  has: address signatory = ecrecover(digest, v, r, s);
  says: the governor counts votes signed with an ECDSA key
  for:
  - notes
- id: same-code
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000f706289d0324a5e86c33ce54689a6f34cfd4b11f00000000000000000000000000000000000000000000000000000000000004c70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000051f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000075e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000014c9000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000015d00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000163f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001fee000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000020f500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002324000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000026200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000293800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002a8c00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002e2500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002f79000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000035f3000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000036d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000037d70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000386f0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xa8fe046b33d6b0310098db0e575620e9a2d8029ec7886350a52dbd0c17a285ff"
  says: "this contract's code, its 18 immutable words zeroed, hashes to this"
  for: [action, evidence-1, evidence-2, justification, notes, what]
- id: same-code-twin
  call: "0x000000000000000000000000000000000000c0de"
  data: "0x000000000000000000000000b907dcc926b5991a149d04cb7c0a4a25dc2d8f9a00000000000000000000000000000000000000000000000000000000000004c70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000051f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000075e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000014c9000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000015d00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000163f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001fee000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000020f500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002324000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000026200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000293800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002a8c00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002e2500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002f79000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000035f3000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000036d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000037d70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000386f0000000000000000000000000000000000000000000000000000000000000020"
  override:
    "0x000000000000000000000000000000000000c0de":
      code: "0x600035803b8060006000843c60205b8036111561002b57806020013563ffffffff82353760400161000e565b5060002060005260206000f3"
  is: "0xa8fe046b33d6b0310098db0e575620e9a2d8029ec7886350a52dbd0c17a285ff"
  says: "so does the code of the contract the source lines are read at: the same code but for that"
  for: [action, evidence-1, evidence-2, justification, notes, what]
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf/borrowOnBehalf accept only ecrecover == from (Market.sol:507,530,433,456), no 1626ba7e; test-key withdrawal passes at the block; escrow impl immutable, no upgrade"
  claims: "5eb0f31f5eddf9816819916b7606392c87369a7d56d29f67cfd7cd89ee1c7e23"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf/borrowOnBehalf check ecrecover == from only (no ERC-1271, no code check); market and escrow implementation not upgradeable; borrowing paused; market nonce 1 so no escrow was created and value is 0."
  claims: "a17499e7aa9028f0b24e2ae5add2e708103dec011ec361c59b3a56ca21c1b1e4"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH holds: contract.code is bytecode, Etherscan shows only a Similar Match, and the runtime code matches the verified twin once the 18 immutable words are zeroed."
  claims: "3d978af0c2fc5361dc47cb778d15884267baa8552d6abdb91884fc29e7a4c8bd"
related: []
---

## What happens

This market keeps each borrower's collateral in its own escrow. withdrawOnBehalf and borrowOnBehalf act for the named user when ecrecover returns that user, with no code check, so whoever computes a borrower's key takes the collateral, even after migration. Borrowing is paused; withdrawals are not.

## Evidence

- [withdrawOnBehalf](https://etherscan.io/address/0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a#code) accepts the call when ecrecover returns the named user, then pays that user's collateral from its escrow to the caller.
- [borrowOnBehalf](https://etherscan.io/address/0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a#code) books the debt to the named user and sends the market's DOLA to the caller.
- Borrowing is paused in [this market](https://etherscan.io/address/0xf706289d0324a5e86c33ce54689a6f34cfd4b11f), but a withdrawal signed by a test key still goes through at block 26,640,000.

## Reviewer notes

### Mechanism

withdrawOnBehalf (src/Market.sol, line 504) hashes an EIP-712 message over the caller, the user, the amount, the user's nonce and a deadline, recovers its signer with ecrecover (line 507) and requires it to be the user named in the call (line 530). withdrawInternal then checks the user's withdrawal limit (line 470) and that the user has no DBR deficit (line 471), and pays the amount from the user's escrow to the caller (line 473). borrowOnBehalf (line 430) runs the same check (line 456) and calls borrowInternal, which checks borrowPaused (line 398), the borrow controller and the user's credit limit, books the debt to the user and sends the market's DOLA to the caller (line 407). withdrawMaxOnBehalf (line 546) runs the same check and withdraws the user's whole withdrawal limit to the caller. No ERC-1271 path exists. A holder of a borrower's key withdraws the collateral the debt does not need, or borrows up to the credit limit and keeps the DOLA while the borrower keeps the debt.

### Checks

- Etherscan shows source for 0xf706289d only as a Similar Match of 0xb907dcc9: the same code but for immutable words (`same-code`), so the source lines are read there.
- not a proxy: no DELEGATECALL opcode, no upgrade selector
- Signed calls at the block: a withdrawal signed by a fresh test key for its own address goes through when that address's predicted escrow is given stub code; the same signature for another user reverts with INVALID_SIGNER; a signed borrow passes the signature and reverts with "Borrowing is paused".
- Live or closed: signed withdrawals have no pause guard, but no escrow exists (no-escrows), so there is nothing to pay; signed borrows are closed while borrowPaused is set, which governance can clear through pauseBorrows(false).
- Governance is the timelock 0x926df14a23be491164dcf93f4c468a50ef659d5b with a delay of 172,800 seconds; the pause guardian 0xe3ed95e130ad9e15643f5a5f232a3dae980784cd can pause borrowing, governance alone unpauses. The market has no upgrade function.
- Holdings at the block: the market holds 0 DOLA to lend and books 0 DOLA of debt; borrowers' PT-USDe-27NOV2025 collateral (0x62c6e813b9589c3631ba0cdb013acdb8544038b7) sits in their escrows, not at this address.
- Escrows: the market's nonce is 1 (no-escrows), so no escrow was ever created by its create2 path (escrow-create) and the value is 0.
- The escrow implementation 0xc060…010f is immutable here and has no upgrade function, so nobody can change the check or move existing escrows.
- The governor behind the timelock counts ECDSA-signed votes, so the borrow pause rests on pre-quantum keys and is not counted on.

### History

- 2026-12-17: re-rated MEDIUM to HIGH for #3240 (step 2): nobody can change the verification or route existing escrows, and borrowers' own collateral stays forgeable after they migrate. value.basis set to escrow.
- 2026-12-17: second reading for #3257 (DeepSeek): corrected.
- 2026-12-27: source facts corrected (#5760).
