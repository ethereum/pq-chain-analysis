---
id: r1exchange-7b45a572-entry-by-own-signature-only
format: 2
title: "R1Exchange ETH payments stay limited to 2,300 gas"
status: candidate
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  name: R1Exchange
  code: verified
  code_url: https://etherscan.io/address/0x7b45a572ea991887a01fd919c05edf1cac79c311#code
  copies: 2
  family: d556a97c0f05d2eaf51eb07fee318a28
  upgradeable: 'no'
  admin: '0xfe2d982f5b8f7281dd665f153a1b9f5bd64645e7'
value:
  usd: 1185
  basis: held
activity: {}
impact: funds-locked
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
evidence_level: source
checks:
- id: ec-maker
  source: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  file: R1Exchange.sol
  line: 361
  has: v[0], r[0], s[0]) == makerOrder.user);
  says: trade requires the maker's ECDSA signature to recover to the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ec-taker
  source: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  file: R1Exchange.sol
  line: 362
  has: v[1], r[1], s[1]) == takerOrder.user);
  says: trade requires the taker's ECDSA signature to recover to the taker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: only-admin-trade
  source: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  file: R1Exchange.sol
  lines:
  - 314
  - 324
  has: onlyAdmin
  says: only an admin can submit a trade
  for:
  - evidence-1
  - what
- id: ec-withdraw
  source: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  file: R1Exchange.sol
  line: 247
  has: v, r, s) == user);
  says: adminWithdraw requires the user's ECDSA signature to recover to the user
  for:
  - what
- id: only-admin-withdraw
  source: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  file: R1Exchange.sol
  lines:
  - 231
  - 235
  has: onlyAdmin
  says: only an admin can submit a signed withdrawal
  for:
  - notes
- id: withdraw-no-limit
  source: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  file: R1Exchange.sol
  lines:
  - 209
  - 218
  has: require(msg.sender.send(amount));
  says: withdrawNoLimit pays the caller from its own balance, with no signature, when withdrawals are enabled
  for:
  - evidence-2
  - what
- id: enabled
  call: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  fn: withdrawEnabled()(bool)
  is: true
  says: direct withdrawals are switched on at this address
  for:
  - evidence-2
- id: stop
  call: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  fn: stop()(bool)
  is: false
  says: trading is not stopped at this address
  for:
  - evidence-2
- id: withdraw
  source: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  file: R1Exchange.sol
  lines:
  - 187
  - 205
  has: safeSub(block.timestamp, latestApply[token][msg.sender]) > applyWait
  says: withdraw pays the caller once applyWait has passed since its application, with no signature
  for:
  - what
- id: apply
  call: '0xe18898c76a39ba4cd46a544b87ebe1166fbe7052'
  fn: applyWait()(uint256)
  is: 86400
  says: the copy's wait between an application and a withdrawal is one day
  for:
  - notes
- id: copy-disabled
  call: '0xe18898c76a39ba4cd46a544b87ebe1166fbe7052'
  fn: withdrawEnabled()(bool)
  is: false
  says: direct withdrawals without a wait are off at the copy
  for:
  - notes
- id: deposit
  source: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  file: R1Exchange.sol
  line: 146
  has: tokenList[0][msg.sender] = safeAdd(tokenList[0][msg.sender], msg.value);
  says: deposits are credited to the depositor's own balance
  for:
  - notes
- id: send-withdraw
  source: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  file: R1Exchange.sol
  line: 200
  has: require(msg.sender.send(amount));
  says: withdraw pays ETH with send, which forwards 2,300 gas
  for: [action, evidence-3, justification, what, notes]
- id: send-nolimit
  source: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  file: R1Exchange.sol
  line: 213
  has: require(msg.sender.send(amount));
  says: withdrawNoLimit pays ETH with send, which forwards 2,300 gas
  for:
  - action
  - evidence-3
  - justification
- id: send-admin
  source: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  file: R1Exchange.sol
  line: 252
  has: require(user.send(amount));
  says: adminWithdraw pays ETH with send, which forwards 2,300 gas
  for:
  - action
  - evidence-3
  - justification
- id: fee-withdraw
  source: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  file: R1Exchange.sol
  line: 249
  has: tokenList[token][feeAccount] = safeAdd(tokenList[token][feeAccount], fee);
  says: withdrawal fees are credited to a fee account in the depositors' ledger
  for:
  - notes
- id: fee-token
  source: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  file: R1Exchange.sol
  line: 412
  has: tokenList[order.feeToken][feeAccount] = safeAdd(
  says: trade fees paid in a fee token are credited to a fee account in the same ledger
  for:
  - notes
- id: fee-buy
  source: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  file: R1Exchange.sol
  line: 417
  has: tokenList[order.tokenBuy][feeAccount] = safeAdd(
  says: trade fees taken from the bought token are credited to a fee account in the same ledger
  for:
  - notes
- id: batch-admin
  source: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  file: R1Exchange.sol
  lines:
  - 421
  - 431
  has: trade(addresses[i], values[i], v[i], r[i], s[i]);
  says: batchTrade is admin-only and only loops over trade
  for:
  - what
- id: balance-internal
  source: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  file: R1Exchange.sol
  line: 367
  has: function balance(Order makerOrder, Order takerOrder, address feeAccount, uint256 tradeAmount) internal {
  says: the balance swap of a trade is internal; no public function trades
  for:
  - evidence-1
  - justification
  - what
- id: send-refund
  source: '0x7b45a572ea991887a01fd919c05edf1cac79c311'
  file: R1Exchange.sol
  line: 440
  has: require(user.send(amount));
  says: the admin refund pays ETH with send, which forwards 2,300 gas
  for:
  - action
  - evidence-3
  - justification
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
- who: r-7b45a572, the row's refuter
  date: 2026-11-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: claude-main, the reader who settled the row
  date: 2026-11-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from signed-shortcut-lost to entry-by-own-signature-only (PQ-21), like Hydro, after two returns:
    trading needs both traders'' ECDSA signatures and has no direct call; impact funds-locked for ETH (every ETH
    payout is a 2,300-gas send); whose empty (fee accounts share the depositors'' ledger). A fresh refuter agrees;
    sheet read by Claude. INFORMATIONAL; candidate (admins cannot be listed without logs).'
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "aa7a42b6e96c572addb0af13155efc01d09d1b4444426dbe6906da47f2d3f5fc"
related: []
---

## What happens

Direct withdrawal is switched on. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [trade](https://etherscan.io/address/0x7b45a572ea991887a01fd919c05edf1cac79c311#code) is admin-only, needs both recovered signers to equal the named traders, and moves balances internally.
- [withdrawNoLimit](https://etherscan.io/address/0x7b45a572ea991887a01fd919c05edf1cac79c311#code) pays the caller with no signature and is switched on here; trading is not stopped.
- [Every ETH payout](https://etherscan.io/address/0x7b45a572ea991887a01fd919c05edf1cac79c311#code) (withdraw, withdrawNoLimit, signed withdrawal, refund) uses send, which forwards 2,300 gas.

## Reviewer notes

### Mechanism

Direct withdrawal is switched on. withdraw pays ETH with send, which forwards 2,300 gas. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### Questions

- How much of the balance belongs to depositors and how much to the operator's fee accounts: trade and withdrawal fees are credited to fee accounts in the same ledger as deposits (lines 249, 412, 417), and the fee accounts cannot be listed without a log scan.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
