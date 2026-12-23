---
id: contract-16f19a45-signature-rechecked
format: 2
title: Site is not paid if the fan's session key takes real code before it settles
status: confirmed
severity: CRITICAL
justification: The site has delivered against a signed voucher; real code at the key voids it, and nothing can change the check.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: '0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/28602c8e02ed6a747ec7933ec8fa8d6c8d89f438492051a4dd8c901176cd02c4.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Settle open vouchers before the fork, and move to an escrow that records a voucher on chain when it is accepted.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a1ca-9322-725e-96ea-38c8283c4753, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settlement pays the site after ecrecover recovers the fan's session key; the fan's withdrawal and key rotation revert while the voucher is live, and no owner, upgrade or ERC-1271 path exists."
  claims: "5ffa0e6b3b162fb7c99bfef983ee8ed7c15afaabae094888d5b3a28eb09ecf98"
related:
- contract-dd1d54e4-signature-rechecked
- contract-f1492059-signature-rechecked
checks:
- id: settle-tx
  tx: '0xa3a11c73e841b671ddc75ba8e8972a52bb0fa2f728f4f40f102fb8ce02e8f7ef'
  to: '0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998'
  ok: true
  says: 'the agent settled a voucher: the site and the agent were paid from the deposit'
  for:
  - what
  - evidence-1
  - notes
- id: digest
  call: '0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998'
  data: '0xd40f71ef000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe0000000000000000000000009deb4ffada1dacdd3dcb7d8d9d67c19c54286d73000000000000000000000000000000000000000000000000005b180bdd0f8a440000000000000000000000000000000000000000000000000000000000001b20000000000000000000000000000000000000000000000000000001a112258189000000000000000000000000000000000000000000000000000000006ac57fcb'
  is: '0x789c0285f2dee707d186c354eef2a2832045de29541a7e7aed840dd038af6ba4'
  says: the contract gives the digest of the voucher in that transaction
  for:
  - what
  - evidence-1
  - notes
- id: recovered
  call: '0x0000000000000000000000000000000000000001'
  data: '0x789c0285f2dee707d186c354eef2a2832045de29541a7e7aed840dd038af6ba4000000000000000000000000000000000000000000000000000000000000001b2f903c56efe7cfbaa623e64ce00e00848992d84101ffebe23ea3de98e1d360802597db3a813bcb6180fe85e508518b8554815e32c9080340f6d783e294b2d261'
  is: '0x00000000000000000000000068a7466d325636f5f3cf9e320a171584eea9d4b3'
  says: that voucher recovers to the session key 0x68a7466d325636f5f3cf9e320a171584eea9d4b3, not to the fan
  for:
  - what
  - evidence-1
  - notes
- id: session
  call: '0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998'
  data: '0x9ed55403000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe0000000000000000000000009deb4ffada1dacdd3dcb7d8d9d67c19c54286d73'
  at: 26134669
  is: '0x000000000000000000000000000000000000000000000000000fcb2c0a357cbd000000000000000000000000000000000000000000000000004deebc7f384cfc00000000000000000000000068a7466d325636f5f3cf9e320a171584eea9d4b3000000000000000000000000000000000000000000000000000000006ac52b6b000000000000000000000000000000000000000000000000000001a1120ba5f60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000074e549942b60'
  says: the fan's deposit records that session key and its expiry before the settlement
  for:
  - what
  - evidence-2
  - whose
  - notes
- id: settle-call
  call: '0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998'
  data: '0x61fa0ea6000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe0000000000000000000000009deb4ffada1dacdd3dcb7d8d9d67c19c54286d73000000000000000000000000000000000000000000000000005b180bdd0f8a440000000000000000000000000000000000000000000000000000000000001b20000000000000000000000000000000000000000000000000000001a112258189000000000000000000000000000000000000000000000000000000006ac57fcb00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000412f903c56efe7cfbaa623e64ce00e00848992d84101ffebe23ea3de98e1d360802597db3a813bcb6180fe85e508518b8554815e32c9080340f6d783e294b2d2611b00000000000000000000000000000000000000000000000000000000000000'
  at: 26134669
  is: 0x
  from: '0x9deb4ffada1dacdd3dcb7d8d9d67c19c54286d73'
  says: the site can settle the same voucher itself, one block before
  for:
  - evidence-1
  - notes
- id: settle-altered
  call: '0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998'
  data: '0x61fa0ea6000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe0000000000000000000000009deb4ffada1dacdd3dcb7d8d9d67c19c54286d73000000000000000000000000000000000000000000000000005b180bdd0f8a440000000000000000000000000000000000000000000000000000000000001b20000000000000000000000000000000000000000000000000000001a112258189000000000000000000000000000000000000000000000000000000006ac57fcb00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000410f903c56efe7cfbaa623e64ce00e00848992d84101ffebe23ea3de98e1d360802597db3a813bcb6180fe85e508518b8554815e32c9080340f6d783e294b2d2611b00000000000000000000000000000000000000000000000000000000000000'
  at: 26134669
  reverts_with: '0xea8e4eb5'
  from: '0x9deb4ffada1dacdd3dcb7d8d9d67c19c54286d73'
  says: the same call with one digit of the signature changed is refused
  for:
  - what
  - justification
  - notes
- id: locked
  call: '0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998'
  data: '0xb8dc491b000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe0000000000000000000000009deb4ffada1dacdd3dcb7d8d9d67c19c54286d73'
  at: 26134669
  reverts_with: '0xeada2658000000000000000000000000000000000000000000000000000000006ac57fcb'
  from: '0xe57c9725e13326078d2e41f4d7df7719c8c465fe'
  says: the fan's own withdrawal is refused while the voucher can still be settled
  for:
  - what
  - evidence-3
  - notes
- id: no-rotate
  call: '0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998'
  data: '0x19caf7380000000000000000000000009deb4ffada1dacdd3dcb7d8d9d67c19c54286d730000000000000000000000001111111111111111111111111111111111111122000000000000000000000000000000000000000000000000000000006b2b4d80'
  at: 26134669
  reverts_with: '0xdd7ea1c2'
  from: '0xe57c9725e13326078d2e41f4d7df7719c8c465fe'
  says: the fan cannot name another key while the session runs
  for:
  - justification
  - notes
- id: grace
  call: '0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998'
  data: '0xcd822c52'
  is: '0x0000000000000000000000000000000000000000000000000000000000005460'
  says: the contract gives settlement 21,600 seconds after a session ends
  for:
  - evidence-3
  - notes
- id: close-delay
  call: '0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998'
  data: '0x56041de9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000e10'
  says: after the fan asks to close, 3,600 seconds pass before it can withdraw
  for:
  - evidence-3
  - notes
- id: agent
  call: '0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998'
  data: '0x4f86473d'
  is: '0x00000000000000000000000053766800df8d45d038b9707aa6931e3280419e37'
  says: besides the site, only the fixed agent 0x53766800df8d45d038b9707aa6931e3280419e37 settles
  for:
  - notes
  - action
- id: no-1271
  bytecode: '0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: no-owner
  selector: '0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
---

## What happens

A fan deposits ETH for one site and names a session key. The site delivers against vouchers that key signs, and is paid when one is settled on chain. If the key's account takes real code first, the voucher is refused, the fan withdraws after a delay, and the site is not paid.

## Evidence

- The [settlement](https://etherscan.io/tx/0xa3a11c73e841b671ddc75ba8e8972a52bb0fa2f728f4f40f102fb8ce02e8f7ef) paid the site from a voucher that recovers to the fan's session key.
- The [decompiled escrow](code/28602c8e02ed6a747ec7933ec8fa8d6c8d89f438492051a4dd8c901176cd02c4.sol) stores the session key and its end time with each deposit.
- The [contract](https://etherscan.io/address/0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998#code) refuses the fan's own withdrawal while the voucher can still be settled.

## Reviewer notes

### Mechanism

The ETH form of the escrow at 0xdd1d54e43633be2a2acf5610e0db348c22820d9e (USDC) and 0xf1492059db9a9dd226a8a41a90a671af4a87e609, with the same functions, agent, fan and site. A channel per (fan, site): the fan opens it with depositAndAuthorize (0x9fead1b4), naming a session key and an expiry. The key signs EIP-712 vouchers (digest by 0xd40f71ef: fan, site, cumulative amount, fee cap, nonce, deadline). The agent settles a batch with 0x5f87d25a; the site or the agent settles one with 0x61fa0ea6, which accepts only the fan's or the stored key's signature and has no ERC-1271 path. The agent may close a channel (0x5e30b8a6), which refunds the rest to the fan. The fan withdraws alone (0xb8dc491b) six hours after the expiry, or one hour after asking to close (0x1d6508b1); the error 0xeada2658 carries the time. Until then a voucher in hand is good, and real code at the session key breaks that: only the key's own code can vouch, and the fan who controls it gains.

### Checks

- eth_getCode at block 26,680,000: 14,090 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- Used from block 26,090,269 to 26,459,163: the agent settled for the site 0x9deb4ffa, on deposits by one fan, 0xe57c9725. Every channel seen is closed and the contract holds nothing at the block; a new deposit opens one again.
- Set aside in #4674 as the user's own signature that only the operator sends. The one who loses is the site, which relied on the voucher.
- Ruled out: an upgrade, an owner, a setter for the agent; the fan taking the voucher back without migrating while the session runs.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: read for #4768, a second reading of the rows #4674 set aside: every signed function, its caller gate, and calls at the block. Filed on the model of contract-dd1d54e4.
