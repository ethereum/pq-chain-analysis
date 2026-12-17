---
id: market-5013b887-on-behalf-signature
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
  address: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  name: Market
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5#code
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
  code: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  is: contract
  bytes: 15387
  says: the market is a contract of 15,387 bytes at the block
  for:
  - notes
- id: withdraw-fn
  source: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  file: src/Market.sol
  line: 504
  has: function withdrawOnBehalf(address from, uint amount, uint deadline, uint8 v, bytes32 r, bytes32 s) public
    {
  says: withdrawOnBehalf takes a user, an amount and an ECDSA signature
  for:
  - what
  - evidence-1
- id: withdraw-recover
  source: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  file: src/Market.sol
  line: 507
  has: address recoveredAddress = ecrecover(
  says: withdrawOnBehalf recovers the signer with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-from
  source: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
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
  source: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  file: src/Market.sol
  line: 473
  has: escrow.pay(to, amount);
  says: withdrawInternal pays from the user's escrow to the given recipient
  for:
  - what
  - evidence-1
- id: borrow-fn
  source: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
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
  source: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  file: src/Market.sol
  line: 433
  has: address recoveredAddress = ecrecover(
  says: borrowOnBehalf recovers the signer with ecrecover
  for:
  - what
  - evidence-2
- id: dola-to-caller
  source: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  file: src/Market.sol
  line: 407
  has: dola.transfer(to, amount);
  says: borrowInternal sends the market's DOLA to the recipient
  for:
  - what
  - evidence-2
- id: no-1271
  bytecode: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
  - justification
- id: test-withdraw
  call: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  fn: withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '27'
  - '0x36b1cbb3d0a8a584d1ba2b0d5751bac6b880562972003b5af2be87c4bdf4cda2'
  - '0x416d9f25d1d3e68b59d6ad34ef8e5516a64d683760cf2cdeff657536ac2bab27'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: 0x
  override:
    '0x7de9b094eff9a71c10cf0d17922ba26b433e2e5f':
      code: '0x60206000f3'
    '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000007de9b094eff9a71c10cf0d17922ba26b433e2e5f'
  says: a withdrawal signed by a test key for its own address goes through, with a stub escrow for that address
  for:
  - what
  - evidence-3
  - notes
- id: test-withdraw-wrong
  call: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  fn: withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '27'
  - '0x36b1cbb3d0a8a584d1ba2b0d5751bac6b880562972003b5af2be87c4bdf4cda2'
  - '0x416d9f25d1d3e68b59d6ad34ef8e5516a64d683760cf2cdeff657536ac2bab27'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: INVALID_SIGNER
  override:
    '0x7de9b094eff9a71c10cf0d17922ba26b433e2e5f':
      code: '0x60206000f3'
    '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000007de9b094eff9a71c10cf0d17922ba26b433e2e5f'
  says: the same signature offered for another user is refused
  for:
  - what
  - notes
- id: test-borrow
  call: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  fn: borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '3000000000000000000000'
  - '1800000000'
  - '27'
  - '0x2cb581343cb7d4dcb91a2efcb2062d8b32cff6bb6ec94deeb3db8c1a2aa3d10d'
  - '0x2f1d9782f98df6e5d977069432f5ef70642c97fee9997024300bf103161cef03'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: Exceeded credit limit
  override:
    '0x7de9b094eff9a71c10cf0d17922ba26b433e2e5f':
      code: '0x60206000f3'
    '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000007de9b094eff9a71c10cf0d17922ba26b433e2e5f'
  says: a borrow signed by the test key passes the signature and the borrow controller and stops at its empty credit
  for:
  - evidence-2
  - evidence-3
  - notes
- id: test-borrow-wrong
  call: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  fn: borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '3000000000000000000000'
  - '1800000000'
  - '27'
  - '0x2cb581343cb7d4dcb91a2efcb2062d8b32cff6bb6ec94deeb3db8c1a2aa3d10d'
  - '0x2f1d9782f98df6e5d977069432f5ef70642c97fee9997024300bf103161cef03'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: INVALID_SIGNER
  override:
    '0x7de9b094eff9a71c10cf0d17922ba26b433e2e5f':
      code: '0x60206000f3'
    '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000007de9b094eff9a71c10cf0d17922ba26b433e2e5f'
  says: the same borrow signature offered for another user is refused
  for:
  - what
  - notes
- id: withdraw-max
  source: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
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
  call: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  fn: withdrawMaxOnBehalf(address,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '1800000000'
  - '27'
  - '0xe23b13baac092280b28682029bf3f91c65ddbf5b89ce1f38958541f4f162cd0f'
  - '0x1d803bd0c5f6fc2a4a3229cc8ec97a9b68a72f724e752aacb565ac2428536560'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: 0x
  override:
    '0x7de9b094eff9a71c10cf0d17922ba26b433e2e5f':
      code: '0x60206000f3'
    '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000007de9b094eff9a71c10cf0d17922ba26b433e2e5f'
  says: a full withdrawal signed by the test key goes through with the stub escrow
  for:
  - notes
- id: limit-guard
  source: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  file: src/Market.sol
  line: 470
  has: require(limit >= amount, "Insufficient withdrawal limit");
  says: a withdrawal is capped by the user's withdrawal limit
  for:
  - notes
- id: deficit-guard
  source: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  file: src/Market.sol
  line: 471
  has: require(dbr.deficitOf(from) == 0
  says: a withdrawal needs the user to have no DBR deficit
  for:
  - notes
- id: pause-guard
  source: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  file: src/Market.sol
  line: 398
  has: require(!borrowPaused, "Borrowing is paused");
  says: borrowing stops while borrowPaused is set
  for:
  - notes
- id: paused
  call: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  fn: borrowPaused()(bool)
  is: 'false'
  says: borrowing is open at the block
  for:
  - evidence-3
  - notes
- id: pause-who
  source: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  file: src/Market.sol
  line: 222
  has: require(msg.sender == pauseGuardian || msg.sender == gov
  says: the pause guardian or governance can pause borrowing
  for:
  - notes
  - action
- id: unpause-who
  source: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  file: src/Market.sol
  line: 224
  has: require(msg.sender == gov, "Only governance can unpause");
  says: governance alone unpauses borrowing
  for:
  - notes
- id: gov
  call: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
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
  call: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  fn: pauseGuardian()(address)
  is: '0xe3ed95e130ad9e15643f5a5f232a3dae980784cd'
  says: the pause guardian of the market
  for:
  - notes
- id: controller
  call: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  fn: borrowController()(address)
  is: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  says: the borrow controller the market asks
  for:
  - notes
- id: daily-limit
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: availableBorrowLimit(address)(uint256)
  args:
  - '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  is: '5000000000000000000000000'
  says: what the market may still lend today
  for:
  - notes
- id: min-debt
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: minDebts(address)(uint256)
  args:
  - '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  is: '3000000000000000000000'
  says: the smallest debt the controller allows
  for:
  - notes
- id: dola-held
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  is: '4000000000000000000000000'
  says: the DOLA the market holds for borrowers
  for:
  - notes
- id: total-debt
  call: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  fn: totalDebt()(uint256)
  is: '0'
  says: the debt booked in the market
  for:
  - notes
- id: collateral
  call: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  fn: collateral()(address)
  is: '0x2757eea99c54dcb9e319ae00f08fe841e4574450'
  says: the collateral token of the market
  for:
  - notes
- id: collateral-symbol
  call: '0x2757eea99c54dcb9e319ae00f08fe841e4574450'
  fn: symbol()(string)
  is: PT-USDe-31MAY2027
  says: the collateral token's symbol
  for:
  - notes
- id: no-upgrade
  selector: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  fn: upgradeTo(address)
  absent: true
  says: the market has no upgrade function, so a fix is a new market
  for:
  - action
  - justification
- id: no-upgrade-call
  selector: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: nor an upgrade-and-call function
  for:
  - action
  - justification
- id: deposit-escrow
  source: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  file: src/Market.sol
  line: 288
  has: collateral.transferFrom(msg.sender, address(escrow), amount);
  says: a deposit goes into the escrow of the user it is made for, so each escrow holds that user's own collateral
  for:
  - notes
- id: value-fn
  source: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  file: src/Market.sol
  line: 323
  has: return collateralBalance * oracle.viewPrice(address(collateral), collateralFactorBps) / 1 ether;
  says: getCollateralValue prices a user's escrow balance at the market oracle's dollar price
  for:
  - notes
- id: escrow-impl-fixed
  source: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  file: src/Market.sol
  line: 37
  has: address public immutable escrowImplementation;
  says: the escrow code every borrower's escrow clones is fixed when the market is deployed
  for:
  - justification
  - notes
- id: escrow-impl
  call: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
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
  nonce: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  is: 1
  says: the market's nonce is 1, so it never created an escrow
  for:
  - notes
- id: escrow-create
  source: '0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5'
  file: src/Market.sol
  line: 242
  has: instance := create2(0, ptr, 0x37, user)
  says: the market creates an escrow with create2, which raises its nonce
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
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf/borrowOnBehalf accept only ecrecover == from (src/Market.sol:507,530,433,456), 1626ba7e absent, signed test calls pass; market and escrow impl have no upgrade path"
  claims: "38d42bfb9aeefac63bd14c6f758f7acfd81c8ec8ea5d600115ac68dce95f3775"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf/borrowOnBehalf check ecrecover == from only (no ERC-1271, no code check); market and escrow implementation not upgradeable; borrowing open; market nonce 1 so no escrow was created and value is 0."
  claims: "83d08dff3c7c64a73a2fa890cfed169165675564a9b04187a95f02f605e317fe"
related: []
---

## What happens

This market keeps each borrower's collateral in its own escrow. withdrawOnBehalf and borrowOnBehalf act for the named user when ecrecover returns that user, with no code check, so whoever computes a borrower's key takes the collateral, even after migration.

## Evidence

- [withdrawOnBehalf](https://etherscan.io/address/0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5#code) accepts the call when ecrecover returns the named user, then pays that user's collateral from its escrow to the caller.
- [borrowOnBehalf](https://etherscan.io/address/0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5#code) books the debt to the named user and sends the market's DOLA to the caller.
- Borrowing is open in [this market](https://etherscan.io/address/0x5013b887de98bbd9ee5ba28c2e23080237d3d6f5), and a withdrawal signed by a test key goes through at block 26,640,000.

## Reviewer notes

### Mechanism

withdrawOnBehalf (src/Market.sol, line 504) hashes an EIP-712 message over the caller, the user, the amount, the user's nonce and a deadline, recovers its signer with ecrecover (line 507) and requires it to be the user named in the call (line 530). withdrawInternal then checks the user's withdrawal limit (line 470) and that the user has no DBR deficit (line 471), and pays the amount from the user's escrow to the caller (line 473). borrowOnBehalf (line 430) runs the same check (line 456) and calls borrowInternal, which checks borrowPaused (line 398), the borrow controller and the user's credit limit, books the debt to the user and sends the market's DOLA to the caller (line 407). withdrawMaxOnBehalf (line 546) runs the same check and withdraws the user's whole withdrawal limit to the caller. No ERC-1271 path exists. A holder of a borrower's key withdraws the collateral the debt does not need, or borrows up to the credit limit and keeps the DOLA while the borrower keeps the debt.

### Checks

- eth_getCode at block 26,640,000: 15,387 bytes
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- Signed calls at the block: a withdrawal signed by a fresh test key for its own address goes through when that address's predicted escrow is given stub code; the same signature for another user reverts with INVALID_SIGNER; a signed borrow passes the signature and reverts with "Exceeded credit limit".
- Live: signed borrows are open at the block and the controller allows 5,000,000 DOLA more today with a minimum debt of 3,000 DOLA; no escrow exists at the block (no-escrows), so there is nothing for either signed path to take yet.
- Governance is the timelock 0x926df14a23be491164dcf93f4c468a50ef659d5b with a delay of 172,800 seconds; the pause guardian 0xe3ed95e130ad9e15643f5a5f232a3dae980784cd can pause borrowing, governance alone unpauses. The market has no upgrade function.
- Holdings at the block: the market holds 4,000,000 DOLA to lend and books 0 DOLA of debt; borrowers' PT-USDe-31MAY2027 collateral (0x2757eea99c54dcb9e319ae00f08fe841e4574450) sits in their escrows, not at this address.

- Escrows: the market's nonce is 1 (no-escrows), so no escrow was ever created by its create2 path (escrow-create) and the value is 0.
- The escrow implementation 0xc060…010f is immutable here and has no upgrade function, so nobody can change the check or move existing escrows.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3208.
- 2026-12-17: re-rated MEDIUM to HIGH for #3240 (step 2): nobody can change the verification or route existing escrows, and borrowers' own collateral stays forgeable after they migrate. value.basis set to escrow.
- 2026-12-17: second reading for #3257 (DeepSeek): corrected.
