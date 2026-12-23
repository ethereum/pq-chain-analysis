---
id: contract-24b22b03-sender-gas-limits
format: 2
title: Signed bridge token releases sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: Only tight limits estimated before activation fail, costing the sender the fee; a resend with a new
  estimate passes.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6'
  code: decompiled
  code_url: code/0x29f8a051cf66e41049796a33c19a41dc3c7e49c0680fa7494679f5dfb333d80e.sol
  proxy_of: '0xfbccab8bf6c874db3b7591a292063f3987d86a13'
  copies: 2
  family: fcac02a7e5fc258dd467f6a91c7a9d07
  upgradeable: 'yes'
  admin: '0x8a6344d2b0a0d80763cde48281ff06d2845004ce'
value:
  usd: 38770
  basis: held
activity:
  txs_90d: 400
impact: liveness
action: Senders whose release runs out of gas resend it with a new estimate; the signature still works. The front
  end can suggest more margin.
evidence_level: bytecode
checks:
- id: tx
  tx: '0x15e59f7b960ce5957e50150ff333472fc295c77ad749c94bfdd2804bbc1735d6'
  to: '0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6'
  ok: true
  says: the real signed release sent to this proxy succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: impl
  storage: '0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000fbccab8bf6c874db3b7591a292063f3987d86a13'
  says: the proxy runs the code at 0xfbccab8b...6a13
  for:
  - notes
- id: sel
  bytecode: '0xfbccab8bf6c874db3b7591a292063f3987d86a13'
  has: 63353a25c0
  says: the implementation dispatches selector 0x353a25c0, the signed release
  for:
  - action
  - what
- id: rec-addr
  bytecode: '0xfbccab8bf6c874db3b7591a292063f3987d86a13'
  has: '6000600187838686604051'
  says: the recovery pushes address 1 for its precompile call
  for:
  - evidence-1
  - justification
  - what
- id: rec-gas
  bytecode: '0xfbccab8bf6c874db3b7591a292063f3987d86a13'
  has: 6020604051602081039080840390855afa
  says: the precompile call is a STATICCALL given all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6'
  slot: '0xcc'
  is: '0x000000000000000000000001a85bb41096bbdb725994dfaa996e3451610a5250'
  says: the stored signer is 0xa85bb410...5250 and the active flag is set
  for:
  - what
- id: waxp-sym
  call: '0x2a79324c19ef2b89ea98b23bc669b7e7c9f8a517'
  fn: symbol()(string)
  is: WAXP
  says: the released token is WAXP
  for:
  - what
- id: waxp-dec
  call: '0x2a79324c19ef2b89ea98b23bc669b7e7c9f8a517'
  fn: decimals()(uint8)
  is: '8'
  says: WAXP has 8 decimals, so 0x12a05f200 units are 50 WAXP
  for:
  - what
- id: sig-str
  bytecode: '0xfbccab8bf6c874db3b7591a292063f3987d86a13'
  has: 494e56414c49445f5349474e4154555245
  says: the code holds the INVALID_SIGNATURE revert text of the signer comparison
  for:
  - evidence-1
  - what
- id: call-before
  call: '0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6'
  data: '0x353a25c00000000000000000000000002a79324c19ef2b89ea98b23bc669b7e7c9f8a517000000000000000000000000ec5084deb0a45b397b527e957b44267873b53ae7000000000000000000000000000000000000000000000000000000012a05f200b723ea666c1a482430461f79471f06911172b5aab06d87ab3deac249fe7f820c00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041c687667d7e1c94d8d46a92f7da55577d5c247de6fe0a9bdfc0eeb10254d945846d963097a77e8ffa9e0092be162d6a7636f3608ec541c0ee81e582a5059460581b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xec5084deb0a45b397b527e957b44267873b53ae7'
  at: 26347739
  is: 0x
  says: the same release from the same sender succeeds as a call at block 26,347,739
  for:
  - action
  - justification
  - what
- id: payout
  logs: '0x2a79324c19ef2b89ea98b23bc669b7e7c9f8a517'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000024b22b031ae1b5a6b09f9a0fd33613a40e0d70e6'
  - '0x000000000000000000000000ec5084deb0a45b397b527e957b44267873b53ae7'
  from: 26347740
  to: 26347740
  min: 1
  has: 012a05f200
  says: the release paid 50 WAXP from this proxy to its sender
  for:
  - evidence-2
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6'
  is: '25173792576'
  says: the proxy holds 25,173.792576 USDT
  for:
  - notes
- id: waxp-bal
  call: '0x2a79324c19ef2b89ea98b23bc669b7e7c9f8a517'
  fn: balanceOf(address)(uint256)
  args:
  - '0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6'
  is: '316091928379164'
  says: the proxy holds 3,160,919.28 WAXP
  for:
  - notes
- id: active
  call: '0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6'
  fn: isActive()(bool)
  is: 'true'
  says: the bridge is active at the block, not in maintenance
  for:
  - what
- id: set-auth
  selector: '0xfbccab8bf6c874db3b7591a292063f3987d86a13'
  fn: updateAuthority(address)
  says: the code has updateAuthority, the signer setter
  for:
  - notes
- id: admin-xfer
  selector: '0xfbccab8bf6c874db3b7591a292063f3987d86a13'
  fn: adminTransfer(address,uint256,address)
  says: the code has an owner token transfer, adminTransfer
  for:
  - notes
- id: owner
  call: '0x24b22b031ae1b5a6b09f9a0fd33613a40e0d70e6'
  fn: owner()(address)
  is: '0x0CE0e6844BA73Dd9D34850cB4Ae5B19E100395cE'
  says: the bridge's owner is 0x0ce0e684...95ce
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-24b22b03-2, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Unverified bridge proxy (impl 0xfbcc...6a13; bytecode): release 0x353a25c0 pays tokens (WAXP, WAXE,
    WBTC) on a signature from the stored signer 0xa85b...5250, recovered with no fixed gas. Release 0x15e5...35d6
    (limit 123,127) needs at least 122,463 gas as a call at block 26,347,739 (refuter''s re-measurement), 664 spare
    < 3,100 cold surcharge; a WBTC release had the same margin. Senders'' wallets set limits (1.06x-1.6x); a reverted
    release can be resent with the same signature. LOW PQ-18, liveness, candidate (no replay). The author first
    filed a question; the reader sent it back as a candidate; the refuter objected to title, action and loss; the
    reader fixed them; the same refuter agreed.'
related: []
---

## What happens

This bridge pays out tokens such as WAXP when the caller presents a release signed by its stored signer, recovered by ECDSA with no fixed gas. A real 50 WAXP release left about 660 gas spare at its sender's limit, less than the 3,100 more one recovery can cost under EIP-8151; no replay exists.

## Evidence

- [Runtime code](https://etherscan.io/address/0xfbccab8bf6c874db3b7591a292063f3987d86a13#code) recovers the release signature with a STATICCALL to address 1 given all remaining gas.
- [A real release](https://etherscan.io/tx/0x15e59f7b960ce5957e50150ff333472fc295c77ad749c94bfdd2804bbc1735d6) set a 123,127 gas limit and used 116,104 after refunds.

## Reviewer notes

### Mechanism

Unverified; read from bytecode, decompiler as a lead. Selector 0x353a25c0 (token, recipient, amount, tx hash, signature) checks the active flag and an approved token, recovers the signature (address 1 pushed, GAS before STATICCALL), requires the stored signer in slot 0xcc (0xa85bb41096bbdb725994dfaa996e3451610a5250, the one address the study saw recovered here), marks the tx hash used and pays the recipient from the proxy's balance. Tx 0x15e59f7b...35d6 (block 26,347,740) from 0xec5084deb0a45b397b527e957b44267873b53ae7, the recipient itself: limit 123,127, used 116,104 after refunds (the reentrancy flag is restored). The same input as an eth_call from that sender at block 26,347,739 succeeds with 122,466 gas and reverts with 122,454, so the limit left about 660 gas. EIP-8151 adds up to 3,100 for a recovery whose address is cold; the signer is read from storage, never touched as an account, so it is cold. No replay of this family exists in the dossier; the call check re-runs the success, not the gas figure, which the tool cannot pin.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a gas amount fixed in the code: the recovery forwards all remaining gas.
- Ruled out: a lasting stop: the margin is the sender's choice; a limit estimated after activation includes the new price. Only senders whose limits were estimated tightly before activation fail.
- Ruled out: the stored signer's migration notice: not this row; the owner 0x0ce0e6844ba73dd9d34850cb4ae5b19e100395ce has an updateAuthority setter (decompiled), a separate issue.
- Ruled out: whose the held tokens are (25,173.79 USDT, 3,160,919.28 WAXP): the code is unverified and the decompiler shows owner functions that move tokens, so whose is left open.

### Questions

- A replay of 0x15e59f7b960ce5957e50150ff333472fc295c77ad749c94bfdd2804bbc1735d6 under eip8151 and eip8151_more_gas would confirm the failure and the fix; the dossier holds none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
