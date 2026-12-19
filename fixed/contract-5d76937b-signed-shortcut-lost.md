---
id: contract-5d76937b-signed-shortcut-lost
format: 2
title: Exchange users whose accounts take real code lose signed withdrawals
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a user who moves its account to real code; the direct withdraw stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d76937b7a4c8a357e513ddd3207e233f3d930a9'
  code: bytecode
  code_url: https://etherscan.io/address/0x5d76937b7a4c8a357e513ddd3207e233f3d930a9#code
  copies: 2
  family: f21c380e1450153d8caabd230ad1f459
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Tell users to withdraw before moving their accounts to real code, unless the new code accepts a 2,300-gas
  transfer.
evidence_level: executed
checks:
- id: sig-ok
  call: '0x5d76937b7a4c8a357e513ddd3207e233f3d930a9'
  from: '0x95445852148540acb6fcb9e39856d15f1c416381'
  fn: adminWithdraw(address,uint256,address,uint256,uint8,bytes32,bytes32,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0'
  - '0x8f96af7907c4B559530020fcA7c287b2a8FEfDCD'
  - '7'
  - '27'
  - '0x2c227ddbf5fe2fb2deaf31ab8a43c1135f98fa87886fd5477f0a094b42282d86'
  - '0x5ae3f481c2b1eaf987ed7ba8a33453dc698a04f63a2a42456a15836d42fc7eed'
  - '0'
  is: false
  says: called by the owner with a signature of a test key over (this, token, amount, user, nonce), adminWithdraw
    runs to the end
  for:
  - evidence-1
  - justification
  - what
- id: sig-wrong-user
  call: '0x5d76937b7a4c8a357e513ddd3207e233f3d930a9'
  from: '0x95445852148540acb6fcb9e39856d15f1c416381'
  fn: adminWithdraw(address,uint256,address,uint256,uint8,bytes32,bytes32,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0'
  - '0x000000000000000000000000000000000000dEaD'
  - '7'
  - '27'
  - '0x2c227ddbf5fe2fb2deaf31ab8a43c1135f98fa87886fd5477f0a094b42282d86'
  - '0x5ae3f481c2b1eaf987ed7ba8a33453dc698a04f63a2a42456a15836d42fc7eed'
  - '0'
  reverts: true
  says: 'the same signature for another user named reverts: the recovered address must be the user'
  for:
  - evidence-1
  - justification
  - what
- id: not-admin
  call: '0x5d76937b7a4c8a357e513ddd3207e233f3d930a9'
  from: '0x8f96af7907c4B559530020fcA7c287b2a8FEfDCD'
  fn: adminWithdraw(address,uint256,address,uint256,uint8,bytes32,bytes32,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0'
  - '0x8f96af7907c4B559530020fcA7c287b2a8FEfDCD'
  - '7'
  - '27'
  - '0x2c227ddbf5fe2fb2deaf31ab8a43c1135f98fa87886fd5477f0a094b42282d86'
  - '0x5ae3f481c2b1eaf987ed7ba8a33453dc698a04f63a2a42456a15836d42fc7eed'
  - '0'
  reverts: true
  says: adminWithdraw reverts when a caller other than the owner or an admin sends it
  for:
  - what
- id: recover-compare
  bytecode: '0x5d76937b7a4c8a357e513ddd3207e233f3d930a9'
  has: 906000865af11515610ac957600080fd5b505060206040510351600160a060020a031614610ae557600080fd
  says: adminWithdraw calls the ecrecover precompile and reverts unless the result equals the user named; no other
    check of the signer follows
  for:
  - evidence-1
  - what
- id: withdraw-direct
  call: '0x5d76937b7a4c8a357e513ddd3207e233f3d930a9'
  from: '0x8f96af7907c4B559530020fcA7c287b2a8FEfDCD'
  fn: withdraw(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0'
  is: false
  says: withdraw runs for a user with no signature once 100,000 blocks have passed since its last activity
  for:
  - action
  - evidence-2
  - justification
  - what
- id: period
  call: '0x5d76937b7a4c8a357e513ddd3207e233f3d930a9'
  fn: inactivityReleasePeriod()(uint256)
  is: 100000
  says: withdraw opens 100,000 blocks after a user's last activity
  for:
  - evidence-2
  - what
- id: withdraw-reads
  bytecode: '0x5d76937b7a4c8a357e513ddd3207e233f3d930a9'
  has: 5b600854600160a060020a033316600090815260046020526040812054909190613147904390612bd9565b101561315257600080fd
  says: withdraw checks the caller's own last activity against the release period, and goes on to debit the caller's
    own balance
  for:
  - what
  - whose
- id: send-2300
  bytecode: '0x5d76937b7a4c8a357e513ddd3207e233f3d930a9'
  has: 331682156108fc0283604051600060405180830381858888f1
  says: withdraw sends ETH to the caller with a 2,300-gas stipend
  for:
  - action
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-5d76937b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified IDEX-style exchange, read from bytecode and simulated calls: adminWithdraw (owner
    only; owner 0x9544...6381 is live, 921 txs) pays a user only if the user''s ECDSA signature recovers (all gas)
    to that user; no ERC-1271. The user''s own withdraw opens after 100,000 idle blocks and sends ETH by a 2,300-gas
    transfer, so the impact is funds-locked for a holder that migrates unprepared. It breaks only if a user moves
    its account to real code: migration notice, LOW to INFORMATIONAL, same pattern. Fix: users withdraw before migrating.
    Refuter agreed; no corrections. Stays candidate: unpriced token holdings and the team are open questions.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: adminWithdraw runs at the block with a test key's signature and reverts for another user (sig-ok, sig-wrong-user); withdraw runs unsigned after 100,000 idle blocks and sends ETH with 2,300 gas"
  claims: "791308a58f0f2867678340c0d5f84392463c0ca036bbfbb1ce996ec12ee38162"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the user sends withdraw itself after the idle wait (no signature), so its code runs first and warms it for the 2,300-gas send; the owner's signed withdrawal is vouched by the user's wallet when the owner calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the user sends withdraw itself after the idle wait (no signature), so its code runs first and warms it for the 2,300-gas send"
  claims: "791308a58f0f2867678340c0d5f84392463c0ca036bbfbb1ce996ec12ee38162"
related: []
---

## What happens

This exchange's owner pays out a user's balance through adminWithdraw only with the user's ECDSA signature. A user whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. The user can still withdraw after 100,000 idle blocks, but ETH leaves by a 2,300-gas transfer.

## Evidence

- [adminWithdraw](https://etherscan.io/address/0x5d76937b7a4c8a357e513ddd3207e233f3d930a9#code) succeeds with the user's signature and reverts when the recovered address is not the user named.
- [withdraw](https://etherscan.io/address/0x5d76937b7a4c8a357e513ddd3207e233f3d930a9#code) needs no signature after 100,000 idle blocks and sends ETH with a 2,300-gas stipend.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompiler. adminWithdraw (selector 0x2295115b, body at 0x096b) requires the caller to be the owner (slot 0) or an admin (mapping slot 3), hashes (this, token, amount, user, nonce) packed, prefixes it with the Ethereum signed message header, calls ecrecover (precompile 1, all gas, at 0x0abe) and reverts unless the result equals user (0x0adc), then debits tokens[token][user] (mapping slot 2) and pays the user. A test key's signature passes from the owner and fails for another user. withdraw (0xf3fef3a3, body at 0x311d) needs no signature: it requires block.number minus lastActiveTransaction[caller] (slot 4) to reach inactivityReleasePeriod (slot 8, 100,000), debits tokens[token][caller] and sends ETH to the caller with a 2,300-gas stipend (0x31f3) or calls the token's transfer. The trade, batch trade and cancel functions (0x7cc1303a, 0x869c63c1, 0x7b68be81) also recover maker and taker signatures by the decompiler's reading; a user that can no longer sign cannot trade either. Owner 0x9544...6381 is an EOA with nonce 921 and also owns the sibling exchange 0xf0fb984b, which is carded.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for users with code: adminWithdraw compares the ecrecover result with the user and calls nothing else before it (0x0a75-0x0ae4).
- Ruled out: a fixed gas amount for the recovery: the precompile call passes GAS, all remaining gas (0x0abd).
- Ruled out: own-signature-only exit: withdraw pays the caller with no signature once 100,000 blocks pass without activity, so the signed path is a shortcut.
- Ruled out: a proxy or an upgrade: no DELEGATECALL and no upgrade selector (the tool's read); the owner can only set fees, the release period, admins and the owner.

### Questions

- Does the address hold tokens not priced by the registry? Its ETH and priced tokens are 0 at the block; its token transfers were not read.
- Which team runs it? The owner is shared with the carded exchange 0xf0fb984b, whose source names Ethermium contracts, but nothing on chain ties this address to that team.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
