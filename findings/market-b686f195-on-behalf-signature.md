---
id: market-b686f195-on-behalf-signature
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
  address: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  name: Market
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xb686f195ecfb7cbdfc16d7d17cf12f500709c867#code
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
evidence_level: source
checks:
- id: code
  code: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  is: contract
  bytes: 15387
  says: the market is a contract of 15,387 bytes at the block
  for:
  - notes
- id: withdraw-fn
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 504
  has: function withdrawOnBehalf(address from, uint amount, uint deadline, uint8 v, bytes32 r, bytes32 s) public
    {
  says: withdrawOnBehalf takes a user, an amount and an ECDSA signature
  for:
  - what
  - evidence-1
- id: withdraw-recover
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 507
  has: address recoveredAddress = ecrecover(
  says: withdrawOnBehalf recovers the signer with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-from
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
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
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 473
  has: escrow.pay(to, amount);
  says: withdrawInternal pays from the user's escrow to the given recipient
  for:
  - what
  - evidence-1
- id: borrow-fn
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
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
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 433
  has: address recoveredAddress = ecrecover(
  says: borrowOnBehalf recovers the signer with ecrecover
  for:
  - what
  - evidence-2
- id: dola-to-caller
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 407
  has: dola.transfer(to, amount);
  says: borrowInternal sends the market's DOLA to the recipient
  for:
  - what
  - evidence-2
- id: no-1271
  bytecode: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
  - justification
- id: test-withdraw
  call: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  fn: withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '28'
  - '0x2a7b68f0f959a6f2d99585c78767702af962a6099206e5bd9add6222b8e8e4e2'
  - '0x14464975a604e5dc25de1650fa053f8431043c1aad391f00bc1e01da15fc8f52'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: 0x
  override:
    '0xefb4f04e62ce9928419888626b96e4d1473ba11c':
      code: '0x60206000f3'
    '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000efb4f04e62ce9928419888626b96e4d1473ba11c'
  says: a withdrawal signed by a test key for its own address goes through, with a stub escrow for that address
  for:
  - what
  - evidence-3
  - notes
- id: test-withdraw-wrong
  call: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  fn: withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '28'
  - '0x2a7b68f0f959a6f2d99585c78767702af962a6099206e5bd9add6222b8e8e4e2'
  - '0x14464975a604e5dc25de1650fa053f8431043c1aad391f00bc1e01da15fc8f52'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: INVALID_SIGNER
  override:
    '0xefb4f04e62ce9928419888626b96e4d1473ba11c':
      code: '0x60206000f3'
    '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000efb4f04e62ce9928419888626b96e4d1473ba11c'
  says: the same signature offered for another user is refused
  for:
  - what
  - notes
- id: test-borrow
  call: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  fn: borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '27'
  - '0xecf01dc6f5d9cbd81f72f905e1c0327efb10380c24a266001d46245b663ffd11'
  - '0x169735ad8b8f246f87844010584293c36e19c0d543b3979c26c707c57c0d4d51'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: Borrowing is paused
  override:
    '0xefb4f04e62ce9928419888626b96e4d1473ba11c':
      code: '0x60206000f3'
    '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000efb4f04e62ce9928419888626b96e4d1473ba11c'
  says: a borrow signed by the test key passes the signature and stops at the pause
  for:
  - evidence-2
  - evidence-3
  - notes
- id: test-borrow-wrong
  call: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  fn: borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '27'
  - '0xecf01dc6f5d9cbd81f72f905e1c0327efb10380c24a266001d46245b663ffd11'
  - '0x169735ad8b8f246f87844010584293c36e19c0d543b3979c26c707c57c0d4d51'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: INVALID_SIGNER
  override:
    '0xefb4f04e62ce9928419888626b96e4d1473ba11c':
      code: '0x60206000f3'
    '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000efb4f04e62ce9928419888626b96e4d1473ba11c'
  says: the same borrow signature offered for another user is refused
  for:
  - what
  - notes
- id: withdraw-max
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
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
  call: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  fn: withdrawMaxOnBehalf(address,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '1800000000'
  - '28'
  - '0xb7f2e9f7b9919529d2ba0a2024a63026630880f127b8cb96e5a32b740ebfe60e'
  - '0x731bde8a20210a8b36c6f2939fdd1e00eb769c018e69c6120ee23f1a0251f63f'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: 0x
  override:
    '0xefb4f04e62ce9928419888626b96e4d1473ba11c':
      code: '0x60206000f3'
    '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000efb4f04e62ce9928419888626b96e4d1473ba11c'
  says: a full withdrawal signed by the test key goes through with the stub escrow
  for:
  - notes
- id: limit-guard
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 470
  has: require(limit >= amount, "Insufficient withdrawal limit");
  says: a withdrawal is capped by the user's withdrawal limit
  for:
  - notes
- id: deficit-guard
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 471
  has: require(dbr.deficitOf(from) == 0
  says: a withdrawal needs the user to have no DBR deficit
  for:
  - notes
- id: pause-guard
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 398
  has: require(!borrowPaused, "Borrowing is paused");
  says: borrowing stops while borrowPaused is set
  for:
  - notes
- id: paused
  call: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  fn: borrowPaused()(bool)
  is: 'true'
  says: borrowing is paused at the block
  for:
  - evidence-3
  - notes
- id: pause-who
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 222
  has: require(msg.sender == pauseGuardian || msg.sender == gov
  says: the pause guardian or governance can pause borrowing
  for:
  - notes
  - action
- id: unpause-who
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 224
  has: require(msg.sender == gov, "Only governance can unpause");
  says: governance alone unpauses borrowing
  for:
  - notes
- id: gov
  call: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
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
  call: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  fn: pauseGuardian()(address)
  is: '0xe3ed95e130ad9e15643f5a5f232a3dae980784cd'
  says: the pause guardian of the market
  for:
  - notes
- id: controller
  call: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  fn: borrowController()(address)
  is: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  says: the borrow controller the market asks
  for:
  - notes
- id: dola-held
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  is: '52201851646471946642'
  says: the DOLA the market holds for borrowers
  for:
  - notes
- id: total-debt
  call: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  fn: totalDebt()(uint256)
  is: '0'
  says: the debt booked in the market
  for:
  - notes
- id: collateral
  call: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  fn: collateral()(address)
  is: '0xbc6736d346a5ebc0debc997397912cd9b8fae10a'
  says: the collateral token of the market
  for:
  - notes
- id: collateral-symbol
  call: '0xbc6736d346a5ebc0debc997397912cd9b8fae10a'
  fn: symbol()(string)
  is: PT-USDe-25SEP2025
  says: the collateral token's symbol
  for:
  - notes
- id: no-upgrade
  selector: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  fn: upgradeTo(address)
  absent: true
  says: the market has no upgrade function, so a fix is a new market
  for:
  - action
  - justification
- id: no-upgrade-call
  selector: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: nor an upgrade-and-call function
  for:
  - action
  - justification
- id: deposit-escrow
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 288
  has: collateral.transferFrom(msg.sender, address(escrow), amount);
  says: a deposit goes into the escrow of the user it is made for, so each escrow holds that user's own collateral
  for:
  - notes
- id: value-fn
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 323
  has: return collateralBalance * oracle.viewPrice(address(collateral), collateralFactorBps) / 1 ether;
  says: getCollateralValue prices a user's escrow balance at the market oracle's dollar price
  for:
  - notes
- id: escrow-value
  call: '0x0000000000000000000000000000000000005e55'
  data: '0x8406d171000000000000000000000000b686f195ecfb7cbdfc16d7d17cf12f500709c8670000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004800000000000000000000000001f99e527454d8bc2835aa662ccf52cea2c9be3d0000000000000000000000000898512055826732026ac02242e7d7b66fccc2b00000000000000000000000000f445fd6808372ffb5a0cce460275a8ca7c523c700000000000000000000000019a430a99d7d70d1cfd82b8063b4d5924613e5f100000000000000000000000019dfdc194bb5cf599af78b1967dbb3783c5907200000000000000000000000001fddd2218def78ee99bd2a5cbd8c5f263fbae63200000000000000000000000021c9ce0611541099583e4249bfb583606715a79600000000000000000000000024a1a76f8d573c9460a497a1103eb43fe59aa46d00000000000000000000000027fae9d8f186651a0e6fe084cd4feaaf2533d9f10000000000000000000000002ae30078c45ad203327a1bec8f56d979b4c5aff80000000000000000000000002af28b60dd602b55d0f88e964a13a2868ec779930000000000000000000000002da6e5868db99895ba9c8d308ba368d943f31ef90000000000000000000000003045f39ada0453c66c7004b86d392c5cb3d3a80c00000000000000000000000032750d13376e452aa3a923dd55ac32ceb574f1550000000000000000000000003518790f4612cd0aa5aa292f39c74478a13e1279000000000000000000000000363d1bc97415b2f12ea731df20d480d3c0d80b9e00000000000000000000000038b80e9c00d79ccd4138a9419a9b7b23c743a98000000000000000000000000039e87e235b96761955f902947a5dfe9829e2aa330000000000000000000000003be3a8613dc18554a73773a5bfb8e9819d360dc00000000000000000000000003cdfd2e8bc356054646cb2c91046c98be1a8ed610000000000000000000000004374e621ad62018465c093c5dc75e9ee2ec04c6000000000000000000000000049a9b46089bfb63d6bc17848fd9bd610ee9c2ddd00000000000000000000000053b4873f69b475e6b63a596bee0fcb23199fe6ad00000000000000000000000056e90d3c6fb0ff479e5009173a802a5c1f981b5b0000000000000000000000005dc241bbf370907c69e2a96c35395930f6a8044600000000000000000000000062dfa6eba6a34e55c454894dd9b3e688f88cb09b00000000000000000000000067aee39cfaf5915b12d319ba4a99f51a5d736fd300000000000000000000000068cfc765a2a11cc7b2bbc311f780df66e5ec5190000000000000000000000000690b632f40bf52e403f4b3754176516707b2489f0000000000000000000000006ddc0a73e0dbec5ce17a6688903d3da99cf1245a0000000000000000000000007067ba2316b4ffc12e30c5ea4395515760732eef00000000000000000000000074905be4bbf9f536d2e24280f832bae3fa2be97b00000000000000000000000078dd247912888108f82ce4d71616fa05ec3c4aec0000000000000000000000007cb834cc932494613606eb5b50fbe69ab306c64e0000000000000000000000007f3e044f469ca9670f8cbf40d63ef29f9be31aad0000000000000000000000007f6101bedfdfab0c6fd547356a6e34c79e26479f0000000000000000000000008a7aca357c2bebf89cf807b4421c5843575353130000000000000000000000008d3a67337c180d66448c314816036723047b38f80000000000000000000000008db98764ada29b55a23f7a8cb07be6f74f0d0e75000000000000000000000000923ed3d633bc2418ed0604e962a272b0860e553e00000000000000000000000098b489443d25efca77140be2e8ada9f138c046fe0000000000000000000000009c42506f772ec5d461e42c32ee7b4a6b3bfc85e9000000000000000000000000a05e21550eb86462388783047da318d2de20bbda000000000000000000000000a4d347a4481d9ffeb471f55b759a41b999c5f8c7000000000000000000000000a599561d950e3196b430284bd9536cbdbe9dc8f4000000000000000000000000a712b4b40f21867ccefcb4000db3bb31c68d9d26000000000000000000000000a765a629f11f538f6d67e3fdf799baed1506017d000000000000000000000000aa54ae484356ee694bb7b46efed7f729ae9d6e75000000000000000000000000aea9d2dff10212aec23ebb81101bb4af274754ff000000000000000000000000b32b84494df2b99cae50683a4273cce4a21429bf000000000000000000000000b3a9a9658ac09ec185c161786e3cbb802de4ccb5000000000000000000000000b4504517bde2cd7e4b0cbff48365aacb0e581078000000000000000000000000b46b274c6b14a1560f2c97331d017869fe69224e000000000000000000000000c0fd0d0e00648c4b271990ef5356c2c5189188d8000000000000000000000000c693b4ffb338579467a541b2bf267b1955870920000000000000000000000000c9cedcebb26261e019017225790512f9567c9ec4000000000000000000000000d2927d39cf110ec4d8542896c09f395e8fe8274e000000000000000000000000d61556f16cf39871d0417d9335246789ed20cb51000000000000000000000000d70ae7a0e7290969c10a5068ab4466b405240a9f000000000000000000000000d77fd38ecb4e231a4d7259efc7285ea6799ba597000000000000000000000000d80bb5a595ba14bac8b431875691ac6977ba21c3000000000000000000000000dd84ce1adcb3a4908db61a1dfa3353c3974c5a2b000000000000000000000000dfc0224447456dd344ecaf11915f9a777f8a1fcb000000000000000000000000e09558107ea072ce1ac1ee48c32de8e198a5d22c000000000000000000000000e170ed9d77792397271d564c7161351d69fe9300000000000000000000000000e4a5b241f97a328e36556e05d28a95c02a57214a000000000000000000000000e4c2c4df6dc5176f86b7fd9e71c3af26e97b2296000000000000000000000000e80cf98b54071542e803b5dfe42e608a52bd4692000000000000000000000000ebbff3c623cae2459988e85afec52d1d10a2af1a000000000000000000000000ef557e8419136f79e35edf4c12c8a3046b2403ae000000000000000000000000f123e9b47aa50265d01cb0b69b2b027ab8e5470e000000000000000000000000f30d69b69dc28fe62eaca325ee34b44df734d6b6'
  is: '0x000000000000000000000000000000000000000000000000007732ddcc68626f0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x0000000000000000000000000000000000005e55':
      code: '0x608060405234801561000f575f80fd5b5060043610610029575f3560e01c80638406d1711461002d575b5f80fd5b61004061003b3660046101ad565b610059565b6040805192835260208301919091520160405180910390f35b5f805f5b83811015610189575f80876001600160a01b03166397904e428888868181106100885761008861022c565b905060200201602081019061009d9190610240565b6040516001600160a01b0390911660248201526044016040516020818303038152906040529060e01b6020820180516001600160e01b0383818316178352505050506040516100ec9190610260565b5f60405180830381855afa9150503d805f8114610124576040519150601f19603f3d011682016040523d82523d5f602084013e610129565b606091505b509150915081801561013c575080516020145b156101665780806020019051810190610155919061028c565b61015f90866102b7565b9450610174565b83610170816102d0565b9450505b50508080610181906102d0565b91505061005d565b50935093915050565b80356001600160a01b03811681146101a8575f80fd5b919050565b5f805f604084860312156101bf575f80fd5b6101c884610192565b9250602084013567ffffffffffffffff808211156101e4575f80fd5b818601915086601f8301126101f7575f80fd5b813581811115610205575f80fd5b8760208260051b8501011115610219575f80fd5b6020830194508093505050509250925092565b634e487b7160e01b5f52603260045260245ffd5b5f60208284031215610250575f80fd5b61025982610192565b9392505050565b5f82515f5b8181101561027f5760208186018101518583015201610265565b505f920191825250919050565b5f6020828403121561029c575f80fd5b5051919050565b634e487b7160e01b5f52601160045260245ffd5b808201808211156102ca576102ca6102a3565b92915050565b5f600182016102e1576102e16102a3565b506001019056fea2646970667358221220b57257cfb500123b5debad7a94785f8580a86a33b6b39df22057f96c4bbf0bc364736f6c63430008140033'
  says: 'an override view contract sums getCollateralValue over the 72 listed borrowers: $0.03, 0 calls failing'
  for:
  - notes
- id: escrow-impl-fixed
  source: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
  file: src/Market.sol
  line: 37
  has: address public immutable escrowImplementation;
  says: the escrow code every borrower's escrow clones is fixed when the market is deployed
  for:
  - justification
  - notes
- id: escrow-impl
  call: '0xb686f195ecfb7cbdfc16d7d17cf12f500709c867'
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
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf/borrowOnBehalf accept only ecrecover == from (src/Market.sol:530,456), no 1271; signed test withdrawal passes at the block, borrow stops at the pause"
  claims: "10bdd13275f8359bb9fda774f30fd6f87855187e913ab39545565c2d9efe9099"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf/borrowOnBehalf check ecrecover == from only (no ERC-1271, no code check); market and escrow implementation not upgradeable; borrowing paused; escrow value $0 over the listed borrowers."
  claims: "c68d127ec45dcba0fd3766e2db86cfca536cacfedae559e55234bced2f67b52a"
related:
- market-b686f195-signed-shortcut-lost
---

## What happens

This market keeps each borrower's collateral in its own escrow. withdrawOnBehalf and borrowOnBehalf act for the named user when ecrecover returns that user, with no code check, so whoever computes a borrower's key takes the collateral, even after migration. Borrowing is paused; withdrawals are not.

## Evidence

- [withdrawOnBehalf](https://etherscan.io/address/0xb686f195ecfb7cbdfc16d7d17cf12f500709c867#code) accepts the call when ecrecover returns the named user, then pays that user's collateral from its escrow to the caller.
- [borrowOnBehalf](https://etherscan.io/address/0xb686f195ecfb7cbdfc16d7d17cf12f500709c867#code) books the debt to the named user and sends the market's DOLA to the caller.
- Borrowing is paused in [this market](https://etherscan.io/address/0xb686f195ecfb7cbdfc16d7d17cf12f500709c867), but a withdrawal signed by a test key still goes through at block 26,640,000.

## Reviewer notes

### Mechanism

withdrawOnBehalf (src/Market.sol, line 504) hashes an EIP-712 message over the caller, the user, the amount, the user's nonce and a deadline, recovers its signer with ecrecover (line 507) and requires it to be the user named in the call (line 530). withdrawInternal then checks the user's withdrawal limit (line 470) and that the user has no DBR deficit (line 471), and pays the amount from the user's escrow to the caller (line 473). borrowOnBehalf (line 430) runs the same check (line 456) and calls borrowInternal, which checks borrowPaused (line 398), the borrow controller and the user's credit limit, books the debt to the user and sends the market's DOLA to the caller (line 407). withdrawMaxOnBehalf (line 546) runs the same check and withdraws the user's whole withdrawal limit to the caller. No ERC-1271 path exists. A holder of a borrower's key withdraws the collateral the debt does not need, or borrows up to the credit limit and keeps the DOLA while the borrower keeps the debt.

### Checks

- eth_getCode at block 26,640,000: 15,387 bytes
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- Signed calls at the block: a withdrawal signed by a fresh test key for its own address goes through when that address's predicted escrow is given stub code; the same signature for another user reverts with INVALID_SIGNER; a signed borrow passes the signature and reverts with "Borrowing is paused".
- Live or closed: signed withdrawals are live (no pause guards them); signed borrows are closed while borrowPaused is set, which governance can clear through pauseBorrows(false).
- Governance is the timelock 0x926df14a23be491164dcf93f4c468a50ef659d5b with a delay of 172,800 seconds; the pause guardian 0xe3ed95e130ad9e15643f5a5f232a3dae980784cd can pause borrowing, governance alone unpauses. The market has no upgrade function.
- Holdings at the block: the market holds about 52 DOLA to lend and books 0 DOLA of debt; borrowers' PT-USDe-25SEP2025 collateral (0xbc6736d346a5ebc0debc997397912cd9b8fae10a) sits in their escrows, not at this address.

- Escrows: the 72 borrowers of this market's CreateEscrow events in an explorer's log index (a lead) hold less than $1 of their own collateral at the oracle's price (escrow-value); a borrower the list misses is not counted.
- The escrow implementation 0xc060…010f is immutable here and has no upgrade function, so nobody can change the check or move existing escrows.
- The governor behind the timelock counts ECDSA-signed votes, so the borrow pause rests on pre-quantum keys and is not counted on.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3208.
- 2026-12-17: re-rated MEDIUM to HIGH for #3240 (step 2): nobody can change the verification or route existing escrows, and borrowers' own collateral stays forgeable after they migrate. value.basis set to escrow.
