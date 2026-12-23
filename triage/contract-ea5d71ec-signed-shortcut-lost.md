---
id: contract-ea5d71ec-signed-shortcut-lost
format: 2
title: 'Operator could not collect a signed payment once the payer has real code'
status: candidate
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
reviews: []
related:
- contract-ffff5ff5-signed-shortcut-lost
---

## What happens

This contract can move the tokens a user approved to a fixed treasury, on the user's signature. Only one relayer account can send the call. If the user's account takes real code, the signature is refused unless its own code vouches. The user can still pay directly. Nobody has used this copy yet.

## Evidence

- [The contract](https://etherscan.io/address/0xea5d71ecfa7ac03053ee1e6eee548a8d95b0352e#code) accepts a claim with a real user's signature when the relayer sends it; with one digit of the signature changed, it refuses.
- It refuses the same call from the user; its [decompiled code](code/e51ae52813bf5f67bcff831f1ea140e121718b133ca42567d8d785be6e4a7c18.sol) lets only the operator's account send it.

## Reviewer notes

### Mechanism

The runtime code is byte for byte that of contract-ffff5ff5, which is in use and has a confirmed card, with the same relayer and treasury. claim (0x2ada8a32: user, nonce, deadline, signature) wants the constant relayer 0xff0db76e as caller, recovers an EIP-712 signature with ecrecover and compares it with the user. For each token of a fixed list it moves the smaller of the user's balance and allowance to the treasury.

State: usable, with nothing to set up: the relayer is a constant and the code has no pause or end. It was created in block 26,076,539, and nothing has called it since.

### Checks

- eth_getCode at block 26,660,000: 3,261 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Etherscan for 0xea5d71ecfa7ac03053ee1e6eee548a8d95b0352e: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The claim is the one contract-ffff5ff5's card cites, run here one block before it was sent there.
- Ruled out: an ERC-1271 path; a lock, since the contract keeps no tokens of the user.
- Calls were looked for in Xatu's traces, from its creation on: none.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4853: #4793 had set this copy aside because nothing called it. The lead's ruling on #4844: that nothing has called an address is no reason to leave it out.
