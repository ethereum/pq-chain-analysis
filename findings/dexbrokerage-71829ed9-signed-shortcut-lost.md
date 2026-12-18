---
id: dexbrokerage-71829ed9-signed-shortcut-lost
format: 2
title: "DexBrokerage ETH payments stay limited to 2,300 gas"
status: confirmed
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71829ed960594f5e764b9854c89a308c70500432'
  name: DexBrokerage
  code: verified
  code_url: https://etherscan.io/address/0x71829ed960594f5e764b9854c89a308c70500432#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2fb9d0e07569a0f6614ca9ae4053ce0368ed0fbe'
value:
  usd: 90
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
evidence_level: source
checks:
- id: admin-withdraw
  source: '0x71829ed960594f5e764b9854c89a308c70500432'
  file: DexBrokerage.sol
  line: 241
  has: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) == user);
  says: adminWithdraw accepts the withdrawal only if the ECDSA signature recovers to the user
  for:
  - evidence-1
  - justification
  - what
- id: trade-sigs
  source: '0x71829ed960594f5e764b9854c89a308c70500432'
  file: DexBrokerage.sol
  lines:
  - 291
  - 292
  has: == tradeAddresses[3]);
  says: trade requires the maker's and the taker's ECDSA signatures
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0x71829ed960594f5e764b9854c89a308c70500432'
  file: DexBrokerage.sol
  lines:
  - 214
  - 219
  has: msg.sender.transfer(amount);
  says: withdraw pays the caller its own balance without a signature, ETH by a 2,300-gas transfer
  for: [action, evidence-2, justification, what, notes]
- id: release
  call: '0x71829ed960594f5e764b9854c89a308c70500432'
  fn: inactivityReleasePeriod()(uint256)
  is: '20000'
  says: the direct withdrawal waits 20,000 blocks after a depositor's last activity
  for:
  - action
  - evidence-2
  - what
- id: last-owner
  call: '0x71829ed960594f5e764b9854c89a308c70500432'
  fn: lastActiveTransaction(address)(uint256)
  args:
  - '0x2fb9d0e07569a0f6614ca9ae4053ce0368ed0fbe'
  is: '6536792'
  says: the owner was last active at block 6,536,792, long past the idle period
  for:
  - action
  - what
- id: owner
  call: '0x71829ed960594f5e764b9854c89a308c70500432'
  fn: owner()(address)
  is: '0x2fb9d0e07569a0f6614ca9ae4053ce0368ed0fbe'
  says: the owner
  for:
  - what
  - whose
- id: fee-account
  call: '0x71829ed960594f5e764b9854c89a308c70500432'
  fn: feeAccount()(address)
  is: '0xac68cfd125d8c47101c86dcc44bcafd06092f758'
  says: the fee account
  for:
  - what
  - whose
- id: admin-owner
  call: '0x71829ed960594f5e764b9854c89a308c70500432'
  fn: admins(address)(bool)
  args:
  - '0x2fb9d0e07569a0f6614ca9ae4053ce0368ed0fbe'
  is: 'true'
  says: the owner is an admin
  for:
  - what
- id: owner-nonce
  nonce: '0x2fb9d0e07569a0f6614ca9ae4053ce0368ed0fbe'
  is: 403
  says: the owner is a key that has sent 403 transactions
  for:
  - what
- id: owner-eoa
  code: '0x2fb9d0e07569a0f6614ca9ae4053ce0368ed0fbe'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x71829ed960594f5e764b9854c89a308c70500432'
  is: '50000000000000000'
  says: the contract holds 0.05 ETH
  for:
  - what
  - whose
- id: bal-owner
  call: '0x71829ed960594f5e764b9854c89a308c70500432'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x2fb9d0e07569a0f6614ca9ae4053ce0368ed0fbe'
  is: '49553108500000000'
  says: 0.0495531085 ETH is credited to the owner
  for:
  - what
  - whose
- id: bal-fee
  call: '0x71829ed960594f5e764b9854c89a308c70500432'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xac68cfd125d8c47101c86dcc44bcafd06092f758'
  is: '446891500000000'
  says: 0.0004468915 ETH is credited to the fee account; with the owner's, all 0.05 ETH held
  for:
  - what
  - whose
- id: no-1271
  bytecode: '0x71829ed960594f5e764b9854c89a308c70500432'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x71829ed960594f5e764b9854c89a308c70500432'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: no-sweep
  selector: '0x71829ed960594f5e764b9854c89a308c70500432'
  fn: transferAnyERC20Token(address,uint256)
  absent: true
  says: the code has no owner token sweep
  for:
  - notes
- id: no-emergency
  selector: '0x71829ed960594f5e764b9854c89a308c70500432'
  fn: emergencyWithdraw()
  absent: true
  says: the code has no emergency withdrawal
  for:
  - notes
- id: tx-admin-withdraw
  tx: '0xc6ed4d588bf013220bb9b065faabd628fcde0363d3b8689f19b72299f0db44ec'
  to: '0x71829ed960594f5e764b9854c89a308c70500432'
  ok: true
  says: an admin-relayed signed withdrawal succeeded
  for:
  - evidence-3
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
- who: r-71829ed9, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''still relays'' implies current use, but the only relay ever was block 6,536,792 (2018)
    and nothing has called it since; the card should say the signed path is open (live owner key, no pause) but
    dormant since 2018 (the card was edited after this answer)'
- who: reader-41, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DexBrokerage 0x71829ed9: signed withdrawals and trades are relayed by its admin, the owner''s live
    key, and checked with ECDSA only (no ERC-1271). INFORMATIONAL PQ-19 migration notice with impact funds-locked:
    the direct withdraw() opens after 20,000 idle blocks but pays ETH by a 2,300-gas transfer. Holds 0.05 ETH, exactly
    the owner''s and fee account''s credited balances (whose operator). Correction on the refuter''s objection:
    the card said the admin ''still relays'' them, which read as current use; the only relay on record is from 2018
    and nothing called it in the 90 days, so it now says the path is open but last used in 2018. The refuter''s
    answer is kept as refute-before-edit.json.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: adminWithdraw/trade ecrecover==user (lines 241, 291-292) beside signature-free withdraw with transfer (214-219); owner is live admin EOA; tx input is adminWithdraw 0x2295115b"
  claims: "12ca9ccc8d376749b32d8bf1aac2312759a51e1b2b2d514db7a29d511b5cbee0"
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "6b843dc8c166168b62ed78d4b1fe76ca5060e043f0bc47647ade3d6b7e173ad8"
related: []
---

## What happens

The direct withdrawal follows 20,000 idle blocks. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- [adminWithdraw](https://etherscan.io/address/0x71829ed960594f5e764b9854c89a308c70500432#code), line 241: the withdrawal counts only if `ecrecover(…) == user`; trade() checks maker and taker the same way.
- [withdraw](https://etherscan.io/address/0x71829ed960594f5e764b9854c89a308c70500432#code), lines 214-219: the caller withdraws without a signature after the idle period; ETH goes by `transfer`.
- A [signed withdrawal](https://etherscan.io/tx/0xc6ed4d588bf013220bb9b065faabd628fcde0363d3b8689f19b72299f0db44ec) relayed through adminWithdraw succeeded.

## Reviewer notes

### Mechanism

The direct withdrawal follows 20,000 idle blocks. withdraw pays the caller its own balance without a signature, ETH by a 2,300-gas transfer. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
