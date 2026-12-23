---
id: contract-dd1d54e4-signature-rechecked
format: 2
title: Site is not paid if the fan's session key takes real code before it settles
status: confirmed
severity: CRITICAL
justification: The site has delivered against a signed voucher; real code at the key voids it, and nothing can change the check.
category: voided-by-migration
pattern: PQ-15
study: null
as_of: 2026-12-21
block: 26680000
contract:
  address: '0xdd1d54e43633be2a2acf5610e0db348c22820d9e'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/22b99fd04d47fc12bb92aa6adf6d52fa42157f6180ac51c122377a1a10611c4d.sol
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
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a049-5ce3-744a-80ff-e5aa27452d0a, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The site settles a voucher that recovers to the fan's session key; the fan cannot sweep or rotate the key while it is valid, and no owner or upgrade can change the check."
  claims: "af3be2ac143af7e4834a727304586d45690c2224326e6a2dd038fb412fb3c971"
related: []
checks:
- id: settle-tx
  tx: '0xc40330af6025d1d97e03939fe220e7cb51056116d2df95a9f404df3119067ccd'
  to: '0xdd1d54e43633be2a2acf5610e0db348c22820d9e'
  ok: true
  says: 'the agent settled a voucher: the site and the agent were paid from the deposit'
  for:
  - what
  - evidence-1
  - notes
- id: digest
  call: '0xdd1d54e43633be2a2acf5610e0db348c22820d9e'
  data: '0xd40f71ef000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe0000000000000000000000009deb4ffada1dacdd3dcb7d8d9d67c19c54286d7300000000000000000000000000000000000000000000000000000000004c4b4000000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000001a1fd81d8db000000000000000000000000000000000000000000000000000000006b01c058'
  is: '0xf91592f3b2904c9430274e3acc51fe442b2c5743ab61a3ef4e14358a5f6f9f94'
  says: the contract gives the digest of the voucher in that transaction
  for:
  - what
  - evidence-1
  - notes
- id: recovered
  call: '0x0000000000000000000000000000000000000001'
  data: '0xf91592f3b2904c9430274e3acc51fe442b2c5743ab61a3ef4e14358a5f6f9f94000000000000000000000000000000000000000000000000000000000000001c90306fb281392ba155968076fd013da1fd8f62eb0fdbc2a6eee19518782f935c32747bc3a4a7292a2c222b5c21df8af2500155976ec47c4818630c8bfdc9581d'
  is: '0x000000000000000000000000f6f5b0dcaf0644d8729168ab794464745d697559'
  says: that voucher recovers to the session key 0xf6f5b0dcaf0644d8729168ab794464745d697559, not to the fan
  for:
  - what
  - evidence-1
  - notes
- id: session
  call: '0xdd1d54e43633be2a2acf5610e0db348c22820d9e'
  data: '0x9ed55403000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe0000000000000000000000009deb4ffada1dacdd3dcb7d8d9d67c19c54286d73'
  at: 26462683
  is: '0x00000000000000000000000000000000000000000000000000000000004c4b4000000000000000000000000000000000000000000000000000000000002625a0000000000000000000000000f6f5b0dcaf0644d8729168ab794464745d697559000000000000000000000000000000000000000000000000000000006b016bf8000000000000000000000000000000000000000000000000000001a1fc335c350000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000fe2d'
  says: the fan's deposit records that session key and its expiry before the settlement
  for:
  - what
  - evidence-2
  - notes
- id: settle-call
  call: '0xdd1d54e43633be2a2acf5610e0db348c22820d9e'
  data: '0x61fa0ea6000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe0000000000000000000000009deb4ffada1dacdd3dcb7d8d9d67c19c54286d7300000000000000000000000000000000000000000000000000000000004c4b4000000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000001a1fd81d8db000000000000000000000000000000000000000000000000000000006b01c05800000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000004190306fb281392ba155968076fd013da1fd8f62eb0fdbc2a6eee19518782f935c32747bc3a4a7292a2c222b5c21df8af2500155976ec47c4818630c8bfdc9581d1c00000000000000000000000000000000000000000000000000000000000000'
  at: 26462683
  is: 0x
  from: '0x9deb4ffada1dacdd3dcb7d8d9d67c19c54286d73'
  says: the site can settle the same voucher itself, one block before
  for:
  - evidence-1
  - notes
- id: settle-altered
  call: '0xdd1d54e43633be2a2acf5610e0db348c22820d9e'
  data: '0x61fa0ea6000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe0000000000000000000000009deb4ffada1dacdd3dcb7d8d9d67c19c54286d7300000000000000000000000000000000000000000000000000000000004c4b4000000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000001a1fd81d8db000000000000000000000000000000000000000000000000000000006b01c05800000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000004110306fb281392ba155968076fd013da1fd8f62eb0fdbc2a6eee19518782f935c32747bc3a4a7292a2c222b5c21df8af2500155976ec47c4818630c8bfdc9581d1c00000000000000000000000000000000000000000000000000000000000000'
  at: 26462683
  reverts_with: '0x5cd5d233'
  from: '0x9deb4ffada1dacdd3dcb7d8d9d67c19c54286d73'
  says: the same call with one digit of the signature changed is refused for its signature
  for:
  - what
  - justification
  - notes
- id: locked
  call: '0xdd1d54e43633be2a2acf5610e0db348c22820d9e'
  data: '0xb8dc491b000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe0000000000000000000000009deb4ffada1dacdd3dcb7d8d9d67c19c54286d73'
  at: 26462683
  reverts_with: '0xeada2658000000000000000000000000000000000000000000000000000000006b01c058'
  from: '0xe57c9725e13326078d2e41f4d7df7719c8c465fe'
  says: the fan's own withdrawal is refused while the voucher can still be settled
  for:
  - what
  - evidence-3
  - notes
- id: grace
  call: '0xdd1d54e43633be2a2acf5610e0db348c22820d9e'
  data: '0xcd822c52'
  is: '0x0000000000000000000000000000000000000000000000000000000000005460'
  says: the contract gives settlement 21,600 seconds after a session ends
  for:
  - evidence-3
  - notes
- id: close-delay
  call: '0xdd1d54e43633be2a2acf5610e0db348c22820d9e'
  data: '0x56041de9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000e10'
  says: after the fan asks to close, 3,600 seconds pass before it can withdraw
  for:
  - evidence-3
  - notes
- id: agent
  call: '0xdd1d54e43633be2a2acf5610e0db348c22820d9e'
  data: '0x4f86473d'
  is: '0x00000000000000000000000053766800df8d45d038b9707aa6931e3280419e37'
  says: the only account that settles in batches is the fixed agent 0x53766800df8d45d038b9707aa6931e3280419e37
  for:
  - notes
  - action
- id: no-1271
  bytecode: '0xdd1d54e43633be2a2acf5610e0db348c22820d9e'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - what
  - justification
  - notes
- id: no-owner
  selector: '0xdd1d54e43633be2a2acf5610e0db348c22820d9e'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - justification
  - notes
- id: empty
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdd1d54e43633be2a2acf5610e0db348c22820d9e'
  is: '0'
  says: the contract holds no USDC at the block
  for:
  - notes
- id: fan-pays
  call: '0xdd1d54e43633be2a2acf5610e0db348c22820d9e'
  data: '0x9ed55403000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe0000000000000000000000009deb4ffada1dacdd3dcb7d8d9d67c19c54286d73'
  at: 26462683
  is: '0x00000000000000000000000000000000000000000000000000000000004c4b4000000000000000000000000000000000000000000000000000000000002625a0000000000000000000000000f6f5b0dcaf0644d8729168ab794464745d697559000000000000000000000000000000000000000000000000000000006b016bf8000000000000000000000000000000000000000000000000000001a1fc335c350000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000fe2d'
  says: the USDC it holds is the fan's deposit
  for:
  - whose
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
---

## What happens

A fan deposits USDC for one site and names a session key. The site delivers against vouchers that key signs, and is paid when one is settled on chain. If the key's account takes real code first, the voucher is refused, the fan withdraws after a delay, and the site is not paid.

## Evidence

- The [settlement](https://etherscan.io/tx/0xc40330af6025d1d97e03939fe220e7cb51056116d2df95a9f404df3119067ccd) paid the site from a voucher that recovers to the fan's session key.
- The [decompiled escrow](code/22b99fd04d47fc12bb92aa6adf6d52fa42157f6180ac51c122377a1a10611c4d.sol) stores the session key and its end time with each deposit.
- The [contract](https://etherscan.io/address/0xdd1d54e43633be2a2acf5610e0db348c22820d9e#code) refuses the fan's own withdrawal while the voucher can still be settled.

## Reviewer notes

### Mechanism

Channel per (fan, site). The fan opens it with 0xa7136f33 (token permit) or 0x705dfa63 (allowance), naming a session key and an expiry. The key signs EIP-712 vouchers (digest by 0xd40f71ef: fan, site, cumulative amount, fee cap, nonce, deadline). The fixed agent settles a batch with 0x5f87d25a, which skips a voucher whose signature fails; the site or the agent settles one with 0x61fa0ea6, which reverts on a bad signature (0x5cd5d233). ecrecover must give the stored key; there is no ERC-1271 path. The agent may close a channel (0x5e30b8a6), which refunds the rest to the fan. The fan withdraws alone (0xb8dc491b) six hours after the expiry, or one hour after asking to close (0x1d6508b1); the error 0xeada2658 carries the time, so a voucher in hand is good for at least that hour. Real code at the session key breaks that: only the key's own code can vouch, and the fan who controls it gains. The site and the agent both send a signature that is not theirs.

### Checks

- eth_getCode at block 26,680,000: 16,600 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Etherscan for 0xdd1d54e43633be2a2acf5610e0db348c22820d9e: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- Run on a local fork at block 26,462,683: without a request the fan's withdrawal passes once the time in the error is over. After a request to close it is refused for the hour, in which the voucher still settles, and then passes, and the voucher is refused (0x1fd05a4a).
- Same code with the other token at 0xf1492059db9a9dd226a8a41a90a671af4a87e609; both were used by the same fan and site on 2026-11-21 and hold nothing at the block.
- Ruled out: the fan taking the voucher back without migrating: naming another key (0x19caf738) and withdrawing both revert while the session runs.
- Ruled out: an upgrade, an owner, a setter for the agent.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: read the decompiled code and the settlement for #4657 and filed.
