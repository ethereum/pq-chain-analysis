---
id: contract-148eafdc-fixed-signer
format: 2
title: Signed ACP payments stop if the fixed authorizer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, payers lose the payment and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x148eafdc990c86a7b5deabb6aea07c10cb4dbfe7'
  code: decompiled
  code_url: code/0x3e49ff968bdd08b2d4ad83332bc6fc56b304034fe9d3d73b94889abd39173015.sol
  copies: 2
  family: '00857a5b8fcff9aa8a54de3253289849'
  upgradeable: 'no'
  admin: '0xc3111c43726dfe5bdb4c6a71220ff4c6cb69e61b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Deploy a payment contract with a replaceable signer before the authorizer 0x68b3...7f48 moves its account
  to real code.
evidence_level: bytecode
checks:
- id: signer
  bytecode: '0x148eafdc990c86a7b5deabb6aea07c10cb4dbfe7'
  has: 7f00000000000000000000000068b3eaed7305ab80140a9b5ebc06a028acb87f486001600160a01b0316
  says: the recovered address is masked and compared with a constant
  for:
  - evidence-1
  - justification
  - what
- id: authorizer
  call: '0x148eafdc990c86a7b5deabb6aea07c10cb4dbfe7'
  fn: authorizer()(address)
  is: '0x68b3eaed7305ab80140a9b5ebc06a028acb87f48'
  says: the authorizer is 0x68b3...7f48
  for:
  - action
  - justification
- id: authcode
  code: '0x68b3eaed7305ab80140a9b5ebc06a028acb87f48'
  is: empty
  says: the authorizer has no code today
  for:
  - action
  - what
- id: pay
  bytecode: '0x148eafdc990c86a7b5deabb6aea07c10cb4dbfe7'
  has: 63c5fc4dd1
  says: the pay function exists
  for:
  - what
- id: token
  call: '0x148eafdc990c86a7b5deabb6aea07c10cb4dbfe7'
  data: '0xfc0c546a'
  is: '0x000000000000000000000000104e363ac6521e55a24ae724855362acec3febe6'
  says: the payment token is 0x104e363a...
  for:
  - what
- id: treasury
  call: '0x148eafdc990c86a7b5deabb6aea07c10cb4dbfe7'
  data: '0x61d027b3'
  is: '0x000000000000000000000000ae2959c6f14e6fd977e264c796dad45f92de1e1a'
  says: payments go to the treasury 0xae2959c6...
  for:
  - what
- id: paused
  call: '0x148eafdc990c86a7b5deabb6aea07c10cb4dbfe7'
  data: '0x5c975abb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: not paused
  for:
  - what
- id: owner
  call: '0x148eafdc990c86a7b5deabb6aea07c10cb4dbfe7'
  data: '0x8da5cb5b'
  is: '0x000000000000000000000000c3111c43726dfe5bdb4c6a71220ff4c6cb69e61b'
  says: the owner is 0xc3111c43...
  for:
  - what
- id: bal
  call: '0x104e363ac6521e55a24ae724855362acec3febe6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x148eafdc990c86a7b5deabb6aea07c10cb4dbfe7'
  is: '0'
  says: the contract holds no ACP
  for:
  - what
- id: "who-sends"
  call: "0x148eafdc990c86a7b5deabb6aea07c10cb4dbfe7"
  data: "0xc5fc4dd122222222222222222222222222222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "0xf645eedf"
  says: "an account with no role gets as far as the signature check: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-148eafdc, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ACP payments contract: signed payments need the constant authorizer 0x68b3...7f48
    (precompile recovery, no ERC-1271, no setter, no direct path for it); payments are open; it holds no ACP: a
    migration notice. Re-rated MEDIUM to INFORMATIONAL, PQ-17 (candidate). Refuter agreed.'
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pay requires ecrecover == constant authorizer (bytecode), no setter, paused() false at block; authorizer has no code, holds no ACP; payers lose, unfixed third-party"
  claims: "6f8aaa00d25ea5ef21c30cf6b9cf4f12243053f746c785906abc9cc02b9d12d8"
related: []
---

## What happens

Pay moves ACP from the payer to the treasury only with an order signed by a constant authorizer. If that account takes real code, signed payments revert. Payers cannot make it vouch; an EIP-7702 delegation keeps working. Payments are not paused at the block. The contract holds nothing.

## Evidence

- [Bytecode](https://etherscan.io/address/0x148eafdc990c86a7b5deabb6aea07c10cb4dbfe7#code) compares the recovered address with the constant 0x68b3...7f48.

## Reviewer notes

### Mechanism

Selector 0xc5fc4dd1 (pay: order id, amount, a third word, signature) is nonReentrant and requires paused() false, recovers the signer with ecrecover (STATICCALL to precompile 1 with all gas), compares it with the PUSH32 constant 0x68b3eaed7305ab80140a9b5ebc06a028acb87f48 (also returned by authorizer()), marks the order used, then transferFrom(msg.sender, treasury 0xae2959c6..., amount) on token 0x104e363a... (ACP) and checks the treasury balance grew by amount. The owner (0xc3111c43..., an EOA) can pause and transfer ownership but has no setter for the authorizer. Amended text: payers need the key's signature and lose the payment when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the only comparison is with the constant after ecrecover.
- Ruled out: a lock: the contract holds nothing; payments go straight from payer to treasury in one call.
- Ruled out: a rotation path: no function writes the authorizer; it is a code constant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
