---
id: contract-d4321a6f-signed-shortcut-lost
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
  address: '0xd4321a6f1eba99ac0e844cdff4c973e2969af1ff'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/51de51c7261424d6e3222a581e0827712d3a903116669b91894a050b936db3cf.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xa524ecb8ca2592ac3ed9a562fd467c02e09e003e'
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
  note: "tools/verify_card.py, another model, from --prepare: The relayer's claim passes one block before it was sent and fails with one digit changed; the user's call is refused, no ERC-1271 path exists, and a direct USDC transfer passes with code at the user."
  claims: "a6e2964bb71b6dc26efcfa5fb0f5770640bd17c2a97aa3cacce3437dcdebf277"
related: []
checks:
- id: moved
  tx: '0xfdd11ed3e8e62e599373e504a857dd100aaf249cd48bff57f3b8bb0fff06b1c6'
  to: '0xd4321a6f1eba99ac0e844cdff4c973e2969af1ff'
  ok: true
  says: the relayer sent a claim with a user's signature
  for:
  - what
  - evidence-1
  - notes
- id: real
  call: '0xd4321a6f1eba99ac0e844cdff4c973e2969af1ff'
  data: '0x2ada8a32000000000000000000000000c411c824ce0784605b231ddaaaaa578b5dc31e220000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000006ad6315b00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041ca976b4325592352bfd1214306ee0899401cb30b9bd6b72c88288757f56d6adf3c4a1e397e1c724cb6fe0d8353db8619523d7913c3877ee7ca6926791e460ae81b00000000000000000000000000000000000000000000000000000000000000'
  at: 26012361
  is: 0x
  from: '0xa524ecb8ca2592ac3ed9a562fd467c02e09e003e'
  says: the same call passes one block earlier
  for:
  - what
  - evidence-1
  - notes
- id: changed
  call: '0xd4321a6f1eba99ac0e844cdff4c973e2969af1ff'
  data: '0x2ada8a32000000000000000000000000c411c824ce0784605b231ddaaaaa578b5dc31e220000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000006ad6315b00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041ca976b4025592352bfd1214306ee0899401cb30b9bd6b72c88288757f56d6adf3c4a1e397e1c724cb6fe0d8353db8619523d7913c3877ee7ca6926791e460ae81b00000000000000000000000000000000000000000000000000000000000000'
  at: 26012361
  reverts_with: bad sig
  from: '0xa524ecb8ca2592ac3ed9a562fd467c02e09e003e'
  says: with one digit of the user's signature changed it is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: user-sends
  call: '0xd4321a6f1eba99ac0e844cdff4c973e2969af1ff'
  data: '0x2ada8a32000000000000000000000000c411c824ce0784605b231ddaaaaa578b5dc31e220000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000006ad6315b00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041ca976b4325592352bfd1214306ee0899401cb30b9bd6b72c88288757f56d6adf3c4a1e397e1c724cb6fe0d8353db8619523d7913c3877ee7ca6926791e460ae81b00000000000000000000000000000000000000000000000000000000000000'
  at: 26012361
  reverts_with: not relayer
  from: '0xc411c824ce0784605b231ddaaaaa578b5dc31e22'
  says: the same call is refused when the user sends it
  for:
  - what
  - evidence-2
  - notes
- id: relayer
  call: '0xd4321a6f1eba99ac0e844cdff4c973e2969af1ff'
  data: '0x8406c079'
  is: '0x000000000000000000000000a524ecb8ca2592ac3ed9a562fd467c02e09e003e'
  says: the account that may send it
  for:
  - what
  - evidence-2
  - notes
- id: treasury
  call: '0xd4321a6f1eba99ac0e844cdff4c973e2969af1ff'
  data: '0x61d027b3'
  is: '0x000000000000000000000000021c99689f18fb4734d5bba4edda16e0ff766bf4'
  says: the address that receives the tokens
  for:
  - what
  - notes
- id: direct
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: 'transfer(address,uint256)(bool)'
  args:
  - '0x021c99689f18fb4734d5bba4edda16e0ff766bf4'
  - '2000000'
  at: 26012361
  from: '0xc411c824ce0784605b231ddaaaaa578b5dc31e22'
  override:
    '0xc411c824ce0784605b231ddaaaaa578b5dc31e22':
      code: '0x60006000f3'
  is: true
  says: the user can pay the treasury directly with its USDC when its account has code
  for:
  - what
  - justification
  - action
- id: no-1271
  bytecode: '0xd4321a6f1eba99ac0e844cdff4c973e2969af1ff'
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

This contract moves the tokens a user approved to a treasury, on the user's signature. Only one relayer account can send the call. If the user's account takes real code, the signature is refused unless its own code vouches. The user keeps its tokens and can pay by a direct transfer.

## Evidence

- A [signed call](https://etherscan.io/tx/0xfdd11ed3e8e62e599373e504a857dd100aaf249cd48bff57f3b8bb0fff06b1c6) passed when the operator sent it; with one digit of the user's signature changed, it is refused.
- The [contract](https://etherscan.io/address/0xd4321a6f1eba99ac0e844cdff4c973e2969af1ff#code) refuses the same call from the user; its [decompiled code](code/51de51c7261424d6e3222a581e0827712d3a903116669b91894a050b936db3cf.sol) lets only the operator's account send it.

## Reviewer notes

### Mechanism

claim (0x2ada8a32: user, nonce, deadline, signature) wants the constant relayer 0xa524ecb8ca2592ac3ed9a562fd467c02e09e003e as caller ("not relayer"), recovers an EIP-712 signature with ecrecover and compares it with the user ("bad sig"). For each token of a fixed list it then moves the smaller of the user's balance and allowance to the treasury.

### Checks

- eth_getCode at block 26,680,000: 2,993 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,680,000: 0xa524ecb8ca2592ac3ed9a562fd467c02e09e003e
- Sourcify and Routescan for 0xd4321a6f1eba99ac0e844cdff4c973e2969af1ff: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- The owner can change the treasury and the token list, not the relayer.
- The direct way to the same end is the user's own token transfer.
- Ruled out: an ERC-1271 path; a lock, since the contract keeps no tokens of the user.
- Its whole history (Xatu canonical_execution_transaction, to block 26,692,031) has the claim function called only from the relayer 0xa524ecb8ca2592ac3ed9a562fd467c02e09e003e.
- The user's direct USDC transfer to the treasury passes with code set at the user (check direct).
- The signed path is live at the block: the relayer is a constant and the owner changes only the treasury and the token list.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: read for #4768, a second reading of the rows #4674 set aside: every signed function, its caller gate, and calls at the block. Filed on the lead's ruling of 2026-12-23 on #4768: a refused signature leaves the signer its tokens and a direct way to pay, so the card gives no unfixed reason.
- 2026-12-23: confirmed for #4791: the whole history has only the operator sending the signed call; the user's direct transfer passes with code at the user (check direct); no unfixed reason.
