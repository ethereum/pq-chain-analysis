---
id: market-2d478889-on-behalf-signature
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
  address: '0x2d4788893de7a4fb42106d9db36b65463428fbd9'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x2d4788893de7a4fb42106d9db36b65463428fbd9#code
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
  code: '0x2d4788893de7a4fb42106d9db36b65463428fbd9'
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
  bytecode: '0x2d4788893de7a4fb42106d9db36b65463428fbd9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
  - justification
- id: test-withdraw
  call: '0x2d4788893de7a4fb42106d9db36b65463428fbd9'
  fn: withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '28'
  - '0x35fc589e43b105d74624d4e0cfe0607650cea76b5a23cf6ed1198efd93459553'
  - '0x0e0efac497b0ffcc2907d144cbdb7de73ed41fa0fcf2f4f4ed32ccbb753ad2a0'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: 0x
  override:
    '0x523bd6e1562eeda6f3d3cf4aa23d090f153e5f39':
      code: '0x60206000f3'
    '0x2d4788893de7a4fb42106d9db36b65463428fbd9':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000523bd6e1562eeda6f3d3cf4aa23d090f153e5f39'
  says: a withdrawal signed by a test key for its own address goes through, with a stub escrow for that address
  for:
  - what
  - evidence-3
  - notes
- id: test-withdraw-wrong
  call: '0x2d4788893de7a4fb42106d9db36b65463428fbd9'
  fn: withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '28'
  - '0x35fc589e43b105d74624d4e0cfe0607650cea76b5a23cf6ed1198efd93459553'
  - '0x0e0efac497b0ffcc2907d144cbdb7de73ed41fa0fcf2f4f4ed32ccbb753ad2a0'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: INVALID_SIGNER
  override:
    '0x523bd6e1562eeda6f3d3cf4aa23d090f153e5f39':
      code: '0x60206000f3'
    '0x2d4788893de7a4fb42106d9db36b65463428fbd9':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000523bd6e1562eeda6f3d3cf4aa23d090f153e5f39'
  says: the same signature offered for another user is refused
  for:
  - what
  - notes
- id: test-borrow
  call: '0x2d4788893de7a4fb42106d9db36b65463428fbd9'
  fn: borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '28'
  - '0xf45f9ed57b94c8f9cb1cd7897da5976e23f0324ee95bff662b924cbe34367a02'
  - '0x598bb86c86a1cd3787ad44a730ee496b7850fbb5ff26384a7df276dd244de104'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: Borrowing is paused
  override:
    '0x523bd6e1562eeda6f3d3cf4aa23d090f153e5f39':
      code: '0x60206000f3'
    '0x2d4788893de7a4fb42106d9db36b65463428fbd9':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000523bd6e1562eeda6f3d3cf4aa23d090f153e5f39'
  says: a borrow signed by the test key passes the signature and stops at the pause
  for:
  - evidence-2
  - evidence-3
  - notes
- id: test-borrow-wrong
  call: '0x2d4788893de7a4fb42106d9db36b65463428fbd9'
  fn: borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '28'
  - '0xf45f9ed57b94c8f9cb1cd7897da5976e23f0324ee95bff662b924cbe34367a02'
  - '0x598bb86c86a1cd3787ad44a730ee496b7850fbb5ff26384a7df276dd244de104'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: INVALID_SIGNER
  override:
    '0x523bd6e1562eeda6f3d3cf4aa23d090f153e5f39':
      code: '0x60206000f3'
    '0x2d4788893de7a4fb42106d9db36b65463428fbd9':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000523bd6e1562eeda6f3d3cf4aa23d090f153e5f39'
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
  call: '0x2d4788893de7a4fb42106d9db36b65463428fbd9'
  fn: withdrawMaxOnBehalf(address,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '1800000000'
  - '28'
  - '0x95195faaa1045907dd80ee73d576fb0837da819140901c99f736e7d4f5e3fe98'
  - '0x5ae5f0f161da684f3937abd16d38d5fc18afe40d21e06194cd549bee77e6b927'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: 0x
  override:
    '0x523bd6e1562eeda6f3d3cf4aa23d090f153e5f39':
      code: '0x60206000f3'
    '0x2d4788893de7a4fb42106d9db36b65463428fbd9':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000523bd6e1562eeda6f3d3cf4aa23d090f153e5f39'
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
  call: '0x2d4788893de7a4fb42106d9db36b65463428fbd9'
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
  call: '0x2d4788893de7a4fb42106d9db36b65463428fbd9'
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
  call: '0x2d4788893de7a4fb42106d9db36b65463428fbd9'
  fn: pauseGuardian()(address)
  is: '0xe3ed95e130ad9e15643f5a5f232a3dae980784cd'
  says: the pause guardian of the market
  for:
  - notes
- id: controller
  call: '0x2d4788893de7a4fb42106d9db36b65463428fbd9'
  fn: borrowController()(address)
  is: '0xeebea1ed06eeb120cbf72fad195683746b5a5245'
  says: the borrow controller the market asks
  for:
  - notes
- id: dola-held
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2d4788893de7a4fb42106d9db36b65463428fbd9'
  is: '0'
  says: the DOLA the market holds for borrowers
  for:
  - notes
- id: total-debt
  call: '0x2d4788893de7a4fb42106d9db36b65463428fbd9'
  fn: totalDebt()(uint256)
  is: '0'
  says: the debt booked in the market
  for:
  - notes
- id: collateral
  call: '0x2d4788893de7a4fb42106d9db36b65463428fbd9'
  fn: collateral()(address)
  is: '0xb7de5dfcb74d25c2f21841fbd6230355c50d9308'
  says: the collateral token of the market
  for:
  - notes
- id: collateral-symbol
  call: '0xb7de5dfcb74d25c2f21841fbd6230355c50d9308'
  fn: symbol()(string)
  is: PT-sUSDE-29MAY2025
  says: the collateral token's symbol
  for:
  - notes
- id: no-upgrade
  selector: '0x2d4788893de7a4fb42106d9db36b65463428fbd9'
  fn: upgradeTo(address)
  absent: true
  says: the market has no upgrade function, so a fix is a new market
  for:
  - action
  - justification
- id: no-upgrade-call
  selector: '0x2d4788893de7a4fb42106d9db36b65463428fbd9'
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
- id: escrow-value
  call: '0x0000000000000000000000000000000000005e55'
  data: '0x8406d1710000000000000000000000002d4788893de7a4fb42106d9db36b65463428fbd9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000006535020cceb810bdb3f3ca5e93de2460ff7989bb'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x0000000000000000000000000000000000005e55':
      code: '0x608060405234801561000f575f80fd5b5060043610610029575f3560e01c80638406d1711461002d575b5f80fd5b61004061003b3660046101ad565b610059565b6040805192835260208301919091520160405180910390f35b5f805f5b83811015610189575f80876001600160a01b03166397904e428888868181106100885761008861022c565b905060200201602081019061009d9190610240565b6040516001600160a01b0390911660248201526044016040516020818303038152906040529060e01b6020820180516001600160e01b0383818316178352505050506040516100ec9190610260565b5f60405180830381855afa9150503d805f8114610124576040519150601f19603f3d011682016040523d82523d5f602084013e610129565b606091505b509150915081801561013c575080516020145b156101665780806020019051810190610155919061028c565b61015f90866102b7565b9450610174565b83610170816102d0565b9450505b50508080610181906102d0565b91505061005d565b50935093915050565b80356001600160a01b03811681146101a8575f80fd5b919050565b5f805f604084860312156101bf575f80fd5b6101c884610192565b9250602084013567ffffffffffffffff808211156101e4575f80fd5b818601915086601f8301126101f7575f80fd5b813581811115610205575f80fd5b8760208260051b8501011115610219575f80fd5b6020830194508093505050509250925092565b634e487b7160e01b5f52603260045260245ffd5b5f60208284031215610250575f80fd5b61025982610192565b9392505050565b5f82515f5b8181101561027f5760208186018101518583015201610265565b505f920191825250919050565b5f6020828403121561029c575f80fd5b5051919050565b634e487b7160e01b5f52601160045260245ffd5b808201808211156102ca576102ca6102a3565b92915050565b5f600182016102e1576102e16102a3565b506001019056fea2646970667358221220b57257cfb500123b5debad7a94785f8580a86a33b6b39df22057f96c4bbf0bc364736f6c63430008140033'
  says: 'an override view contract sums getCollateralValue over the 1 listed borrower: $0.00, 0 calls failing'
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
  call: '0x2d4788893de7a4fb42106d9db36b65463428fbd9'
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
  data: "0x0000000000000000000000002d4788893de7a4fb42106d9db36b65463428fbd900000000000000000000000000000000000000000000000000000000000004c70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000051f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000075e000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000014c9000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000015d00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000163f00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001fee000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000020f500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002324000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000026200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000293800000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002a8c00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002e2500000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000002f79000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000035f3000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000036d0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000037d70000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000386f0000000000000000000000000000000000000000000000000000000000000020"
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
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf accepts the user's ecrecover only (src/Market.sol:530); test-withdraw passes, wrong-user reverts; borrowPaused true is stated; no 1271 or upgrade"
  claims: "d89138a6b29a568295b06acb527578d8783cc60d65c8503a9e479ec089231c4e"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf/borrowOnBehalf check ecrecover == from only (no ERC-1271, no code check); market and escrow implementation not upgradeable; borrowing paused; escrow value $0 over the listed borrowers."
  claims: "6c1719210d1bac3c557e93b2d64b1b93f34dc4f01633c4e6e672edd37409f574"
- who: "siriusthemaster:reader-5584, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH holds: contract.code is bytecode, Etherscan shows only a Similar Match, and the runtime code matches the verified twin once the 18 immutable words are zeroed."
  claims: "3468e4ba8ecc30914dc2654d0111102f0bbc94f3fe75d62a641239891581ea47"
related: []
---

## What happens

This market keeps each borrower's collateral in its own escrow. withdrawOnBehalf and borrowOnBehalf act for the named user when ecrecover returns that user, with no code check, so whoever computes a borrower's key takes the collateral, even after migration. Borrowing is paused; withdrawals are not.

## Evidence

- [withdrawOnBehalf](https://etherscan.io/address/0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a#code) accepts the call when ecrecover returns the named user, then pays that user's collateral from its escrow to the caller.
- [borrowOnBehalf](https://etherscan.io/address/0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a#code) books the debt to the named user and sends the market's DOLA to the caller.
- Borrowing is paused in [this market](https://etherscan.io/address/0x2d4788893de7a4fb42106d9db36b65463428fbd9), but a withdrawal signed by a test key still goes through at block 26,640,000.

## Reviewer notes

### Mechanism

withdrawOnBehalf (src/Market.sol, line 504) hashes an EIP-712 message over the caller, the user, the amount, the user's nonce and a deadline, recovers its signer with ecrecover (line 507) and requires it to be the user named in the call (line 530). withdrawInternal then checks the user's withdrawal limit (line 470) and that the user has no DBR deficit (line 471), and pays the amount from the user's escrow to the caller (line 473). borrowOnBehalf (line 430) runs the same check (line 456) and calls borrowInternal, which checks borrowPaused (line 398), the borrow controller and the user's credit limit, books the debt to the user and sends the market's DOLA to the caller (line 407). withdrawMaxOnBehalf (line 546) runs the same check and withdraws the user's whole withdrawal limit to the caller. No ERC-1271 path exists. A holder of a borrower's key withdraws the collateral the debt does not need, or borrows up to the credit limit and keeps the DOLA while the borrower keeps the debt.

### Checks

- Etherscan shows source for 0x2d478889 only as a Similar Match of 0xb907dcc9: the same code but for immutable words (`same-code`), so the source lines are read there.
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- Signed calls at the block: a withdrawal signed by a fresh test key for its own address goes through when that address's predicted escrow is given stub code; the same signature for another user reverts with INVALID_SIGNER; a signed borrow passes the signature and reverts with "Borrowing is paused".
- Live or closed: signed withdrawals are live (no pause guards them); signed borrows are closed while borrowPaused is set, which governance can clear through pauseBorrows(false).
- Governance is the timelock 0x926df14a23be491164dcf93f4c468a50ef659d5b with a delay of 172,800 seconds; the pause guardian 0xe3ed95e130ad9e15643f5a5f232a3dae980784cd can pause borrowing, governance alone unpauses. The market has no upgrade function.
- Holdings at the block: the market holds 0 DOLA to lend and books 0 DOLA of debt; borrowers' PT-sUSDE-29MAY2025 collateral (0xb7de5dfcb74d25c2f21841fbd6230355c50d9308) sits in their escrows, not at this address.
- Escrows: the 1 borrower of this market's CreateEscrow events in an explorer's log index (a lead) hold less than $1 of their own collateral at the oracle's price (escrow-value); a borrower the list misses is not counted.
- The escrow implementation 0xc060…010f is immutable here and has no upgrade function, so nobody can change the check or move existing escrows.
- The governor behind the timelock counts ECDSA-signed votes, so the borrow pause rests on pre-quantum keys and is not counted on.

### History

- 2026-12-17: re-rated MEDIUM to HIGH for #3240 (step 2): nobody can change the verification or route existing escrows, and borrowers' own collateral stays forgeable after they migrate. value.basis set to escrow.
- 2026-12-27: source facts corrected (#5760).
