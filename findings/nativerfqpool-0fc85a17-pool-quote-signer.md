---
id: nativerfqpool-0fc85a17-pool-quote-signer
format: 2
title: "Native RFQ pool would pay pooled vault tokens on ECDSA market-maker quotes"
status: confirmed
severity: LOW
justification: "Not active at the block: the vault does not enable this pool; its owner can with setCreditPool, one operator: LOW."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x0fc85a171bd0b53bf0bbace74f04b66170ae3eab"
  name: "NativeRFQPool"
  project: native
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0fc85a171bd0b53bf0bbace74f04b66170ae3eab#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a pool that verifies quotes with a post-quantum scheme, and enable only it on the vault."
evidence_level: source
checks:
- id: router
  source: "0x0fc85a171bd0b53bf0bbace74f04b66170ae3eab"
  file: "src/NativeRFQPool.sol"
  line: 277
  has: "require(msg.sender == router, ErrorsLib.OnlyNativeRouter());"
  says: only the Native router calls the pool
  for: [notes]
- id: listed
  source: "0x0fc85a171bd0b53bf0bbace74f04b66170ae3eab"
  file: "src/NativeRFQPool.sol"
  line: 252
  has: "require(rfqSigners[quote.signer], ErrorsLib.InvalidSigner());"
  says: the quote signer must be listed
  for: [what, evidence-1]
- id: recover
  source: "0x0fc85a171bd0b53bf0bbace74f04b66170ae3eab"
  file: "src/NativeRFQPool.sol"
  line: 273
  has: "require(quote.signer == ECDSA.recover(digest, quote.signature), ErrorsLib.InvalidSignature());"
  says: the quote is recovered with ECDSA
  for: [what, evidence-1]
- id: callback
  source: "0x0fc85a171bd0b53bf0bbace74f04b66170ae3eab"
  file: "src/NativeRFQPool.sol"
  line: 224
  has: "ICreditVault(treasury).swapCallback("
  says: a credit pool reports the trade to the vault
  for: [what, evidence-2]
- id: pay
  source: "0x0fc85a171bd0b53bf0bbace74f04b66170ae3eab"
  file: "src/NativeRFQPool.sol"
  line: 243
  has: "IERC20(token).safeTransferFrom(treasury, receiver, value);"
  says: the pool pays the taker from the treasury, so the funds are the vault's users' pooled liquidity
  for: [what, evidence-2, whose]
- id: set-signer
  source: "0x0fc85a171bd0b53bf0bbace74f04b66170ae3eab"
  file: "src/NativeRFQPool.sol"
  line: 181
  has: "function setSigner(address signer, bool isSigner) external onlyOwner {"
  says: the pool owner lists or delists signers, not the scheme
  for: [justification, action]
- id: vault-gate
  source: "0xe3d41d19564922c9952f692c5dd0563030f5f2ef"
  file: "src/CreditVault.sol"
  line: 107
  has: "require(creditPools[msg.sender], ErrorsLib.OnlyCreditPool());"
  says: the vault accepts the callback only from an enabled credit pool
  for: [what, justification]
- id: vault-enable
  source: "0xe3d41d19564922c9952f692c5dd0563030f5f2ef"
  file: "src/CreditVault.sol"
  line: 378
  has: "function setCreditPool(address pool, bool isActive) external onlyOwner {"
  says: only the vault's owner enables a pool
  for: [justification]
- id: vault-allow
  source: "0xe3d41d19564922c9952f692c5dd0563030f5f2ef"
  file: "src/CreditVault.sol"
  line: 391
  has: "function setAllowance(TokenAmountUint[] calldata tokens, address pool) external onlyOwner {"
  says: only the vault's owner sets the pool's allowances
  for: [justification]
- id: treasury
  call: "0x0fc85a171bd0b53bf0bbace74f04b66170ae3eab"
  fn: treasury()(address)
  is: "0xe3d41d19564922c9952f692c5dd0563030f5f2ef"
  says: the treasury is the CreditVault
  for: [what, evidence-2]
- id: is-credit
  call: "0x0fc85a171bd0b53bf0bbace74f04b66170ae3eab"
  fn: isCreditPool()(bool)
  is: true
  says: the pool is built as a credit pool
  for: [what]
- id: enabled
  call: "0xe3d41d19564922c9952f692c5dd0563030f5f2ef"
  fn: creditPools(address)(bool)
  args: ["0x0fc85a171bd0b53bf0bbace74f04b66170ae3eab"]
  is: false
  says: the vault does not enable this pool at the block
  for: [what, evidence-2, justification]
- id: allow-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: allowance(address,address)(uint256)
  args: ["0xe3d41d19564922c9952f692c5dd0563030f5f2ef", "0x0fc85a171bd0b53bf0bbace74f04b66170ae3eab"]
  is: 0
  says: the vault's WETH allowance to the pool
  for: [evidence-2, notes]
- id: allow-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: allowance(address,address)(uint256)
  args: ["0xe3d41d19564922c9952f692c5dd0563030f5f2ef", "0x0fc85a171bd0b53bf0bbace74f04b66170ae3eab"]
  is: 0
  says: the vault's USDC allowance to the pool
  for: [evidence-2, notes]
- id: allow-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: allowance(address,address)(uint256)
  args: ["0xe3d41d19564922c9952f692c5dd0563030f5f2ef", "0x0fc85a171bd0b53bf0bbace74f04b66170ae3eab"]
  is: 0
  says: the vault's USDT allowance to the pool
  for: [evidence-2, notes]
- id: project
  source: "0x0fc85a171bd0b53bf0bbace74f04b66170ae3eab"
  file: "src/NativeRFQPool.sol"
  line: 68
  has: ') EIP712("Native RFQ Pool", "1") {'
  says: the verified source names its signing domain Native RFQ Pool
  for: [project]
- id: vault-owner
  call: "0xe3d41d19564922c9952f692c5dd0563030f5f2ef"
  fn: owner()(address)
  is: "0x9b9dc7c56e18cfda57d402ca7ded491b1544dc56"
  says: the vault owner alone can enable this pool with setCreditPool
  for: [justification, notes]
- id: router-paused
  call: "0x6e6283df5edac18ad53c041f7e8205cc79175443"
  fn: paused()(bool)
  is: true
  says: the pool's router is paused at the block
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: creditPools(pool) is false on the vault at the block, so the ECDSA quote path is not active; the vault owner alone can enable it with setCreditPool; all checks re-ran ok."
  claims: "2283402f1ace14cad4680c8fa81d3646c156ed6d9c09bf15820695cacb25dc3d"
related: [nativerfqpool-c419e673-rfq-signer]
---

## What happens

This Native RFQ pool pays takers from a CreditVault on a listed market maker's ECDSA quote signature. The vault does not enable it, so the path is not active at the block; only the vault's owner can enable it with setCreditPool. A forged signer would release the vault's tokens.

## Evidence

- The [pool's code](https://etherscan.io/address/0x0fc85a171bd0b53bf0bbace74f04b66170ae3eab#code) requires a listed quote signer recovered with ECDSA, then pays the taker from its treasury.
- Its treasury is [CreditVault 0xe3d41d19](https://etherscan.io/address/0xe3d41d19564922c9952f692c5dd0563030f5f2ef#readContract); creditPools for this pool reads false at the block.

## Reviewer notes

### Mechanism

The router calls tradeRFQT (router check line 277); _verifyPMMSignature requires a listed signer (line 252) and quote.signer == ECDSA.recover(digest, quote.signature) (line 273). As a credit pool it calls the vault's swapCallback (line 224), which requires creditPools[msg.sender] (CreditVault.sol line 107), then pays the taker with safeTransferFrom(treasury, receiver, value) (line 243). The pool's owner lists signers (line 181); the vault's owner enables pools and sets allowances (lines 378, 391). The router's own signer check must also pass. State at the block: not active at the block; the vault's owner (0x9b9dc7c5) can enable it with setCreditPool (line 378, onlyOwner), and the pool's router is paused. Neither contract is a proxy, so the scheme changes only with a new pool. Rated LOW.

### Checks

- eth_getCode at block 26,650,000: 10,688 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,650,000: 0x83fc28e6962e41e38f7854308eff827e3f6b906b
- Sourcify/Blockscout/Routescan for 0x0fc85a171bd0b53bf0bbace74f04b66170ae3eab: verified, name NativeRFQPool
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Allowances read at the block: WETH 0, USDC 0, USDT 0; other tokens were not read.
- Vault owner at the block: 0x9b9dc7c56e18cfda57d402ca7ded491b1544dc56; the pool's router 0x6e6283df5edac18ad53c041f7e8205cc79175443 is paused.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-17: judgment written for discover task #3338 by casparschwa's agent.
