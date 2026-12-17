---
id: market-2fed508a-on-behalf-signature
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
  address: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  name: Market
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9#code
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
  code: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  is: contract
  bytes: 15387
  says: the market is a contract of 15,387 bytes at the block
  for:
  - notes
- id: withdraw-fn
  source: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  file: src/Market.sol
  line: 504
  has: function withdrawOnBehalf(address from, uint amount, uint deadline, uint8 v, bytes32 r, bytes32 s) public
    {
  says: withdrawOnBehalf takes a user, an amount and an ECDSA signature
  for:
  - what
  - evidence-1
- id: withdraw-recover
  source: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  file: src/Market.sol
  line: 507
  has: address recoveredAddress = ecrecover(
  says: withdrawOnBehalf recovers the signer with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-from
  source: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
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
  source: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  file: src/Market.sol
  line: 473
  has: escrow.pay(to, amount);
  says: withdrawInternal pays from the user's escrow to the given recipient
  for:
  - what
  - evidence-1
- id: borrow-fn
  source: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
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
  source: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  file: src/Market.sol
  line: 433
  has: address recoveredAddress = ecrecover(
  says: borrowOnBehalf recovers the signer with ecrecover
  for:
  - what
  - evidence-2
- id: dola-to-caller
  source: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  file: src/Market.sol
  line: 407
  has: dola.transfer(to, amount);
  says: borrowInternal sends the market's DOLA to the recipient
  for:
  - what
  - evidence-2
- id: no-1271
  bytecode: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
  - justification
- id: test-withdraw
  call: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  fn: withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '28'
  - '0xd5efd178f6bd85b148ff7e0c35f03bb2ffa18f35647678c56d4c9fd0e0c71a19'
  - '0x09719e806b3a194fcabed19f9419f973911e98ace07141d3ed450598cf32ed72'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: 0x
  override:
    '0x7d530ed03698648977cfc3314bd08df3308de984':
      code: '0x60206000f3'
    '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000007d530ed03698648977cfc3314bd08df3308de984'
  says: a withdrawal signed by a test key for its own address goes through, with a stub escrow for that address
  for:
  - what
  - evidence-3
  - notes
- id: test-withdraw-wrong
  call: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  fn: withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '28'
  - '0xd5efd178f6bd85b148ff7e0c35f03bb2ffa18f35647678c56d4c9fd0e0c71a19'
  - '0x09719e806b3a194fcabed19f9419f973911e98ace07141d3ed450598cf32ed72'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: INVALID_SIGNER
  override:
    '0x7d530ed03698648977cfc3314bd08df3308de984':
      code: '0x60206000f3'
    '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000007d530ed03698648977cfc3314bd08df3308de984'
  says: the same signature offered for another user is refused
  for:
  - what
  - notes
- id: test-borrow
  call: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  fn: borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '28'
  - '0xebf163d366ec1d78d479911867dcc12892eb05d2977a152afc0907a9f7397d5f'
  - '0x658ec1931043b18f9aff6f30c5fd717fd009c24c0db5f3f69625f6c6fa97bc0c'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: Borrowing is paused
  override:
    '0x7d530ed03698648977cfc3314bd08df3308de984':
      code: '0x60206000f3'
    '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000007d530ed03698648977cfc3314bd08df3308de984'
  says: a borrow signed by the test key passes the signature and stops at the pause
  for:
  - evidence-2
  - evidence-3
  - notes
- id: test-borrow-wrong
  call: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  fn: borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '28'
  - '0xebf163d366ec1d78d479911867dcc12892eb05d2977a152afc0907a9f7397d5f'
  - '0x658ec1931043b18f9aff6f30c5fd717fd009c24c0db5f3f69625f6c6fa97bc0c'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: INVALID_SIGNER
  override:
    '0x7d530ed03698648977cfc3314bd08df3308de984':
      code: '0x60206000f3'
    '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000007d530ed03698648977cfc3314bd08df3308de984'
  says: the same borrow signature offered for another user is refused
  for:
  - what
  - notes
- id: withdraw-max
  source: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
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
  call: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  fn: withdrawMaxOnBehalf(address,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '1800000000'
  - '27'
  - '0x3202717721577d5b0160d37a389d8e88e403b869293d91eff7f31598f7b458c7'
  - '0x552911e76c2e6bf1a9e4b384401328dea7c8ae7108787738e71f84994b18dbfc'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: 0x
  override:
    '0x7d530ed03698648977cfc3314bd08df3308de984':
      code: '0x60206000f3'
    '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000007d530ed03698648977cfc3314bd08df3308de984'
  says: a full withdrawal signed by the test key goes through with the stub escrow
  for:
  - notes
- id: limit-guard
  source: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  file: src/Market.sol
  line: 470
  has: require(limit >= amount, "Insufficient withdrawal limit");
  says: a withdrawal is capped by the user's withdrawal limit
  for:
  - notes
- id: deficit-guard
  source: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  file: src/Market.sol
  line: 471
  has: require(dbr.deficitOf(from) == 0
  says: a withdrawal needs the user to have no DBR deficit
  for:
  - notes
- id: pause-guard
  source: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  file: src/Market.sol
  line: 398
  has: require(!borrowPaused, "Borrowing is paused");
  says: borrowing stops while borrowPaused is set
  for:
  - notes
- id: paused
  call: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  fn: borrowPaused()(bool)
  is: 'true'
  says: borrowing is paused at the block
  for:
  - evidence-3
  - notes
- id: pause-who
  source: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  file: src/Market.sol
  line: 222
  has: require(msg.sender == pauseGuardian || msg.sender == gov
  says: the pause guardian or governance can pause borrowing
  for:
  - notes
  - action
- id: unpause-who
  source: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  file: src/Market.sol
  line: 224
  has: require(msg.sender == gov, "Only governance can unpause");
  says: governance alone unpauses borrowing
  for:
  - notes
- id: gov
  call: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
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
  call: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  fn: pauseGuardian()(address)
  is: '0xe3ed95e130ad9e15643f5a5f232a3dae980784cd'
  says: the pause guardian of the market
  for:
  - notes
- id: controller
  call: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  fn: borrowController()(address)
  is: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  says: the borrow controller the market asks
  for:
  - notes
- id: dola-held
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  is: '0'
  says: the DOLA the market holds for borrowers
  for:
  - notes
- id: total-debt
  call: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  fn: totalDebt()(uint256)
  is: '0'
  says: the debt booked in the market
  for:
  - notes
- id: collateral
  call: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  fn: collateral()(address)
  is: '0xff17dab22f1e61078aba2623c89ce6110e878b3c'
  says: the collateral token of the market
  for:
  - notes
- id: collateral-symbol
  call: '0xff17dab22f1e61078aba2623c89ce6110e878b3c'
  fn: symbol()(string)
  is: dola-save
  says: the collateral token's symbol
  for:
  - notes
- id: no-upgrade
  selector: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  fn: upgradeTo(address)
  absent: true
  says: the market has no upgrade function, so a fix is a new market
  for:
  - action
  - justification
- id: no-upgrade-call
  selector: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: nor an upgrade-and-call function
  for:
  - action
  - justification
- id: deposit-escrow
  source: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  file: src/Market.sol
  line: 288
  has: collateral.transferFrom(msg.sender, address(escrow), amount);
  says: a deposit goes into the escrow of the user it is made for, so each escrow holds that user's own collateral
  for:
  - notes
- id: value-fn
  source: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  file: src/Market.sol
  line: 323
  has: return collateralBalance * oracle.viewPrice(address(collateral), collateralFactorBps) / 1 ether;
  says: getCollateralValue prices a user's escrow balance at the market oracle's dollar price
  for:
  - notes
- id: escrow-value
  call: '0x0000000000000000000000000000000000005e55'
  data: '0x8406d1710000000000000000000000002fed508aac87c0e6f0b647fe83164a7aa6eb2fc9000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000230000000000000000000000000591926d5d3b9cc48ae6efb8db68025ddc3adfa50000000000000000000000000676ee140902cd4f932f0e9246c334361bfa3e9a00000000000000000000000013e1aece92499d223d9f7969675681f543cc2044000000000000000000000000154001a2f9f816389b2f6d9e07563ce0359d813d0000000000000000000000001597e4b7cf6d2877a1d690b6088668afdb0457630000000000000000000000001e0cabef79e70ddaca8859e9a33b306de1a368f9000000000000000000000000253f866fd89cda010b23576eae5208102b84d2c500000000000000000000000034a7a276ed77c6fe866c75bbc8d79127c4e14a0900000000000000000000000035b7abd2a34d366b2aeb28257bd84b4a0dc448c90000000000000000000000003f0ab812d09b0d38eaee9cb7e3e66d93ed0848800000000000000000000000004dc97041d9f37b3b89d793cbf9b8313f36266e150000000000000000000000005559adec841d20f21b698996115df83b7640043c00000000000000000000000057f845829140d9d9d8e357fa0d9f943483a12fc500000000000000000000000062dfa6eba6a34e55c454894dd9b3e688f88cb09b000000000000000000000000750e9a7b449904f47b793b805db469fa6e025e3300000000000000000000000080b30e5bf6963c06c77a5050101c88c9e4319758000000000000000000000000811e8f6d80f38a2f0f8b606cb743a950638f0ad40000000000000000000000008635d4620306df9100713f3fab452f32b5b4c28c0000000000000000000000008a0034647b61e4fbea645895963748121b92de4e000000000000000000000000a05e21550eb86462388783047da318d2de20bbda000000000000000000000000aea9d2dff10212aec23ebb81101bb4af274754ff000000000000000000000000b4504517bde2cd7e4b0cbff48365aacb0e581078000000000000000000000000bd3f87fccfc9952e2a8383bed13b1635ce0ec612000000000000000000000000be55e6b668d0478b0bc1953b93e8d80a0bd0e25c000000000000000000000000c53c92d2c3d3fa66b27f7cd9b43a46f2bda40fb3000000000000000000000000c9f247cb3dd238bfc3fa41336b6f6daed8733027000000000000000000000000ca686974913389d42f3c5f61010503daccdb487a000000000000000000000000d2bc4e7ecfa4ec39069623854cd114dcd8771b84000000000000000000000000d77fd38ecb4e231a4d7259efc7285ea6799ba597000000000000000000000000dfb1b34256eea2bfc7c807e36829fea8604706cf000000000000000000000000e170ed9d77792397271d564c7161351d69fe9300000000000000000000000000e1abbcb7776199fdda8c2c47d9cc3eb80917daf1000000000000000000000000e4a5b241f97a328e36556e05d28a95c02a57214a000000000000000000000000ed9376094ce37635827e0cfddc23bfbb6d788469000000000000000000000000ffb6b13897662214e778ee8386689281bb0089ce'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x0000000000000000000000000000000000005e55':
      code: '0x608060405234801561000f575f80fd5b5060043610610029575f3560e01c80638406d1711461002d575b5f80fd5b61004061003b3660046101ad565b610059565b6040805192835260208301919091520160405180910390f35b5f805f5b83811015610189575f80876001600160a01b03166397904e428888868181106100885761008861022c565b905060200201602081019061009d9190610240565b6040516001600160a01b0390911660248201526044016040516020818303038152906040529060e01b6020820180516001600160e01b0383818316178352505050506040516100ec9190610260565b5f60405180830381855afa9150503d805f8114610124576040519150601f19603f3d011682016040523d82523d5f602084013e610129565b606091505b509150915081801561013c575080516020145b156101665780806020019051810190610155919061028c565b61015f90866102b7565b9450610174565b83610170816102d0565b9450505b50508080610181906102d0565b91505061005d565b50935093915050565b80356001600160a01b03811681146101a8575f80fd5b919050565b5f805f604084860312156101bf575f80fd5b6101c884610192565b9250602084013567ffffffffffffffff808211156101e4575f80fd5b818601915086601f8301126101f7575f80fd5b813581811115610205575f80fd5b8760208260051b8501011115610219575f80fd5b6020830194508093505050509250925092565b634e487b7160e01b5f52603260045260245ffd5b5f60208284031215610250575f80fd5b61025982610192565b9392505050565b5f82515f5b8181101561027f5760208186018101518583015201610265565b505f920191825250919050565b5f6020828403121561029c575f80fd5b5051919050565b634e487b7160e01b5f52601160045260245ffd5b808201808211156102ca576102ca6102a3565b92915050565b5f600182016102e1576102e16102a3565b506001019056fea2646970667358221220b57257cfb500123b5debad7a94785f8580a86a33b6b39df22057f96c4bbf0bc364736f6c63430008140033'
  says: 'an override view contract sums getCollateralValue over the 35 listed borrowers: $0.00, 0 calls failing'
  for:
  - notes
- id: escrow-impl-fixed
  source: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  file: src/Market.sol
  line: 37
  has: address public immutable escrowImplementation;
  says: the escrow code every borrower's escrow clones is fixed when the market is deployed
  for:
  - justification
  - notes
- id: escrow-impl
  call: '0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9'
  fn: escrowImplementation()(address)
  is: '0x09b5e6defa2a177f600b060a377b7ed784d2986d'
  says: the escrow implementation of this market
  for:
  - justification
  - notes
- id: escrow-no-upgrade
  selector: '0x09b5e6defa2a177f600b060a377b7ed784d2986d'
  fn: upgradeTo(address)
  absent: true
  says: the escrow implementation has no upgrade function
  for:
  - justification
- id: escrow-no-upgrade-call
  selector: '0x09b5e6defa2a177f600b060a377b7ed784d2986d'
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
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf accepts the user's ecrecover only (src/Market.sol:530); test-withdraw passes, wrong-user reverts; borrowPaused true is stated; no 1271 or upgrade"
  claims: "d03648a3f982ad4ea0d57664dc6213c2f50097b253974bca4d0da75ecb30347e"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf/borrowOnBehalf check ecrecover == from only (no ERC-1271, no code check); market and escrow implementation not upgradeable; borrowing paused; escrow value $0 over the listed borrowers."
  claims: "146f8b4231bb05bf1b0ec499861cf5d8c3b011b33cdf8d508a4cb3136989d670"
related: []
---

## What happens

This market keeps each borrower's collateral in its own escrow. withdrawOnBehalf and borrowOnBehalf act for the named user when ecrecover returns that user, with no code check, so whoever computes a borrower's key takes the collateral, even after migration. Borrowing is paused; withdrawals are not.

## Evidence

- [withdrawOnBehalf](https://etherscan.io/address/0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9#code) accepts the call when ecrecover returns the named user, then pays that user's collateral from its escrow to the caller.
- [borrowOnBehalf](https://etherscan.io/address/0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9#code) books the debt to the named user and sends the market's DOLA to the caller.
- Borrowing is paused in [this market](https://etherscan.io/address/0x2fed508aac87c0e6f0b647fe83164a7aa6eb2fc9), but a withdrawal signed by a test key still goes through at block 26,640,000.

## Reviewer notes

### Mechanism

withdrawOnBehalf (src/Market.sol, line 504) hashes an EIP-712 message over the caller, the user, the amount, the user's nonce and a deadline, recovers its signer with ecrecover (line 507) and requires it to be the user named in the call (line 530). withdrawInternal then checks the user's withdrawal limit (line 470) and that the user has no DBR deficit (line 471), and pays the amount from the user's escrow to the caller (line 473). borrowOnBehalf (line 430) runs the same check (line 456) and calls borrowInternal, which checks borrowPaused (line 398), the borrow controller and the user's credit limit, books the debt to the user and sends the market's DOLA to the caller (line 407). withdrawMaxOnBehalf (line 546) runs the same check and withdraws the user's whole withdrawal limit to the caller. No ERC-1271 path exists. A holder of a borrower's key withdraws the collateral the debt does not need, or borrows up to the credit limit and keeps the DOLA while the borrower keeps the debt.

### Checks

- eth_getCode at block 26,640,000: 15,387 bytes
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- Signed calls at the block: a withdrawal signed by a fresh test key for its own address goes through when that address's predicted escrow is given stub code; the same signature for another user reverts with INVALID_SIGNER; a signed borrow passes the signature and reverts with "Borrowing is paused".
- Live or closed: signed withdrawals are live (no pause guards them); signed borrows are closed while borrowPaused is set, which governance can clear through pauseBorrows(false).
- Governance is the timelock 0x926df14a23be491164dcf93f4c468a50ef659d5b with a delay of 172,800 seconds; the pause guardian 0xe3ed95e130ad9e15643f5a5f232a3dae980784cd can pause borrowing, governance alone unpauses. The market has no upgrade function.
- Holdings at the block: the market holds 0 DOLA to lend and books 0 DOLA of debt; borrowers' dola-save collateral (0xff17dab22f1e61078aba2623c89ce6110e878b3c) sits in their escrows, not at this address.

- Escrows: the 35 borrowers of this market's CreateEscrow events in an explorer's log index (a lead) hold less than $1 of their own collateral at the oracle's price (escrow-value); a borrower the list misses is not counted.
- The escrow implementation 0x09b5…986d is immutable here and has no upgrade function, so nobody can change the check or move existing escrows.
- The governor behind the timelock counts ECDSA-signed votes, so the borrow pause rests on pre-quantum keys and is not counted on.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3208.
- 2026-12-17: re-rated MEDIUM to HIGH for #3240 (step 2): nobody can change the verification or route existing escrows, and borrowers' own collateral stays forgeable after they migrate. value.basis set to escrow.
