---
id: creditvault-bf5d861d-pool-quote-signer
format: 2
title: "Native CreditVault pays out pooled liquidity on one ECDSA signer"
status: candidate
severity: MEDIUM
justification: "Vault payouts rest on one ECDSA signer; the owner can only rotate the key, so the fix is a new vault: MEDIUM."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca"
  name: "CreditVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
value:
  usd: 105
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a vault whose settle, collateral and liquidation approvals verify post-quantum signatures, then move the liquidity."
evidence_level: source
checks:
- id: settle
  source: "0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca"
  file: "src/CreditVault.sol"
  line: 561
  has: "address recoveredSigner = ECDSA.recover(digest, signature);"
  says: settlements are approved by an ECDSA signature
  for: [what, evidence-1]
- id: collateral
  source: "0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca"
  file: "src/CreditVault.sol"
  line: 585
  has: "address recoveredSigner = ECDSA.recover(digest, signature);"
  says: collateral removals are approved the same way
  for: [what, evidence-1]
- id: liquidate
  source: "0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca"
  file: "src/CreditVault.sol"
  line: 610
  has: "address recoveredSigner = ECDSA.recover(digest, signature);"
  says: liquidations are approved the same way
  for: [what, evidence-1]
- id: trader
  source: "0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca"
  file: "src/CreditVault.sol"
  line: 622
  has: "(traders[trader] && trader == msg.sender) // Make sure a trader can only dispose of their own position"
  says: the caller must also be a whitelisted trader or its settler
  for: [what, notes]
- id: set-signer
  source: "0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca"
  file: "src/CreditVault.sol"
  line: 459
  has: "function setSigner(address _signer) external onlyOwner {"
  says: the owner can replace the signer address, not the scheme
  for: [justification, action]
- id: signer
  call: "0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca"
  fn: signer()(address)
  is: "0xd2eb5d84ecacbcfe5066fe04cdfe48c2eb6fa180"
  says: the vault signer
  for: [evidence-2]
- id: owner
  call: "0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca"
  fn: owner()(address)
  is: "0x83fc28e6962e41e38f7854308eff827e3f6b906b"
  says: the vault owner
  for: [evidence-2, justification]
- id: signer-key
  code: "0xd2eb5d84ecacbcfe5066fe04cdfe48c2eb6fa180"
  is: empty
  says: the signer is a key with no code
  for: [evidence-2]
sources:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related: [creditvault-e3d41d19-rfq-signer, creditvault-bf5d861d-rotate-signer-before-migrating]
---

## What happens

This CreditVault holds Native's pooled RFQ liquidity and pays out settlements, collateral removals and liquidations when an ECDSA signature recovers to its signer. A quantum attacker who derives the signer key and holds a whitelisted trader or liquidator key approves payouts of the vault's tokens.

## Evidence

- The [vault's code](https://etherscan.io/address/0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca#code) requires ECDSA.recover of each settle, collateral and liquidation digest to equal its signer.
- The [vault](https://etherscan.io/address/0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca#readContract)'s signer is a key with no code; its owner can replace the key with setSigner but not the scheme.

## Reviewer notes

### Mechanism

settle, removeCollateral and liquidate call _verifySettleSignature (line 561), _verifyRemoveCollateralSignature (585) and _verifyLiquidationSignature (610); each requires ECDSA.recover(digest, signature) == signer. Callers must pass onlyTraderOrSettler (line 622) or onlyLiquidator, so a forged approval also needs a whitelisted trader, settler or liquidator key. setSigner (line 459) is onlyOwner and swaps the address only; the vault is not a proxy, so the fix is a new vault: MEDIUM.

### Checks

- eth_getCode at block 26,650,000: 17,579 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,650,000: 0x83fc28e6962e41e38f7854308eff827e3f6b906b
- Sourcify/Blockscout/Routescan for 0xbf5d861d247a3b12ae76ad647c52ad3ad14c7bca: verified, name CreditVault
- value at block 26,650,000: 0.00 ETH + 4 priced tokens = $105

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-17: judgment written for discover task #3338 by casparschwa's agent.
