---
id: marketmakerproxy-7beb21d9-rotate-signer-before-migrating
format: 2
title: Market maker wallet refuses orders if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Orders fail once the stored signer's account takes real code; the operator can set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7beb21d93de3c4fcd03e7a5e9b9b2e1106064872'
  name: MarketMakerProxy
  code: verified
  code_url: https://etherscan.io/address/0x7beb21d93de3c4fcd03e7a5e9b9b2e1106064872#code
  copies: 5
  family: 8d7b643df5716f8d90a14ef59bb8774e
  upgradeable: 'no'
  admin: '0xc9f6301b7113bb9dfcb9d1747f1f54ee12cb8e59'
value:
  usd: 6
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x7beb21d93de3c4fcd03e7a5e9b9b2e1106064872'
  file: /Users/kaichen/workspace/Tokenlon/tokenlon-contracts/contract-mmproxy/contracts/MarketMakerProxy.sol
  line: 96
  has: SIGNER == ecrecoverAddress(orderHash, signature),
  says: isValidSignature requires the recovered address to equal the stored SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x7beb21d93de3c4fcd03e7a5e9b9b2e1106064872'
  file: /Users/kaichen/workspace/Tokenlon/tokenlon-contracts/contract-mmproxy/contracts/MarketMakerProxy.sol
  lines:
  - 102
  - 115
  has: return ecrecover(
  says: the address is recovered with the ecrecover precompile, with no other scheme
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0x7beb21d93de3c4fcd03e7a5e9b9b2e1106064872'
  file: /Users/kaichen/workspace/Tokenlon/tokenlon-contracts/contract-mmproxy/contracts/MarketMakerProxy.sol
  lines:
  - 41
  - 43
  has: function setSigner(address _signer) public onlyOperator {
  says: the operator can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x7beb21d93de3c4fcd03e7a5e9b9b2e1106064872'
  slot: '0x3'
  is: '0x0000000000000000000000002d83602fc8faa499c1983b3b366927a8d990297d'
  says: a signer key is set at the block
  for:
  - what
- id: signer-code
  code: '0x2d83602fc8faa499c1983b3b366927a8d990297d'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: operator
  call: '0x7beb21d93de3c4fcd03e7a5e9b9b2e1106064872'
  fn: operator()(address)
  args: []
  is: '0xe88cae87eb5e60b8c834075c78944ea4b9fa92b6'
  says: the operator that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: operator-nonce
  nonce: '0xe88cae87eb5e60b8c834075c78944ea4b9fa92b6'
  min: 141
  says: the operator's key has sent transactions, so it is live
  for:
  - action
  - justification
  - what
- id: withdraw
  source: '0x7beb21d93de3c4fcd03e7a5e9b9b2e1106064872'
  file: /Users/kaichen/workspace/Tokenlon/tokenlon-contracts/contract-mmproxy/contracts/MarketMakerProxy.sol
  lines:
  - 73
  - 84
  has: function withdraw(address token, address payable to, uint256 amount) public onlyWithdrawer {
  says: the wallet's tokens leave only to the withdrawer's whitelisted addresses, without a signature
  for:
  - whose
- id: withdrawer
  call: '0x7beb21d93de3c4fcd03e7a5e9b9b2e1106064872'
  fn: withdrawer()(address)
  args: []
  is: '0xe88cae87eb5e60b8c834075c78944ea4b9fa92b6'
  says: the withdrawer is the operator's own address
  for:
  - whose
- id: rotated
  storage: '0x7beb21d93de3c4fcd03e7a5e9b9b2e1106064872'
  slot: '0x3'
  at: 11951224
  is: '0x0000000000000000000000005e80bdc7cd349fc78f2f71a638e8daef748652db'
  says: the signer was a different key in 2021, so it has been replaced before
  for:
  - notes
- id: weth-now
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7beb21d93de3c4fcd03e7a5e9b9b2e1106064872'
  is: '3480500000000000'
  says: the wallet's WETH balance at the block
  for:
  - what
- id: weth-90d
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7beb21d93de3c4fcd03e7a5e9b9b2e1106064872'
  at: 25790999
  is: '3480500000000000'
  says: the same WETH balance 648,000 blocks (about 90 days) before the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7beb21d9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what: the card should state the dormancy: no order recovery in the study''s data since block
    11,951,460 (February 2021) and no call in the 90 days to the block, while the live operator could restart it
    (the card was edited after this answer)'
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Tokenlon market-maker wallet (MarketMakerProxy): orders pass only if their signature recovers
    the single stored signer; the operator (141 txs) replaces it with setSigner, and withdrawals need no signature.
    PQ-17, INFORMATIONAL (re-rated from LOW); operator''s funds. Refuter''s objection resolved: the card now says
    the wallet is idle (WETH balance unchanged over the 90 days to the block, two balance checks) and that its live
    operator could restart it.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (MarketMakerProxy.sol:94-115) needs ecrecover to equal SIGNER (slot 3, no code); setSigner (41-43) is onlyOperator; the operator is live with nonce 141"
  claims: "486ff3bb3da9cb69c6c32965a7be76ff4769f50b3cf1b5b76d50abcd89a34be4"
related: []
---

## What happens

This wallet approves an order only if its signature recovers the stored signer key. If that key's account takes real code, orders fail until the operator sets a new key; EIP-7702 delegation still works. It is idle (WETH balance unchanged for 90 days to the block); its live operator could restart it.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x7beb21d93de3c4fcd03e7a5e9b9b2e1106064872#code) requires the address recovered with ECDSA to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x7beb21d93de3c4fcd03e7a5e9b9b2e1106064872#code) lets the operator replace the signer key.

## Reviewer notes

### Mechanism

isValidSignature (lines 94-100) decodes v, r, s, user and feeFactor from the signature, recovers an address with ecrecover over a personal-sign hash of the order hash, user and feeFactor (lines 102-115), and requires it to equal SIGNER (storage slot 3, 0x2d83602fc8faa499c1983b3b366927a8d990297d at the block, an account with no code and nonce 0). setSigner (lines 41-43) is onlyOperator; operator is 0xe88cae87eb5e60b8c834075c78944ea4b9fa92b6 (nonce 141, no code), and the owner 0xc9f6301b7113bb9dfcb9d1747f1f54ee12cb8e59 can replace the operator (setOperator). The signer has been rotated before: slot 3 held 0x5e80bdc7cd349fc78f2f71a638e8daef748652db at block 11,951,224. Funds leave by withdraw/withdrawETH (lines 73-92), callable only by the withdrawer (the operator's address) to whitelisted addresses, with no signature, so nothing is locked if signing stops.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: isValidSignature only compares the ecrecover result with SIGNER (lines 94-115).
- Ruled out: an unset or contract signer: slot 3 holds 0x2d83602fc8faa499c1983b3b366927a8d990297d, an account with no code at the block.
- Ruled out: a closed path: the signer is set and the operator, which can replace it, has sent 141 transactions; the contract itself had no calls in the 90 days to the block, so it is dormant but not closed.
- Ruled out: a rated issue: no fixed gas amount (Solidity ecrecover forwards all gas) and no signature another party holds is rechecked later; no replays are listed for this code.
- Ruled out: locked funds: withdraw and withdrawETH need no signature (lines 73-92), so a refused signer stops orders only.
- Ruled out: the four other addresses running this code are not judged here; each has its own signer and operator state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
