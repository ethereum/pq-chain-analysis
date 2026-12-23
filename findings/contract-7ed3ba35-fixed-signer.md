---
id: contract-7ed3ba35-fixed-signer
format: 2
title: Payers cannot pay an order here once the fixed quote key has real code
status: confirmed
severity: INFORMATIONAL
justification: Each payment needs a quote by one fixed key; with real code there, a payer cannot vouch for it or replace it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x7ed3ba35dd2163074a0ee253de6c8d2af53fe22b'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/56ee6e2e110cf71bdc0f1b023afed6994a5fe0167c33dc2c22a11bb57a2127a2.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xd6a8704e1852431a8252d191ece35fef1d9f5995'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Before the quote key's account takes real code, deploy a payment contract with a new key and stop using this one.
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
  note: "tools/verify_card.py, another model, from --prepare: The quote key's real payment passes one block before it was sent and fails with one digit changed; the signer is constant, the contract is not paused, and no function replaces it."
  claims: "7a13d234c5a0de66b7101fa237ad6bb150fb79fab78e42c163cc4fd1b933325e"
related: []
unfixed: third-party
checks:
- id: signer
  bytecode: '0x7ed3ba35dd2163074a0ee253de6c8d2af53fe22b'
  has: 0dff672262c6360bcefbe17a7f889cee279763de
  says: the quote signer is a constant in the code
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: other-key
  call: '0x7ed3ba35dd2163074a0ee253de6c8d2af53fe22b'
  data: '0x37c5815301010101010101010101010101010101010101010101010101010101010101010000000000000000000000001111111111111111111111111111111111111122000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000006389e6b14ea0684efacc262eb50f88ca1f988eaf0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b25a97f00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041da415d48b9024e56e3a5fd896a61d7eeee9735b68a6a95e477a4c6348541082c33f816efe307b7391a015833e4f42e2b9a09e14f9a053f5ca850714d53156a421b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  from: '0x1111111111111111111111111111111111111122'
  says: a payer's order whose quote another key signed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: other-sender
  call: '0x7ed3ba35dd2163074a0ee253de6c8d2af53fe22b'
  data: '0x37c5815301010101010101010101010101010101010101010101010101010101010101010000000000000000000000001111111111111111111111111111111111111122000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000006389e6b14ea0684efacc262eb50f88ca1f988eaf0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b25a97f00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041da415d48b9024e56e3a5fd896a61d7eeee9735b68a6a95e477a4c6348541082c33f816efe307b7391a015833e4f42e2b9a09e14f9a053f5ca850714d53156a421b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf8618030'
  from: '0x4444444444444444444444444444444444444444'
  says: the direct path takes the order only from the payer named in it
  for:
  - what
  - notes
- id: paid
  tx: '0xc62d91da584def027cd47d6cc3861fc6330e1b678f242d5da8ed16090f0e4d1a'
  to: '0x7ed3ba35dd2163074a0ee253de6c8d2af53fe22b'
  ok: true
  says: an order was paid with a quote of that key
  for:
  - what
  - evidence-3
  - notes
- id: open
  call: '0x7ed3ba35dd2163074a0ee253de6c8d2af53fe22b'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
  - notes
- id: no-setter
  selector: '0x7ed3ba35dd2163074a0ee253de6c8d2af53fe22b'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner function
  for:
  - justification
  - action
  - notes
- id: no-1271
  bytecode: '0x7ed3ba35dd2163074a0ee253de6c8d2af53fe22b'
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
  call: '0x7ed3ba35dd2163074a0ee253de6c8d2af53fe22b'
  data: '0x84e9523917640f3fc2775414185b0b9b26a25c7c7d67e47af1833afb7588aca4340cb786000000000000000000000000778d52a71cb958c44c07f6b15cd06dc54170c294000000000000000000000000e7c3d8c9a439fede00d2600032d5db0be71c3c290000000000000000000000006389e6b14ea0684efacc262eb50f88ca1f988eaf0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000006b1b67d5000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000041f978f590e5b5946c0759b21382514620b79e209f3916cb7a0db1914a5cab2b59367116241258d2f94074924a853646893b03a70ef5e2eeaece6e88287024c9891b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417ef9db7ae15b5b46589d9a804c3007ad20ef484d41ec339cdced7e4b62b19a8a07865d96ea1fb7fd0ebba6a8056115e4b2a3ad9a801bd947563677c8ccb32c661c00000000000000000000000000000000000000000000000000000000000000'
  at: 26603854
  from: '0x0dff672262c6360bcefbe17a7f889cee279763de'
  is: 0x
  says: the quote key's real payment passes in the block before it was sent
  for:
  - what
  - evidence-1
  - notes
- id: changed
  call: '0x7ed3ba35dd2163074a0ee253de6c8d2af53fe22b'
  data: '0x84e9523917640f3fc2775414185b0b9b26a25c7c7d67e47af1833afb7588aca4340cb786000000000000000000000000778d52a71cb958c44c07f6b15cd06dc54170c294000000000000000000000000e7c3d8c9a439fede00d2600032d5db0be71c3c290000000000000000000000006389e6b14ea0684efacc262eb50f88ca1f988eaf0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000006b1b67d5000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000041f978f590e5b5946c0059b21382514620b79e209f3916cb7a0db1914a5cab2b59367116241258d2f94074924a853646893b03a70ef5e2eeaece6e88287024c9891b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417ef9db7ae15b5b46589d9a804c3007ad20ef484d41ec339cdced7e4b62b19a8a07865d96ea1fb7fd0ebba6a8056115e4b2a3ad9a801bd947563677c8ccb32c661c00000000000000000000000000000000000000000000000000000000000000'
  at: 26603854
  from: '0x0dff672262c6360bcefbe17a7f889cee279763de'
  reverts_with: '0xf645eedf'
  says: the same payment with one digit of the quote signature changed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
---

## What happens

This contract takes a payer's tokens for an order and sends them to a treasury, only with a quote signed by one key fixed in the code. If that key's account takes real code, every order is refused. A payer that sends its own order cannot make the key vouch, and nothing replaces it. The path is open.

## Evidence

- The [direct payment](https://etherscan.io/address/0x7ed3ba35dd2163074a0ee253de6c8d2af53fe22b#code) refuses a payer's order whose quote another key signed; run as a call at the block.
- The [decompiled code](code/56ee6e2e110cf71bdc0f1b023afed6994a5fe0167c33dc2c22a11bb57a2127a2.sol) compares the signer with one constant address and has no function that sets another.
- [An order](https://etherscan.io/tx/0xc62d91da584def027cd47d6cc3861fc6330e1b678f242d5da8ed16090f0e4d1a) was paid with a quote of that key.

## Reviewer notes

### Mechanism

Two functions pay an order. In 0x37c58153 the caller must be the payer named in the quote, and the contract pulls its tokens with transferFrom. In 0x84e95239 anyone sends the quote with the payer's token authorisation (receiveWithAuthorization). Both hash the order, the payer, the token, the treasury, the amount and a deadline, recover the quote's signer with ecrecover and compare it with the constant 0x0dff672262c6360bcefbe17a7f889cee279763de. The owner can only pause and unpause.

### Checks

- eth_getCode at block 26,660,000: 5,948 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0xd6a8704e1852431a8252d191ece35fef1d9f5995
- Sourcify and Routescan for 0x7ed3ba35dd2163074a0ee253de6c8d2af53fe22b: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- With a test key put in the constant's place, the direct payment gets past the signature and stops at the token's allowance.
- The two orders so far went through the second function and were sent by the quote key itself, which can vouch for itself there; the direct path is the payer's own.
- The contract holds nothing: tokens pass through.
- The quote key's real payment passes one block before it was sent (check real); with one digit of the quote signature changed it is refused with ECDSAInvalidSignature (check changed).
- Ruled out: an ERC-1271 path, a setter for the signer, an upgrade.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read for #4709: the decompiled code, every branch of the signed functions, and calls at the block. Filed: a payer sends the quote and loses the service.
