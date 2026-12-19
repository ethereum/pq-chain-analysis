---
id: dexpayments-1292463b-signed-shortcut-lost
format: 2
title: Dexpress Pay depositors whose accounts take real code lose signed withdrawals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed paths stop for a depositor with real code; the direct withdrawal stays open after
  a wait.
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
action: Ask depositors to withdraw before moving their accounts to real code; withdraw() needs no signature.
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
  for:
  - what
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
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the depositor sends requestHardWithdraw and withdraw itself after the wait (no signature), so its code runs first and warms it for the 2,300-gas transfer; the admin's signed withdrawal is vouched by the depositor's wallet when the admin calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the depositor sends requestHardWithdraw and withdraw itself after the wait (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "0afdcf044ccd050fa14ec879b8f5409b41b553e52712c3941d2df1f925cdd9f9"
related: []
---

## What happens

Dexpress Pay's ledger lets an admin pay out deposits or pay merchants on the depositor's ECDSA signature. Idle for years; its live owner could restart it. A depositor whose account takes real code loses both; it can withdraw alone after a wait, ETH only if its code takes a 2,300-gas transfer.

## Evidence

- [adminWithdraw and sendPayment](https://etherscan.io/address/0x1292463b22ed4cb340c737fbc046258fb428f27c#code) need the depositor's ECDSA signature; requestHardWithdraw and withdraw need none.
- The [owner](https://etherscan.io/address/0x2fb9d0e07569a0f6614ca9ae4053ce0368ed0fbe) has no code; it appoints admins, and admins set the wait, now 50,000 blocks.

## Reviewer notes

### Mechanism

adminWithdraw (lines 226-254, onlyAdmin) hashes (this, token, amount, user, nonce, gasCost), requires ecrecover of the eth_sign digest to equal the user named in the call (line 240), then debits the user's ledger balance and pays it out (ETH by user.transfer). sendPayment (lines 271-302, onlyAdmin) requires the recovered address to equal the customer (line 275) and moves the customer's ledger balance to the merchant, less a fee to feeAccount. Under EIP-8151 both fail for a depositor whose account has real code; an EIP-7702 delegation still recovers. The direct path stays: requestHardWithdraw (lines 172-177) once inactivityReleasePeriod blocks have passed since the last activity, then withdraw (lines 179-192) after another period, paying ETH by msg.sender.transfer (2,300 gas) and tokens by transfer. inactivityReleasePeriod is 50,000 at the block; an admin can set it between 6,000 and 100,000 (lines 194-199). The owner, an account without code (nonce 403), is also the fee account and appoints admins (setAdmin, line 201). Dormant: the two known ledger holders were last active at blocks 8,932,052 and 8,933,415 (November 2019); the dossier shows no call in the 90 days to the block. Nothing is paused: the owner or an admin can submit signed calls again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for depositors with code: the runtime code has no 0x1626ba7e magic and the source asks no contract.
- Ruled out: a fixed gas amount for the recovery: the scan found no constant gas on the two ecrecover calls and the source uses the plain ecrecover builtin.
- Ruled out: a closed signed path: the owner has no code and has sent 403 transactions, so it can still submit signed withdrawals and payments.
- Ruled out: signature-rechecked: the signature is checked in the same call that uses it, so it is not a voucher held by another party.
- Ruled out: a merchant payment has no direct equivalent inside the contract; nothing is locked by that, since the depositor can withdraw and pay outside it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
