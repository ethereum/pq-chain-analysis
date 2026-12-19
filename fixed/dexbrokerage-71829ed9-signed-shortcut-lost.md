---
id: dexbrokerage-71829ed9-signed-shortcut-lost
format: 2
title: DexBrokerage depositors lose signed withdrawals if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a depositor moves to real code; withdraw() needs no signature but pays with 2,300
  gas.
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
action: Withdraw ETH with withdraw() before moving a depositor account to real code, unless that code accepts a
  2,300-gas transfer.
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
  for:
  - action
  - evidence-2
  - justification
  - what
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
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the depositor sends withdraw itself after the idle period (no signature), so its code runs first and warms it for the 2,300-gas transfer; the admin's signed withdrawal is vouched by the depositor's wallet when the admin calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the depositor sends withdraw itself after the idle period (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "12ca9ccc8d376749b32d8bf1aac2312759a51e1b2b2d514db7a29d511b5cbee0"
related: []
---

## What happens

DexBrokerage holds 0.05 ETH credited to its owner and fee account. Its admin, the owner's live key, can relay withdrawals and trades depositors sign with ECDSA: open, last used 2018. A depositor whose account takes real code loses it; withdraw() still pays after 20,000 idle blocks, with 2,300 gas.

## Evidence

- [adminWithdraw](https://etherscan.io/address/0x71829ed960594f5e764b9854c89a308c70500432#code), line 241: the withdrawal counts only if `ecrecover(…) == user`; trade() checks maker and taker the same way.
- [withdraw](https://etherscan.io/address/0x71829ed960594f5e764b9854c89a308c70500432#code), lines 214-219: the caller withdraws without a signature after the idle period; ETH goes by `transfer`.
- A [signed withdrawal](https://etherscan.io/tx/0xc6ed4d588bf013220bb9b065faabd628fcde0363d3b8689f19b72299f0db44ec) relayed through adminWithdraw succeeded.

## Reviewer notes

### Mechanism

adminWithdraw (lines 227-256) is onlyAdmin; it hashes (this, token, amount, user, nonce), marks it withdrawn, requires ecrecover of the eth-signed hash to equal user, then debits user and sends ETH by user.transfer (2,300 gas) or tokens by transfer. trade (lines 281-362) is onlyAdmin and requires ecrecover of the maker's order hash and the taker's trade hash to equal maker and taker (lines 291-292), then moves internal balances. withdraw (lines 214-225) needs no signature: msg.sender may withdraw once inactivityReleasePeriod (20,000 blocks at the block) has passed since its lastActiveTransaction, and ETH again goes by transfer. Under EIP-8151 a depositor whose account has real code fails both ecrecover checks; an EIP-7702 delegation still recovers. Its direct exit stays, but pays ETH with 2,300 gas, so new code that needs more to receive leaves the ETH stuck. No pause, cap or phase guards the signed path; admins are set by setAdmin (onlyOwner); the owner is admin and an EOA with nonce 403. The 0.05 ETH held equals the owner's internal balance plus the fee account's (both EOAs).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: both checks compare ecrecover's result with the user directly (lines 241, 291-292), and the code holds neither isValidSignature selector.
- Ruled out: an owner sweep: the source has no function that moves funds other than withdraw and adminWithdraw, and the code has no transferAnyERC20Token or emergencyWithdraw selector.
- Ruled out: a rated issue that breaks by itself: no fixed gas amount is passed to ecrecover (scanner: none), and the dossier lists no replays.
- Ruled out: token holdings: Etherscan's tokentx, tokennfttx and token1155tx lists for the address to block 26,438,999 are empty (a lead); the card claims no token balance either way.
- Ruled out: dormancy: the scaffold counts no transaction in the 90 days to the block; Etherscan lists seven transactions, all from the owner in 2018 (blocks 6,498,876 to 6,536,792).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
