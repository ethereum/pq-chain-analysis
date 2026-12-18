---
id: contract-4a492903-entry-by-own-signature-only
format: 2
title: "This exchange ETH payments stay limited to 2,300 gas"
status: candidate
severity: INFORMATIONAL
justification: "A vouch can authorize a signature, but it cannot raise the 2,300-gas limit on an ETH payment."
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
unfixed: no-signature
action: "Withdraw ETH before the account takes code that needs more than 2,300 gas to receive it."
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
  for: [action, what, justification, notes]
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
- id: amended-recovery
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: A prior vouch covers one signature in the same transaction or frame. Recovery costs 3,000 gas warm or 5,900 cold.
  for: [what, justification, action, notes]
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
- who: "vs77bb:bc-53198ddd-8cec-5ad0-bcf7-ec27416bd4bb, grok-4.7"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The published payout forwards 2,300 gas, and a vouch cannot increase it."
  claims: "aee8ffbd5cb22b4e2ca6e63d1cd16a41a2ca57e62f1bb1a7fb6d9b7f101844d5"
related: []
---

## What happens

The published bytecode has no on-chain order. A signature can be vouched for in the same transaction, but the ETH payment still forwards only 2,300 gas. A vouch cannot add gas to it.

## Evidence

- The [bytecode](https://etherscan.io/address/0x4a4929036fdad5bfb88cb8556ae79d13229c0c74#code) has trade, cancelOrder and availableVolume, which call ecrecover, and no order() or ERC-1271 function.
- Its only ETH balance at the block, 0.01 ETH, is the [owner's](https://etherscan.io/address/0xd6dca6014e7234469d383638aefced3ba383a2d2) own deposit.

## Reviewer notes

### Mechanism

The published bytecode has no on-chain order. ETH is sent to the caller with the 2,300-gas stipend of transfer. Warm recovery costs 3,000 gas and cold recovery 5,900. Neither changes this payment.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- A vouch must come from the signer’s own code before recovery in the same transaction or frame. Warming changes recovery from 5,900 to 3,000 gas; neither changes the ETH payment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: Rechecked the payout against the amended EIP-8151.
