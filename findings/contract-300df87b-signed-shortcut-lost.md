---
id: contract-300df87b-signed-shortcut-lost
format: 2
title: Signed payment mandates stop once the payer's account has real code
status: confirmed
severity: INFORMATIONAL
justification: The user keeps its tokens and can pay by a direct transfer; only the operator's signed collection stops.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: '0x300df87b383c94d9a3ba01060147f45efd2844b9'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/fd56c711b7fb95cb42ccc341155da81d0ebecc0496de069bfb5f494f2016486a.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xfe9b95195046a64b1c8e03077710a0ef463479f1'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Take a direct transfer from users whose accounts have real code, or call the user's own wallet first so that it can vouch.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a210-3acf-7082-a3ac-ff1637665208, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The puller's call passes one block before it was sent and fails with one digit changed; the payer's call is refused, no ERC-1271 path exists, and a direct USDT transfer passes with code at the user."
  claims: "fb811d4f29e1f58099bf945ac8cca60fbf2fdd3e7b6c3074839086d4e28d61a6"
related: []
checks:
- id: moved
  tx: '0x48661df7cc17348c7abb843b73de9d65adf5e684225809cd0c13f5221cbbfb27'
  to: '0x300df87b383c94d9a3ba01060147f45efd2844b9'
  ok: true
  says: the operator pulled a payment on a payer's signed mandate
  for:
  - what
  - evidence-1
  - notes
- id: real
  call: '0x300df87b383c94d9a3ba01060147f45efd2844b9'
  data: '0x3cd435710000000000000000000000009fcd7dbd3334d5eed44b2031d0128d01e05a8323000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000dbec1dd6f01a5b43283a1e3f7b45e64e0f4f88d00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000044aa200000000000000000000000000000000000000000000000000000000000200b2000000000000000000000000000000000000000000000000000000000000186a0000000000000000000000000000000000000000000000000000000006b017aae88be744b72aa687c0dd7cc28890081bc98ac6ae9055493c0252fb8d6a3268ef300000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000001e848000000000000000000000000000000000000000000000000000000000000186a0b781766a936545cd6f83511e573747949c5c0c558ab9b06377b993a63d6d0dcc00000000000000000000000000000000000000000000000000000000000000416194edf2591219a55dd461e0ed5cbfdceed3ce0bf7a67856c2d080fe5ba21c592269033d6863c4fa9b18ccfc78d3c3c41131e4382a757e40cd77803c722bd6ad1b00000000000000000000000000000000000000000000000000000000000000'
  at: 26247756
  is: 0x
  from: '0x05804302d04496981433528ed40e459ca8958d77'
  says: the same call passes one block earlier
  for:
  - what
  - evidence-1
  - notes
- id: changed
  call: '0x300df87b383c94d9a3ba01060147f45efd2844b9'
  data: '0x3cd435710000000000000000000000009fcd7dbd3334d5eed44b2031d0128d01e05a8323000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000dbec1dd6f01a5b43283a1e3f7b45e64e0f4f88d00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000044aa200000000000000000000000000000000000000000000000000000000000200b2000000000000000000000000000000000000000000000000000000000000186a0000000000000000000000000000000000000000000000000000000006b017aae88be744b72aa687c0dd7cc28890081bc98ac6ae9055493c0252fb8d6a3268ef300000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000001e848000000000000000000000000000000000000000000000000000000000000186a0b781766a936545cd6f83511e573747949c5c0c558ab9b06377b993a63d6d0dcc00000000000000000000000000000000000000000000000000000000000000416194edf0591219a55dd461e0ed5cbfdceed3ce0bf7a67856c2d080fe5ba21c592269033d6863c4fa9b18ccfc78d3c3c41131e4382a757e40cd77803c722bd6ad1b00000000000000000000000000000000000000000000000000000000000000'
  at: 26247756
  reverts_with: '0x5cd5d233'
  from: '0x05804302d04496981433528ed40e459ca8958d77'
  says: with one digit of the user's signature changed it is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: user-sends
  call: '0x300df87b383c94d9a3ba01060147f45efd2844b9'
  data: '0x3cd435710000000000000000000000009fcd7dbd3334d5eed44b2031d0128d01e05a8323000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000dbec1dd6f01a5b43283a1e3f7b45e64e0f4f88d00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000044aa200000000000000000000000000000000000000000000000000000000000200b2000000000000000000000000000000000000000000000000000000000000186a0000000000000000000000000000000000000000000000000000000006b017aae88be744b72aa687c0dd7cc28890081bc98ac6ae9055493c0252fb8d6a3268ef300000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000001e848000000000000000000000000000000000000000000000000000000000000186a0b781766a936545cd6f83511e573747949c5c0c558ab9b06377b993a63d6d0dcc00000000000000000000000000000000000000000000000000000000000000416194edf2591219a55dd461e0ed5cbfdceed3ce0bf7a67856c2d080fe5ba21c592269033d6863c4fa9b18ccfc78d3c3c41131e4382a757e40cd77803c722bd6ad1b00000000000000000000000000000000000000000000000000000000000000'
  at: 26247756
  reverts_with: '0x474ade97'
  from: '0x9fcd7dbd3334d5eed44b2031d0128d01e05a8323'
  says: the same call is refused when the user sends it
  for:
  - what
  - evidence-2
  - notes
- id: puller
  call: '0x300df87b383c94d9a3ba01060147f45efd2844b9'
  data: '0x2b1826ea'
  is: '0x00000000000000000000000005804302d04496981433528ed40e459ca8958d77'
  says: the account that may send it
  for:
  - what
  - evidence-2
  - notes
- id: direct
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  data: '0xa9059cbb000000000000000000000000dbec1dd6f01a5b43283a1e3f7b45e64e0f4f88d0000000000000000000000000000000000000000000000000000000000004533c'
  from: '0x9fcd7dbd3334d5eed44b2031d0128d01e05a8323'
  override:
    '0x9fcd7dbd3334d5eed44b2031d0128d01e05a8323':
      code: '0x60006000f3'
  is: '0x'
  says: the payer can pay the recipient directly with its USDT when its account has code
  for:
  - what
  - justification
  - action
- id: no-1271
  bytecode: '0x300df87b383c94d9a3ba01060147f45efd2844b9'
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
  - action
---

## What happens

A payer signs a mandate, and the operator's account pulls its payments in USDT under it. Only that account can send the call. If the payer's account takes real code, the mandate is refused unless its own code vouches. The payer keeps its tokens and can pay by a direct transfer.

## Evidence

- A [signed call](https://etherscan.io/tx/0x48661df7cc17348c7abb843b73de9d65adf5e684225809cd0c13f5221cbbfb27) passed when the operator sent it; with one digit of the user's signature changed, it is refused.
- The [contract](https://etherscan.io/address/0x300df87b383c94d9a3ba01060147f45efd2844b9#code) refuses the same call from the user; its [decompiled code](code/fd56c711b7fb95cb42ccc341155da81d0ebecc0496de069bfb5f494f2016486a.sol) lets only the operator's account send it.

## Reviewer notes

### Mechanism

0x3cd43571 wants the stored puller as caller (0x474ade97), recovers the mandate's EIP-712 signature with ecrecover and compares it with the payer (0x5cd5d233). It then moves a payment, within the mandate's limits, from the payer to the recipient and a fee to the fee recipient. The owner sets the puller and the fee recipient. The code keeps a revoked flag per mandate.

### Checks

- eth_getCode at block 26,680,000: 4,891 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,680,000: 0xfe9b95195046a64b1c8e03077710a0ef463479f1
- Sourcify and Routescan for 0x300df87b383c94d9a3ba01060147f45efd2844b9: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- The recipient gains no claim the payer could not already end: the payer can withdraw its token approval at any time, so this is no voided promise (PQ-15).
- The direct way to the same end is the user's own token transfer.
- Ruled out: an ERC-1271 path; a lock, since the contract keeps no tokens of the user.
- Its whole history (Xatu canonical_execution_transaction, to block 26,692,031) has the pull function called only from the puller 0x05804302d04496981433528ed40e459ca8958d77; the owner 0xfe9b95195046a64b1c8e03077710a0ef463479f1 sent only the setters.
- The payer's direct USDT transfer to the recipient passes with code set at the payer (check direct).
- The signed path is live at the block: the puller is set and no pause or end exists; the owner can change the puller.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: read for #4768, a second reading of the rows #4674 set aside: every signed function, its caller gate, and calls at the block. Filed on the lead's ruling of 2026-12-23 on #4768: a refused signature leaves the signer its tokens and a direct way to pay, so the card gives no unfixed reason.
- 2026-12-23: confirmed for #4791: the whole history has only the operator sending the signed call; the user's direct transfer passes with code at the user (check direct); no unfixed reason.
