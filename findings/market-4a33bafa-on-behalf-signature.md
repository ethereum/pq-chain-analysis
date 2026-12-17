---
id: market-4a33bafa-on-behalf-signature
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
  address: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  name: Market
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x4a33bafa8a31e4ec9649f65646022cad1957808b#code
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
  code: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  is: contract
  bytes: 15387
  says: the market is a contract of 15,387 bytes at the block
  for:
  - notes
- id: withdraw-fn
  source: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  file: src/Market.sol
  line: 504
  has: function withdrawOnBehalf(address from, uint amount, uint deadline, uint8 v, bytes32 r, bytes32 s) public
    {
  says: withdrawOnBehalf takes a user, an amount and an ECDSA signature
  for:
  - what
  - evidence-1
- id: withdraw-recover
  source: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  file: src/Market.sol
  line: 507
  has: address recoveredAddress = ecrecover(
  says: withdrawOnBehalf recovers the signer with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-from
  source: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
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
  source: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  file: src/Market.sol
  line: 473
  has: escrow.pay(to, amount);
  says: withdrawInternal pays from the user's escrow to the given recipient
  for:
  - what
  - evidence-1
- id: borrow-fn
  source: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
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
  source: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  file: src/Market.sol
  line: 433
  has: address recoveredAddress = ecrecover(
  says: borrowOnBehalf recovers the signer with ecrecover
  for:
  - what
  - evidence-2
- id: dola-to-caller
  source: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  file: src/Market.sol
  line: 407
  has: dola.transfer(to, amount);
  says: borrowInternal sends the market's DOLA to the recipient
  for:
  - what
  - evidence-2
- id: no-1271
  bytecode: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
  - justification
- id: test-withdraw
  call: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  fn: withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '28'
  - '0x9efbfc4e32cfaf17091b94d4b18fe16456a539d7e9e03f263a5712b8735afab3'
  - '0x14859a9ebc754c0c5f722e22953d928603c728f5b2c4472c5a8d0f83c0df6366'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: 0x
  override:
    '0x6c63aa61afd22879c7ce6e9aaf9d46ff87c1c005':
      code: '0x60206000f3'
    '0x4a33bafa8a31e4ec9649f65646022cad1957808b':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000006c63aa61afd22879c7ce6e9aaf9d46ff87c1c005'
  says: a withdrawal signed by a test key for its own address goes through, with a stub escrow for that address
  for:
  - what
  - evidence-3
  - notes
- id: test-withdraw-wrong
  call: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  fn: withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '28'
  - '0x9efbfc4e32cfaf17091b94d4b18fe16456a539d7e9e03f263a5712b8735afab3'
  - '0x14859a9ebc754c0c5f722e22953d928603c728f5b2c4472c5a8d0f83c0df6366'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: INVALID_SIGNER
  override:
    '0x6c63aa61afd22879c7ce6e9aaf9d46ff87c1c005':
      code: '0x60206000f3'
    '0x4a33bafa8a31e4ec9649f65646022cad1957808b':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000006c63aa61afd22879c7ce6e9aaf9d46ff87c1c005'
  says: the same signature offered for another user is refused
  for:
  - what
  - notes
- id: test-borrow
  call: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  fn: borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '3000000000000000000000'
  - '1800000000'
  - '27'
  - '0x69e134b4af24a18af67534d1c1db1628d7eb63b0af178c8c51b0d2af81aedad5'
  - '0x694bb47238f0e213051bf5605d2b1d0df72f9ee226ed1c2b01c99c489e655e0d'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: Exceeded credit limit
  override:
    '0x6c63aa61afd22879c7ce6e9aaf9d46ff87c1c005':
      code: '0x60206000f3'
    '0x4a33bafa8a31e4ec9649f65646022cad1957808b':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000006c63aa61afd22879c7ce6e9aaf9d46ff87c1c005'
  says: a borrow signed by the test key passes the signature and the borrow controller and stops at its empty credit
  for:
  - evidence-2
  - evidence-3
  - notes
- id: test-borrow-wrong
  call: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  fn: borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '3000000000000000000000'
  - '1800000000'
  - '27'
  - '0x69e134b4af24a18af67534d1c1db1628d7eb63b0af178c8c51b0d2af81aedad5'
  - '0x694bb47238f0e213051bf5605d2b1d0df72f9ee226ed1c2b01c99c489e655e0d'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: INVALID_SIGNER
  override:
    '0x6c63aa61afd22879c7ce6e9aaf9d46ff87c1c005':
      code: '0x60206000f3'
    '0x4a33bafa8a31e4ec9649f65646022cad1957808b':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000006c63aa61afd22879c7ce6e9aaf9d46ff87c1c005'
  says: the same borrow signature offered for another user is refused
  for:
  - what
  - notes
- id: withdraw-max
  source: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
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
  call: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  fn: withdrawMaxOnBehalf(address,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '1800000000'
  - '27'
  - '0x6b805d98fe1c1f845504b25a60b0d2060de07e7bd4e3620295b02cf270be64f1'
  - '0x42315c6ff6ae426aa4fda702abeae5ae8c958589f0e1a41f7a1ae54f5f457a75'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: 0x
  override:
    '0x6c63aa61afd22879c7ce6e9aaf9d46ff87c1c005':
      code: '0x60206000f3'
    '0x4a33bafa8a31e4ec9649f65646022cad1957808b':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000006c63aa61afd22879c7ce6e9aaf9d46ff87c1c005'
  says: a full withdrawal signed by the test key goes through with the stub escrow
  for:
  - notes
- id: limit-guard
  source: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  file: src/Market.sol
  line: 470
  has: require(limit >= amount, "Insufficient withdrawal limit");
  says: a withdrawal is capped by the user's withdrawal limit
  for:
  - notes
- id: deficit-guard
  source: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  file: src/Market.sol
  line: 471
  has: require(dbr.deficitOf(from) == 0
  says: a withdrawal needs the user to have no DBR deficit
  for:
  - notes
- id: pause-guard
  source: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  file: src/Market.sol
  line: 398
  has: require(!borrowPaused, "Borrowing is paused");
  says: borrowing stops while borrowPaused is set
  for:
  - notes
- id: paused
  call: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  fn: borrowPaused()(bool)
  is: 'false'
  says: borrowing is open at the block
  for:
  - evidence-3
  - notes
- id: pause-who
  source: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  file: src/Market.sol
  line: 222
  has: require(msg.sender == pauseGuardian || msg.sender == gov
  says: the pause guardian or governance can pause borrowing
  for:
  - notes
  - action
- id: unpause-who
  source: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  file: src/Market.sol
  line: 224
  has: require(msg.sender == gov, "Only governance can unpause");
  says: governance alone unpauses borrowing
  for:
  - notes
- id: gov
  call: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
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
  call: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  fn: pauseGuardian()(address)
  is: '0xe3ed95e130ad9e15643f5a5f232a3dae980784cd'
  says: the pause guardian of the market
  for:
  - notes
- id: controller
  call: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  fn: borrowController()(address)
  is: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  says: the borrow controller the market asks
  for:
  - notes
- id: daily-limit
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: availableBorrowLimit(address)(uint256)
  args:
  - '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  is: '2000000000000000000000000'
  says: what the market may still lend today
  for:
  - notes
- id: min-debt
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: minDebts(address)(uint256)
  args:
  - '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  is: '3000000000000000000000'
  says: the smallest debt the controller allows
  for:
  - notes
- id: dola-held
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  is: '4090000000000000000000000'
  says: the DOLA the market holds for borrowers
  for:
  - notes
- id: total-debt
  call: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  fn: totalDebt()(uint256)
  is: '0'
  says: the debt booked in the market
  for:
  - notes
- id: collateral
  call: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  fn: collateral()(address)
  is: '0x342d24f2a3233f7ac8a7347fa239187bfd186066'
  says: the collateral token of the market
  for:
  - notes
- id: collateral-symbol
  call: '0x342d24f2a3233f7ac8a7347fa239187bfd186066'
  fn: symbol()(string)
  is: yvCurve-DOLA-sUSDS-f
  says: the collateral token's symbol
  for:
  - notes
- id: no-upgrade
  selector: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  fn: upgradeTo(address)
  absent: true
  says: the market has no upgrade function, so a fix is a new market
  for:
  - action
  - justification
- id: no-upgrade-call
  selector: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: nor an upgrade-and-call function
  for:
  - action
  - justification
- id: deposit-escrow
  source: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  file: src/Market.sol
  line: 288
  has: collateral.transferFrom(msg.sender, address(escrow), amount);
  says: a deposit goes into the escrow of the user it is made for, so each escrow holds that user's own collateral
  for:
  - notes
- id: value-fn
  source: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  file: src/Market.sol
  line: 323
  has: return collateralBalance * oracle.viewPrice(address(collateral), collateralFactorBps) / 1 ether;
  says: getCollateralValue prices a user's escrow balance at the market oracle's dollar price
  for:
  - notes
- id: escrow-value
  call: '0x0000000000000000000000000000000000005e55'
  data: '0x8406d1710000000000000000000000004a33bafa8a31e4ec9649f65646022cad1957808b000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000447d8b00a82e973149c8414d1830e272b2c782f0000000000000000000000000591926d5d3b9cc48ae6efb8db68025ddc3adfa500000000000000000000000024a1a76f8d573c9460a497a1103eb43fe59aa46d00000000000000000000000029d697abcb19acbba1f654783b0bc9b95fa4f1ae00000000000000000000000035b7abd2a34d366b2aeb28257bd84b4a0dc448c90000000000000000000000003be3a8613dc18554a73773a5bfb8e9819d360dc00000000000000000000000003f0ab812d09b0d38eaee9cb7e3e66d93ed08488000000000000000000000000044c929a028f74ffda0225207164a51a6d49a37ff0000000000000000000000004cc47062a8c94550489fedebd7229a59a1b92ae000000000000000000000000053b4873f69b475e6b63a596bee0fcb23199fe6ad000000000000000000000000555e771d9bb5aaeff95658d91455aadd5eb303c60000000000000000000000005baac7ccda079839c9524b90df81720834fc039f00000000000000000000000075c108df63381e5b2fae62d610d79a8915911aa800000000000000000000000080c67fe70d7d6cc488782439fad381d8646640c4000000000000000000000000923ed3d633bc2418ed0604e962a272b0860e553e0000000000000000000000009c0d1f4a029c46265831d120dee9cdc72f0ab3c30000000000000000000000009d269caf80970c7e854c99db8b0c20868825546b000000000000000000000000a05e21550eb86462388783047da318d2de20bbda000000000000000000000000a53a13a80d72a855481de5211e7654fabdfe3526000000000000000000000000a76532c17f4cdef7db3e554e0338a68b7952cb63000000000000000000000000a765a629f11f538f6d67e3fdf799baed1506017d000000000000000000000000b4fb31e7b1471a8e52dd1e962a281a732ead59c1000000000000000000000000beb69e7ac7f59bdb79b89fc94ed862c6b39f3c00000000000000000000000000c53c92d2c3d3fa66b27f7cd9b43a46f2bda40fb3000000000000000000000000d2bc4e7ecfa4ec39069623854cd114dcd8771b84000000000000000000000000dd84ce1adcb3a4908db61a1dfa3353c3974c5a2b000000000000000000000000dfb10a6f806646faf4589a09dfbbc61c9c62d7f7000000000000000000000000e170ed9d77792397271d564c7161351d69fe9300000000000000000000000000e1abbcb7776199fdda8c2c47d9cc3eb80917daf1000000000000000000000000e32a8cf93af8661ec4708ef627b255801184ad2f000000000000000000000000e58c06c3372687039140ceb64cb05f78d71fa133000000000000000000000000e9964fd89a66b3748adccf6ac3d65b50e67f7c38'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x0000000000000000000000000000000000005e55':
      code: '0x608060405234801561000f575f80fd5b5060043610610029575f3560e01c80638406d1711461002d575b5f80fd5b61004061003b3660046101ad565b610059565b6040805192835260208301919091520160405180910390f35b5f805f5b83811015610189575f80876001600160a01b03166397904e428888868181106100885761008861022c565b905060200201602081019061009d9190610240565b6040516001600160a01b0390911660248201526044016040516020818303038152906040529060e01b6020820180516001600160e01b0383818316178352505050506040516100ec9190610260565b5f60405180830381855afa9150503d805f8114610124576040519150601f19603f3d011682016040523d82523d5f602084013e610129565b606091505b509150915081801561013c575080516020145b156101665780806020019051810190610155919061028c565b61015f90866102b7565b9450610174565b83610170816102d0565b9450505b50508080610181906102d0565b91505061005d565b50935093915050565b80356001600160a01b03811681146101a8575f80fd5b919050565b5f805f604084860312156101bf575f80fd5b6101c884610192565b9250602084013567ffffffffffffffff808211156101e4575f80fd5b818601915086601f8301126101f7575f80fd5b813581811115610205575f80fd5b8760208260051b8501011115610219575f80fd5b6020830194508093505050509250925092565b634e487b7160e01b5f52603260045260245ffd5b5f60208284031215610250575f80fd5b61025982610192565b9392505050565b5f82515f5b8181101561027f5760208186018101518583015201610265565b505f920191825250919050565b5f6020828403121561029c575f80fd5b5051919050565b634e487b7160e01b5f52601160045260245ffd5b808201808211156102ca576102ca6102a3565b92915050565b5f600182016102e1576102e16102a3565b506001019056fea2646970667358221220b57257cfb500123b5debad7a94785f8580a86a33b6b39df22057f96c4bbf0bc364736f6c63430008140033'
  says: 'an override view contract sums getCollateralValue over the 32 listed borrowers: $0.00, 0 calls failing'
  for:
  - notes
- id: escrow-impl-fixed
  source: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
  file: src/Market.sol
  line: 37
  has: address public immutable escrowImplementation;
  says: the escrow code every borrower's escrow clones is fixed when the market is deployed
  for:
  - justification
  - notes
- id: escrow-impl
  call: '0x4a33bafa8a31e4ec9649f65646022cad1957808b'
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
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf/borrowOnBehalf accept only ecrecover == from (src/Market.sol:507,530,433,456), 1626ba7e absent, signed test calls pass; market and escrow impl have no upgrade path"
  claims: "93445b6b8341f126372c0494dd1d8ba03f2849bc49043bfd5d911e76ec1bc6c9"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf/borrowOnBehalf check ecrecover == from only (no ERC-1271, no code check); market and escrow implementation not upgradeable; borrowing open; escrow value $0 over the listed borrowers."
  claims: "e945d2ab2a02f357b46f298325279c444b7b3a360322afa7b5d48ef44df64d9b"
related: []
---

## What happens

This market keeps each borrower's collateral in its own escrow. withdrawOnBehalf and borrowOnBehalf act for the named user when ecrecover returns that user, with no code check, so whoever computes a borrower's key takes the collateral, even after migration.

## Evidence

- [withdrawOnBehalf](https://etherscan.io/address/0x4a33bafa8a31e4ec9649f65646022cad1957808b#code) accepts the call when ecrecover returns the named user, then pays that user's collateral from its escrow to the caller.
- [borrowOnBehalf](https://etherscan.io/address/0x4a33bafa8a31e4ec9649f65646022cad1957808b#code) books the debt to the named user and sends the market's DOLA to the caller.
- Borrowing is open in [this market](https://etherscan.io/address/0x4a33bafa8a31e4ec9649f65646022cad1957808b), and a withdrawal signed by a test key goes through at block 26,640,000.

## Reviewer notes

### Mechanism

withdrawOnBehalf (src/Market.sol, line 504) hashes an EIP-712 message over the caller, the user, the amount, the user's nonce and a deadline, recovers its signer with ecrecover (line 507) and requires it to be the user named in the call (line 530). withdrawInternal then checks the user's withdrawal limit (line 470) and that the user has no DBR deficit (line 471), and pays the amount from the user's escrow to the caller (line 473). borrowOnBehalf (line 430) runs the same check (line 456) and calls borrowInternal, which checks borrowPaused (line 398), the borrow controller and the user's credit limit, books the debt to the user and sends the market's DOLA to the caller (line 407). withdrawMaxOnBehalf (line 546) runs the same check and withdraws the user's whole withdrawal limit to the caller. No ERC-1271 path exists. A holder of a borrower's key withdraws the collateral the debt does not need, or borrows up to the credit limit and keeps the DOLA while the borrower keeps the debt.

### Checks

- eth_getCode at block 26,640,000: 15,387 bytes
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- Signed calls at the block: a withdrawal signed by a fresh test key for its own address goes through when that address's predicted escrow is given stub code; the same signature for another user reverts with INVALID_SIGNER; a signed borrow passes the signature and reverts with "Exceeded credit limit".
- Live: signed withdrawals and signed borrows are both open at the block; the controller allows 2,000,000 DOLA more today with a minimum debt of 3,000 DOLA.
- Governance is the timelock 0x926df14a23be491164dcf93f4c468a50ef659d5b with a delay of 172,800 seconds; the pause guardian 0xe3ed95e130ad9e15643f5a5f232a3dae980784cd can pause borrowing, governance alone unpauses. The market has no upgrade function.
- Holdings at the block: the market holds 4,090,000 DOLA to lend and books 0 DOLA of debt; borrowers' yvCurve-DOLA-sUSDS-f collateral (0x342d24f2a3233f7ac8a7347fa239187bfd186066) sits in their escrows, not at this address.

- Escrows: the 32 borrowers of this market's CreateEscrow events in an explorer's log index (a lead) hold less than $1 of their own collateral at the oracle's price (escrow-value); a borrower the list misses is not counted.
- The escrow implementation 0xc060…010f is immutable here and has no upgrade function, so nobody can change the check or move existing escrows.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3208.
- 2026-12-17: re-rated MEDIUM to HIGH for #3240 (step 2): nobody can change the verification or route existing escrows, and borrowers' own collateral stays forgeable after they migrate. value.basis set to escrow.
