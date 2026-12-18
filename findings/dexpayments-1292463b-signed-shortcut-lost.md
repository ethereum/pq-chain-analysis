---
id: dexpayments-1292463b-signed-shortcut-lost
format: 2
title: "Dexpress Pay ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  name: DexPayments
  project: dexpress-pay
  code: verified
  code_url: https://etherscan.io/address/0x1292463b22ed4cb340c737fbc046258fb428f27c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2fb9d0e07569a0f6614ca9ae4053ce0368ed0fbe'
value:
  usd: 17
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
evidence_level: source
checks:
- id: withdraw-sig
  source: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  file: DexPayments.sol
  line: 240
  has: v, r, s) == user);
  says: adminWithdraw requires the ECDSA-recovered address to be the user whose balance is withdrawn
  for:
  - evidence-1
  - justification
  - what
- id: admin-withdraw
  source: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  file: DexPayments.sol
  lines:
  - 242
  - 249
  has: user.transfer(amount);
  says: adminWithdraw debits the user's ledger balance and pays the user
  for:
  - what
- id: pay-sig
  source: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  file: DexPayments.sol
  line: 275
  has: v, rs[0], rs[1]) == paymentAddresses[2]);
  says: sendPayment requires the ECDSA-recovered address to be the paying customer
  for:
  - evidence-1
  - justification
  - what
- id: send-payment
  source: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  file: DexPayments.sol
  lines:
  - 287
  - 288
  has: tokens[paymentAddresses[0]][paymentAddresses[1]] = tokens[paymentAddresses[0]][paymentAddresses[1]].add(paymentValues[0]);
  says: sendPayment moves the customer's ledger balance to the merchant
  for:
  - what
- id: deposit
  source: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  file: DexPayments.sol
  line: 221
  has: tokens[address(0)][msg.sender] = tokens[address(0)][msg.sender].add(msg.value);
  says: deposits are credited to the depositor's ledger balance
  for:
  - what
  - whose
- id: direct
  source: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  file: DexPayments.sol
  lines:
  - 179
  - 188
  has: function withdraw(address token, uint256 amount) public returns (bool) {
  says: withdraw pays the caller its own balance with no signature, once a hard withdrawal was requested and the
    wait has passed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eth-transfer
  source: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  file: DexPayments.sol
  line: 186
  has: msg.sender.transfer(amount);
  says: withdraw pays ETH with a 2,300-gas transfer
  for: [what, justification, action, notes]
- id: hard-request
  source: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  file: DexPayments.sol
  lines:
  - 172
  - 175
  has: hardWithdrawRequested[msg.sender] = request;
  says: any depositor can request a hard withdrawal itself after the inactivity period
  for:
  - action
  - evidence-1
  - justification
  - what
- id: period
  call: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  fn: inactivityReleasePeriod()(uint256)
  args: []
  is: '50000'
  says: the wait is 50,000 blocks at the block
  for:
  - evidence-2
  - what
- id: set-period
  source: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  file: DexPayments.sol
  lines:
  - 194
  - 197
  has: function setInactivityReleasePeriod(uint256 expire) onlyAdmin public returns (bool) {
  says: an admin or the owner sets the wait, between 6,000 and 100,000 blocks
  for:
  - evidence-2
- id: set-admin
  source: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  file: DexPayments.sol
  line: 201
  has: function setAdmin(address admin, bool isAdmin) onlyOwner public {
  says: the owner appoints admins
  for:
  - evidence-2
  - what
- id: owner
  call: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  fn: owner()(address)
  args: []
  is: '0x2fb9d0e07569a0f6614ca9ae4053ce0368ed0fbe'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-code
  code: '0x2fb9d0e07569a0f6614ca9ae4053ce0368ed0fbe'
  is: empty
  says: the owner has no code
  for:
  - action
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x2fb9d0e07569a0f6614ca9ae4053ce0368ed0fbe'
  min: 403
  says: the owner has sent transactions
  for:
  - what
- id: fee-account
  call: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  fn: feeAccount()(address)
  args: []
  is: '0x2fb9d0e07569a0f6614ca9ae4053ce0368ed0fbe'
  says: the owner is also the fee account
  for:
  - whose
- id: owner-eth
  call: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x2fb9d0e07569a0f6614ca9ae4053ce0368ed0fbe'
  is: '2008800000000000'
  says: the owner and fee account holds 0.0020088 ETH on the ledger
  for:
  - whose
- id: owner-usdc
  call: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  fn: tokens(address,address)(uint256)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - '0x2fb9d0e07569a0f6614ca9ae4053ce0368ed0fbe'
  is: '275888'
  says: the owner and fee account holds 0.275888 USDC on the ledger
  for:
  - whose
- id: user-eth
  call: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x61349c6dbdb4433f17197e6d40b0c28686106652'
  is: '7200000000000000'
  says: another depositor holds 0.0072 ETH on the ledger
  for:
  - whose
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  is: '9208800000000000'
  says: the contract holds 0.0092088 ETH, the sum of the two ledger balances
  for:
  - whose
- id: no-1271
  bytecode: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 magic value
  for:
  - notes
- id: team
  source: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  file: DexPayments.sol
  line: 14
  has: 'Licensor: Dexpress Pay'
  says: the verified source names Dexpress Pay as its licensor
  for:
  - project
- id: signed-tx
  tx: '0x1dc1aa6dd686a7d72973cd76ecb7bc1fa7a21028331766d2dbcb16b36803b50f'
  to: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  ok: true
  says: a signed sendPayment from the owner succeeded at block 8,668,012
  for:
  - notes
- id: owner-last
  call: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  fn: lastActiveTransaction(address)(uint256)
  args:
  - '0x2fb9d0e07569a0f6614ca9ae4053ce0368ed0fbe'
  is: '8932052'
  says: the owner's ledger balance last moved at block 8,932,052 (November 2019)
  for:
  - what
- id: user-last
  call: '0x1292463b22ed4cb340c737fbc046258fb428f27c'
  fn: lastActiveTransaction(address)(uint256)
  args:
  - '0x61349c6dbdb4433f17197e6d40b0c28686106652'
  is: '8933415'
  says: the other known depositor last acted at block 8,933,415 (2019-11-14)
  for:
  - what
- id: amended-recovery
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A prior vouch covers one signature in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-1292463b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: dormancy: the card speaks as if the service runs; it should state that no signed call or ledger
    activity is seen since 2019 (blocks 8,932,052 and 8,933,415), while the owner, a live EOA, could resume it (the
    card was edited after this answer)'
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DexPayments: adminWithdraw and sendPayment need the depositor''s ECDSA signature; a timed direct
    withdraw stays open. PQ-19, INFORMATIONAL from LOW, funds-locked (2,300-gas exit). The refuter''s one point
    (idle since 2019, live owner could restart) is now stated with checks.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: adminWithdraw and sendPayment recover the depositor; requestHardWithdraw then withdraw is direct; lastActiveTransaction 8,932,052 and 8,933,415"
  claims: "0afdcf044ccd050fa14ec879b8f5409b41b553e52712c3941d2df1f925cdd9f9"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "e771ed529676b586c50f9d6ddb64a150f577ac600f9a8944cb5149bb001e96f4"
related: []
---

## What happens

The caller first requests the direct withdrawal. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [adminWithdraw and sendPayment](https://etherscan.io/address/0x1292463b22ed4cb340c737fbc046258fb428f27c#code) need the depositor's ECDSA signature; requestHardWithdraw and withdraw need none.
- The [owner](https://etherscan.io/address/0x2fb9d0e07569a0f6614ca9ae4053ce0368ed0fbe) has no code; it appoints admins, and admins set the wait, now 50,000 blocks.

## Reviewer notes

### Mechanism

The caller first requests the direct withdrawal. withdraw pays ETH with a 2,300-gas transfer. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
