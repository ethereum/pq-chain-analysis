---
id: market-dc2265cb-on-behalf-signature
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
  address: "0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b"
  name: "Market"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b#code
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
  code: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  is: 'contract'
  bytes: 13108
  says: 'the market is a contract of 13,108 bytes at the block'
  for:
  - notes
- id: withdraw-fn
  source: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  file: 'src/Market.sol'
  line: 509
  has: 'function withdrawOnBehalf(address from, uint amount, uint deadline, uint8 v, bytes32 r, bytes32 s) public {'
  says: 'withdrawOnBehalf takes a user, an amount and an ECDSA signature'
  for:
  - what
  - evidence-1
- id: withdraw-recover
  source: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  file: 'src/Market.sol'
  line: 512
  has: 'address recoveredAddress = ecrecover('
  says: 'withdrawOnBehalf recovers the signer with ecrecover'
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-from
  source: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  file: 'src/Market.sol'
  lines: [535, 536]
  has: 'require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER"); withdrawInternal(from, msg.sender, amount);'
  says: 'the recovered signer must be the named user, and the withdrawal goes to the caller'
  for:
  - what
  - evidence-1
  - justification
- id: pay-caller
  source: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  file: 'src/Market.sol'
  line: 478
  has: 'escrow.pay(to, amount);'
  says: 'withdrawInternal pays from the user''s escrow to the given recipient'
  for:
  - what
  - evidence-1
- id: borrow-fn
  source: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  file: 'src/Market.sol'
  lines: [461, 462]
  has: 'require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER"); borrowInternal(from, msg.sender, amount);'
  says: 'borrowOnBehalf accepts the named user''s ECDSA signature and borrows for that user to the caller'
  for:
  - what
  - evidence-2
  - justification
- id: borrow-recover
  source: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  file: 'src/Market.sol'
  line: 438
  has: 'address recoveredAddress = ecrecover('
  says: 'borrowOnBehalf recovers the signer with ecrecover'
  for:
  - what
  - evidence-2
- id: dola-to-caller
  source: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  file: 'src/Market.sol'
  line: 412
  has: 'dola.transfer(to, amount);'
  says: 'borrowInternal sends the market''s DOLA to the recipient'
  for:
  - what
  - evidence-2
- id: no-1271
  bytecode: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  has: '1626ba7e'
  absent: true
  says: 'the code holds no ERC-1271 isValidSignature selector'
  for:
  - what
  - justification
- id: test-withdraw
  call: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  fn: 'withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()'
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '27'
  - '0xf5d29247d248548a9065ca9b0724baeea5fd3e4da85d40061da87bcff83d1bd6'
  - '0x38102235cc7d918ed76ff5b920b6e553c112b800bee42c88469f118ba1195ce6'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: '0x'
  override:
    '0x1241a12855bff12e7109b57772c606f2376aa808':
      code: '0x60206000f3'
    '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000001241a12855bff12e7109b57772c606f2376aa808'
  says: 'a withdrawal signed by a test key for its own address goes through, with a stub escrow for that address'
  for:
  - what
  - evidence-3
  - notes
- id: test-withdraw-wrong
  call: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  fn: 'withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()'
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '27'
  - '0xf5d29247d248548a9065ca9b0724baeea5fd3e4da85d40061da87bcff83d1bd6'
  - '0x38102235cc7d918ed76ff5b920b6e553c112b800bee42c88469f118ba1195ce6'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: 'INVALID_SIGNER'
  override:
    '0x1241a12855bff12e7109b57772c606f2376aa808':
      code: '0x60206000f3'
    '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000001241a12855bff12e7109b57772c606f2376aa808'
  says: 'the same signature offered for another user is refused'
  for:
  - what
  - notes
- id: test-borrow
  call: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  fn: 'borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()'
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '3000000000000000000000'
  - '1800000000'
  - '28'
  - '0x9e6ca93500e8cface1826e65acdacd06e3875146b0fcdd5e8efc863e6dc5b411'
  - '0x2d75ef7841aecdefea3bdf30735de4e021820199dd2867c93b2c0efe92ff8803'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: 'Exceeded credit limit'
  override:
    '0x1241a12855bff12e7109b57772c606f2376aa808':
      code: '0x60206000f3'
    '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000001241a12855bff12e7109b57772c606f2376aa808'
  says: 'a borrow signed by the test key passes the signature and the borrow controller and stops at its empty credit'
  for:
  - evidence-2
  - evidence-3
  - notes
- id: test-borrow-wrong
  call: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  fn: 'borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()'
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '3000000000000000000000'
  - '1800000000'
  - '28'
  - '0x9e6ca93500e8cface1826e65acdacd06e3875146b0fcdd5e8efc863e6dc5b411'
  - '0x2d75ef7841aecdefea3bdf30735de4e021820199dd2867c93b2c0efe92ff8803'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: 'INVALID_SIGNER'
  override:
    '0x1241a12855bff12e7109b57772c606f2376aa808':
      code: '0x60206000f3'
    '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000001241a12855bff12e7109b57772c606f2376aa808'
  says: 'the same borrow signature offered for another user is refused'
  for:
  - what
  - notes
- id: withdraw-max
  source: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  file: 'src/Market.sol'
  lines: [576, 577]
  has: 'require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER"); withdrawInternal(from, msg.sender, getWithdrawalLimitInternal(from));'
  says: 'withdrawMaxOnBehalf withdraws the named user''s whole limit to the caller on the same check'
  for:
  - notes
- id: test-withdraw-max
  call: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  fn: 'withdrawMaxOnBehalf(address,uint256,uint8,bytes32,bytes32)()'
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '1800000000'
  - '28'
  - '0xe646b4bbdc67ada5bc6967301fc59080b0132ab247e75a26dcdcecbbce34f8a2'
  - '0x5a87ba2389f09a3be18d5da7a472321bf56b81d7d52de942116291c55e78e160'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: '0x'
  override:
    '0x1241a12855bff12e7109b57772c606f2376aa808':
      code: '0x60206000f3'
    '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x0000000000000000000000001241a12855bff12e7109b57772c606f2376aa808'
  says: 'a full withdrawal signed by the test key goes through with the stub escrow'
  for:
  - notes
- id: limit-guard
  source: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  file: 'src/Market.sol'
  line: 475
  has: 'require(limit >= amount, "Insufficient withdrawal limit");'
  says: 'a withdrawal is capped by the user''s withdrawal limit'
  for:
  - notes
- id: deficit-guard
  source: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  file: 'src/Market.sol'
  line: 476
  has: 'require(dbr.deficitOf(from) == 0'
  says: 'a withdrawal needs the user to have no DBR deficit'
  for:
  - notes
- id: pause-guard
  source: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  file: 'src/Market.sol'
  line: 403
  has: 'require(!borrowPaused, "Borrowing is paused");'
  says: 'borrowing stops while borrowPaused is set'
  for:
  - notes
- id: paused
  call: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  fn: 'borrowPaused()(bool)'
  is: 'false'
  says: 'borrowing is open at the block'
  for:
  - evidence-3
  - notes
- id: pause-who
  source: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  file: 'src/Market.sol'
  line: 227
  has: 'require(msg.sender == pauseGuardian || msg.sender == gov'
  says: 'the pause guardian or governance can pause borrowing'
  for:
  - notes
  - action
- id: unpause-who
  source: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  file: 'src/Market.sol'
  line: 229
  has: 'require(msg.sender == gov, "Only governance can unpause");'
  says: 'governance alone unpauses borrowing'
  for:
  - notes
- id: gov
  call: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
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
  call: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  fn: 'pauseGuardian()(address)'
  is: '0xe3ed95e130ad9e15643f5a5f232a3dae980784cd'
  says: 'the pause guardian of the market'
  for:
  - notes
- id: controller
  call: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  fn: 'borrowController()(address)'
  is: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  says: 'the borrow controller the market asks'
  for:
  - notes
- id: daily-limit
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: 'availableBorrowLimit(address)(uint256)'
  args:
  - '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  is: '500000000000000000000000'
  says: 'what the market may still lend today'
  for:
  - notes
- id: min-debt
  call: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  fn: 'minDebts(address)(uint256)'
  args:
  - '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  is: '3000000000000000000000'
  says: 'the smallest debt the controller allows'
  for:
  - notes
- id: dola-held
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  is: '524902602596769774444736'
  says: 'the DOLA the market holds for borrowers'
  for:
  - notes
- id: total-debt
  call: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  fn: 'totalDebt()(uint256)'
  is: '26701437174329907372643'
  says: 'the debt booked in the market'
  for:
  - notes
- id: collateral
  call: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  fn: 'collateral()(address)'
  is: '0x4e3fbd56cd56c3e72c1403e103b45db9da5b9d2b'
  says: 'the collateral token of the market'
  for:
  - notes
- id: collateral-symbol
  call: '0x4e3fbd56cd56c3e72c1403e103b45db9da5b9d2b'
  fn: 'symbol()(string)'
  is: 'CVX'
  says: 'the collateral token''s symbol'
  for:
  - notes
- id: no-upgrade
  selector: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
  fn: 'upgradeTo(address)'
  absent: true
  says: 'the market has no upgrade function, so a fix is a new market'
  for:
  - action
  - justification
- id: no-upgrade-call
  selector: '0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b'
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

- [withdrawOnBehalf](https://etherscan.io/address/0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b#code) accepts the call when ecrecover returns the named user, then pays that user's collateral from its escrow to the caller.
- [borrowOnBehalf](https://etherscan.io/address/0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b#code) books the debt to the named user and sends the market's DOLA to the caller.
- Borrowing is open in [this market](https://etherscan.io/address/0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b), and a withdrawal signed by a test key goes through at block 26,640,000.

## Reviewer notes

### Mechanism

withdrawOnBehalf (src/Market.sol, line 509) hashes an EIP-712 message over the caller, the user, the amount, the user's nonce and a deadline, recovers its signer with ecrecover (line 512) and requires it to be the user named in the call (line 535). withdrawInternal then checks the user's withdrawal limit (line 475) and that the user has no DBR deficit (line 476), and pays the amount from the user's escrow to the caller (line 478). borrowOnBehalf (line 435) runs the same check (line 461) and calls borrowInternal, which checks borrowPaused (line 403), the borrow controller and the user's credit limit, books the debt to the user and sends the market's DOLA to the caller (line 412). withdrawMaxOnBehalf (line 551) runs the same check and withdraws the user's whole withdrawal limit to the caller. No ERC-1271 path exists. A holder of a borrower's key withdraws the collateral the debt does not need, or borrows up to the credit limit and keeps the DOLA while the borrower keeps the debt.

### Checks

- eth_getCode at block 26,640,000: 13,108 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,640,000: no answer
- Sourcify/Blockscout/Routescan for 0xdc2265cbd15bed67b5f2c0b82e23fce4a07ddf6b: verified, name Market
- value at block 26,640,000: 0.00 ETH + 0 priced tokens = $0
- Signed calls at the block: a withdrawal signed by a fresh test key for its own address goes through when that address's predicted escrow is given stub code; the same signature for another user reverts with INVALID_SIGNER; a signed borrow passes the signature and reverts with "Exceeded credit limit".
- Live: signed withdrawals and signed borrows are both open at the block; the controller allows 500,000 DOLA more today with a minimum debt of 3,000 DOLA.
- Governance is the timelock 0x926df14a23be491164dcf93f4c468a50ef659d5b with a delay of 172,800 seconds; the pause guardian 0xe3ed95e130ad9e15643f5a5f232a3dae980784cd can pause borrowing, governance alone unpauses. The market has no upgrade function.
- Holdings at the block: the market holds about 524,903 DOLA to lend and books about 26,701 DOLA of debt; borrowers' CVX collateral (0x4e3fbd56cd56c3e72c1403e103b45db9da5b9d2b) sits in their escrows, not at this address.

### Questions

- What the borrowers' escrows of this market hold at the block is not read here, so the amount at stake and whose it is are open.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3208.
