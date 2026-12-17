---
id: market-b907dcc9-on-behalf-signature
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
  address: "0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a"
  name: "Market"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a#code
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
  code: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  is: 'contract'
  bytes: 15387
  says: 'the market is a contract of 15,387 bytes at the block'
  for:
  - notes
- id: withdraw-fn
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: 'src/Market.sol'
  line: 504
  has: 'function withdrawOnBehalf(address from, uint amount, uint deadline, uint8 v, bytes32 r, bytes32 s) public {'
  says: 'withdrawOnBehalf takes a user, an amount and an ECDSA signature'
  for:
  - what
  - evidence-1
- id: withdraw-recover
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: 'src/Market.sol'
  line: 507
  has: 'address recoveredAddress = ecrecover('
  says: 'withdrawOnBehalf recovers the signer with ecrecover'
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-from
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: 'src/Market.sol'
  lines: [530, 531]
  has: 'require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER"); withdrawInternal(from, msg.sender, amount);'
  says: 'the recovered signer must be the named user, and the withdrawal goes to the caller'
  for:
  - what
  - evidence-1
  - justification
- id: pay-caller
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: 'src/Market.sol'
  line: 473
  has: 'escrow.pay(to, amount);'
  says: 'withdrawInternal pays from the user''s escrow to the given recipient'
  for:
  - what
  - evidence-1
- id: borrow-fn
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: 'src/Market.sol'
  lines: [456, 457]
  has: 'require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER"); borrowInternal(from, msg.sender, amount);'
  says: 'borrowOnBehalf accepts the named user''s ECDSA signature and borrows for that user to the caller'
  for:
  - what
  - evidence-2
  - justification
- id: borrow-recover
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: 'src/Market.sol'
  line: 433
  has: 'address recoveredAddress = ecrecover('
  says: 'borrowOnBehalf recovers the signer with ecrecover'
  for:
  - what
  - evidence-2
- id: dola-to-caller
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: 'src/Market.sol'
  line: 407
  has: 'dola.transfer(to, amount);'
  says: 'borrowInternal sends the market''s DOLA to the recipient'
  for:
  - what
  - evidence-2
- id: no-1271
  bytecode: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  has: '1626ba7e'
  absent: true
  says: 'the code holds no ERC-1271 isValidSignature selector'
  for:
  - what
  - justification
- id: test-withdraw
  call: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  fn: 'withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()'
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '27'
  - '0x8134a1dfe74bd2eeb122ea1889cbb7f093a8b92c998a6482d5c3029a3f5f1933'
  - '0x735dbf2884c599a0cff027ad5cc801cc910f8f302826c77d14f904f614a73c18'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: '0x'
  override:
    '0xd878a472e99cb5d3d735413ff21a3db79be5f586':
      code: '0x60206000f3'
    '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000d878a472e99cb5d3d735413ff21a3db79be5f586'
  says: 'a withdrawal signed by a test key for its own address goes through, with a stub escrow for that address'
  for:
  - what
  - evidence-3
  - notes
- id: test-withdraw-wrong
  call: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  fn: 'withdrawOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()'
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '27'
  - '0x8134a1dfe74bd2eeb122ea1889cbb7f093a8b92c998a6482d5c3029a3f5f1933'
  - '0x735dbf2884c599a0cff027ad5cc801cc910f8f302826c77d14f904f614a73c18'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: 'INVALID_SIGNER'
  override:
    '0xd878a472e99cb5d3d735413ff21a3db79be5f586':
      code: '0x60206000f3'
    '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000d878a472e99cb5d3d735413ff21a3db79be5f586'
  says: 'the same signature offered for another user is refused'
  for:
  - what
  - notes
- id: test-borrow
  call: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  fn: 'borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()'
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '0'
  - '1800000000'
  - '28'
  - '0x765581b58e705a52ca436ce6b676ed2c33cab74c688a3b5a8c65bec10d51faed'
  - '0x4d6abe3714ead64572642baf2813c13261eb643797ce13004e3ce5810924ad44'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: 'Borrowing is paused'
  override:
    '0xd878a472e99cb5d3d735413ff21a3db79be5f586':
      code: '0x60206000f3'
    '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000d878a472e99cb5d3d735413ff21a3db79be5f586'
  says: 'a borrow signed by the test key passes the signature and stops at the pause'
  for:
  - evidence-2
  - evidence-3
  - notes
- id: test-borrow-wrong
  call: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  fn: 'borrowOnBehalf(address,uint256,uint256,uint8,bytes32,bytes32)()'
  args:
  - '0x00000000000000000000000000000000000c0ffe'
  - '0'
  - '1800000000'
  - '28'
  - '0x765581b58e705a52ca436ce6b676ed2c33cab74c688a3b5a8c65bec10d51faed'
  - '0x4d6abe3714ead64572642baf2813c13261eb643797ce13004e3ce5810924ad44'
  from: '0x00000000000000000000000000000000000c0ffe'
  reverts_with: 'INVALID_SIGNER'
  override:
    '0xd878a472e99cb5d3d735413ff21a3db79be5f586':
      code: '0x60206000f3'
    '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000d878a472e99cb5d3d735413ff21a3db79be5f586'
  says: 'the same borrow signature offered for another user is refused'
  for:
  - what
  - notes
- id: withdraw-max
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: 'src/Market.sol'
  lines: [571, 572]
  has: 'require(recoveredAddress != address(0) && recoveredAddress == from, "INVALID_SIGNER"); withdrawInternal(from, msg.sender, getWithdrawalLimitInternal(from));'
  says: 'withdrawMaxOnBehalf withdraws the named user''s whole limit to the caller on the same check'
  for:
  - notes
- id: test-withdraw-max
  call: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  fn: 'withdrawMaxOnBehalf(address,uint256,uint8,bytes32,bytes32)()'
  args:
  - '0xea554efdb78936574cdd95c8debe8e9189aae9b8'
  - '1800000000'
  - '28'
  - '0x67ae1da94796ec7474e694b30323ad1d4a585c1bd55f96ec3c64298f9ab85e95'
  - '0x68cac540bdf6cbec4f559e6d8ec84f3d8c2fa7e6a308b30a5d6d951cd19f7902'
  from: '0x00000000000000000000000000000000000c0ffe'
  is: '0x'
  override:
    '0xd878a472e99cb5d3d735413ff21a3db79be5f586':
      code: '0x60206000f3'
    '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a':
      stateDiff:
        '0x0bca5d230f8945479c84419922812369db8713be90b5a416793aab0b87237f13': '0x000000000000000000000000d878a472e99cb5d3d735413ff21a3db79be5f586'
  says: 'a full withdrawal signed by the test key goes through with the stub escrow'
  for:
  - notes
- id: limit-guard
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: 'src/Market.sol'
  line: 470
  has: 'require(limit >= amount, "Insufficient withdrawal limit");'
  says: 'a withdrawal is capped by the user''s withdrawal limit'
  for:
  - notes
- id: deficit-guard
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: 'src/Market.sol'
  line: 471
  has: 'require(dbr.deficitOf(from) == 0'
  says: 'a withdrawal needs the user to have no DBR deficit'
  for:
  - notes
- id: pause-guard
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: 'src/Market.sol'
  line: 398
  has: 'require(!borrowPaused, "Borrowing is paused");'
  says: 'borrowing stops while borrowPaused is set'
  for:
  - notes
- id: paused
  call: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  fn: 'borrowPaused()(bool)'
  is: 'true'
  says: 'borrowing is paused at the block'
  for:
  - evidence-3
  - notes
- id: pause-who
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: 'src/Market.sol'
  line: 222
  has: 'require(msg.sender == pauseGuardian || msg.sender == gov'
  says: 'the pause guardian or governance can pause borrowing'
  for:
  - notes
  - action
- id: unpause-who
  source: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  file: 'src/Market.sol'
  line: 224
  has: 'require(msg.sender == gov, "Only governance can unpause");'
  says: 'governance alone unpauses borrowing'
  for:
  - notes
- id: gov
  call: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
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
  call: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  fn: 'pauseGuardian()(address)'
  is: '0xe3ed95e130ad9e15643f5a5f232a3dae980784cd'
  says: 'the pause guardian of the market'
  for:
  - notes
- id: controller
  call: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  fn: 'borrowController()(address)'
  is: '0x01eca33e20a4c379bd8a5361f896a7dd2bae4ce8'
  says: 'the borrow controller the market asks'
  for:
  - notes
- id: dola-held
  call: '0x865377367054516e17014ccded1e7d814edc9ce4'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  is: '7890188813'
  says: 'the DOLA the market holds for borrowers'
  for:
  - notes
- id: total-debt
  call: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  fn: 'totalDebt()(uint256)'
  is: '0'
  says: 'the debt booked in the market'
  for:
  - notes
- id: collateral
  call: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  fn: 'collateral()(address)'
  is: '0x6691dbb44154a9f23f8357c56fc9ff5548a8bdc4'
  says: 'the collateral token of the market'
  for:
  - notes
- id: collateral-symbol
  call: '0x6691dbb44154a9f23f8357c56fc9ff5548a8bdc4'
  fn: 'symbol()(string)'
  is: 'deUSD/DOLA'
  says: 'the collateral token''s symbol'
  for:
  - notes
- id: no-upgrade
  selector: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
  fn: 'upgradeTo(address)'
  absent: true
  says: 'the market has no upgrade function, so a fix is a new market'
  for:
  - action
  - justification
- id: no-upgrade-call
  selector: '0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a'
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
related:
- market-b907dcc9-signed-shortcut-lost
---

## What happens

This lending market keeps each borrower's collateral in an escrow. withdrawOnBehalf and borrowOnBehalf act for the user named in the call when ecrecover returns that user, so whoever computes a borrower's key takes the collateral or borrows DOLA against it. Borrowing is paused; withdrawals are not.

## Evidence

- [withdrawOnBehalf](https://etherscan.io/address/0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a#code) accepts the call when ecrecover returns the named user, then pays that user's collateral from its escrow to the caller.
- [borrowOnBehalf](https://etherscan.io/address/0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a#code) books the debt to the named user and sends the market's DOLA to the caller.
- Borrowing is paused in [this market](https://etherscan.io/address/0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a), but a withdrawal signed by a test key still goes through at block 26,640,000.

## Reviewer notes

### Mechanism

withdrawOnBehalf (src/Market.sol, line 504) hashes an EIP-712 message over the caller, the user, the amount, the user's nonce and a deadline, recovers its signer with ecrecover (line 507) and requires it to be the user named in the call (line 530). withdrawInternal then checks the user's withdrawal limit (line 470) and that the user has no DBR deficit (line 471), and pays the amount from the user's escrow to the caller (line 473). borrowOnBehalf (line 430) runs the same check (line 456) and calls borrowInternal, which checks borrowPaused (line 398), the borrow controller and the user's credit limit, books the debt to the user and sends the market's DOLA to the caller (line 407). withdrawMaxOnBehalf (line 546) runs the same check and withdraws the user's whole withdrawal limit to the caller. No ERC-1271 path exists. A holder of a borrower's key withdraws the collateral the debt does not need, or borrows up to the credit limit and keeps the DOLA while the borrower keeps the debt.

### Checks

- eth_getCode at block 26,640,000: 15,387 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,640,000: no answer
- Sourcify/Blockscout/Routescan for 0xb907dcc926b5991a149d04cb7c0a4a25dc2d8f9a: verified, name Market
- value at block 26,640,000: 0.00 ETH + 0 priced tokens = $0
- Signed calls at the block: a withdrawal signed by a fresh test key for its own address goes through when that address's predicted escrow is given stub code; the same signature for another user reverts with INVALID_SIGNER; a signed borrow passes the signature and reverts with "Borrowing is paused".
- Live or closed: signed withdrawals are live (no pause guards them); signed borrows are closed while borrowPaused is set, which governance can clear through pauseBorrows(false).
- Governance is the timelock 0x926df14a23be491164dcf93f4c468a50ef659d5b with a delay of 172,800 seconds; the pause guardian 0xe3ed95e130ad9e15643f5a5f232a3dae980784cd can pause borrowing, governance alone unpauses. The market has no upgrade function.
- Holdings at the block: the market holds less than 1 DOLA to lend and books 0 DOLA of debt; borrowers' deUSD/DOLA collateral (0x6691dbb44154a9f23f8357c56fc9ff5548a8bdc4) sits in their escrows, not at this address.

### Questions

- What the borrowers' escrows of this market hold at the block is not read here, so the amount at stake and whose it is are open.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26640000.
- 2026-12-17: judgment written for #3208.
