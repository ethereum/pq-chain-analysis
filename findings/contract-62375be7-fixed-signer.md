---
id: contract-62375be7-fixed-signer
format: 2
title: Purchase orders cannot be paid once the order signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the order signer's account takes real code; the key is fixed in the code and payers cannot make it vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x62375be79ca1f7bbabf29091ebb521c476619ba8"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x62375be79ca1f7bbabf29091ebb521c476619ba8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Deploy a contract whose order signer a function can replace, before the signer's account takes real code; an EIP-7702 delegation is safe.
evidence_level: bytecode
checks:
- id: order-fn
  bytecode: "0x62375be79ca1f7bbabf29091ebb521c476619ba8"
  has: 63e3f3ab2a
  says: the dispatcher has the purchase function 0xe3f3ab2a
  for:
  - what
- id: signer-in-code
  bytecode: "0x62375be79ca1f7bbabf29091ebb521c476619ba8"
  has: 610f9a92505050565b90507f00000000000000000000000072d0371dec917b309514f455a3a8245a3c9798c173ffffffffffffffffffffffffffffffffffffffff16
  says: after the recovery routine returns, a constant signer in the runtime code is pushed for the compare
  for:
  - what
  - evidence-1
  - justification
  - action
- id: signer-code
  code: "0x72d0371dec917b309514f455a3a8245a3c9798c1"
  is: empty
  says: the order signer account has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: "0x72d0371dec917b309514f455a3a8245a3c9798c1"
  is: 0
  says: the order signer has never sent a transaction, so it is presumed live
  for:
  - evidence-2
- id: token
  call: "0x62375be79ca1f7bbabf29091ebb521c476619ba8"
  fn: USDT()(address)
  is: "0xdAC17F958D2ee523a2206206994597C13D831ec7"
  says: the contract moves USDT
  for:
  - what
- id: no1271
  bytecode: "0x62375be79ca1f7bbabf29091ebb521c476619ba8"
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the runtime code
  for:
  - notes
- id: no-owner
  selector: "0x62375be79ca1f7bbabf29091ebb521c476619ba8"
  fn: owner()
  absent: true
  says: no owner function in the runtime code
  for:
  - notes
- id: purchase
  tx: "0x96eded5f8e2dfb60ce4a4edb1031c90c16f0ac17fdb0ac5b36130222dd049e61"
  to: "0x62375be79ca1f7bbabf29091ebb521c476619ba8"
  ok: true
  says: a payer, not the order signer, paid a signed purchase order
  for:
  - evidence-3
  - what
- id: real-call
  call: "0x62375be79ca1f7bbabf29091ebb521c476619ba8"
  data: '0xe3f3ab2a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001e093e5163f7071ed2f48cdc5523442eb36bfa8b4662cab83c9604b7a7be74d4d7b0000000000000000000000006f2e4a2bfaafa755e3c95a4568a077b01436317e00000000000000000000000099b45f91505dbee9faffd7ed6b705240a977c3ad0000000000000000000000000000000000000000000000000000000003fe56c0000000000000000000000000000000000000000000000000000000006a93a4e600000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000020000000000000000000000008847bb02516e3a717a248661e69811caec5841a40000000000000000000000000000000000000000000000000000000000ff95b0fe966b2cd090514897fb5aab68ab99f0bd6d3df45ff9839e144d17e09c2b2a4200000000000000000000000070993c6eda01389f2bbeac018c07ecd70ebbfd710000000000000000000000000000000000000000000000000000000002fec1104fe5a765410aedc82cf5b3ffe7cded7c62731175b6a29f64e41a0bedaded31560000000000000000000000000000000000000000000000000000000000000041459b7405392ab09e29eb23ede4f1bb0a6745f69872cd9fdcc8842790c0faf5f453f3ee3a9a80fd55a28bfd3e332347a2b116726528a03df068772f46ab8829571c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x6f2e4a2bfaafa755e3c95a4568a077b01436317e'
  at: 25865283
  is: '0x'
  says: the real signed call passes in the block before it was sent
  for:
  - what
  - notes
- id: other-signer
  call: "0x62375be79ca1f7bbabf29091ebb521c476619ba8"
  data: '0xe3f3ab2a000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001e093e5163f7071ed2f48cdc5523442eb36bfa8b4662cab83c9604b7a7be74d4d7b0000000000000000000000006f2e4a2bfaafa755e3c95a4568a077b01436317e00000000000000000000000099b45f91505dbee9faffd7ed6b705240a977c3ad0000000000000000000000000000000000000000000000000000000003fe56c0000000000000000000000000000000000000000000000000000000006a93a4e600000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000020000000000000000000000008847bb02516e3a717a248661e69811caec5841a40000000000000000000000000000000000000000000000000000000000ff95b0fe966b2cd090514897fb5aab68ab99f0bd6d3df45ff9839e144d17e09c2b2a4200000000000000000000000070993c6eda01389f2bbeac018c07ecd70ebbfd710000000000000000000000000000000000000000000000000000000002fec1104fe5a765410aedc82cf5b3ffe7cded7c62731175b6a29f64e41a0bedaded31560000000000000000000000000000000000000000000000000000000000000041459b7405392ab09e29eb23ede4f1bb0a6745f69872cd9fdcc8842790c0faf5f453f3ee3a9a80fd55a28bfd3e332347a2b116726528a03df068772f46ab8829171c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x6f2e4a2bfaafa755e3c95a4568a077b01436317e'
  at: 25865283
  reverts_with: '0x42d750dc'
  says: the same call with one digit of the signature changed is refused
  for:
  - what
  - justification
  - evidence-1
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: real code recovers nothing unless its own code vouched; EIP-7702 delegations recover
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a021-e907-7568-ab1b-066251840959"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signer is a constant and the only store is the settled flag; the real order passes and a changed signature is refused. The payer sends and loses."
  claims: "c1ad893dba8781bfb0111802cb0e26399f00571e77a2efbd011bb0f4c691d1f1"
related: []
---

## What happens

This contract takes a payer's USDT and splits it among payees only for a purchase order signed by one order signer key, written into its code. If that key's account takes real code, every order fails. Payers send the call and cannot make the key vouch, and nothing replaces it.

## Evidence

- [The purchase function](https://etherscan.io/address/0x62375be79ca1f7bbabf29091ebb521c476619ba8#code) compares the order's recovered signer with a constant; the contract has no owner, no setter and no proxy.
- The [order signer](https://etherscan.io/address/0x72d0371dec917b309514f455a3a8245a3c9798c1) has no code and has never sent a transaction.
- A [purchase](https://etherscan.io/tx/0x96eded5f8e2dfb60ce4a4edb1031c90c16f0ac17fdb0ac5b36130222dd049e61) was paid by a payer, not by the order signer.

## Reviewer notes

### Mechanism

The purchase function (0xe3f3ab2a, name unknown) takes a purchase order with payout legs and a signature, recovers the signer of its EIP-712 digest and requires it to equal a constant pushed from the code; a mismatch reverts with an error that carries the expected signer. It then marks the order settled and moves the payer's USDT to each leg in the same call. The runtime has one SSTORE (the settled flag), no owner function and no DELEGATECALL, so only a new deployment changes the key. Payers send the call; they lose the service when the key does not vouch, and cannot make it vouch: third-party. Nothing is held.

### Checks

- eth_getCode at block 26,680,000: 7,477 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x62375be79ca1f7bbabf29091ebb521c476619ba8: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0

- The signer constant is pushed for the compare after the recovery routine (the bytecode check).
- Ruled out: an ERC-1271 path (no 1626ba7e); a setter (the only SSTORE writes the settled flag).
- Run on the real payment, one block earlier: it passes, and is refused with one digit of the signature changed, or with another address in place of the constant key.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: judged for task #4674 from the code and the state at the block.
- 2026-12-23: confirmed for task #4706 from the code, and the real payment run again with a changed signature and with another key.
