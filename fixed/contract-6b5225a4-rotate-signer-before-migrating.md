---
id: contract-6b5225a4-rotate-signer-before-migrating
format: 2
title: Poker tables' cash-outs stop if their signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; the owner can set another signer.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6b5225a4f49cface689563f34945843043cc4d53"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6b5225a4f49cface689563f34945843043cc4d53#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0c5506f279bff269c7eb8b987e66efa3b1f98e66"
value:
  usd: 162
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh signer with setSigner before the current signer key's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: "0x6b5225a4f49cface689563f34945843043cc4d53"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code pushes precompile 1 and STATICCALLs it on a digest, v, r and s
  for: [what, evidence-1]
- id: cashout-typehash
  bytecode: "0x6b5225a4f49cface689563f34945843043cc4d53"
  has: a8a35720d1078cef962ce4c7c8937cb2e290b9c90fe69095567df3674b3f56bb
  says: the code holds the cash-out typehash that CASHOUT_TYPEHASH returns
  for: [what]
- id: no-1271
  bytecode: "0x6b5225a4f49cface689563f34945843043cc4d53"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what]
- id: signer
  call: "0x6b5225a4f49cface689563f34945843043cc4d53"
  fn: signer()(address)
  is: "0x0b4267d13bbd23bad76187f893f38537b10e59fb"
  says: the signer is 0x0b42...59fb
  for: [evidence-2]
- id: signer-code
  code: "0x0b4267d13bbd23bad76187f893f38537b10e59fb"
  is: empty
  says: the signer is a plain key
  for: [justification]
- id: set-signer-other
  call: "0x6b5225a4f49cface689563f34945843043cc4d53"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x30cd7471"
  says: setSigner is refused to anyone but the owner
  for: [evidence-2]
- id: set-signer-owner
  call: "0x6b5225a4f49cface689563f34945843043cc4d53"
  data: "0x6c19e783000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x0c5506f279bff269c7eb8b987e66efa3b1f98e66"
  is: "0x"
  says: and accepted from the owner
  for: [justification, action, evidence-2]
- id: owner
  call: "0x6b5225a4f49cface689563f34945843043cc4d53"
  fn: owner()(address)
  is: "0x0c5506f279bff269c7eb8b987e66efa3b1f98e66"
  says: the owner is 0x0c55...8e66
  for: [evidence-2]
- id: emergency-delay
  call: "0x6b5225a4f49cface689563f34945843043cc4d53"
  fn: EMERGENCY_DELAY()(uint256)
  is: "259200"
  says: an emergency path has a three-day delay
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: seated
  call: "0x6b5225a4f49cface689563f34945843043cc4d53"
  data: "0x7ac3de8c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000005e73b46f50e294d54dfa751667913a6350be7cb6"
  is: "0x000000000000000000000000000000000000000000000000000000000000183800000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000001"
  says: "player 0x5e73b46f holds a seat at table 1 (a stack of 6,200, last word 1)"
  for: [notes]
- id: emergency-early
  call: "0x6b5225a4f49cface689563f34945843043cc4d53"
  data: "0x5c6a486e0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xb6dd9f00"
  says: "anyone may call triggerEmergency, which refuses while the table was active within three days"
  for: [notes]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Cash-out recovers the stored signer (bytecode, CASHOUT typehash); setSigner is the owner's; the emergency refund, simulated, pays a pro-rata refund only after three idle days, a different act."
  claims: "8c16e2604f81eacc66788a3439e0ac34610741a757a9bd82ad57c990c5461e31"
related: []
---

## What happens

This unverified poker contract lets a seated player cash out only with a signature from its signer key, recovered with
ECDSA. If the signer key's account takes real code, cash-outs stop until the owner sets another signer with setSigner.

## Evidence

- [The code](https://etherscan.io/address/0x6b5225a4f49cface689563f34945843043cc4d53#code) checks cash-outs against its signer with the ecrecover precompile
  and has no ERC-1271 check.
- [The contract](https://etherscan.io/address/0x6b5225a4f49cface689563f34945843043cc4d53#readContract) names its signer, a plain key, and an owner who alone can
  replace it.

## Reviewer notes

### Mechanism

The code is unverified. The cash-out (0x41381682: player, table, amount, deadline, signature) is the only function that
reaches the precompile call; in the decompiled code it requires a 65-byte signature whose recovered address equals the
stored signer. setSigner (0x6c19e783) is the owner's. Under EIP-8151 a signer whose account has real code is not
recovered, so cash-outs stop. triggerEmergency and emergencyRefund, behind a three-day delay, are another way out.

### Checks

- Header facts at block 26,590,000; row 568 of the post-snapshot rows (#465, task #604), family `0xa40e8395`.
- Six tables; the contract holds 0.115 ETH. The signer key has nonce 3; the owner is an EIP-7702 delegated account.
- The emergency path, run in eth_simulateV1 at the block with the time 4 days later: triggerEmergency(1) (0x5c6a486e) from 0xdead succeeds, and emergencyRefund(1) (0x70e5deb9) from the seated player 0x5e73b46f credits 6,050 chips (73 to 6,123) and unseats it, without the signer; with the time 1 day later triggerEmergency reverts 0xb6dd9f00. sellChips (0xd14fcf5a) takes no signature. So a seated player can leave after three idle days with a pro-rata refund; what stops with the signer is the cash-out of the amount it signs.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #604).
- 2026-12-09: second reading for #709 (parithosh:01a257b2-5f1e): the emergency refund checked; a timed exit on other terms (a pro-rata refund after three idle days), so the signed cash-out still stops with the signer.
