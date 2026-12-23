---
id: contract-e7a63007-signature-rechecked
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
  address: '0xe7a630078a3aba2318041a4dd385cb5700168386'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/145e06291595f4985698d3c179cffbdab698e8b4bda5241b3dfb2ce7e1d7f69a.sol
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
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a21d-4113-736b-bf6f-1d8aed7f446f, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settlement recovers the fan's session key and pays the site; the fan's withdrawal and key rotation revert while the voucher is live, and no owner, upgrade or ERC-1271 path exists."
  claims: "39f953b9202242e6ef1a27da47f4d78b820729b5fdc1ef453a55818c46e7f91c"
related: []
checks:
- id: opened
  tx: '0xd23511b5031bf523a5520361f5baf9a064ed10951cc7a3f6fe7f178413db1f04'
  to: '0xe7a630078a3aba2318041a4dd385cb5700168386'
  ok: true
  says: a fan deposited ETH for a site and named a session key
  for:
  - what
  - evidence-1
  - whose
  - notes
- id: session
  call: '0xe7a630078a3aba2318041a4dd385cb5700168386'
  data: '0x9ed55403000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe000000000000000000000000f6bf81acea8a3ab6304480f67e3a2e2afb21a4bd'
  at: 25990700
  is: '0x000000000000000000000000000000000000000000000000001da67a02a251e40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c4a050af3bb60c5bdf2828e124cb1cd27de5c1cb000000000000000000000000000000000000000000000000000000006aaac4830000000000000000000000000000000000000000000000000000000000000000'
  says: the deposit records the session key 0xc4a050af3bb60c5bdf2828e124cb1cd27de5c1cb and its expiry
  for:
  - what
  - evidence-1
  - whose
  - notes
- id: settles
  call: '0xe7a630078a3aba2318041a4dd385cb5700168386'
  data: '0x6665a075000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe000000000000000000000000f6bf81acea8a3ab6304480f67e3a2e2afb21a4bd00000000000000000000000000000000000000000000000000005af3107a40000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000001a0aaaa4e38000000000000000000000000000000000000000000000000000000006aaab8a300000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041404abe5f2bbe1a12d2a1f51ab593b9e4b7319930f8431af6639ac14ba6e3c7a028d41635cf0253bf7f876059ed2e4c31a03c49c351966073f40ae7923920f35d1c00000000000000000000000000000000000000000000000000000000000000'
  at: 25990700
  is: 0x
  from: '0xf6bf81acea8a3ab6304480f67e3a2e2afb21a4bd'
  override: &id001
    '0xe7a630078a3aba2318041a4dd385cb5700168386':
      stateDiff:
        '0x4160cd38046b8b6b5dcb1ca7ba66184e81139f5286774c97591702ed4ea5cca4': '0x00000000000000006aaac48389a22c86411889141caac542fb65bb9e7460667f'
  says: with a test key as that fan's session key, a voucher the key signed settles
  for:
  - what
  - evidence-2
  - notes
- id: pays-site
  call: '0xe7a630078a3aba2318041a4dd385cb5700168386'
  data: '0x6665a075000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe000000000000000000000000f6bf81acea8a3ab6304480f67e3a2e2afb21a4bd00000000000000000000000000000000000000000000000000005af3107a40000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000001a0aaaa4e38000000000000000000000000000000000000000000000000000000006aaab8a300000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041404abe5f2bbe1a12d2a1f51ab593b9e4b7319930f8431af6639ac14ba6e3c7a028d41635cf0253bf7f876059ed2e4c31a03c49c351966073f40ae7923920f35d1c00000000000000000000000000000000000000000000000000000000000000'
  at: 25990700
  reverts_with: '0x90b8ec18'
  from: '0xf6bf81acea8a3ab6304480f67e3a2e2afb21a4bd'
  override:
    '0xe7a630078a3aba2318041a4dd385cb5700168386':
      stateDiff:
        '0x4160cd38046b8b6b5dcb1ca7ba66184e81139f5286774c97591702ed4ea5cca4': '0x00000000000000006aaac48389a22c86411889141caac542fb65bb9e7460667f'
    '0xf6bf81acea8a3ab6304480f67e3a2e2afb21a4bd':
      code: '0x60006000fd'
  says: with the site replaced by code that refuses ETH, the same settlement reverts, so the voucher pays the site
  for:
  - what
  - evidence-2
  - action
  - notes
- id: altered
  call: '0xe7a630078a3aba2318041a4dd385cb5700168386'
  data: '0x6665a075000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe000000000000000000000000f6bf81acea8a3ab6304480f67e3a2e2afb21a4bd00000000000000000000000000000000000000000000000000005af3107a40000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000001a0aaaa4e38000000000000000000000000000000000000000000000000000000006aaab8a300000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041004abe5f2bbe1a12d2a1f51ab593b9e4b7319930f8431af6639ac14ba6e3c7a028d41635cf0253bf7f876059ed2e4c31a03c49c351966073f40ae7923920f35d1c00000000000000000000000000000000000000000000000000000000000000'
  at: 25990700
  reverts_with: '0x5cd5d233'
  from: '0xf6bf81acea8a3ab6304480f67e3a2e2afb21a4bd'
  override: *id001
  says: the same voucher with one digit of its signature changed is refused
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: digest
  call: '0xe7a630078a3aba2318041a4dd385cb5700168386'
  data: '0xd40f71ef000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe000000000000000000000000f6bf81acea8a3ab6304480f67e3a2e2afb21a4bd00000000000000000000000000000000000000000000000000005af3107a40000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000001a0aaaa4e38000000000000000000000000000000000000000000000000000000006aaab8a3'
  at: 25990700
  is: '0xf43fd906d36a1a9e888269ef3fd48897175453f79deeef9de2171191957a74d3'
  says: the contract gives the digest that voucher signs
  for:
  - notes
- id: recovered
  call: '0x0000000000000000000000000000000000000001'
  data: '0xf43fd906d36a1a9e888269ef3fd48897175453f79deeef9de2171191957a74d3000000000000000000000000000000000000000000000000000000000000001c404abe5f2bbe1a12d2a1f51ab593b9e4b7319930f8431af6639ac14ba6e3c7a028d41635cf0253bf7f876059ed2e4c31a03c49c351966073f40ae7923920f35d'
  is: '0x00000000000000000000000089a22c86411889141caac542fb65bb9e7460667f'
  says: that voucher's signature recovers to the test session key, not to the fan
  for:
  - what
  - evidence-2
  - notes
- id: locked
  call: '0xe7a630078a3aba2318041a4dd385cb5700168386'
  data: '0x09cae2c8000000000000000000000000f6bf81acea8a3ab6304480f67e3a2e2afb21a4bd000000000000000000000000e57c9725e13326078d2e41f4d7df7719c8c465fe'
  at: 25990700
  reverts_with: '0xeada2658'
  from: '0xe57c9725e13326078d2e41f4d7df7719c8c465fe'
  says: the fan's own withdrawal is refused while a voucher can still be settled
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: no-rotate
  call: '0xe7a630078a3aba2318041a4dd385cb5700168386'
  data: '0x19caf738000000000000000000000000f6bf81acea8a3ab6304480f67e3a2e2afb21a4bd0000000000000000000000001111111111111111111111111111111111111122000000000000000000000000000000000000000000000000000000006aaacdbb'
  at: 25990700
  reverts_with: '0xdd7ea1c2'
  from: '0xe57c9725e13326078d2e41f4d7df7719c8c465fe'
  says: the fan cannot name another key while the session runs
  for:
  - justification
  - notes
- id: grace
  call: '0xe7a630078a3aba2318041a4dd385cb5700168386'
  data: '0xcd822c52'
  is: '0x0000000000000000000000000000000000000000000000000000000000015180'
  says: the contract gives settlement 86,400 seconds after a session ends
  for:
  - evidence-3
  - notes
- id: withdrawn
  tx: '0x370d5ed1426469445d7eb6f3dea6842a9bd0ffa0bf4b8eceb109a5d1f0ff2672'
  to: '0xe7a630078a3aba2318041a4dd385cb5700168386'
  ok: true
  says: the fan took the whole deposit back after the lock ended
  for:
  - notes
- id: no-1271
  bytecode: '0xe7a630078a3aba2318041a4dd385cb5700168386'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: no-owner
  selector: '0xe7a630078a3aba2318041a4dd385cb5700168386'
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

A fan deposits ETH for one site and names a session key. The site delivers against vouchers that key signs, and is paid when one is settled on chain. If the key's account takes real code first, the voucher is refused, the fan withdraws once the lock ends, and the site is not paid.

## Evidence

- [A fan](https://etherscan.io/tx/0xd23511b5031bf523a5520361f5baf9a064ed10951cc7a3f6fe7f178413db1f04) deposited ETH here for a site and named a session key with an end time.
- The [decompiled escrow](code/145e06291595f4985698d3c179cffbdab698e8b4bda5241b3dfb2ce7e1d7f69a.sol) settles a voucher signed by that key; run with a test key, it passes, and is refused with one digit changed.
- The [contract](https://etherscan.io/address/0xe7a630078a3aba2318041a4dd385cb5700168386#code) refuses the fan's own withdrawal until a day after the session ends.

## Reviewer notes

### Mechanism

An early form of the escrows at 0x16f19a4530aa1a2b41df42f5f5c35c58ff5fa998 (ETH), 0xdd1d54e43633be2a2acf5610e0db348c22820d9e and 0xf1492059db9a9dd226a8a41a90a671af4a87e609, by the same deployer 0x0ff6d826861ec5a33060eea9b6af4c4c26d7d141, without the fixed agent. A channel per (fan, site): 0x4938fd1d deposits and names a session key and an expiry. The key signs EIP-712 vouchers (digest by 0xd40f71ef: fan, site, cumulative amount, nonce, issue time, deadline). Anyone settles one with 0x6665a075, the site settles a batch with 0x5f87d25a; both accept only the fan's or the stored key's signature and have no ERC-1271 path. The fan withdraws alone (0x09cae2c8, 0x69328dec), but not before the time in the error 0xeada2658, the expiry plus SETTLE_GRACE. A voucher in hand is good until then, and real code at the session key breaks that: only the key's own code can vouch, and the fan who controls it gains.

### Checks

- eth_getCode at block 26,680,000: 9,774 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0xe7a630078a3aba2318041a4dd385cb5700168386: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- Used once: one deposit in block 25,990,655 and the fan's withdrawal of all of it in block 26,038,908. No voucher was settled, and the contract holds nothing at the block; a new deposit opens a channel again.
- The settlement was run at block 25,990,700, in the open session, with only the stored session key replaced by a test key.
- Ruled out: an upgrade, an owner; the fan taking the voucher back without migrating while the session runs.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: read for #4781, as a contract by the deployer of contract-dd1d54e4. Filed on the model of that card.
