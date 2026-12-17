---
id: creditvault-f6f8de2d-pool-quote-signer
format: 2
title: "Native CreditVault would pay pooled liquidity on one ECDSA signer"
status: confirmed
severity: LOW
justification: "Not active at the block: no trader or liquidator is whitelisted; only the vault's owner can add one, one operator: LOW."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  name: "CreditVault"
  project: native
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf6f8de2d588556863be334e76c37d4158d7bb3c5#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x974c46127593e0a30f8aeba15001f7ef5cf2e2f7"
value:
  usd: 34
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a vault whose settle, collateral and liquidation approvals verify post-quantum signatures before whitelisting a trader."
evidence_level: source
checks:
- id: settle
  source: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  file: "src/CreditVault.sol"
  line: 561
  has: "address recoveredSigner = ECDSA.recover(digest, signature);"
  says: settlements are approved by an ECDSA signature
  for: [what, evidence-1]
- id: collateral
  source: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  file: "src/CreditVault.sol"
  line: 585
  has: "address recoveredSigner = ECDSA.recover(digest, signature);"
  says: collateral removals are approved the same way
  for: [what, evidence-1]
- id: liquidate
  source: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  file: "src/CreditVault.sol"
  line: 610
  has: "address recoveredSigner = ECDSA.recover(digest, signature);"
  says: liquidations are approved the same way
  for: [what, evidence-1]
- id: trader
  source: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  file: "src/CreditVault.sol"
  line: 622
  has: "(traders[trader] && trader == msg.sender) // Make sure a trader can only dispose of their own position"
  says: the caller must also be a whitelisted trader or its settler
  for: [what, notes]
- id: set-signer
  source: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  file: "src/CreditVault.sol"
  line: 459
  has: "function setSigner(address _signer) external onlyOwner {"
  says: the owner can replace the signer address, not the scheme
  for: [justification, action]
- id: signer
  call: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  fn: signer()(address)
  is: "0x89e56db8ecae8bfc7adc790ba7c8b1ccb17b74e6"
  says: the vault signer
  for: [evidence-2]
- id: owner
  call: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  fn: owner()(address)
  is: "0x974c46127593e0a30f8aeba15001f7ef5cf2e2f7"
  says: the vault owner
  for: [evidence-2, justification]
- id: signer-key
  code: "0x89e56db8ecae8bfc7adc790ba7c8b1ccb17b74e6"
  is: empty
  says: the signer is a key with no code
  for: [evidence-2]
- id: project
  source: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  file: "src/CreditVault.sol"
  line: 91
  has: 'constructor() EIP712("Native Credit Vault", "1") {}'
  says: the verified source names its signing domain Native Credit Vault
  for: [project]
- id: no-trader
  logs: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  topic: "0x2353ec0fe56a376d3269d3e65521f1ce07dc5f544cc5b0ba4eb2ff03f771a4ad"
  from: 24842606
  count: 0
  says: no TraderSet event since deployment, so no trader is whitelisted at the block
  for: [what, justification, notes]
- id: no-liquidator
  logs: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  topic: "0x81e020344174972c59f6c11a8f6c90b141866214e3d9b544d030f0b532f5a10f"
  from: 24842606
  count: 0
  says: no LiquidatorSet event since deployment, so no liquidator is whitelisted at the block
  for: [what, justification, notes]
- id: set-trader
  source: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  file: "src/CreditVault.sol"
  lines: [421, 427]
  has: "function setTrader( address trader, address settler, address recipient, bool isTrader, bool isWhitelistTrader ) external onlyOwner {"
  says: the owner's setTrader is onlyOwner and sets the trader flag
  for: [justification, action]
- id: set-trader-write
  source: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  file: "src/CreditVault.sol"
  line: 431
  has: "traders[trader] = isTrader;"
  says: setTrader writes the trader flag that settle and removeCollateral check
  for: [justification]
- id: set-liquidator
  source: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  file: "src/CreditVault.sol"
  line: 445
  has: "function setLiquidator(address liquidator, address recipient, bool status) external onlyOwner {"
  says: the owner grants the liquidator role
  for: [justification]
- id: whose
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args: ["0xf6f8de2d588556863be334e76c37d4158d7bb3c5"]
  is: "26371632"
  says: the vault holds this USDT at the block, pooled liquidity its LP token holders redeem
  for: [whose]
- id: pay
  source: "0xf6f8de2d588556863be334e76c37d4158d7bb3c5"
  file: "src/CreditVault.sol"
  line: 299
  has: "IERC20(NativeLPToken(msg.sender).underlying()).safeTransfer(to, amount);"
  says: the vault pays its underlying only to a listed LP token, which redeems it for its holders
  for: [whose]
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
  note: "tools/verify_card.py, another model, from --prepare: No TraderSet or LiquidatorSet event since deployment (logs count 0), so the ECDSA settle, collateral and liquidation paths are not active; setTrader and setLiquidator are onlyOwner; all checks re-ran ok."
  claims: "635da52e056efedafe76e75b4e6426d4a60f23932bf954be812770aa529d9c38"
related: [creditvault-e3d41d19-rfq-signer, creditvault-f6f8de2d-rotate-signer-before-migrating]
---

## What happens

This CreditVault holds Native's pooled RFQ liquidity and pays out on an ECDSA signature. No trader or liquidator is whitelisted at the block, so the signed paths are not active; the owner can add one with setTrader or setLiquidator. A forged signer could then approve payouts.

## Evidence

- The [vault's code](https://etherscan.io/address/0xf6f8de2d588556863be334e76c37d4158d7bb3c5#code) requires ECDSA.recover of each settle, collateral and liquidation digest to equal its signer.
- The [vault](https://etherscan.io/address/0xf6f8de2d588556863be334e76c37d4158d7bb3c5#readContract)'s signer is a key with no code; its owner can replace the key with setSigner but not the scheme.

## Reviewer notes

### Mechanism

settle, removeCollateral and liquidate call _verifySettleSignature (line 561), _verifyRemoveCollateralSignature (585) and _verifyLiquidationSignature (610); each requires ECDSA.recover(digest, signature) == signer. Callers must pass onlyTraderOrSettler (line 622) or onlyLiquidator (line 629), so a forged approval also needs a whitelisted trader, settler or liquidator key. At the block no TraderSet or LiquidatorSet event exists since deployment (block 24,842,606), so no trader or liquidator is whitelisted and the signed paths are not active at the block; the owner can add a trader with setTrader (lines 421-437, onlyOwner) or a liquidator with setLiquidator (line 445, onlyOwner). setSigner (line 459) is onlyOwner and swaps the address only; the vault is not a proxy. Rated LOW: nothing can be taken through the check at the block, and one operator's setting opens it.

### Checks

- eth_getCode at block 26,650,000: 20,187 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,650,000: 0x974c46127593e0a30f8aeba15001f7ef5cf2e2f7
- Sourcify/Blockscout/Routescan for 0xf6f8de2d588556863be334e76c37d4158d7bb3c5: verified, name CreditVault
- value at block 26,650,000: 0.00 ETH + 2 priced tokens = $34
- No TraderSet or LiquidatorSet event from block 24,842,606 (deployment) to 26,650,000: no trader or liquidator is whitelisted at the block.
- The trader flag is written only by setTrader (line 431) and the liquidator flag by setLiquidator (line 449), both onlyOwner.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-17: judgment written for discover task #3338 by casparschwa's agent.
