---
id: contract-ea5d71ec-signed-shortcut-lost
format: 2
title: 'Operator could not collect a signed payment once the payer has real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The user keeps its tokens and can pay by a direct transfer; only the operator''s signed collection stops.'
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xea5d71ecfa7ac03053ee1e6eee548a8d95b0352e"
  name:
  project:
  label:
  code: decompiled
  code_url: code/e51ae52813bf5f67bcff831f1ea140e121718b133ca42567d8d785be6e4a7c18.sol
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
action: 'Take a direct transfer from users whose accounts have real code, or call the user''s own wallet first so that it can vouch.'
evidence_level: bytecode
checks:
- id: works
  call: '0xea5d71ecfa7ac03053ee1e6eee548a8d95b0352e'
  data: '0x2ada8a32000000000000000000000000a2a4996fa5f7c9767240a0dc6db602f6584d522d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006ae2192a00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041981d725cf92c37a697f03bdcf92aac4d360033b62da8273a19400345a349e32147464a6c583adf72a30a7b0456b69edad0ea3f0853400eb0f8cfaf7e52ba4c7e1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xff0db76e72a60686a5cc6e347fc58cedff9dbfdd'
  at: 26076947
  is: 0x
  says: 'a claim on a real user''s signature passes here when the relayer sends it'
  for: [what, evidence-1, notes]
- id: live
  call: '0xea5d71ecfa7ac03053ee1e6eee548a8d95b0352e'
  data: '0x2ada8a3200000000000000000000000058a821360c3de5d8da236b1415d978fb4a3e477e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b26fa8700000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041081b769310e77e036f4bdb52fd291acec2f4f5004a4a3b228008f71c573c2d3c033ad94dd5f5be3bdcb859d86a0b875ea9633ea684c1869b0e87de8b38485ab01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xff0db76e72a60686a5cc6e347fc58cedff9dbfdd'
  is: 0x
  says: 'a claim with a fresh test key''s signature passes here at the block when the relayer sends it'
  for: [what, evidence-1, notes]
- id: changed
  call: '0xea5d71ecfa7ac03053ee1e6eee548a8d95b0352e'
  data: '0x2ada8a32000000000000000000000000a2a4996fa5f7c9767240a0dc6db602f6584d522d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006ae2192a00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041981d7250f92c37a697f03bdcf92aac4d360033b62da8273a19400345a349e32147464a6c583adf72a30a7b0456b69edad0ea3f0853400eb0f8cfaf7e52ba4c7e1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xff0db76e72a60686a5cc6e347fc58cedff9dbfdd'
  at: 26076947
  reverts_with: bad sig
  says: 'with one digit of the user''s signature changed it is refused'
  for: [what, evidence-1, justification, notes]
- id: user-sends
  call: '0xea5d71ecfa7ac03053ee1e6eee548a8d95b0352e'
  data: '0x2ada8a32000000000000000000000000a2a4996fa5f7c9767240a0dc6db602f6584d522d0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006ae2192a00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041981d725cf92c37a697f03bdcf92aac4d360033b62da8273a19400345a349e32147464a6c583adf72a30a7b0456b69edad0ea3f0853400eb0f8cfaf7e52ba4c7e1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xa2a4996fa5f7c9767240a0dc6db602f6584d522d'
  at: 26076947
  reverts_with: not relayer
  says: 'the same call is refused when the user sends it'
  for: [what, evidence-2, notes]
- id: relayer
  call: '0xea5d71ecfa7ac03053ee1e6eee548a8d95b0352e'
  data: '0x8406c079'
  is: '0x000000000000000000000000ff0db76e72a60686a5cc6e347fc58cedff9dbfdd'
  says: 'the account that may send it'
  for: [what, evidence-2, notes]
- id: treasury
  call: '0xea5d71ecfa7ac03053ee1e6eee548a8d95b0352e'
  data: '0x61d027b3'
  is: '0x0000000000000000000000001c523baa055b8d32374fe428046079cdddb5dd43'
  says: 'the address that receives the tokens'
  for: [what, notes]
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
- id: relayer-code
  code: '0xff0db76e72a60686a5cc6e347fc58cedff9dbfdd'
  is: empty
  says: 'the relayer is an account without code'
  for: [notes]
- id: relayer-live
  nonce: '0xff0db76e72a60686a5cc6e347fc58cedff9dbfdd'
  min: 4
  says: 'the relayer has sent transactions'
  for: [notes]
- id: test-key-code
  code: '0x58a821360c3de5d8da236b1415d978fb4a3e477e'
  is: empty
  says: 'the test account has no code at the block'
  for: [what, evidence-1, notes]
- id: test-key-nonce
  nonce: '0x58a821360c3de5d8da236b1415d978fb4a3e477e'
  is: 0
  says: 'the test account has sent no transaction'
  for: [notes]
- id: no-1271
  bytecode: '0xea5d71ecfa7ac03053ee1e6eee548a8d95b0352e'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for: [justification, notes]
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for: [what, justification]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a367-4ce7-70b8-b63a-8c3a18ad84d3, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A fresh claim signed by a test key passes at the block; the relayer's real-signature claim passes one block before it was sent; one altered digit reverts and the user's call reverts."
  claims: "0264dcee8704cac9ac74f7094f0975a5d9a8f20d8da255c48e6d6412c63e87e4"
related:
- contract-ffff5ff5-signed-shortcut-lost
---

## What happens

This contract can move the tokens a user approved to a fixed treasury, on the user's signature. Only one relayer account can send the call. If the user's account takes real code, the signature is refused unless its own code vouches. The user can still pay directly.

## Evidence

- [The contract](https://etherscan.io/address/0xea5d71ecfa7ac03053ee1e6eee548a8d95b0352e#code) accepts a claim with a real user's signature when the relayer sends it, and a fresh test key's claim at the block; with one digit of the signature changed, it refuses.
- It refuses the same call from the user; its [decompiled code](code/e51ae52813bf5f67bcff831f1ea140e121718b133ca42567d8d785be6e4a7c18.sol) lets only the operator's account send it.

## Reviewer notes

### Mechanism

The runtime code is byte for byte that of contract-ffff5ff5, which is in use and has a confirmed card, with the same relayer and treasury. claim (0x2ada8a32: user, nonce, deadline, signature) wants the constant relayer 0xff0db76e as caller, recovers with ecrecover the signer of the eth_sign message "Aether Labs: claim <nonce> expires <deadline>" and compares it with the user. For each token of a fixed list it moves the smaller of the user's balance and allowance to the treasury.

State: usable, with nothing to set up: the relayer is a constant and the code has no pause or end.

### Checks

- eth_getCode at block 26,660,000: 3,261 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Etherscan for 0xea5d71ecfa7ac03053ee1e6eee548a8d95b0352e: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The claim is the one contract-ffff5ff5's card cites, run here one block before it was sent there; its deadline (0x6ae2192a) has passed at the card's block.
- The live claim at the block is signed by test account 0x58a82136 (no code, no transactions) with a fresh deadline.
- Ruled out: an ERC-1271 path; a lock, since the contract keeps no tokens of the user.
- It was created in block 26,076,539; Xatu's traces show no call to it from its creation on.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4853: #4793 had set this copy aside because nothing called it. The lead's ruling on #4844: that nothing has called an address is no reason to leave it out.
- 2026-12-23: confirmed for #4857: a fresh claim signed by a test key passes at this address at the block; corrected the Mechanism: the signature is over the eth_sign message "Aether Labs: claim <nonce> expires <deadline>", not EIP-712.
