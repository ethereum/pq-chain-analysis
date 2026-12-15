---
id: cashierwithdraw-864baf88-rotate-signer-before-migrating
format: 2
title: Cashier withdrawals stop if its receipt signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x864baf888cbb1ab19510823a8efb9a6a8b00935c'
  name: CashierWithdraw
  code: verified
  code_url: https://etherscan.io/address/0x864baf888cbb1ab19510823a8efb9a6a8b00935c#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setAuthorizedSigner before that key's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x864baf888cbb1ab19510823a8efb9a6a8b00935c'
  file: contracts/CashierWithdraw.sol
  line: 42
  has: return data.toEthSignedMessageHash().recover(signature) == account;
  says: the signature is recovered with ECDSA and compared with the given account
  for:
  - evidence-1
  - justification
  - what
- id: uses-signer
  source: '0x864baf888cbb1ab19510823a8efb9a6a8b00935c'
  file: contracts/CashierWithdraw.sol
  lines:
  - 76
  - 78
  has: if (!_verifySignature(message, signature, authorizedSigner)) {
  says: withdrawWithReceipt reverts unless the stored authorizedSigner signed the receipt
  for:
  - evidence-1
  - justification
  - what
- id: setter-src
  source: '0x864baf888cbb1ab19510823a8efb9a6a8b00935c'
  file: contracts/CashierWithdraw.sol
  lines:
  - 53
  - 55
  has: function setAuthorizedSigner(address _authorizedSigner) public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: an admin-role holder replaces the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x864baf888cbb1ab19510823a8efb9a6a8b00935c'
  fn: authorizedSigner()(address)
  is: '0xc6c1b0545ea21aae192339a7bd6044d8695019dd'
  says: the stored signer at the block
  for:
  - what
- id: signer-eoa
  code: '0xc6c1b0545ea21aae192339a7bd6044d8695019dd'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: admin-role
  call: '0x864baf888cbb1ab19510823a8efb9a6a8b00935c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x1a7acdb9f17c0ad456d34dd6203c6edc59a771b1'
  is: true
  says: 0x1a7a…71b1 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-eoa
  code: '0x1a7acdb9f17c0ad456d34dd6203c6edc59a771b1'
  is: empty
  says: the role holder is an account without code
  for:
  - notes
- id: admin-nonce
  nonce: '0x1a7acdb9f17c0ad456d34dd6203c6edc59a771b1'
  is: 20
  says: the role holder has sent 20 transactions
  for:
  - notes
- id: rotate-ok
  call: '0x864baf888cbb1ab19510823a8efb9a6a8b00935c'
  data: '0xd279b0ca0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1a7acdb9f17c0ad456d34dd6203c6edc59a771b1'
  is: 0x
  says: the role holder's setAuthorizedSigner call succeeds at the block
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x864baf888cbb1ab19510823a8efb9a6a8b00935c'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - evidence-2
  - what
- id: paused-attempt
  call: '0x864baf888cbb1ab19510823a8efb9a6a8b00935c'
  data: '0x3a44ccc1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xd93c0665'
  says: a withdrawal attempt reverts with EnforcedPause at the block
  for:
  - evidence-2
  - what
- id: unpause-ok
  call: '0x864baf888cbb1ab19510823a8efb9a6a8b00935c'
  data: '0x3f4ba83a'
  from: '0x1a7acdb9f17c0ad456d34dd6203c6edc59a771b1'
  is: 0x
  says: the role holder's unpause call succeeds at the block
  for:
  - evidence-2
  - what
- id: blocklist-src
  source: '0x864baf888cbb1ab19510823a8efb9a6a8b00935c'
  file: contracts/CashierWithdraw.sol
  lines:
  - 120
  - 122
  has: function blocklistReceipt(bytes16 receiptId) public onlyRole(DEFAULT_ADMIN_ROLE) {
  says: an admin-role holder marks any receipt as paid out
  for:
  - notes
- id: blocklist-ok
  call: '0x864baf888cbb1ab19510823a8efb9a6a8b00935c'
  data: '0xe34a7cf90000000000000000000000000000000100000000000000000000000000000000'
  from: '0x1a7acdb9f17c0ad456d34dd6203c6edc59a771b1'
  is: 0x
  says: the role holder's blocklistReceipt call succeeds at the block
  for:
  - notes
- id: no-1271
  selector: '0x864baf888cbb1ab19510823a8efb9a6a8b00935c'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: treasury
  call: '0x864baf888cbb1ab19510823a8efb9a6a8b00935c'
  fn: payoutTreasury()(address)
  is: '0x1a7acdb9f17c0ad456d34dd6203c6edc59a771b1'
  says: payouts are drawn from 0x1a7a…71b1
  for:
  - notes
- id: token
  call: '0x864baf888cbb1ab19510823a8efb9a6a8b00935c'
  fn: payoutToken()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: payouts are in USDC
  for:
  - notes
- id: allowance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: allowance(address,address)(uint256)
  args:
  - '0x1a7acdb9f17c0ad456d34dd6203c6edc59a771b1'
  - '0x864baf888cbb1ab19510823a8efb9a6a8b00935c'
  is: '999989842600'
  says: the treasury allows this contract 999,989.8426 USDC
  for:
  - notes
- id: treasury-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a7acdb9f17c0ad456d34dd6203c6edc59a771b1'
  is: '727716255'
  says: the treasury holds 727.716255 USDC
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x864baf888cbb1ab19510823a8efb9a6a8b00935c'
  is: '0'
  says: this contract holds no ETH
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x864baf888cbb1ab19510823a8efb9a6a8b00935c'
  is: '0'
  says: this contract holds no USDC
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-864baf88, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-113, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only receipt check against a replaceable stored signer, dormant while paused
    and the role holder can unpause; PQ-17 INFORMATIONAL.'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawWithReceipt checks ECDSA against authorizedSigner (CashierWithdraw.sol:42,76), setAuthorizedSigner and unpause succeed from the admin, and paused() is true: dormant, rotatable"
  claims: "8f8e81453965a0c961977d79eb764cbcc14f753cf6128018c39e272369945b07"
related: []
---

## What happens

A withdrawal pays a receipt only when its ECDSA signature recovers the stored signer; if that key's account takes real code, withdrawals fail until the admin sets a new signer. An EIP-7702 delegation keeps working. The path is dormant: withdrawals are paused, and the admin can unpause them.

## Evidence

- [withdrawWithReceipt](https://etherscan.io/address/0x864baf888cbb1ab19510823a8efb9a6a8b00935c#code) reverts unless the ECDSA signature recovers authorizedSigner; setAuthorizedSigner replaces it.
- [The contract](https://etherscan.io/address/0x864baf888cbb1ab19510823a8efb9a6a8b00935c#readContract) is paused; a withdrawal reverts with EnforcedPause, and the admin's unpause call succeeds.

## Reviewer notes

### Mechanism

withdrawWithReceipt (CashierWithdraw.sol, lines 65-97) runs only when not paused, hashes the receipt with the caller's address, and reverts unless _verifySignature (lines 41-43), OpenZeppelin ECDSA.recover of the signed-message hash, returns authorizedSigner (line 76). It then pays payoutToken from payoutTreasury to the caller by transferFrom (line 94). setAuthorizedSigner (lines 53-55), unpause (lines 49-51) and blocklistReceipt (lines 120-122) need DEFAULT_ADMIN_ROLE. At the block the signer is 0xc6c1…19dd, an account without code; the role is held by 0x1a7a…71b1, an account without code with nonce 20, which is also payoutTreasury; payoutToken is USDC; the treasury allows this contract 999,989.8426 USDC and holds 727.716255 USDC.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds no isValidSignature selector, and the check is ECDSA.recover alone (line 42).
- Ruled out: a closed path: paused() is true, but the role holder's unpause call succeeds at the block, so a live key can reopen it.
- Ruled out: a rated finding for receipts users hold: the admin can already void any receipt with blocklistReceipt (its call succeeds), so the signer migrating adds nothing.
- Ruled out: a signer that is already a contract: the signer address has no code at the block.
- Ruled out: holdings at this address: 0 ETH and 0 USDC at the block; payouts come from the treasury's allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
