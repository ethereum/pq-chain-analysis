---
id: contract-c9bee02a-entry-by-own-signature-only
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
  address: '0xc9bee02a50a01e62ae1a17441638ac7bc7887137'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/4e0f005eb6f19403be9b2f13e18e26d93719f7b2845ee33279b743c52720bdc6.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 5
  whose: operator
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
  note: "tools/verify_card.py, another model, from --prepare: The real trade passes one block before it was sent and fails with one digit changed; the exchange is open, the ETH held is the admin's deposit, and the admin can withdraw it directly."
  claims: "b3a5d7d3096951a29cd0954ba6c48d1ba2bafeb5846950b9c7540ba7818f50cf"
related: []
unfixed: no-vouch
checks:
- id: traded
  tx: '0x0a810b23f182665fe5e9eb403315cbec402d70dc42dc8c452bc6b949d798493a'
  to: '0xc9bee02a50a01e62ae1a17441638ac7bc7887137'
  ok: true
  says: an order was filled with its maker's signature
  for:
  - what
  - evidence-1
  - notes
- id: real
  call: '0xc9bee02a50a01e62ae1a17441638ac7bc7887137'
  data: '0x2c470531000000000000000000000000ab95e915c123fded5bdfb6325e35ef5515f1ea690000000000000000000000000000000000000000000000000429d069189e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000110d9316ec00000000000000000000000000000000000000000005cd70560005ca0c8005638280000000000000000000000002646c529941d261c7783de61bed5c8dda777fd55000000000000000000000000000000000000000000000000000000000000001bcf3d878f6c3b275e671eb0e7d5b97b2b003aae448a0f04c9b7812508dbc3e43945d5ce7c00b7fadb3fb221b66659d222e1003bb142c2f6d6ce32487566b5f087000000000000000000000000000000000000000000000000013c310749028000'
  at: 5653207
  is: 0x
  from: '0x2646c529941d261c7783de61bed5c8dda777fd55'
  says: the real trade passes in the block before it was sent
  for:
  - what
  - notes
- id: changed
  call: '0xc9bee02a50a01e62ae1a17441638ac7bc7887137'
  data: '0x2c470531000000000000000000000000ab95e915c123fded5bdfb6325e35ef5515f1ea690000000000000000000000000000000000000000000000000429d069189e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000110d9316ec00000000000000000000000000000000000000000005cd70560005ca0c8005638280000000000000000000000002646c529941d261c7783de61bed5c8dda777fd55000000000000000000000000000000000000000000000000000000000000001bcf3d878f6c3b275e671e10e7d5b97b2b003aae448a0f04c9b7812508dbc3e43945d5ce7c00b7fadb3fb221b66659d222e1003bb142c2f6d6ce32487566b5f087000000000000000000000000000000000000000000000000013c310749028000'
  at: 5653207
  reverts: true
  from: '0x2646c529941d261c7783de61bed5c8dda777fd55'
  says: the same trade with one digit of the maker's signature changed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: withdraw
  selector: '0xc9bee02a50a01e62ae1a17441638ac7bc7887137'
  fn: withdraw(uint256)
  says: the code has a withdrawal without a signature
  for:
  - what
  - evidence-2
  - notes
- id: no-1271
  bytecode: '0xc9bee02a50a01e62ae1a17441638ac7bc7887137'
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
- id: deposited
  call: '0xc9bee02a50a01e62ae1a17441638ac7bc7887137'
  data: '0x1cb674430000000000000000000000002646c529941d261c7783de61bed5c8dda777fd55'
  is: '0x000000000000000000000000000000000000000000000000000ccd27ec0cac40'
  says: the only ETH held is the admin's deposit
  for:
  - whose
  - notes
- id: take
  call: '0xc9bee02a50a01e62ae1a17441638ac7bc7887137'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2646c529941d261c7783de61bed5c8dda777fd55'
  is: 0x
  says: the admin can withdraw its deposit by a direct call
  for:
  - whose
  - action
  - notes
- id: open
  call: '0xc9bee02a50a01e62ae1a17441638ac7bc7887137'
  fn: NewContract()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the exchange has no replacement contract
  for:
  - what
  - notes
---

## What happens

On this token exchange a maker signs an order and a taker sends it. If the maker's account takes real code, its orders are refused, and it cannot vouch in the taker's transaction. No direct call places an order. The admin's ETH deposit can still be withdrawn directly. The exchange is open.

## Evidence

- [A trade](https://etherscan.io/tx/0x0a810b23f182665fe5e9eb403315cbec402d70dc42dc8c452bc6b949d798493a) filled a signed order; with one digit of the maker's signature changed, the same call is refused.
- The [decompiled code](code/4e0f005eb6f19403be9b2f13e18e26d93719f7b2845ee33279b743c52720bdc6.sol) has a deposit and a withdrawal without a signature, and no function that records an order.

## Reviewer notes

### Mechanism

0x2c470531 takes the maker's signature on the order and wants the caller to be the sender of the transaction. It rebuilds the order's hash, recovers its signer with ecrecover and compares it with the maker named in the order. ETH for buy orders is deposited first; tokens are pulled from allowances. withdraw(uint256) (0x2e1a7d4d) pays the caller its own ETH.

### Checks

- eth_getCode at block 26,660,000: 8,750 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0xc9bee02a50a01e62ae1a17441638ac7bc7887137: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $5
- Every call seen so far was sent by one account, 0x2646c529941d261c7783de61bed5c8dda777fd55, the exchange's own admin; the last was in block 5,653,208. The exchange is open (check open), and the ETH held is the admin's deposit (check deposited), which it can withdraw (check take).
- Its sibling is contract-e4d24df0.
- Ruled out: an ERC-1271 path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read for #4709: the decompiled code, every branch of the signed functions, and calls at the block. Filed as #4702's contract-b4601ad7: the maker signs, the taker sends.
