---
id: contract-ffff5ff5-signed-shortcut-lost
format: 2
title: Operator cannot collect a user's signed payment once its account has real code
status: confirmed
severity: INFORMATIONAL
justification: The user keeps its tokens and can pay by a direct transfer; only the operator's signed collection stops.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: '0xffff5ff5a1634da9359edc73a1332cbdcf5b0630'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/e51ae52813bf5f67bcff831f1ea140e121718b133ca42567d8d785be6e4a7c18.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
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
  note: "tools/verify_card.py, another model, from --prepare: The relayer's claim passes one block before it was sent and fails with one digit changed; the user's call is refused, no ERC-1271 path exists, and a direct USDT transfer passes with code at the user."
  claims: "f4f3674952ae442f009c30d829d4201efb1419fb70936468801d67e1405e4b38"
related: []
checks:
- id: moved
  tx: '0x44f639e307f7e49f91e2d05a6b932d8bba70a498907e7a7f99468d6a932f6ebf'
  to: '0xffff5ff5a1634da9359edc73a1332cbdcf5b0630'
  ok: true
  says: the relayer sent a claim with a user's signature
  for:
  - what
  - evidence-1
  - notes
- id: real
  call: '0xffff5ff5a1634da9359edc73a1332cbdcf5b0630'
  data: '0x2ada8a32000000000000000000000000a2a4996fa5f7c9767240a0dc6db602f6584d522d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006ae2192a00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041981d725cf92c37a697f03bdcf92aac4d360033b62da8273a19400345a349e32147464a6c583adf72a30a7b0456b69edad0ea3f0853400eb0f8cfaf7e52ba4c7e1c00000000000000000000000000000000000000000000000000000000000000'
  at: 26076947
  is: 0x
  from: '0xff0db76e72a60686a5cc6e347fc58cedff9dbfdd'
  says: the same call passes one block earlier
  for:
  - what
  - evidence-1
  - notes
- id: changed
  call: '0xffff5ff5a1634da9359edc73a1332cbdcf5b0630'
  data: '0x2ada8a32000000000000000000000000a2a4996fa5f7c9767240a0dc6db602f6584d522d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006ae2192a00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041981d7250f92c37a697f03bdcf92aac4d360033b62da8273a19400345a349e32147464a6c583adf72a30a7b0456b69edad0ea3f0853400eb0f8cfaf7e52ba4c7e1c00000000000000000000000000000000000000000000000000000000000000'
  at: 26076947
  reverts_with: bad sig
  from: '0xff0db76e72a60686a5cc6e347fc58cedff9dbfdd'
  says: with one digit of the user's signature changed it is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: user-sends
  call: '0xffff5ff5a1634da9359edc73a1332cbdcf5b0630'
  data: '0x2ada8a32000000000000000000000000a2a4996fa5f7c9767240a0dc6db602f6584d522d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006ae2192a00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041981d725cf92c37a697f03bdcf92aac4d360033b62da8273a19400345a349e32147464a6c583adf72a30a7b0456b69edad0ea3f0853400eb0f8cfaf7e52ba4c7e1c00000000000000000000000000000000000000000000000000000000000000'
  at: 26076947
  reverts_with: not relayer
  from: '0xa2a4996fa5f7c9767240a0dc6db602f6584d522d'
  says: the same call is refused when the user sends it
  for:
  - what
  - evidence-2
  - notes
- id: relayer
  call: '0xffff5ff5a1634da9359edc73a1332cbdcf5b0630'
  data: '0x8406c079'
  is: '0x000000000000000000000000ff0db76e72a60686a5cc6e347fc58cedff9dbfdd'
  says: the account that may send it
  for:
  - what
  - evidence-2
  - notes
- id: treasury
  call: '0xffff5ff5a1634da9359edc73a1332cbdcf5b0630'
  data: '0x61d027b3'
  is: '0x0000000000000000000000001c523baa055b8d32374fe428046079cdddb5dd43'
  says: the address that receives the tokens
  for:
  - what
  - notes
- id: direct
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  data: '0xa9059cbb0000000000000000000000001c523baa055b8d32374fe428046079cdddb5dd430000000000000000000000000000000000000000000000000000000000989680'
  at: 26077620
  from: '0x3e12f87ab993b1cc1819ea0c152098ebae4fca25'
  override:
    '0x3e12f87ab993b1cc1819ea0c152098ebae4fca25':
      code: '0x60006000f3'
  is: '0x'
  says: the user can pay the treasury directly with its USDT when its account has code
  for:
  - what
  - justification
  - action
- id: no-1271
  bytecode: '0xffff5ff5a1634da9359edc73a1332cbdcf5b0630'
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

This contract moves the tokens a user approved to a fixed treasury, on the user's signature. Only one relayer account can send the call. If the user's account takes real code, the signature is refused unless its own code vouches. The user keeps its tokens and can pay by a direct transfer.

## Evidence

- A [signed call](https://etherscan.io/tx/0x44f639e307f7e49f91e2d05a6b932d8bba70a498907e7a7f99468d6a932f6ebf) passed when the operator sent it; with one digit of the user's signature changed, it is refused.
- The [contract](https://etherscan.io/address/0xffff5ff5a1634da9359edc73a1332cbdcf5b0630#code) refuses the same call from the user; its [decompiled code](code/e51ae52813bf5f67bcff831f1ea140e121718b133ca42567d8d785be6e4a7c18.sol) lets only the operator's account send it.

## Reviewer notes

### Mechanism

claim (0x2ada8a32: user, nonce, deadline, signature) wants the constant relayer 0xff0db76e72a60686a5cc6e347fc58cedff9dbfdd as caller ("not relayer"), recovers an EIP-712 signature with ecrecover and compares it with the user ("bad sig"). For each token of a fixed list it then moves the smaller of the user's balance and allowance to the treasury.

### Checks

- eth_getCode at block 26,680,000: 3,261 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0xffff5ff5a1634da9359edc73a1332cbdcf5b0630: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- One of the three claims seen moved 10 USDT to the treasury; another forwarded the 0.0003 ETH the contract held; the third moved nothing.
- The direct way to the same end is the user's own token transfer.
- Ruled out: an ERC-1271 path; a lock, since the contract keeps no tokens of the user.
- Its whole history (Xatu canonical_execution_transaction, to block 26,692,031) has the claim function called only from the relayer 0xff0db76e72a60686a5cc6e347fc58cedff9dbfdd; the users' transactions to it are plain ETH transfers.
- The user's direct USDT transfer to the treasury passes with code set at the user (check direct).
- The signed path is live at the block: the relayer is a constant and no pause or end exists.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: read for #4768, a second reading of the rows #4674 set aside: every signed function, its caller gate, and calls at the block. Filed on the lead's ruling of 2026-12-23 on #4768: a refused signature leaves the signer its tokens and a direct way to pay, so the card gives no unfixed reason.
- 2026-12-23: confirmed for #4791: the whole history has only the operator sending the signed call; the user's direct transfer passes with code at the user (check direct); no unfixed reason.
