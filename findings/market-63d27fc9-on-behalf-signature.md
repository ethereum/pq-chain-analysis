---
id: market-63d27fc9-on-behalf-signature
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
  address: '0x63d27fc9d463ed727676367d3f818999962737e8'
  name: Market
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x63d27fc9d463ed727676367d3f818999962737e8#code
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
  code: '0x63d27fc9d463ed727676367d3f818999962737e8'
  is: contract
  bytes: 15387
  says: the market is a contract of 15,387 bytes at the block
  for:
  - notes
- id: withdraw-fn
  source: '0x63d27fc9d463ed727676367d3f818999962737e8'
  file: src/Market.sol
  line: 504
  has: function withdrawOnBehalf(address from, uint amount, uint deadline, uint8 v, bytes32 r, bytes32 s) public
    {
  says: withdrawOnBehalf takes a user, an amount and an ECDSA signature
  for:
  - what
  - evidence-1
- id: withdraw-recover
  source: '0x63d27fc9d463ed727676367d3f818999962737e8'
  file: src/Market.sol
  line: 507
  has: address recoveredAddress = ecrecover(
  says: withdrawOnBehalf recovers the signer with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-from
  source: '0x63d27fc9d463ed727676367d3f818999962737e8'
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
  source: '0x63d27fc9d463ed727676367d3f818999962737e8'
  file: src/Market.sol
  line: 473
  has: escrow.pay(to, amount);
  says: withdrawInternal pays from the user's escrow to the given recipient
  for:
  - what
  - evidence-1
- id: borrow-fn
  source: '0x63d27fc9d463ed727676367d3f818999962737e8'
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
  source: '0x63d27fc9d463ed727676367d3f818999962737e8'
  file: src/Market.sol
  line: 433
  has: address recoveredAddress = ecrecover(
  says: borrowOnBehalf recovers the signer with ecrecover
  for:
  - what
  - evidence-2
- id: dola-to-caller
  source: '0x63d27fc9d463ed727676367d3f818999962737e8'
  file: src/Market.sol
  line: 407
  has: dola.transfer(to, amount);
  says: borrowInternal sends the market's DOLA to the recipient
  for:
  - what
  - evidence-2
- id: no-1271
  bytecode: '0x63d27fc9d463ed727676367d3f818999962737e8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
  - justification
- id: test-withdraw
  call: '0x63d27fc9d463ed727676367d3f818999962737e8'
  fn: withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '28'
  - '0xad83dd14d765f85265c46221b5390832ac0ca2f5e417257efcf6a75a6ebe7fd7'
  - '0x5cf0498d55d706c54620af91af2f8d557114856e6e5bd97dae77d72357d0bee8'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: 0x
  override:
    '0x1e9ccb112e14b167cba72991bf374f583b5a6c8e':
      code: '0x60206000f3'
    '0x63d27fc9d463ed727676367d3f818999962737e8':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000001e9ccb112e14b167cba72991bf374f583b5a6c8e'
  says: a withdrawal signed by a test key for its own address goes through, with a stub escrow for that address
  for:
  - what
  - evidence-3
  - notes
- id: test-withdraw-wrong
  call: '0x63d27fc9d463ed727676367d3f818999962737e8'
  fn: withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '28'
  - '0xad83dd14d765f85265c46221b5390832ac0ca2f5e417257efcf6a75a6ebe7fd7'
  - '0x5cf0498d55d706c54620af91af2f8d557114856e6e5bd97dae77d72357d0bee8'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: INVALID_SIGNER
  override:
    '0x1e9ccb112e14b167cba72991bf374f583b5a6c8e':
      code: '0x60206000f3'
    '0x63d27fc9d463ed727676367d3f818999962737e8':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000001e9ccb112e14b167cba72991bf374f583b5a6c8e'
  says: the same signature offered for another user is refused
  for:
  - what
  - notes
- id: test-borrow
  call: '0x63d27fc9d463ed727676367d3f818999962737e8'
  fn: borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '28'
  - '0x83a71fbfa40a0471103a4a4dbe96f5407c91b3e728d8f63cf96b89ce0f258261'
  - '0x76c6d3a7fe9c39e837fc8ab643369f89ca0225322f9c37db3ee328c556ffd534'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: Borrowing is paused
  override:
    '0x1e9ccb112e14b167cba72991bf374f583b5a6c8e':
      code: '0x60206000f3'
    '0x63d27fc9d463ed727676367d3f818999962737e8':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000001e9ccb112e14b167cba72991bf374f583b5a6c8e'
  says: a borrow signed by the test key passes the signature and stops at the pause
  for:
  - evidence-2
  - evidence-3
  - notes
- id: test-borrow-wrong
  call: '0x63d27fc9d463ed727676367d3f818999962737e8'
  fn: borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '28'
  - '0x83a71fbfa40a0471103a4a4dbe96f5407c91b3e728d8f63cf96b89ce0f258261'
  - '0x76c6d3a7fe9c39e837fc8ab643369f89ca0225322f9c37db3ee328c556ffd534'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: INVALID_SIGNER
  override:
    '0x1e9ccb112e14b167cba72991bf374f583b5a6c8e':
      code: '0x60206000f3'
    '0x63d27fc9d463ed727676367d3f818999962737e8':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000001e9ccb112e14b167cba72991bf374f583b5a6c8e'
  says: the same borrow signature offered for another user is refused
  for:
  - what
  - notes
- id: withdraw-max
  source: '0x63d27fc9d463ed727676367d3f818999962737e8'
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
  call: '0x63d27fc9d463ed727676367d3f818999962737e8'
  fn: withdrawMaxOnBehalf(address,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '1800000000'
  - '27'
  - '0x65fc8858a27b0601eecab380ab6820abd46a457f6f97dcbed18a4d59e0ba1359'
  - '0x0bec7be0d67a838ca7c95f0984edfd5e887473763cdd2d821d3ef7541b343f5f'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: 0x
  override:
    '0x1e9ccb112e14b167cba72991bf374f583b5a6c8e':
      code: '0x60206000f3'
    '0x63d27fc9d463ed727676367d3f818999962737e8':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000001e9ccb112e14b167cba72991bf374f583b5a6c8e'
  says: a full withdrawal signed by the test key goes through with the stub escrow
  for:
  - notes
- id: limit-guard
  source: '0x63d27fc9d463ed727676367d3f818999962737e8'
  file: src/Market.sol
  line: 470
  has: require(limit >= amount, "Insufficient withdrawal limit");
  says: a withdrawal is capped by the user's withdrawal limit
  for:
  - notes
- id: deficit-guard
  source: '0x63d27fc9d463ed727676367d3f818999962737e8'
  file: src/Market.sol
  line: 471
  has: require(dbr.deficitOf(from) == 0
  says: a withdrawal needs the user to have no DBR deficit
  for:
  - notes
- id: pause-guard
  source: '0x63d27fc9d463ed727676367d3f818999962737e8'
  file: src/Market.sol
  line: 398
  has: require(!borrowPaused, "Borrowing is paused");
  says: borrowing stops while borrowPaused is set
  for:
  - notes
- id: paused
  call: '0x63d27fc9d463ed727676367d3f818999962737e8'
  fn: borrowPaused()(bool)
  is: 'true'
  says: borrowing is paused at the block
  for:
  - evidence-3
  - notes
- id: pause-who
  source: '0x63d27fc9d463ed727676367d3f818999962737e8'
  file: src/Market.sol
  line: 222
  has: require(msg.sender == pauseGuardian || msg.sender == gov
  says: the pause guardian or governance can pause borrowing
  for:
  - notes
  - action
- id: unpause-who
  source: '0x63d27fc9d463ed727676367d3f818999962737e8'
  file: src/Market.sol
  line: 224
  has: require(msg.sender == gov, "Only governance can unpause");
  says: governance alone unpauses borrowing
  for:
  - notes
- id: gov
  call: '0x63d27fc9d463ed727676367d3f818999962737e8'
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
  call: '0x63d27fc9d463ed727676367d3f818999962737e8'
  fn: pauseGuardian()(address)
  is: '0xe3ed95e130ad9e15643f5a5f232a3dae980784cd'
  says: the pause guardian of the market
  for:
  - notes
- id: controller
  call: '0x63d27fc9d463ed727676367d3f818999962737e8'
  fn: borrowController()(address)
  is: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  says: the borrow controller the market asks
  for:
  - notes
- id: dola-held
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x63d27fc9d463ed727676367d3f818999962737e8'
  is: '0'
  says: the DOLA the market holds for borrowers
  for:
  - notes
- id: total-debt
  call: '0x63d27fc9d463ed727676367d3f818999962737e8'
  fn: totalDebt()(uint256)
  is: '0'
  says: the debt booked in the market
  for:
  - notes
- id: collateral
  call: '0x63d27fc9d463ed727676367d3f818999962737e8'
  fn: collateral()(address)
  is: '0x76a962ba6770068bcf454d34dde17175611e6637'
  says: the collateral token of the market
  for:
  - notes
- id: collateral-symbol
  call: '0x76a962ba6770068bcf454d34dde17175611e6637'
  fn: symbol()(string)
  is: savedola
  says: the collateral token's symbol
  for:
  - notes
- id: no-upgrade
  selector: '0x63d27fc9d463ed727676367d3f818999962737e8'
  fn: upgradeTo(address)
  absent: true
  says: the market has no upgrade function, so a fix is a new market
  for:
  - action
  - justification
- id: no-upgrade-call
  selector: '0x63d27fc9d463ed727676367d3f818999962737e8'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: nor an upgrade-and-call function
  for:
  - action
  - justification
- id: deposit-escrow
  source: '0x63d27fc9d463ed727676367d3f818999962737e8'
  file: src/Market.sol
  line: 288
  has: collateral.transferFrom(msg.sender, address(escrow), amount);
  says: a deposit goes into the escrow of the user it is made for, so each escrow holds that user's own collateral
  for:
  - notes
- id: value-fn
  source: '0x63d27fc9d463ed727676367d3f818999962737e8'
  file: src/Market.sol
  line: 323
  has: return collateralBalance * oracle.viewPrice(address(collateral), collateralFactorBps) / 1 ether;
  says: getCollateralValue prices a user's escrow balance at the market oracle's dollar price
  for:
  - notes
- id: escrow-value
  call: '0x0000000000000000000000000000000000005e55'
  data: '0x8406d17100000000000000000000000063d27fc9d463ed727676367d3f818999962737e80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000005aa96d02adf3ad61b29cb3dbc858b3487846a6500000000000000000000000006232028c253da3404cce43a4789dc802a62c84600000000000000000000000007d087d83da151b11c9e286338a91300f93d8424000000000000000000000000154001a2f9f816389b2f6d9e07563ce0359d813d0000000000000000000000001597e4b7cf6d2877a1d690b6088668afdb045763000000000000000000000000178a2718884fd5d219f9bcbee77a9a20bb626a970000000000000000000000001e0cabef79e70ddaca8859e9a33b306de1a368f90000000000000000000000002325a007a02aaca20f07afe0c313211e6061efa200000000000000000000000034a7a276ed77c6fe866c75bbc8d79127c4e14a09000000000000000000000000372c50019fb522a96b24437dc8d981613c5e15ea0000000000000000000000003be3a8613dc18554a73773a5bfb8e9819d360dc0000000000000000000000000437b2356344a1d41ceb8c7dc68a087a01c1f4ae900000000000000000000000047ec6b8b279648dc24033991858d82e32316e22a00000000000000000000000057f845829140d9d9d8e357fa0d9f943483a12fc5000000000000000000000000582a2f8d6190a2d1fccf19e9da83ccd9893fbfd000000000000000000000000062dfa6eba6a34e55c454894dd9b3e688f88cb09b00000000000000000000000068c6cf7a28d3d1152d1a7e0ebad23dea3bc3d70c00000000000000000000000075c108df63381e5b2fae62d610d79a8915911aa800000000000000000000000080b30e5bf6963c06c77a5050101c88c9e4319758000000000000000000000000811e8f6d80f38a2f0f8b606cb743a950638f0ad40000000000000000000000009b422e571eb2cb9837efdc4f9087194d65fb070a000000000000000000000000a05e21550eb86462388783047da318d2de20bbda000000000000000000000000b4504517bde2cd7e4b0cbff48365aacb0e581078000000000000000000000000b6af7c04f67b5eb61f0dc7ac4a760888ec3e3887000000000000000000000000b82be987cf6f25d0f040ca4567e3dacb4b92aa91000000000000000000000000beb69e7ac7f59bdb79b89fc94ed862c6b39f3c00000000000000000000000000cbcc2b2ecd195ebef03fcb7c7564e4e906485a14000000000000000000000000e170ed9d77792397271d564c7161351d69fe9300000000000000000000000000eaf1eaf9a95c7f1c37bceeaf49423dccdebfc6e1000000000000000000000000fb2a4e6e2aa6fb965acbcf59e4cc51a751642dcd'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x0000000000000000000000000000000000005e55':
      code: '0x608060405234801561000f575f80fd5b5060043610610029575f3560e01c80638406d1711461002d575b5f80fd5b61004061003b3660046101ad565b610059565b6040805192835260208301919091520160405180910390f35b5f805f5b83811015610189575f80876001600160a01b03166397904e428888868181106100885761008861022c565b905060200201602081019061009d9190610240565b6040516001600160a01b0390911660248201526044016040516020818303038152906040529060e01b6020820180516001600160e01b0383818316178352505050506040516100ec9190610260565b5f60405180830381855afa9150503d805f8114610124576040519150601f19603f3d011682016040523d82523d5f602084013e610129565b606091505b509150915081801561013c575080516020145b156101665780806020019051810190610155919061028c565b61015f90866102b7565b9450610174565b83610170816102d0565b9450505b50508080610181906102d0565b91505061005d565b50935093915050565b80356001600160a01b03811681146101a8575f80fd5b919050565b5f805f604084860312156101bf575f80fd5b6101c884610192565b9250602084013567ffffffffffffffff808211156101e4575f80fd5b818601915086601f8301126101f7575f80fd5b813581811115610205575f80fd5b8760208260051b8501011115610219575f80fd5b6020830194508093505050509250925092565b634e487b7160e01b5f52603260045260245ffd5b5f60208284031215610250575f80fd5b61025982610192565b9392505050565b5f82515f5b8181101561027f5760208186018101518583015201610265565b505f920191825250919050565b5f6020828403121561029c575f80fd5b5051919050565b634e487b7160e01b5f52601160045260245ffd5b808201808211156102ca576102ca6102a3565b92915050565b5f600182016102e1576102e16102a3565b506001019056fea2646970667358221220b57257cfb500123b5debad7a94785f8580a86a33b6b39df22057f96c4bbf0bc364736f6c63430008140033'
  says: 'an override view contract sums getCollateralValue over the 30 listed borrowers: $0.00, 0 calls failing'
  for:
  - notes
- id: escrow-impl-fixed
  source: '0x63d27fc9d463ed727676367d3f818999962737e8'
  file: src/Market.sol
  line: 37
  has: address public immutable escrowImplementation;
  says: the escrow code every borrower's escrow clones is fixed when the market is deployed
  for:
  - justification
  - notes
- id: escrow-impl
  call: '0x63d27fc9d463ed727676367d3f818999962737e8'
  fn: escrowImplementation()(address)
  is: '0x86bda6be17af278e40d9d05b99fc381fabf1fa23'
  says: the escrow implementation of this market
  for:
  - justification
  - notes
- id: escrow-no-upgrade
  selector: '0x86bda6be17af278e40d9d05b99fc381fabf1fa23'
  fn: upgradeTo(address)
  absent: true
  says: the escrow implementation has no upgrade function
  for:
  - justification
- id: escrow-no-upgrade-call
  selector: '0x86bda6be17af278e40d9d05b99fc381fabf1fa23'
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
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf (src/Market.sol:507,530-531) accepts only ecrecover == from and pays the escrow to the caller; immutable market and escrow, no ERC-1271, test signed withdraw passes"
  claims: "abe6246544527090d11deeb699b5eae8635d12403a4b02bcdc2b773f2f4f60c8"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf/borrowOnBehalf check ecrecover == from only (no ERC-1271, no code check); market and escrow implementation not upgradeable; borrowing paused; escrow value $0 over the listed borrowers."
  claims: "5280bfdd19d5524b343619c2b7fd046e34f05422c8374b1793edea5ae3876050"
related: []
---

## What happens

This market keeps each borrower's collateral in its own escrow. withdrawOnBehalf and borrowOnBehalf act for the named user when ecrecover returns that user, with no code check, so whoever computes a borrower's key takes the collateral, even after migration. Borrowing is paused; withdrawals are not.

## Evidence

- [withdrawOnBehalf](https://etherscan.io/address/0x63d27fc9d463ed727676367d3f818999962737e8#code) accepts the call when ecrecover returns the named user, then pays that user's collateral from its escrow to the caller.
- [borrowOnBehalf](https://etherscan.io/address/0x63d27fc9d463ed727676367d3f818999962737e8#code) books the debt to the named user and sends the market's DOLA to the caller.
- Borrowing is paused in [this market](https://etherscan.io/address/0x63d27fc9d463ed727676367d3f818999962737e8), but a withdrawal signed by a test key still goes through at block 26,640,000.

## Reviewer notes

### Mechanism

withdrawOnBehalf (src/Market.sol, line 504) hashes an EIP-712 message over the caller, the user, the amount, the user's nonce and a deadline, recovers its signer with ecrecover (line 507) and requires it to be the user named in the call (line 530). withdrawInternal then checks the user's withdrawal limit (line 470) and that the user has no DBR deficit (line 471), and pays the amount from the user's escrow to the caller (line 473). borrowOnBehalf (line 430) runs the same check (line 456) and calls borrowInternal, which checks borrowPaused (line 398), the borrow controller and the user's credit limit, books the debt to the user and sends the market's DOLA to the caller (line 407). withdrawMaxOnBehalf (line 546) runs the same check and withdraws the user's whole withdrawal limit to the caller. No ERC-1271 path exists. A holder of a borrower's key withdraws the collateral the debt does not need, or borrows up to the credit limit and keeps the DOLA while the borrower keeps the debt.

### Checks

- eth_getCode at block 26,640,000: 15,387 bytes
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- Signed calls at the block: a withdrawal signed by a fresh test key for its own address goes through when that address's predicted escrow is given stub code; the same signature for another user reverts with INVALID_SIGNER; a signed borrow passes the signature and reverts with "Borrowing is paused".
- Live or closed: signed withdrawals are live (no pause guards them); signed borrows are closed while borrowPaused is set, which governance can clear through pauseBorrows(false).
- Governance is the timelock 0x926df14a23be491164dcf93f4c468a50ef659d5b with a delay of 172,800 seconds; the pause guardian 0xe3ed95e130ad9e15643f5a5f232a3dae980784cd can pause borrowing, governance alone unpauses. The market has no upgrade function.
- Holdings at the block: the market holds 0 DOLA to lend and books 0 DOLA of debt; borrowers' savedola collateral (0x76a962ba6770068bcf454d34dde17175611e6637) sits in their escrows, not at this address.

- Escrows: the 30 borrowers of this market's CreateEscrow events in an explorer's log index (a lead) hold less than $1 of their own collateral at the oracle's price (escrow-value); a borrower the list misses is not counted.
- The escrow implementation 0x86bd…fa23 is immutable here and has no upgrade function, so nobody can change the check or move existing escrows.
- The governor behind the timelock counts ECDSA-signed votes, so the borrow pause rests on pre-quantum keys and is not counted on.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3208.
- 2026-12-17: re-rated MEDIUM to HIGH for #3240 (step 2): nobody can change the verification or route existing escrows, and borrowers' own collateral stays forgeable after they migrate. value.basis set to escrow.
