---
id: contract-4a492903-entry-by-own-signature-only
format: 2
title: Exchange makers whose accounts take real code can no longer place orders
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a maker who moves its own account to real code; orders exist only as ECDSA signatures.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a4929036fdad5bfb88cb8556ae79d13229c0c74'
  code: bytecode
  code_url: https://etherscan.io/address/0x4a4929036fdad5bfb88cb8556ae79d13229c0c74#code
  copies: 2
  family: 302e4a909fbb34a6c7d03e581e42302d
  upgradeable: 'no'
  admin: '0xd6dca6014e7234469d383638aefced3ba383a2d2'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell makers to withdraw their ETH and stop signing orders before moving their accounts to real code.
evidence_level: bytecode
checks:
- id: trade-fn
  selector: '0x4a4929036fdad5bfb88cb8556ae79d13229c0c74'
  fn: trade(address,uint256,address,uint256,uint256,uint256,address,uint8,bytes32,bytes32,uint256)
  says: the code has the trade function that fills a signed order
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-order
  selector: '0x4a4929036fdad5bfb88cb8556ae79d13229c0c74'
  fn: order(address,uint256,address,uint256,uint256,uint256)
  absent: true
  says: no function places an order on chain
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x4a4929036fdad5bfb88cb8556ae79d13229c0c74'
  has: 8661646e5a03f1
  says: the code calls the ecrecover precompile (address 1) with all gas but a constant
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4a4929036fdad5bfb88cb8556ae79d13229c0c74'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x4a4929036fdad5bfb88cb8556ae79d13229c0c74'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - justification
  - what
- id: withdraw-fn
  selector: '0x4a4929036fdad5bfb88cb8556ae79d13229c0c74'
  fn: withdraw(uint256)
  says: the code has a direct withdraw for ETH
  for:
  - action
  - what
- id: transfer-2300
  bytecode: '0x4a4929036fdad5bfb88cb8556ae79d13229c0c74'
  has: 3373ffffffffffffffffffffffffffffffffffffffff166108fc8290811502
  says: ETH is sent to the caller with the 2,300-gas stipend of transfer
  for:
  - action
  - what
- id: eth-held
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4a4929036fdad5bfb88cb8556ae79d13229c0c74'
  is: '10000000000000000'
  says: the contract holds 0.01 ETH
  for:
  - evidence-2
  - whose
- id: owner-balance
  call: '0x4a4929036fdad5bfb88cb8556ae79d13229c0c74'
  fn: tokens(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xd6dca6014e7234469d383638aefced3ba383a2d2'
  is: '10000000000000000'
  says: the owner's ETH balance in the exchange is the whole 0.01 ETH
  for:
  - evidence-2
  - whose
- id: owner
  call: '0x4a4929036fdad5bfb88cb8556ae79d13229c0c74'
  fn: owner()(address)
  is: '0xd6dCA6014E7234469D383638aeFced3Ba383a2d2'
  says: the owner is 0xd6dc…a2d2
  for:
  - evidence-2
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r46-4a492903, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Exchange (unverified): trade requires the maker''s own signature, no on-chain order path. Moved
    to entry-by-own-signature-only, PQ-21, INFORMATIONAL, funds-locked (2,300-gas withdraw). Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode trade requires recovery to the maker, no order() and no 1271; withdraw sends 2,300 gas"
  claims: "3ad42138c9a85954ad91dcacda89f5f607eae92fc4de865f2dd98b414d695c0d"
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer; the sender of an order calls the maker's wallet first, whose code vouches for the order signature."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the owner sends withdraw itself (no signature), so its code runs first and warms it for the 2,300-gas transfer"
  claims: "3ad42138c9a85954ad91dcacda89f5f607eae92fc4de865f2dd98b414d695c0d"
related: []
---

## What happens

This exchange fills an order only when its ECDSA signature recovers to the maker; no function places an order on chain. A maker whose account takes real code can no longer place orders; an EIP-7702 delegation keeps working. ETH is withdrawn by a 2,300-gas transfer, which the new code must accept.

## Evidence

- The [bytecode](https://etherscan.io/address/0x4a4929036fdad5bfb88cb8556ae79d13229c0c74#code) has trade, cancelOrder and availableVolume, which call ecrecover, and no order() or ERC-1271 function.
- Its only ETH balance at the block, 0.01 ETH, is the [owner's](https://etherscan.io/address/0xd6dca6014e7234469d383638aefced3ba383a2d2) own deposit.

## Reviewer notes

### Mechanism

Unverified code, read from a heimdall decompilation and the bytecode. trade (0x0a19b14a) hashes the order fields, calls the ecrecover precompile with all gas but a constant, and requires the recovered address to equal the user argument (the maker); the taker is msg.sender and signs nothing. availableVolume applies the same test; cancelOrder requires the recovered address to equal msg.sender. There is no order() function (0x0b927666 absent), so an order exists only as a maker's signature, and no ERC-1271 selector. withdraw (0x2e1a7d4d) pays msg.sender its ETH balance with a 2,300-gas transfer (CALLER ... PUSH2 0x08fc in the bytecode); withdrawToken calls the token with all gas. The owner may change fees, the fee account, feeModifiers and tradeTracker; none of these reaches the signature check. At the block feeMake and feeTake are 0, feeModifiers and tradeTracker are unset, and the contract's 0.01 ETH is entirely the owner's ETH balance in the exchange.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a direct path to place an order: order(address,uint256,address,uint256,uint256,uint256) is absent from the code, so the signed-shortcut pattern (direct call beside) does not fit; the maker named in the call must sign, so this is entry by own signature.
- Ruled out: an ERC-1271 path: selectors 0x1626ba7e and 0x20c13b0b are absent.
- Ruled out: a fixed gas amount: each ecrecover call passes GAS minus 0x646e, all remaining gas but a constant.
- Ruled out: an implementation used only behind proxies: the address is not a proxy target in the dossier and holds a deposit made to it directly (tokens(0x0, owner) equals its whole ETH balance).
- Ruled out: a pause or deprecation flag: the code has no such selector; trade stays open.
- Ruled out: another copy: the study counts 2 addresses with this code; the dossier names no other address, so the other copy is not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
