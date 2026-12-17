---
id: market-c45e9c23-on-behalf-signature
format: 2
title: 'A forged user signature withdraws a borrower''s collateral from this market'
status: candidate
severity: MEDIUM
justification: 'Signed withdrawals and borrows trust ecrecover alone; the market is fixed, but governance can open a replacement.'
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-16
block: 26640000
contract:
  address: "0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d"
  name: "Market"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Deploy markets whose signed withdraw and borrow take ERC-1271 or a post-quantum scheme, and move borrowers to them.'
evidence_level: source
checks:
- id: code
  code: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  is: 'contract'
  bytes: 15387
  says: 'the market is a contract of 15,387 bytes at the block'
  for:
  - notes
- id: withdraw-fn
  source: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  file: 'src/Market.sol'
  line: 504
  has: 'function withdrawOnBehalf(address from, uint amount, uint deadline, uint8 v, bytes32 r, bytes32 s) public {'
  says: 'withdrawOnBehalf takes a user, an amount and an ECDSA signature'
  for:
  - what
  - evidence-1
- id: withdraw-recover
  source: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  file: 'src/Market.sol'
  line: 507
  has: 'address recoveredAddress = ecrecover('
  says: 'withdrawOnBehalf recovers the signer with ecrecover'
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-from
  source: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  file: 'src/Market.sol'
  lines: [530, 531]
  has: 'require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER"); withdrawInternal(from, msg.sender, amount);'
  says: 'the recovered signer must be the named user, and the withdrawal goes to the caller'
  for:
  - what
  - evidence-1
  - justification
- id: pay-caller
  source: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  file: 'src/Market.sol'
  line: 473
  has: 'escrow.pay(to, amount);'
  says: 'withdrawInternal pays from the user''s escrow to the given recipient'
  for:
  - what
  - evidence-1
- id: borrow-fn
  source: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  file: 'src/Market.sol'
  lines: [456, 457]
  has: 'require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER"); borrowInternal(from, msg.sender, amount);'
  says: 'borrowOnBehalf accepts the named user''s ECDSA signature and borrows for that user to the caller'
  for:
  - what
  - evidence-2
  - justification
- id: borrow-recover
  source: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  file: 'src/Market.sol'
  line: 433
  has: 'address recoveredAddress = ecrecover('
  says: 'borrowOnBehalf recovers the signer with ecrecover'
  for:
  - what
  - evidence-2
- id: dola-to-caller
  source: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  file: 'src/Market.sol'
  line: 407
  has: 'dola.transfer(to, amount);'
  says: 'borrowInternal sends the market''s DOLA to the recipient'
  for:
  - what
  - evidence-2
- id: no-1271
  bytecode: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  has: '1626ba7e'
  absent: true
  says: 'the code holds no ERC-1271 isValidSignature selector'
  for:
  - what
  - justification
- id: test-withdraw
  call: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  fn: 'withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()'
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '27'
  - '0xe49f5079f2f9b66ff687bb66cdbf7e8e912242752079be44c64304572cc5b4ae'
  - '0x2290756bc06da4dfc6f02b69a06cb058e228e1b4f31b5500b1fa7d4fd1019b5d'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: '0x'
  override:
    '0xd857e82e3227171c4df7fa4526ad2e4b47f5cda5':
      code: '0x60206000f3'
    '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000d857e82e3227171c4df7fa4526ad2e4b47f5cda5'
  says: 'a withdrawal signed by a test key for its own address goes through, with a stub escrow for that address'
  for:
  - what
  - evidence-3
  - notes
- id: test-withdraw-wrong
  call: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  fn: 'withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()'
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '27'
  - '0xe49f5079f2f9b66ff687bb66cdbf7e8e912242752079be44c64304572cc5b4ae'
  - '0x2290756bc06da4dfc6f02b69a06cb058e228e1b4f31b5500b1fa7d4fd1019b5d'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: 'INVALID_SIGNER'
  override:
    '0xd857e82e3227171c4df7fa4526ad2e4b47f5cda5':
      code: '0x60206000f3'
    '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000d857e82e3227171c4df7fa4526ad2e4b47f5cda5'
  says: 'the same signature offered for another user is refused'
  for:
  - what
  - notes
- id: test-borrow
  call: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  fn: 'borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()'
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '3000000000000000000000'
  - '1800000000'
  - '27'
  - '0x20870552eac8d80c36d2d5f05f56a174bc1999196f63a4dbb255bf0a63a2c56a'
  - '0x64f78a5c06f13c069f615ec0af3d51d76acb4c8a74926628cc83fe60d7717946'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: 'Exceeded credit limit'
  override:
    '0xd857e82e3227171c4df7fa4526ad2e4b47f5cda5':
      code: '0x60206000f3'
    '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000d857e82e3227171c4df7fa4526ad2e4b47f5cda5'
  says: 'a borrow signed by the test key passes the signature and the borrow controller and stops at its empty credit'
  for:
  - evidence-2
  - evidence-3
  - notes
- id: test-borrow-wrong
  call: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  fn: 'borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()'
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '3000000000000000000000'
  - '1800000000'
  - '27'
  - '0x20870552eac8d80c36d2d5f05f56a174bc1999196f63a4dbb255bf0a63a2c56a'
  - '0x64f78a5c06f13c069f615ec0af3d51d76acb4c8a74926628cc83fe60d7717946'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: 'INVALID_SIGNER'
  override:
    '0xd857e82e3227171c4df7fa4526ad2e4b47f5cda5':
      code: '0x60206000f3'
    '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000d857e82e3227171c4df7fa4526ad2e4b47f5cda5'
  says: 'the same borrow signature offered for another user is refused'
  for:
  - what
  - notes
- id: withdraw-max
  source: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  file: 'src/Market.sol'
  lines: [571, 572]
  has: 'require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER"); withdrawInternal(from, msg.sender, getWithdrawalLimitInternal(from));'
  says: 'withdrawMaxOnBehalf withdraws the named user''s whole limit to the caller on the same check'
  for:
  - notes
- id: test-withdraw-max
  call: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  fn: 'withdrawMaxOnBehalf(address,uint256,uint8,bytes32,bytes32)()'
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '1800000000'
  - '28'
  - '0xeeaad2f5dbbea2acba28f0630d274d62ea14cac69d317e4df3b83395a64376fb'
  - '0x40b0d2b46380910be24f3801f117bbad4d589721c1927cb1eb44e63d72ca7734'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: '0x'
  override:
    '0xd857e82e3227171c4df7fa4526ad2e4b47f5cda5':
      code: '0x60206000f3'
    '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000d857e82e3227171c4df7fa4526ad2e4b47f5cda5'
  says: 'a full withdrawal signed by the test key goes through with the stub escrow'
  for:
  - notes
- id: limit-guard
  source: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  file: 'src/Market.sol'
  line: 470
  has: 'require(limit >= amount, "Insufficient withdrawal limit");'
  says: 'a withdrawal is capped by the user''s withdrawal limit'
  for:
  - notes
- id: deficit-guard
  source: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  file: 'src/Market.sol'
  line: 471
  has: 'require(dbr.deficitOf(from) == 0'
  says: 'a withdrawal needs the user to have no DBR deficit'
  for:
  - notes
- id: pause-guard
  source: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  file: 'src/Market.sol'
  line: 398
  has: 'require(!borrowPaused, "Borrowing is paused");'
  says: 'borrowing stops while borrowPaused is set'
  for:
  - notes
- id: paused
  call: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  fn: 'borrowPaused()(bool)'
  is: 'false'
  says: 'borrowing is open at the block'
  for:
  - evidence-3
  - notes
- id: pause-who
  source: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  file: 'src/Market.sol'
  line: 222
  has: 'require(msg.sender == pauseGuardian || msg.sender == gov'
  says: 'the pause guardian or governance can pause borrowing'
  for:
  - notes
  - action
- id: unpause-who
  source: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  file: 'src/Market.sol'
  line: 224
  has: 'require(msg.sender == gov, "Only governance can unpause");'
  says: 'governance alone unpauses borrowing'
  for:
  - notes
- id: gov
  call: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  fn: 'gov()(address)'
  is: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  says: 'governance is the timelock'
  for:
  - notes
  - action
  - justification
- id: timelock-delay
  call: '0x926df14a23be491164dcf93f4c468a50ef659d5b'
  fn: 'delay()(uint256)'
  is: '172800'
  says: 'the timelock waits two days'
  for:
  - notes
- id: guardian
  call: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  fn: 'pauseGuardian()(address)'
  is: '0xe3ed95e130ad9e15643f5a5f232a3dae980784cd'
  says: 'the pause guardian of the market'
  for:
  - notes
- id: controller
  call: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  fn: 'borrowController()(address)'
  is: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  says: 'the borrow controller the market asks'
  for:
  - notes
- id: daily-limit
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: 'availableBorrowLimit(address)(uint256)'
  args:
  - '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  is: '500000000000000000000000'
  says: 'what the market may still lend today'
  for:
  - notes
- id: min-debt
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: 'minDebts(address)(uint256)'
  args:
  - '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  is: '3000000000000000000000'
  says: 'the smallest debt the controller allows'
  for:
  - notes
- id: dola-held
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  is: '3961342452258087533306146'
  says: 'the DOLA the market holds for borrowers'
  for:
  - notes
- id: total-debt
  call: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  fn: 'totalDebt()(uint256)'
  is: '5988829763512149156355480'
  says: 'the debt booked in the market'
  for:
  - notes
- id: collateral
  call: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  fn: 'collateral()(address)'
  is: '0x76a962ba6770068bcf454d34dde17175611e6637'
  says: 'the collateral token of the market'
  for:
  - notes
- id: collateral-symbol
  call: '0x76a962ba6770068bcf454d34dde17175611e6637'
  fn: 'symbol()(string)'
  is: 'savedola'
  says: 'the collateral token''s symbol'
  for:
  - notes
- id: no-upgrade
  selector: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  fn: 'upgradeTo(address)'
  absent: true
  says: 'the market has no upgrade function, so a fix is a new market'
  for:
  - action
  - justification
- id: no-upgrade-call
  selector: '0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d'
  fn: 'upgradeToAndCall(address,bytes)'
  absent: true
  says: 'nor an upgrade-and-call function'
  for:
  - action
  - justification
sources:
- who: "parithosh:01a25a43-beea"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This lending market keeps each borrower's collateral in an escrow. withdrawOnBehalf and borrowOnBehalf act for the user named in the call when ecrecover returns that user, so whoever computes a borrower's key takes the collateral or borrows DOLA against it.

## Evidence

- [withdrawOnBehalf](https://etherscan.io/address/0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d#code) accepts the call when ecrecover returns the named user, then pays that user's collateral from its escrow to the caller.
- [borrowOnBehalf](https://etherscan.io/address/0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d#code) books the debt to the named user and sends the market's DOLA to the caller.
- Borrowing is open in [this market](https://etherscan.io/address/0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d), and a withdrawal signed by a test key goes through at block 26,640,000.

## Reviewer notes

### Mechanism

withdrawOnBehalf (src/Market.sol, line 504) hashes an EIP-712 message over the caller, the user, the amount, the user's nonce and a deadline, recovers its signer with ecrecover (line 507) and requires it to be the user named in the call (line 530). withdrawInternal then checks the user's withdrawal limit (line 470) and that the user has no DBR deficit (line 471), and pays the amount from the user's escrow to the caller (line 473). borrowOnBehalf (line 430) runs the same check (line 456) and calls borrowInternal, which checks borrowPaused (line 398), the borrow controller and the user's credit limit, books the debt to the user and sends the market's DOLA to the caller (line 407). withdrawMaxOnBehalf (line 546) runs the same check and withdraws the user's whole withdrawal limit to the caller. No ERC-1271 path exists. A holder of a borrower's key withdraws the collateral the debt does not need, or borrows up to the credit limit and keeps the DOLA while the borrower keeps the debt.

### Checks

- eth_getCode at block 26,640,000: 15,387 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,640,000: no answer
- Sourcify/Blockscout/Routescan for 0xc45e9c231ab5d9bd3f1131e7901b100d8d236c4d: verified, name Market
- value at block 26,640,000: 0.00 ETH + 0 priced tokens = $0
- Signed calls at the block: a withdrawal signed by a fresh test key for its own address goes through when that address's predicted escrow is given stub code; the same signature for another user reverts with INVALID_SIGNER; a signed borrow passes the signature and reverts with "Exceeded credit limit".
- Live: signed withdrawals and signed borrows are both open at the block; the controller allows 500,000 DOLA more today with a minimum debt of 3,000 DOLA.
- Governance is the timelock 0x926df14a23be491164dcf93f4c468a50ef659d5b with a delay of 172,800 seconds; the pause guardian 0xe3ed95e130ad9e15643f5a5f232a3dae980784cd can pause borrowing, governance alone unpauses. The market has no upgrade function.
- Holdings at the block: the market holds about 3,961,342 DOLA to lend and books about 5,988,830 DOLA of debt; borrowers' savedola collateral (0x76a962ba6770068bcf454d34dde17175611e6637) sits in their escrows, not at this address.

### Questions

- What the borrowers' escrows of this market hold at the block is not read here, so the amount at stake and whose it is are open.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3208.
