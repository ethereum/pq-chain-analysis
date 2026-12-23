---
id: market-b8bc1e9c-on-behalf-signature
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
  address: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  name: Market
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565#code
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
  code: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  is: contract
  bytes: 15387
  says: the market is a contract of 15,387 bytes at the block
  for:
  - notes
- id: withdraw-fn
  source: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  file: src/Market.sol
  line: 504
  has: function withdrawOnBehalf(address from, uint amount, uint deadline, uint8 v, bytes32 r, bytes32 s) public
    {
  says: withdrawOnBehalf takes a user, an amount and an ECDSA signature
  for:
  - what
  - evidence-1
- id: withdraw-recover
  source: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  file: src/Market.sol
  line: 507
  has: address recoveredAddress = ecrecover(
  says: withdrawOnBehalf recovers the signer with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-from
  source: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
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
  source: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  file: src/Market.sol
  line: 473
  has: escrow.pay(to, amount);
  says: withdrawInternal pays from the user's escrow to the given recipient
  for:
  - what
  - evidence-1
- id: borrow-fn
  source: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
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
  source: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  file: src/Market.sol
  line: 433
  has: address recoveredAddress = ecrecover(
  says: borrowOnBehalf recovers the signer with ecrecover
  for:
  - what
  - evidence-2
- id: dola-to-caller
  source: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  file: src/Market.sol
  line: 407
  has: dola.transfer(to, amount);
  says: borrowInternal sends the market's DOLA to the recipient
  for:
  - what
  - evidence-2
- id: no-1271
  bytecode: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
  - justification
- id: test-withdraw
  call: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  fn: withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '28'
  - '0xdb23c59782f6c44bc43a2157988cc551d8624801df93fc0cf71026fda7d2c55c'
  - '0x5bbb76b70816c2dbdfd4a3d9a0887e35e4add13168d148eebfe2561cde17336a'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: 0x
  override:
    '0x104ddfd72e016fa0d9f23d4460d77aa323486422':
      code: '0x60206000f3'
    '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000104ddfd72e016fa0d9f23d4460d77aa323486422'
  says: a withdrawal signed by a test key for its own address goes through, with a stub escrow for that address
  for:
  - what
  - evidence-3
  - notes
- id: test-withdraw-wrong
  call: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  fn: withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '28'
  - '0xdb23c59782f6c44bc43a2157988cc551d8624801df93fc0cf71026fda7d2c55c'
  - '0x5bbb76b70816c2dbdfd4a3d9a0887e35e4add13168d148eebfe2561cde17336a'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: INVALID_SIGNER
  override:
    '0x104ddfd72e016fa0d9f23d4460d77aa323486422':
      code: '0x60206000f3'
    '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000104ddfd72e016fa0d9f23d4460d77aa323486422'
  says: the same signature offered for another user is refused
  for:
  - what
  - notes
- id: test-borrow
  call: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  fn: borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '27'
  - '0x3c7f1c20f36c7d41e95313fbb9f639f1db566efc302b76d5188431eab1b85833'
  - '0x297fa451f83000eced65c94395d3d637090034ea3da90696dec1d7e16f7c7b3c'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: Borrowing is paused
  override:
    '0x104ddfd72e016fa0d9f23d4460d77aa323486422':
      code: '0x60206000f3'
    '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000104ddfd72e016fa0d9f23d4460d77aa323486422'
  says: a borrow signed by the test key passes the signature and stops at the pause
  for:
  - evidence-2
  - evidence-3
  - notes
- id: test-borrow-wrong
  call: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  fn: borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '27'
  - '0x3c7f1c20f36c7d41e95313fbb9f639f1db566efc302b76d5188431eab1b85833'
  - '0x297fa451f83000eced65c94395d3d637090034ea3da90696dec1d7e16f7c7b3c'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: INVALID_SIGNER
  override:
    '0x104ddfd72e016fa0d9f23d4460d77aa323486422':
      code: '0x60206000f3'
    '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000104ddfd72e016fa0d9f23d4460d77aa323486422'
  says: the same borrow signature offered for another user is refused
  for:
  - what
  - notes
- id: withdraw-max
  source: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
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
  call: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  fn: withdrawMaxOnBehalf(address,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '1800000000'
  - '27'
  - '0x386eb408c1b6893c1c0fdaadf0a4a6de4fc87111add1c41682f7d05d1205195c'
  - '0x56ef21e238aae59306e1fa4ba4deb0c06a8a77f6abdcb58f5f32db4669dd1d9e'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: 0x
  override:
    '0x104ddfd72e016fa0d9f23d4460d77aa323486422':
      code: '0x60206000f3'
    '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000104ddfd72e016fa0d9f23d4460d77aa323486422'
  says: a full withdrawal signed by the test key goes through with the stub escrow
  for:
  - notes
- id: limit-guard
  source: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  file: src/Market.sol
  line: 470
  has: require(limit >= amount, "Insufficient withdrawal limit");
  says: a withdrawal is capped by the user's withdrawal limit
  for:
  - notes
- id: deficit-guard
  source: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  file: src/Market.sol
  line: 471
  has: require(dbr.deficitOf(from) == 0
  says: a withdrawal needs the user to have no DBR deficit
  for:
  - notes
- id: pause-guard
  source: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  file: src/Market.sol
  line: 398
  has: require(!borrowPaused, "Borrowing is paused");
  says: borrowing stops while borrowPaused is set
  for:
  - notes
- id: paused
  call: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  fn: borrowPaused()(bool)
  is: 'true'
  says: borrowing is paused at the block
  for:
  - evidence-3
  - notes
- id: pause-who
  source: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  file: src/Market.sol
  line: 222
  has: require(msg.sender == pauseGuardian || msg.sender == gov
  says: the pause guardian or governance can pause borrowing
  for:
  - notes
  - action
- id: unpause-who
  source: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  file: src/Market.sol
  line: 224
  has: require(msg.sender == gov, "Only governance can unpause");
  says: governance alone unpauses borrowing
  for:
  - notes
- id: gov
  call: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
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
  call: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  fn: pauseGuardian()(address)
  is: '0xe3ed95e130ad9e15643f5a5f232a3dae980784cd'
  says: the pause guardian of the market
  for:
  - notes
- id: controller
  call: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  fn: borrowController()(address)
  is: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  says: the borrow controller the market asks
  for:
  - notes
- id: dola-held
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  is: '696492826482133233'
  says: the DOLA the market holds for borrowers
  for:
  - notes
- id: total-debt
  call: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  fn: totalDebt()(uint256)
  is: '0'
  says: the debt booked in the market
  for:
  - notes
- id: collateral
  call: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  fn: collateral()(address)
  is: '0x08c0833af1331831759b8e0bfef1bc5738436325'
  says: the collateral token of the market
  for:
  - notes
- id: collateral-symbol
  call: '0x08c0833af1331831759b8e0bfef1bc5738436325'
  fn: symbol()(string)
  is: yvCurve-sDOLA-scrvUSD-f
  says: the collateral token's symbol
  for:
  - notes
- id: no-upgrade
  selector: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  fn: upgradeTo(address)
  absent: true
  says: the market has no upgrade function, so a fix is a new market
  for:
  - action
  - justification
- id: no-upgrade-call
  selector: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: nor an upgrade-and-call function
  for:
  - action
  - justification
- id: deposit-escrow
  source: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  file: src/Market.sol
  line: 288
  has: collateral.transferFrom(msg.sender, address(escrow), amount);
  says: a deposit goes into the escrow of the user it is made for, so each escrow holds that user's own collateral
  for:
  - notes
- id: value-fn
  source: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  file: src/Market.sol
  line: 323
  has: return collateralBalance * oracle.viewPrice(address(collateral), collateralFactorBps) / 1 ether;
  says: getCollateralValue prices a user's escrow balance at the market oracle's dollar price
  for:
  - notes
- id: escrow-value
  call: '0x0000000000000000000000000000000000005e55'
  data: '0x8406d171000000000000000000000000b8bc1e9c0a2d445bc39d2a745f47619e954dd5650000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000f00000000000000000000000005aa96d02adf3ad61b29cb3dbc858b3487846a6500000000000000000000000006232028c253da3404cce43a4789dc802a62c8460000000000000000000000002da6e5868db99895ba9c8d308ba368d943f31ef900000000000000000000000047ec6b8b279648dc24033991858d82e32316e22a00000000000000000000000053994780d09c4dc01d4d3cbd043ecb8c95fd9a2a0000000000000000000000006cd964ede5ba3b053b3b7586ea8c2b2134287ebd0000000000000000000000008061199a31983a077e691c08b2263a4cf5c2409300000000000000000000000080c67fe70d7d6cc488782439fad381d8646640c40000000000000000000000008a0a1b3ed096027ef4d8f9886ff9e5af572740890000000000000000000000008db98764ada29b55a23f7a8cb07be6f74f0d0e75000000000000000000000000923ed3d633bc2418ed0604e962a272b0860e553e0000000000000000000000009d9c2d013f85f61badbd209c58eafb83b6e130a9000000000000000000000000a05e21550eb86462388783047da318d2de20bbda000000000000000000000000b14a69cadbb36da70f65c4e18026588cce015aba000000000000000000000000e170ed9d77792397271d564c7161351d69fe9300'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x0000000000000000000000000000000000005e55':
      code: '0x608060405234801561000f575f80fd5b5060043610610029575f3560e01c80638406d1711461002d575b5f80fd5b61004061003b3660046101ad565b610059565b6040805192835260208301919091520160405180910390f35b5f805f5b83811015610189575f80876001600160a01b03166397904e428888868181106100885761008861022c565b905060200201602081019061009d9190610240565b6040516001600160a01b0390911660248201526044016040516020818303038152906040529060e01b6020820180516001600160e01b0383818316178352505050506040516100ec9190610260565b5f60405180830381855afa9150503d805f8114610124576040519150601f19603f3d011682016040523d82523d5f602084013e610129565b606091505b509150915081801561013c575080516020145b156101665780806020019051810190610155919061028c565b61015f90866102b7565b9450610174565b83610170816102d0565b9450505b50508080610181906102d0565b91505061005d565b50935093915050565b80356001600160a01b03811681146101a8575f80fd5b919050565b5f805f604084860312156101bf575f80fd5b6101c884610192565b9250602084013567ffffffffffffffff808211156101e4575f80fd5b818601915086601f8301126101f7575f80fd5b813581811115610205575f80fd5b8760208260051b8501011115610219575f80fd5b6020830194508093505050509250925092565b634e487b7160e01b5f52603260045260245ffd5b5f60208284031215610250575f80fd5b61025982610192565b9392505050565b5f82515f5b8181101561027f5760208186018101518583015201610265565b505f920191825250919050565b5f6020828403121561029c575f80fd5b5051919050565b634e487b7160e01b5f52601160045260245ffd5b808201808211156102ca576102ca6102a3565b92915050565b5f600182016102e1576102e16102a3565b506001019056fea2646970667358221220b57257cfb500123b5debad7a94785f8580a86a33b6b39df22057f96c4bbf0bc364736f6c63430008140033'
  says: 'an override view contract sums getCollateralValue over the 15 listed borrowers: $0.00, 0 calls failing'
  for:
  - notes
- id: escrow-impl-fixed
  source: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
  file: src/Market.sol
  line: 37
  has: address public immutable escrowImplementation;
  says: the escrow code every borrower's escrow clones is fixed when the market is deployed
  for:
  - justification
  - notes
- id: escrow-impl
  call: '0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565'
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
  claims: "56ab74cc01a19bdef9b1fc6cac6fbe58a6718c5426cbbebe90d2c888984bf1cd"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf/borrowOnBehalf check ecrecover == from only (no ERC-1271, no code check); market and escrow implementation not upgradeable; borrowing paused; escrow value $0 over the listed borrowers."
  claims: "2a3a04b04115150ffe4b0aa5ee1142784f7a30b972964012d9569f9817b7c5da"
related: []
---

## What happens

This market keeps each borrower's collateral in its own escrow. withdrawOnBehalf and borrowOnBehalf act for the named user when ecrecover returns that user, with no code check, so whoever computes a borrower's key takes the collateral, even after migration. Borrowing is paused; withdrawals are not.

## Evidence

- [withdrawOnBehalf](https://etherscan.io/address/0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565#code) accepts the call when ecrecover returns the named user, then pays that user's collateral from its escrow to the caller.
- [borrowOnBehalf](https://etherscan.io/address/0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565#code) books the debt to the named user and sends the market's DOLA to the caller.
- Borrowing is paused in [this market](https://etherscan.io/address/0xb8bc1e9c0a2d445bc39d2a745f47619e954dd565), but a withdrawal signed by a test key still goes through at block 26,640,000.

## Reviewer notes

### Mechanism

withdrawOnBehalf (src/Market.sol, line 504) hashes an EIP-712 message over the caller, the user, the amount, the user's nonce and a deadline, recovers its signer with ecrecover (line 507) and requires it to be the user named in the call (line 530). withdrawInternal then checks the user's withdrawal limit (line 470) and that the user has no DBR deficit (line 471), and pays the amount from the user's escrow to the caller (line 473). borrowOnBehalf (line 430) runs the same check (line 456) and calls borrowInternal, which checks borrowPaused (line 398), the borrow controller and the user's credit limit, books the debt to the user and sends the market's DOLA to the caller (line 407). withdrawMaxOnBehalf (line 546) runs the same check and withdraws the user's whole withdrawal limit to the caller. No ERC-1271 path exists. A holder of a borrower's key withdraws the collateral the debt does not need, or borrows up to the credit limit and keeps the DOLA while the borrower keeps the debt.

### Checks

- eth_getCode at block 26,640,000: 15,387 bytes
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- Signed calls at the block: a withdrawal signed by a fresh test key for its own address goes through when that address's predicted escrow is given stub code; the same signature for another user reverts with INVALID_SIGNER; a signed borrow passes the signature and reverts with "Borrowing is paused".
- Live or closed: signed withdrawals are live (no pause guards them); signed borrows are closed while borrowPaused is set, which governance can clear through pauseBorrows(false).
- Governance is the timelock 0x926df14a23be491164dcf93f4c468a50ef659d5b with a delay of 172,800 seconds; the pause guardian 0xe3ed95e130ad9e15643f5a5f232a3dae980784cd can pause borrowing, governance alone unpauses. The market has no upgrade function.
- Holdings at the block: the market holds less than 1 DOLA to lend and books 0 DOLA of debt; borrowers' yvCurve-sDOLA-scrvUSD-f collateral (0x08c0833af1331831759b8e0bfef1bc5738436325) sits in their escrows, not at this address.

- Escrows: the 15 borrowers of this market's CreateEscrow events in an explorer's log index (a lead) hold less than $1 of their own collateral at the oracle's price (escrow-value); a borrower the list misses is not counted.
- The escrow implementation 0xc060…010f is immutable here and has no upgrade function, so nobody can change the check or move existing escrows.
- The governor behind the timelock counts ECDSA-signed votes, so the borrow pause rests on pre-quantum keys and is not counted on.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3208.
- 2026-12-17: re-rated MEDIUM to HIGH for #3240 (step 2): nobody can change the verification or route existing escrows, and borrowers' own collateral stays forgeable after they migrate. value.basis set to escrow.
