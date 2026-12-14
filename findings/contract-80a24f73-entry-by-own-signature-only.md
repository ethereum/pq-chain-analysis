---
id: contract-80a24f73-entry-by-own-signature-only
format: 2
title: OTC desk makers whose accounts take real code can no longer place orders
status: candidate
severity: INFORMATIONAL
justification: A maker that moves to real code loses order placing only; nothing is locked, and an EIP-7702 delegation
  still signs.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  code: bytecode
  code_url: https://etherscan.io/address/0x80a24f7340e37fdb0134ca0175a3c63ffd649b20#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell makers that once their accounts take real code they cannot place orders here, while cancel and bid
  refunds still work.
evidence_level: bytecode
checks:
- id: sig-cmp
  bytecode: '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  has: 60015afa1561288c5773ffffffffffffffffffffffffffffffffffffffff80600051169081151592836129635750505090565b1614
  says: the signature routine calls the ecrecover precompile with all gas, rejects a zero result and compares it
    with the expected maker
  for:
  - evidence-1
  - justification
  - what
- id: fill-sig
  bytecode: '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  has: 6020840192866105cf85611cf6565b1561190857
  says: the order fill passes the order's maker (offset 0x20) to the signature routine and reverts when it fails
  for:
  - action
  - evidence-1
  - justification
  - what
- id: escrow-sig
  bytecode: '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  has: 6105d4906020840196856105cf89611cf6565b61289d565b156106ad57
  says: the bid escrow passes the order's maker to the signature routine and reverts when it fails
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 magic value
  for:
  - what
- id: cancel-caller
  bytecode: '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  has: 833303611eee57
  says: cancel reverts unless the caller is the order's maker
  for:
  - action
  - evidence-2
  - justification
  - what
- id: refund-caller
  bytecode: '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  has: 163303610a5157
  says: the escrowed-bid refund reverts unless the caller is the order's maker
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-cancel
  bytecode: '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  has: 63d017e60d
  says: the cancel function's selector is pushed in the dispatcher
  for:
  - evidence-2
- id: sel-refund
  bytecode: '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  has: 639ae59924
  says: the escrowed-bid refund function's selector is pushed in the dispatcher
  for:
  - evidence-2
- id: pause-guard
  bytecode: '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  has: 6002549173ffffffffffffffffffffffffffffffffffffffff8084163314
  says: pause compares the caller with the guardian in slot 2 (and else with governance)
  for:
  - what
- id: unpause-guard
  bytecode: '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  has: 73ffffffffffffffffffffffffffffffffffffffff8354163303610e23
  says: unpause reverts unless the caller is governance in slot 0
  for:
  - what
- id: paused
  call: '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  fn: paused()(bool)
  is: false
  says: trading is not paused at the block
  for:
  - evidence-3
  - what
- id: usdc-allowed
  call: '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  fn: allowedPayToken(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: true
  says: USDC is an allowed pay token
  for:
  - what
- id: dc-allowed
  call: '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  data: '0x4df2d14e0000000000000000000000000b44547be0a0df5dcd5327de8ea73680517c5a54'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the DATACHAIN (DC) token is an allowed sale token
  for:
  - what
- id: governance
  call: '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  fn: governance()(address)
  is: '0xd0571a6cfa8ace1fb2ecb74c1c416c4932c4ce37'
  says: governance, which can pause, unpause and set the allowed tokens
  for:
  - what
- id: guardian
  call: '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  fn: guardian()(address)
  is: '0xfb6e0fded51d263daefef40ac2f8c65ba5dbc795'
  says: the guardian, which can pause
  for:
  - what
- id: gov-code
  code: '0xd0571a6cfa8ace1fb2ecb74c1c416c4932c4ce37'
  is: contract
  says: governance is a contract
  for:
  - notes
- id: guardian-code
  code: '0xfb6e0fded51d263daefef40ac2f8c65ba5dbc795'
  is: empty
  says: the guardian is an account without code
  for:
  - notes
- id: unpause-tx
  tx: '0x49a18a79eeb37c5776854a0355509fa5b61a126a90c671c94bfdb87aa04c66ab'
  to: '0xd0571a6cfa8ace1fb2ecb74c1c416c4932c4ce37'
  ok: true
  says: a transaction through governance succeeded
  for:
  - evidence-3
- id: unpause-log
  logs: '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  topic: '0x5db9ee0a495bf2e6ff9c91a7834c1ba4fdd244a5e8aa4e537bd38aeae4b073aa'
  from: 25916631
  to: 25916631
  count: 1
  says: the desk emitted Unpaused in that block
  for:
  - evidence-3
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  is: '0'
  says: the desk holds no ETH
  for:
  - evidence-3
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  is: '0'
  says: the desk holds no USDC
  for:
  - evidence-3
- id: dc-bal
  call: '0x0b44547be0a0df5dcd5327de8ea73680517c5a54'
  fn: balanceOf(address)(uint256)
  args:
  - '0x80a24f7340e37fdb0134ca0175a3c63ffd649b20'
  is: '0'
  says: the desk holds no DC
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-80a24f73, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified OTC desk for DATACHAIN (DC) against USDC, judged from bytecode: placing an order needs
    the maker''s own ECDSA signature, no ERC-1271 and no direct way to place one, so it is PQ-21 (entry by own signature
    only), not PQ-19. INFORMATIONAL candidate; live (not paused, USDC and DC allowed); cancel and refunds stay direct
    calls, so nothing locks; holds nothing. Refuter disassembled it and agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fill and bid escrow compare ecrecover with the order's maker, no 1271 selector; cancel/refund are maker-only direct calls; paused() false and tokens allowed: path live"
  claims: "c88efd0c3a31f540acf53ebeebdbc0079c6cf7770b40fe02e23d2663b4b39f5a"
related: []
---

## What happens

This OTC desk fills or escrows a maker's order only on the maker's ECDSA signature, with no ERC-1271 path. Trading is open: unpaused, USDC and DC allowed; guardian or governance can pause it. A maker whose account takes real code cannot place orders, yet still cancels and reclaims escrowed bids.

## Evidence

- [Order fill and bid escrow](https://etherscan.io/address/0x80a24f7340e37fdb0134ca0175a3c63ffd649b20#code) compare the ecrecover result with the order's maker; the code holds no ERC-1271 selector.
- [Cancel and bid refund](https://etherscan.io/address/0x80a24f7340e37fdb0134ca0175a3c63ffd649b20#code) run when the maker itself calls them, with no signature.
- Governance [unpaused](https://etherscan.io/tx/0x49a18a79eeb37c5776854a0355509fa5b61a126a90c671c94bfdb87aa04c66ab) trading; it holds no ETH, USDC or DC.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. Orders are EIP-712 structs (ORDER_TYPEHASH) with a side byte, maker, sale token, pay token, amount, price, start and end times, nonce and salt. 0x24dc78bc fills a side-0 order: it checks the reentrancy lock, the pause byte of slot 2, the order's guards (allowed sale and pay token, times, nonce at least minNonce of the maker, not filled or cancelled), then passes the maker (order offset 0x20) to the signature routine, refuses the maker as caller and moves tokens between maker and caller. 0xabd72abe takes a side-1 order (a bid), runs the same guards and signature routine, records the escrow and pulls the maker's pay token into the contract. The routine accepts 65- or 64-byte signatures, calls the ecrecover precompile and returns true only if the result is nonzero and equals the maker; nothing asks the maker's account. 0x6a484e1a lets a taker fill an escrowed bid without a signature. 0xd017e60d (cancel) and 0x9ae59924 (cancel an escrowed bid and refund it by transfer) require the caller to be the maker; 0x2081655c raises the caller's own minNonce. No function lets a maker place an order by calling directly. pause() is open to the guardian or governance, unpause() to governance only. Governance is a contract; the guardian has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signed-shortcut-lost (the row's old issue): no function places an order for the caller; every fill or escrow checks the maker's signature, so the loss is entry by the maker's own signature only.
- Ruled out: a lock of funds: an escrowed bid is refunded to the maker by a direct call (0x9ae59924), and side-0 orders move tokens from the maker's wallet only at fill time.
- Ruled out: an ERC-1271 or code-size branch: the code holds neither ERC-1271 magic value, and the routine only compares the ecrecover result.
- Ruled out: path closed: paused() is false, USDC is an allowed pay token and DC an allowed sale token at the block.
- Ruled out: proxy or copies: the tool reads no proxy and upgradeable no; the dossier lists no copies.
- Ruled out: a gas fault: the precompile call forwards all gas (GAS before STATICCALL).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
