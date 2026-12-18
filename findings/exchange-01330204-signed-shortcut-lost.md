---
id: exchange-01330204-signed-shortcut-lost
format: 2
title: "This exchange ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0x013302040c3bc03b68fbde41d10b93ccf5f561b2#code
  copies: 4
  family: 4379653ad3f912cf53d8c0dfc9499bed
value:
  usd: 3699
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
evidence_level: source
checks:
- id: sig-withdraw
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  line: 557
  has: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) == user);
  says: withdrawAdmin requires the user's ECDSA signature
  for:
  - evidence-1
  - justification
  - what
- id: sig-transfer
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  line: 610
  has: v, r, s) == from);
  says: transferTokens requires the sender's ECDSA signature
  for:
  - evidence-1
  - what
- id: sig-trade
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  lines:
  - 688
  - 689
  has: require(rightSigner == right.maker);
  says: trade requires both makers' ECDSA signatures
  for:
  - evidence-1
  - justification
  - what
- id: req
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  line: 578
  has: withdrawals.push(Withdrawal(msg.sender, address(token), amount, now, false));
  says: withdrawRequest records a withdrawal for the caller with no signature
  for:
  - action
  - evidence-2
  - what
- id: user-wd
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  lines:
  - 586
  - 593
  has: require(withdrawals[index].user == msg.sender);
  says: withdrawUser pays the caller its requested amount after the delay, with no signature
  for:
  - action
  - evidence-2
  - what
- id: delay
  call: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  fn: delay()(uint256)
  is: '86400'
  says: the direct withdrawal delay is one day
  for:
  - evidence-2
  - what
- id: deposit
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  lines:
  - 832
  - 833
  has: balanceOf[token][msg.sender] = balanceOf[token][msg.sender].add(amount);
  says: deposits are credited to the depositor
  for:
  - what
  - whose
- id: total-eth
  call: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  fn: tokensTotal(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '2049542190000000000'
  says: the ETH credited to depositors equals the contract's ETH balance
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  is: '2049542190000000000'
  says: the contract holds 2.0495 ETH
  for:
  - whose
- id: eth-transfer
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  line: 817
  has: user.transfer(amount);
  says: withdrawInternal sends ETH with a 2,300-gas transfer
  for: [evidence-2, justification, what, action, notes]
- id: user-wd-internal
  source: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  file: Exchange.sol
  line: 592
  has: withdrawInternal(withdrawals[index].token
  says: withdrawUser pays through withdrawInternal
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x013302040c3bc03b68fbde41d10b93ccf5f561b2'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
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
- who: r-01330204, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: ETH leaves only by user.transfer (2,300 gas) and every other path needs the user''s signature
    or an admin role, so impact is funds-locked, not liveness; pattern: trades and internal transfers have no direct
    path and ETH''s direct exit is a 2,300-gas transfer; PQ-16 fits, not PQ-19; what-2, evidence-2, justification:
    should say the direct withdrawal sends ETH with 2,300 gas, which an account with code may not accept (the card
    was edited after this answer)'
- who: reader-29, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Exchange (verified, IDEX-style): withdrawAdmin, transferTokens and trade need the depositor''s
    ECDSA signature (no ERC-1271); tokens leave directly by withdrawRequest then withdrawUser after a one-day delay,
    but ETH only by user.transfer (2,300 gas, line 817). Re-rated from LOW to INFORMATIONAL PQ-19 with impact funds-locked
    (AGENTS.md: the only ETH exit is a 2,300-gas transfer). The refuter''s impact and wording objections are taken;
    its PQ-16 objection is not: the direct withdrawal is the same act, as on the filed IDEX v1, R1Exchange and Joyso
    cards (PQ-19, funds-locked).'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block. Withdrawals have a direct path with no signature (withdrawRequest and withdrawUser), so PQ-19 as an INFORMATIONAL migration notice fits, and funds-locked follows the 2,300-gas ETH exit rule."
  claims: "5a98a41569d8bbb4f29981c9424fdb647bc89c8e3e3ca974c76ac24061332e19"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "b9e1dffe3f6300fa0e7e65f2fe2ace8a7c81fdb7575f3e005012b0fddd72c51c"
related: []
---

## What happens

The direct withdrawal follows a one-day request. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [withdrawAdmin, transferTokens and trade](https://etherscan.io/address/0x013302040c3bc03b68fbde41d10b93ccf5f561b2#code) require the recovered ECDSA signer to be the user or order maker.
- [withdrawRequest and withdrawUser](https://etherscan.io/address/0x013302040c3bc03b68fbde41d10b93ccf5f561b2#code) let a depositor withdraw directly after the delay; ETH goes by a 2,300-gas transfer.

## Reviewer notes

### Mechanism

The direct withdrawal follows a one-day request. withdrawInternal sends ETH with a 2,300-gas transfer. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
