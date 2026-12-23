---
id: contract-e4d24df0-entry-by-own-signature-only
format: 2
title: Traders whose accounts take real code can no longer place orders here
status: confirmed
severity: INFORMATIONAL
justification: An order is only a signature by its maker; with real code its orders fail and it cannot vouch in the taker's call.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xe4d24df04a8237af1d6aaa78dfe0297349ac34cc'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/8793797eda3bf99d8f07544c0a1622354f80e294f43058cecdebdc916f42f6c2.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Tell traders to withdraw by the direct call, and to trade from an account that stays a key account.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a16b-635e-72fc-9f9d-0e33f6d13ac8, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The real trade gets past the maker's signature check one block before it was sent and fails with one digit changed; the exchange is open and no direct call places an order."
  claims: "acd0e9d389885f3313a3e279d72d6ca678a215a27d190109b61e3cff7d53e8e9"
related: []
unfixed: no-vouch
checks:
- id: traded
  tx: '0x8e8dc68146facf4687cc53b5f319f07a410a3ca9b0a75142abfbe3f149addfb7'
  to: '0xe4d24df04a8237af1d6aaa78dfe0297349ac34cc'
  ok: true
  says: an order was filled with its maker's signature
  for:
  - what
  - evidence-1
  - notes
- id: changed
  call: '0xe4d24df04a8237af1d6aaa78dfe0297349ac34cc'
  data: '0x43dd066a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ab95e915c123fded5bdfb6325e35ef5515f1ea690000000000000000000000002646c529941d261c7783de61bed5c8dda777fd5500000000000000000000000000000000000000000000000000000a012317b000000000000000000000000000000000000000000000000000002386f26fc100000000000000000000000000000000000000000000754d130d005dc985005760e50000000000000000000000000000000000000000000000000000006d0908b1c000000000000000000000000000000000000000000000000000000000005bcbb8000000000000000000000000000000000000000000000000000000000000001cdaef95d6ed7fa61d97e31483470c3002f1515924d3d234d2aaca92b0273ebb8e3fb96622b099c82bdb60935e0f73a938a2bf382cc1df184229f80e269e12d645000000000000000000000000000000000000000000000000000000000000001cec27e58a16a9eb11ac56611e4491d84040ae3572f8f57b51d54055c0ebb7459064ce482a6ea699491281b8934b56d0d4ea7dc62485fee941666333cbc4cdd545'
  at: 6015780
  reverts_with: E_REVERT_09
  from: '0x2646c529941d261c7783de61bed5c8dda777fd55'
  says: the same trade with one digit of the maker's signature changed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: withdraw
  selector: '0xe4d24df04a8237af1d6aaa78dfe0297349ac34cc'
  fn: withdraw(uint256)
  says: the code has a withdrawal without a signature
  for:
  - what
  - evidence-2
  - notes
  - action
- id: no-1271
  bytecode: '0xe4d24df04a8237af1d6aaa78dfe0297349ac34cc'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
- id: real
  call: '0xe4d24df04a8237af1d6aaa78dfe0297349ac34cc'
  data: '0x43dd066a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ab95e915c123fded5bdfb6325e35ef5515f1ea690000000000000000000000002646c529941d261c7783de61bed5c8dda777fd5500000000000000000000000000000000000000000000000000000a012317b000000000000000000000000000000000000000000000000000002386f26fc100000000000000000000000000000000000000000000754d130d005dc985005760e50000000000000000000000000000000000000000000000000000006d0908b1c000000000000000000000000000000000000000000000000000000000005bcbb8000000000000000000000000000000000000000000000000000000000000001cdaef95d6ed7fa61d97e33483470c3002f1515924d3d234d2aaca92b0273ebb8e3fb96622b099c82bdb60935e0f73a938a2bf382cc1df184229f80e269e12d645000000000000000000000000000000000000000000000000000000000000001cec27e58a16a9eb11ac56611e4491d84040ae3572f8f57b51d54055c0ebb7459064ce482a6ea699491281b8934b56d0d4ea7dc62485fee941666333cbc4cdd545'
  at: 6015780
  from: '0x2646c529941d261c7783de61bed5c8dda777fd55'
  reverts_with: E_REVERT_14
  says: the real trade gets past the maker's signature check in the block before it was sent and stops at a later check
  for:
  - what
  - evidence-1
  - notes
- id: open
  call: '0xe4d24df04a8237af1d6aaa78dfe0297349ac34cc'
  fn: NewContract()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the exchange has no replacement contract
  for:
  - what
  - notes
---

## What happens

On this token exchange a maker signs an order and a taker sends it. If the maker's account takes real code, its orders are refused, and it cannot vouch in the taker's transaction. No direct call places an order. ETH it deposited can still be withdrawn directly. The exchange is open.

## Evidence

- [A trade](https://etherscan.io/tx/0x8e8dc68146facf4687cc53b5f319f07a410a3ca9b0a75142abfbe3f149addfb7) filled a signed order; with one digit of the maker's signature changed, the same call is refused.
- The [decompiled code](code/8793797eda3bf99d8f07544c0a1622354f80e294f43058cecdebdc916f42f6c2.sol) has a deposit and a withdrawal without a signature, and no function that records an order.

## Reviewer notes

### Mechanism

0x43dd066a (payable) takes the maker's signature on the order and a second one by the exchange's own signer, which names the taker; the admin replaces that signer by a direct call (changeSigner). It rebuilds the order's hash, recovers its signer with ecrecover and compares it with the maker named in the order. ETH for buy orders is deposited first; tokens are pulled from allowances. withdraw(uint256) (0x2e1a7d4d) pays the caller its own ETH.

### Checks

- eth_getCode at block 26,660,000: 20,055 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0xe4d24df04a8237af1d6aaa78dfe0297349ac34cc: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Every call seen so far was sent by one account, 0x2646c529941d261c7783de61bed5c8dda777fd55, the exchange's own admin; the last was in block 6,015,781. The exchange is open (check open).
- The real trade gets past the maker's signature check in the block before it was sent and stops at a later check (check real); with one digit of the maker's signature changed it is refused with E_REVERT_09 (check changed).
- Its sibling is contract-c9bee02a.
- Ruled out: an ERC-1271 path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read for #4709: the decompiled code, every branch of the signed functions, and calls at the block. Filed as #4702's contract-b4601ad7: the maker signs, the taker sends.
