---
id: bitlinkexchange-0000000c-rotate-signer-before-migrating
format: 2
title: 'BitlinkExchange: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No USDC address is set. If the owner sets it, a signer with real code breaks signed swaps.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000000c60160147e18fb8a7e8c11b5db6144823'
  name: BitlinkExchange
  code: verified
  code_url: https://etherscan.io/address/0x0000000c60160147e18fb8a7e8c11b5db6144823#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0000337fc3dbc479b02907f97c1638de5c9cd537'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0000000c60160147e18fb8a7e8c11b5db6144823'
  file: project/contracts/Exchange.sol
  line: 106
  has: hash.toEthSignedMessageHash().recover(v, r, s) == owner(),
  says: swapAndSell recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0000000c60160147e18fb8a7e8c11b5db6144823'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0000000c60160147e18fb8a7e8c11b5db6144823'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x0000000c60160147e18fb8a7e8c11b5db6144823'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x0000000c60160147e18fb8a7e8c11b5db6144823'
  fn: owner()(address)
  is: '0x0000337fc3dbc479b02907f97c1638de5c9cd537'
  says: Its owner is 0x0000337fc3dbc479b02907f97c1638de5c9cd537 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x0000337fc3dbc479b02907f97c1638de5c9cd537'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-state
  call: '0x0000000c60160147e18fb8a7e8c11b5db6144823'
  fn: 'usdc()(address)'
  is: '0x0000000000000000000000000000000000000000'
  says: 'At the block usdc() is the zero address'
  for:
  - what
  - evidence-2
  - notes
- id: guard-condition
  call: '0x0000000c60160147e18fb8a7e8c11b5db6144823'
  data: '0xa3ce56b2000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'USDC not set'
  says: 'swapAndSell, the signed entry, reverts with USDC not set at the block'
  for:
  - what
  - justification
  - notes
- id: setter-sel
  selector: '0x0000000c60160147e18fb8a7e8c11b5db6144823'
  fn: 'setUSDC(address)'
  says: 'The contract has setUSDC'
  for:
  - what
  - evidence-2
  - notes
- id: setter-owner
  call: '0x0000000c60160147e18fb8a7e8c11b5db6144823'
  data: '0xb3e089a2000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  from: '0x0000337fc3dbc479b02907f97c1638de5c9cd537'
  is: '0x'
  says: 'The owner can set the USDC address'
  for:
  - what
  - evidence-2
  - notes
- id: setter-other
  call: '0x0000000c60160147e18fb8a7e8c11b5db6144823'
  data: '0xb3e089a2000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: 'Anyone else is refused'
  for:
  - evidence-2
  - notes
- id: owner
  call: '0x0000000c60160147e18fb8a7e8c11b5db6144823'
  fn: 'owner()(address)'
  is: '0x0000337fc3dbc479b02907f97c1638de5c9cd537'
  says: 'The owner is an account without code that can set it'
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: swapAndSell compares an ECDSA recovery with owner() (Exchange.sol:106) and has no 1271 selector; owner 0x\u2026d537 has no code and nonce 160; Ownable2Step lets the owner be replaced."
  claims: "34c4c08f70a7fccd66d6270280eef3f8d7a7bfb94ea3ca70287a64f0b80d7fe0"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: usdc() is zero and a swapAndSell call with a far deadline reverts with USDC not set; setUSDC exists, succeeds from the owner and refuses others; the owner is an account without code. Every claim is backed."
  claims: "fb05e5b76a86fa47c2c83b30f44387e6a4ae72dac678fabdefba3c08d820ce39"
related: []
---

## What happens

BitlinkExchange checks the signer's ECDSA signature for swaps, but no USDC address is set, so every swap reverts first. The owner can set it; then a signer that takes real code breaks signed swaps. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [swapAndSell](https://etherscan.io/address/0x0000000c60160147e18fb8a7e8c11b5db6144823#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and setUSDC](https://etherscan.io/address/0x0000000c60160147e18fb8a7e8c11b5db6144823#code) change the signer and set the USDC address, which is unset; only the owner can call them.
- The signer at the block is [0x0000…d537](https://etherscan.io/address/0x0000337fc3dbc479b02907f97c1638de5c9cd537), an account without code.

## Reviewer notes

### Mechanism

swapAndSell (project/contracts/Exchange.sol, line 77) recovers a signer on line 106 and tests it on line 106 against its owner (owner() returns 0x0000337fc3dbc479b02907f97c1638de5c9cd537). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: usdc() is the zero address, so swapAndSell, the signed entry, reverts with 'USDC not set' before any signature is checked (shown by a call with a far deadline). The owner, an account without code that has sent transactions, can set it with setUSDC, which refuses other callers; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
