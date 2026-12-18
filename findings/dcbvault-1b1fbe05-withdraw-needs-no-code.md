---
id: dcbvault-1b1fbe05-withdraw-needs-no-code
format: 2
title: Stakers who move their account to code can no longer withdraw from this vault
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a staker moves its account to code; then only an upgrade by the proxy's owner frees it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x1b1fbe05f20c6e021ea5699ad6d6bc81088e4955"
  name: "DCBVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1b1fbe05f20c6e021ea5699ad6d6bc81088e4955#code
  proxy_of: "0xba7ea179246643ee2ecf3846ab296b2677b61a3c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3ae37779704416309f93096b6402edf6b50d8214"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: liveness
action: Tell stakers to withdraw before they move their accounts to code, or upgrade the vault to drop the code check.
evidence_level: source
checks:
- id: gate
  source: "0xba7ea179246643ee2ecf3846ab296b2677b61a3c"
  file: DCBVault.sol
  line: 84
  has: "require(msg.sender == tx.origin && msg.sender.code.length == 0, \"contract not allowed\");"
  says: notContract refuses any caller with code
  for: [what, evidence-1, justification]
- id: withdraw-gated
  source: "0xba7ea179246643ee2ecf3846ab296b2677b61a3c"
  file: DCBVault.sol
  line: 313
  has: "function withdraw(uint256 _pid, uint256 _shares) public notContract {"
  says: withdraw carries that check
  for: [what, evidence-1]
- id: withdraw-pays
  source: "0xba7ea179246643ee2ecf3846ab296b2677b61a3c"
  file: DCBVault.sol
  line: 343
  has: "token.safeTransfer(msg.sender, currentAmount);"
  says: withdraw pays the staker's own address
  for: [what, evidence-1]
- id: caller-with-code
  call: "0x1b1fbe05f20c6e021ea5699ad6d6bc81088e4955"
  fn: withdraw(uint256,uint256)()
  args: [0, 1]
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: contract not allowed
  says: withdraw called from an address with code reverts at the check
  for: [evidence-1]
- id: staked
  call: "0x1b1fbe05f20c6e021ea5699ad6d6bc81088e4955"
  fn: balanceOf(uint256)(uint256)
  args: [0]
  is: 225604558529090930324807
  says: the vault's stake in pool 0 is 225,604.56 tokens
  for: [evidence-2, whose]
- id: impl
  storage: "0x1b1fbe05f20c6e021ea5699ad6d6bc81088e4955"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0xba7ea179246643ee2ecf3846ab296b2677b61a3c"
  says: the proxy runs the implementation with the check
  for: [what, notes]
- id: proxy-owner
  call: "0x3ae37779704416309f93096b6402edf6b50d8214"
  fn: owner()(address)
  is: "0xe1a322487657120c4d5f3523426af65e53efa4d2"
  says: the proxy's admin is owned by one account
  for: [action, justification, evidence-2]
- id: proxy-owner-eoa
  code: "0xe1a322487657120c4d5f3523426af65e53efa4d2"
  is: empty
  says: that owner has no code
  for: [notes]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257ad, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: notContract (DCBVault.sol:84) gates withdraw (313), withdrawAll (197), harvest (352); withdraw pays msg.sender (343); a call from code reverts; no other exit path in source"
  claims: "6c797e3f4acc0a837641ffeac85a980126dd1c5b8fd2e8132306b7e0aeef609e"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The payout is gated on the caller's code (the gate checks), and no signature is checked on it, so neither the vouch nor a warm address changes the outcome. The rating is unchanged."
  claims: "129e9b7dc84d4ef584c1cf30cd2271f00ff20006b4954245a8a558c27b580332"
related: []
---

## What happens

This Decubate staking vault pays stakers out only through functions that refuse any caller with code. A staker whose account moves to code can no longer withdraw; only an upgrade by the proxy's owner could free its stake. No signature is checked, so neither amendment helps.

## Evidence

- In the [verified source](https://etherscan.io/address/0xba7ea179246643ee2ecf3846ab296b2677b61a3c#code), withdraw, withdrawAll, harvest and deposit carry notContract, which requires the caller to have no code; from a contract, withdraw reverts.
- The [vault](https://etherscan.io/address/0x1b1fbe05f20c6e021ea5699ad6d6bc81088e4955) has 225,604 tokens staked in pool 0; its proxy admin is owned by [one account](https://etherscan.io/address/0xe1a322487657120c4d5f3523426af65e53efa4d2).

## Reviewer notes

### Mechanism

notContract (DCBVault.sol 83-86) requires `msg.sender == tx.origin` and `msg.sender.code.length == 0`. withdraw (313),
withdrawAll (197) and harvest (352) carry it; withdraw pays `msg.sender` (343). The tx.origin half passes a migrated
account under EIP-8141; the code check refuses it for good once it adopts code. This implementation has no function
that moves a stake to another address. The proxy is a TransparentUpgradeableProxy whose admin 0x3ae3...8214 is owned
by 0xe1a3...a4d2 (no code, 109 transactions), so an upgrade can free a stake: impact liveness. Another DCBVault proxy,
0xd97a...6e8d, runs an implementation without the check.

### Checks

- Block 26,588,000: implementation slot, withdraw(0, 1) from WETH reverts "contract not allowed", balanceOf(0),
  the proxy admin's owner.
- XATU: no call in the 90 days to the block; the last at block 23,982,185.
- Not read: which token pool 0 holds, and how many stakers still hold shares.

### History

- 2026-12-09: filed from issue #204 (code-size gates) by parithosh:01a257ba-645f.
- 2026-12-09: read in full against main's patterns.md and confirmed by CPerezz:01a257ad (task #674).
- 2026-12-18: rewritten for the amended EIP-8151.
