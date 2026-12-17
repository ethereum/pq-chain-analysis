---
id: nativerfqpool-1e4b383c-pool-quote-signer
format: 2
title: "Native RFQ pool pays pooled vault tokens on ECDSA market-maker quotes"
status: confirmed
severity: MEDIUM
justification: "Listed ECDSA quote signers release the vault's pooled tokens; the owner can only change signers: MEDIUM."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x1e4b383c14d9001460c810565e770950629615ab"
  name: "NativeRFQPool"
  project: native
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e4b383c14d9001460c810565e770950629615ab#code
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
  source: "0x1e4b383c14d9001460c810565e770950629615ab"
  file: "src/NativeRFQPool.sol"
  line: 259
  has: "require(msg.sender == router, ErrorsLib.OnlyNativeRouter());"
  says: only the Native router calls the pool
  for: [notes]
- id: listed
  source: "0x1e4b383c14d9001460c810565e770950629615ab"
  file: "src/NativeRFQPool.sol"
  line: 234
  has: "require(isSigner[quote.signer], ErrorsLib.InvalidSigner());"
  says: the quote signer must be listed
  for: [what, evidence-1]
- id: recover
  source: "0x1e4b383c14d9001460c810565e770950629615ab"
  file: "src/NativeRFQPool.sol"
  line: 255
  has: "require(quote.signer == ECDSA.recover(digest, quote.signature), ErrorsLib.InvalidSignature());"
  says: the quote is recovered with ECDSA
  for: [what, evidence-1]
- id: callback
  source: "0x1e4b383c14d9001460c810565e770950629615ab"
  file: "src/NativeRFQPool.sol"
  line: 210
  has: "ICreditVault(treasury).swapCallback("
  says: a credit pool reports the trade to the vault
  for: [what, evidence-2]
- id: pay
  source: "0x1e4b383c14d9001460c810565e770950629615ab"
  file: "src/NativeRFQPool.sol"
  line: 229
  has: "IERC20(token).safeTransferFrom(treasury, receiver, value);"
  says: the pool pays the taker from the treasury, so the funds are the vault's users' pooled liquidity
  for: [what, evidence-2, whose]
- id: set-signer
  source: "0x1e4b383c14d9001460c810565e770950629615ab"
  file: "src/NativeRFQPool.sol"
  line: 178
  has: "function setSigner(address signer, bool _isSigner) external onlyOwner {"
  says: the pool owner lists or delists signers, not the scheme
  for: [justification, action]
- id: vault-gate
  source: "0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca"
  file: "src/CreditVault.sol"
  line: 107
  has: "require(creditPools[msg.sender], ErrorsLib.OnlyCreditPool());"
  says: the vault accepts the callback only from an enabled credit pool
  for: [what, justification]
- id: vault-enable
  source: "0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca"
  file: "src/CreditVault.sol"
  line: 378
  has: "function setCreditPool(address pool, bool isActive) external onlyOwner {"
  says: only the vault's owner enables a pool
  for: [justification]
- id: vault-allow
  source: "0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca"
  file: "src/CreditVault.sol"
  line: 391
  has: "function setAllowance(TokenAmountUint[] calldata tokens, address pool) external onlyOwner {"
  says: only the vault's owner sets the pool's allowances
  for: [justification]
- id: treasury
  call: "0x1e4b383c14d9001460c810565e770950629615ab"
  fn: treasury()(address)
  is: "0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca"
  says: the treasury is the CreditVault
  for: [what, evidence-2]
- id: is-credit
  call: "0x1e4b383c14d9001460c810565e770950629615ab"
  fn: isCreditPool()(bool)
  is: true
  says: the pool is built as a credit pool
  for: [what]
- id: enabled
  call: "0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca"
  fn: creditPools(address)(bool)
  args: ["0x1e4b383c14d9001460c810565e770950629615ab"]
  is: true
  says: the vault enables this pool at the block
  for: [what, evidence-2, justification]
- id: allow-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: allowance(address,address)(uint256)
  args: ["0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca", "0x1e4b383c14d9001460c810565e770950629615ab"]
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: the vault's WETH allowance to the pool
  for: [evidence-2, notes]
- id: allow-usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: allowance(address,address)(uint256)
  args: ["0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca", "0x1e4b383c14d9001460c810565e770950629615ab"]
  is: 115792089237316195423570985008687907853269984665640564039457584007908500211319
  says: the vault's USDC allowance to the pool
  for: [evidence-2, notes]
- id: allow-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: allowance(address,address)(uint256)
  args: ["0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca", "0x1e4b383c14d9001460c810565e770950629615ab"]
  is: 115792089237316195423570985008687907853269984665640564039457584007913129639935
  says: the vault's USDT allowance to the pool
  for: [evidence-2, notes]
- id: project
  source: "0x1e4b383c14d9001460c810565e770950629615ab"
  file: "src/NativeRFQPool.sol"
  line: 65
  has: ') EIP712("Native RFQ Pool", "1") {'
  says: the verified source names its signing domain Native RFQ Pool
  for: [project]
- id: signer1
  call: "0x1e4b383c14d9001460c810565e770950629615ab"
  fn: isSigner(address)(bool)
  args: ["0xb49e1e44010f9d3a840abd20cbd8b2ff07448f32"]
  is: true
  says: a quote signer is listed at the block, so a quote it signs passes the ECDSA check
  for: [what, evidence-1]
- id: signer2
  call: "0x1e4b383c14d9001460c810565e770950629615ab"
  fn: isSigner(address)(bool)
  args: ["0x2ac1977dffa4917bf42419adf70f6ba79cebd326"]
  is: true
  says: a second quote signer is listed at the block
  for: [what, evidence-1]
- id: owner
  call: "0x1e4b383c14d9001460c810565e770950629615ab"
  fn: owner()(address)
  is: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
  says: the pool owner lists signers
  for: [justification, notes]
- id: vault-owner
  call: "0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca"
  fn: owner()(address)
  is: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
  says: the vault owner enables pools and sets their allowances
  for: [justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: isSigner() is true for two quote signers, the vault enables the pool and allows it near-maximum WETH/USDC/USDT; the ECDSA quote check is live and all checks re-ran ok."
  claims: "cae962c975d7008cfed196f5612ebce7dc48ccc67ed4639f5a707734f281c3e6"
related: [nativerfqpool-c419e673-rfq-signer, nativerfqpool-1e4b383c-rotate-signer-before-migrating]
---

## What happens

This Native RFQ pool pays takers from a CreditVault when a listed market maker's ECDSA quote signature checks out. The vault enables it and allows it to pull its WETH, USDC and USDT without limit. A forged quote signer would release the vault's pooled tokens.

## Evidence

- The [pool's code](https://etherscan.io/address/0x1e4b383c14d9001460c810565e770950629615ab#code) requires a listed quote signer recovered with ECDSA, then pays the taker from its treasury.
- Its treasury is [CreditVault 0xbf5d861d](https://etherscan.io/address/0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca#readContract); creditPools for this pool reads true at the block.

## Reviewer notes

### Mechanism

The router calls tradeRFQT (router check line 259); _verifyPMMSignature requires a listed signer (line 234) and quote.signer == ECDSA.recover(digest, quote.signature) (line 255). As a credit pool it calls the vault's swapCallback (line 210), which requires creditPools[msg.sender] (CreditVault.sol line 107), then pays the taker with safeTransferFrom(treasury, receiver, value) (line 229). The pool's owner lists signers (line 178); the vault's owner enables pools and sets allowances (lines 378, 391). The router's own signer check must also pass. State at the block: live, with two listed signers (0xb49e1e44… and 0x2ac1977d…) and near-maximum WETH, USDC and USDT allowances. Neither contract is a proxy, so the scheme changes only with a new pool. Rated MEDIUM.

### Checks

- eth_getCode at block 26,650,000: 8,850 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,650,000: 0x83fc28e6962e41e38f7854308eff827e3f6b906b
- Sourcify/Blockscout/Routescan for 0x1e4b383c14d9001460c810565e770950629615ab: verified, name NativeRFQPool
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- Allowances read at the block: WETH 115792089237316195423570985008687907853269984665640564039457584007913129639935, USDC 115792089237316195423570985008687907853269984665640564039457584007908500211319, USDT 115792089237316195423570985008687907853269984665640564039457584007913129639935; other tokens were not read.
- Listed quote signers at the block: 0xb49e1e44010f9d3a840abd20cbd8b2ff07448f32 and 0x2ac1977dffa4917bf42419adf70f6ba79cebd326 (isSigner() true); pool and vault owner: 0x83fc28e6962e41e38f7854308eff827e3f6b906b.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-17: judgment written for discover task #3338 by casparschwa's agent.
