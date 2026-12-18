---
id: nativerfqpool-0d7ffb31-pool-quote-signer
format: 2
title: "Native RFQ pool would pay pooled vault tokens on ECDSA market-maker quotes"
status: confirmed
severity: LOW
justification: "Not active at the block: the vault allows it nothing and lists no signer; its owner can change both, one operator: LOW."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x0d7ffb31714e5a70bad0ed21376120f22ea7c2d9"
  name: "NativeRFQPool"
  project: native
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0d7ffb31714e5a70bad0ed21376120f22ea7c2d9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x974c46127593e0a30f8aeba15001f7ef5cf2e2f7"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Before listing a signer or an allowance, deploy a pool that verifies quotes with a post-quantum scheme."
evidence_level: source
checks:
- id: router
  source: "0x0d7ffb31714e5a70bad0ed21376120f22ea7c2d9"
  file: "src/NativeRFQPool.sol"
  line: 87
  has: "require(msg.sender == router, ErrorsLib.OnlyNativeRouter());"
  says: only the Native router calls the pool
  for: [notes]
- id: listed
  source: "0x0d7ffb31714e5a70bad0ed21376120f22ea7c2d9"
  file: "src/NativeRFQPool.sol"
  line: 213
  has: "require(rfqSigners[quote.signer], ErrorsLib.InvalidSigner());"
  says: the quote signer must be listed
  for: [what, evidence-1]
- id: recover
  source: "0x0d7ffb31714e5a70bad0ed21376120f22ea7c2d9"
  file: "src/NativeRFQPool.sol"
  line: 235
  has: "require(quote.signer == ECDSA.recover(digest, quote.signature), ErrorsLib.InvalidSignature());"
  says: the quote is recovered with ECDSA
  for: [what, evidence-1]
- id: callback
  source: "0x0d7ffb31714e5a70bad0ed21376120f22ea7c2d9"
  file: "src/NativeRFQPool.sol"
  line: 189
  has: "ICreditVault(treasury).swapCallback("
  says: a credit pool reports the trade to the vault
  for: [what, evidence-2]
- id: pay
  source: "0x0d7ffb31714e5a70bad0ed21376120f22ea7c2d9"
  file: "src/NativeRFQPool.sol"
  line: 208
  has: "IERC20(token).safeTransferFrom(treasury, receiver, value);"
  says: the pool pays the taker from the treasury, so the funds are the vault's users' pooled liquidity
  for: [what, evidence-2, whose]
- id: set-signer
  source: "0x0d7ffb31714e5a70bad0ed21376120f22ea7c2d9"
  file: "src/NativeRFQPool.sol"
  line: 168
  has: "function setSigner(address signer, bool isSigner) external onlyOwner {"
  says: the pool owner lists or delists signers, not the scheme
  for: [justification, action]
- id: vault-gate
  source: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  file: "src/CreditVault.sol"
  line: 107
  has: "require(creditPools[msg.sender], ErrorsLib.OnlyCreditPool());"
  says: the vault accepts the callback only from an enabled credit pool
  for: [what, justification]
- id: vault-enable
  source: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  file: "src/CreditVault.sol"
  line: 378
  has: "function setCreditPool(address pool, bool isActive) external onlyOwner {"
  says: only the vault's owner enables a pool
  for: [justification]
- id: vault-allow
  source: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  file: "src/CreditVault.sol"
  line: 391
  has: "function setAllowance(TokenAmountUint[] calldata tokens, address pool) external onlyOwner {"
  says: only the vault's owner sets the pool's allowances
  for: [justification]
- id: treasury
  call: "0x0d7ffb31714e5a70bad0ed21376120f22ea7c2d9"
  fn: treasury()(address)
  is: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  says: the treasury is the CreditVault
  for: [what, evidence-2]
- id: is-credit
  call: "0x0d7ffb31714e5a70bad0ed21376120f22ea7c2d9"
  fn: isCreditPool()(bool)
  is: true
  says: the pool is built as a credit pool
  for: [what]
- id: enabled
  call: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  fn: creditPools(address)(bool)
  args: ["0x0d7ffb31714e5a70bad0ed21376120f22ea7c2d9"]
  is: true
  says: the vault enables this pool at the block
  for: [what, evidence-2, justification]
- id: allow-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: allowance(address,address)(uint256)
  args: ["0xf6f8de2d588556863be334e76c37d4158d7bb3c5", "0x0d7ffb31714e5a70bad0ed21376120f22ea7c2d9"]
  is: 0
  says: the vault's WETH allowance to the pool
  for: [evidence-2, notes]
- id: allow-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: allowance(address,address)(uint256)
  args: ["0xf6f8de2d588556863be334e76c37d4158d7bb3c5", "0x0d7ffb31714e5a70bad0ed21376120f22ea7c2d9"]
  is: 0
  says: the vault's USDC allowance to the pool
  for: [evidence-2, notes]
- id: allow-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: allowance(address,address)(uint256)
  args: ["0xf6f8de2d588556863be334e76c37d4158d7bb3c5", "0x0d7ffb31714e5a70bad0ed21376120f22ea7c2d9"]
  is: 0
  says: the vault's USDT allowance to the pool
  for: [evidence-2, notes]
- id: project
  source: "0x0d7ffb31714e5a70bad0ed21376120f22ea7c2d9"
  file: "src/NativeRFQPool.sol"
  line: 67
  has: ') EIP712("Native RFQ Pool", "1") {'
  says: the verified source names its signing domain Native RFQ Pool
  for: [project]
- id: no-signer
  logs: "0x0d7ffb31714e5a70bad0ed21376120f22ea7c2d9"
  topic: "0xfcaa24b1276bfa7dbf77797c0a984b9df924acbeaabd48cd2f1b0eca379b78fa"
  from: 24842608
  count: 0
  says: no SignerUpdated event since deployment, so no quote signer is listed at the block
  for: [what, justification, notes]
- id: pool-owner
  call: "0x0d7ffb31714e5a70bad0ed21376120f22ea7c2d9"
  fn: owner()(address)
  is: "0x974c46127593e0a30f8aeba15001f7ef5cf2e2f7"
  says: the pool owner lists signers
  for: [justification, notes]
- id: vault-owner
  call: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  fn: owner()(address)
  is: "0x974c46127593e0a30f8aeba15001f7ef5cf2e2f7"
  says: the same account owns the vault and sets its allowances
  for: [justification, notes]
- id: lp-weth
  call: "0x5810aa3447038891b7d3fab12380bea5c3de8b97"
  fn: underlying()(address)
  is: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  says: the first listed market is WETH
  for: [what, notes]
- id: lp-usdt
  call: "0xb158e0086d0f3c832f664bcb4d47d894c0da080d"
  fn: underlying()(address)
  is: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  says: the second listed market is USDT
  for: [what, notes]
- id: lp-more
  call: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  fn: allLPTokens(uint256)(address)
  args: [2]
  reverts: true
  says: the vault lists only these two markets
  for: [what, notes]
- id: vault-tokens
  source: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  file: "src/CreditVault.sol"
  lines: [108, 111]
  has: "address(lpTokens[tokenIn]) != address(0) && address(lpTokens[tokenOut]) != address(0)"
  says: the vault's swapCallback accepts only its listed tokens
  for: [what, notes]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27a5c-783c-71be-b028-1f5e0e953bfd, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The vault enables the pool, but no SignerUpdated event exists (count 0) and it allows the pool zero of its two markets WETH and USDT, so the ECDSA quote path is not active; all checks re-ran ok."
  claims: "55130e95acdee455c0cb3c1f0c90cf87ea1bb2628c39b66e5d64da7a88d5ed0b"
related: [nativerfqpool-c419e673-rfq-signer]
---

## What happens

This Native RFQ pool is enabled on CreditVault 0xf6f8de2d, which allows it nothing of the two tokens it supports (WETH, USDT), and it has no listed quote signer. Its quote check is ECDSA. Once the owner lists a signer and sets an allowance, a forged signer could release the vault's tokens.

## Evidence

- The [pool's code](https://etherscan.io/address/0x0d7ffb31714e5a70bad0ed21376120f22ea7c2d9#code) requires a listed quote signer recovered with ECDSA, then pays the taker from its treasury.
- Its treasury is [CreditVault 0xf6f8de2d](https://etherscan.io/address/0xf6f8de2d588556863be334e76c37d4158d7bb3c5#readContract); creditPools for this pool reads true at the block.

## Reviewer notes

### Mechanism

The router calls tradeRFQT (router check line 87); _verifyPMMSignature requires a listed signer (line 213) and quote.signer == ECDSA.recover(digest, quote.signature) (line 235). As a credit pool it calls the vault's swapCallback (line 189), which requires creditPools[msg.sender] (CreditVault.sol line 107), then pays the taker with safeTransferFrom(treasury, receiver, value) (line 208). The pool's owner lists signers (line 168); the vault's owner enables pools and sets allowances (lines 378, 391). The router's own signer check must also pass. State at the block: not active at the block. No SignerUpdated event exists since deployment, so no quote signer is listed; the vault lists only WETH and USDT (CreditVault.sol lines 108-111) and allows this pool zero of both, so the payout's safeTransferFrom reverts. The pool's owner (0x974c4612) lists a signer with setSigner (line 168, onlyOwner) and the vault's owner (the same 0x974c4612) sets an allowance with setAllowance (line 391, onlyOwner). Neither contract is a proxy, so the scheme changes only with a new pool. Rated LOW.

### Checks

- eth_getCode at block 26,650,000: 9,478 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,650,000: 0x974c46127593e0a30f8aeba15001f7ef5cf2e2f7
- Sourcify/Blockscout/Routescan for 0x0d7ffb31714e5a70bad0ed21376120f22ea7c2d9: verified, name NativeRFQPool
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Allowances read at the block: WETH 0, USDC 0, USDT 0; other tokens were not read.
- No SignerUpdated event from block 24,842,608 (deployment) to 26,650,000: no quote signer is listed.
- The vault lists two markets, WETH (lpToken 0x5810aa34) and USDT (lpToken 0xb158e008), and allows the pool zero of both; the pool and the vault share owner 0x974c46127593e0a30f8aeba15001f7ef5cf2e2f7.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-17: judgment written for discover task #3338 by casparschwa's agent.
