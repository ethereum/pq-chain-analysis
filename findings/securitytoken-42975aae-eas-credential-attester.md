---
id: securitytoken-42975aae-eas-credential-attester
format: 2
title: Fund share transfers trust credentials from forgeable attester keys
status: confirmed
severity: LOW
justification: A forged attester key issues any investor a credential; one Safe admin decides who the attesters are.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26639000
contract:
  address: "0x42975aae7a124257e7fda7f5e8382f51449b784a"
  name: "SecurityToken"
  project: libre
  label:
  code: verified
  code_url: https://etherscan.io/address/0x42975aae7a124257e7fda7f5e8382f51449b784a#code
  proxy_of: "0x83fd2337eda0855b64e7194e2f46203927eb3360"
  copies: 12
  family: "0x3bed7ce42402f96cd20471e8b92f7de55b4c2ef16716e1870c05eb4dd6a503ad"
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Plan to issue investor credentials from post-quantum keys; rotating attester keys does not remove this exposure.
evidence_level: source
checks:
- id: credential-gate
  source: "0x83fd2337eda0855b64e7194e2f46203927eb3360"
  file: "src/tokens/SecurityToken.sol"
  line: 214
  has: "investorRegistry.checkCredentialInstrument(fromInvestorId, instrumentId);"
  says: "the investor's credential is checked here"
  for: [what, evidence-1]
- id: credential-gate-to
  source: "0x83fd2337eda0855b64e7194e2f46203927eb3360"
  file: "src/tokens/SecurityToken.sol"
  line: 218
  has: "investorRegistry.checkCredentialInstrument(toInvestorId, instrumentId);"
  says: "and the recipient's credential too"
  for: [what, evidence-1]
- id: team
  source: "0x83fd2337eda0855b64e7194e2f46203927eb3360"
  file: "src/tokens/SecurityToken.sol"
  line: 23
  has: "* @author Libre"
  says: "the source names Libre"
  for: [project]
- id: attester-admin
  call: "0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c"
  fn: "getRoleAdmin(bytes32)(bytes32)"
  args: ["0xca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9"]
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the attester role is administered by the default admin role"
  for: [justification, action, notes]
- id: admin-safe
  call: "0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x12db2ded7abc007bfe5caaa7fbaae478cee88802"]
  is: true
  says: "one Safe holds the default admin role, which grants and revokes attesters"
  for: [justification, action, notes]
- id: admin-is-contract
  code: "0x12db2ded7abc007bfe5caaa7fbaae478cee88802"
  is: "contract"
  says: "that admin is a contract (a Safe proxy)"
  for: [justification, action, notes]
- id: attester-1
  call: "0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9", "0x12db2ded7abc007bfe5caaa7fbaae478cee88802"]
  is: true
  says: "this account holds the attester role at the block"
  for: [justification, action, notes]
- id: attester-2
  call: "0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9", "0xf500f75505b87f8ac3062363d1bc0234a95a368c"]
  is: true
  says: "this account holds the attester role at the block"
  for: [justification, action, notes]
- id: attester-3
  call: "0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9", "0x70cae3e5fad214de819713e2e9151a8a36cd314c"]
  is: true
  says: "this account holds the attester role at the block"
  for: [justification, action, notes]
- id: registered-only
  source: "0x83fd2337eda0855b64e7194e2f46203927eb3360"
  file: "src/tokens/SecurityToken.sol"
  lines: [212, 213]
  has: "if (fromInvestorId != bytes32(0))"
  says: "the credential is checked only for a sender the registry has registered"
  for: [what]
- id: own-transfer
  source: "0x83fd2337eda0855b64e7194e2f46203927eb3360"
  file: "lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol"
  lines: [123, 126]
  has: "address owner = _msgSender();"
  says: "a transfer moves the caller's own balance"
  for: [what]
- id: allowance
  source: "0x83fd2337eda0855b64e7194e2f46203927eb3360"
  file: "lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol"
  lines: [168, 170]
  has: "_spendAllowance(from, spender, amount);"
  says: "transferFrom moves within an allowance the holder gave"
  for: [what]
- id: supply
  call: "0x42975aae7a124257e7fda7f5e8382f51449b784a"
  fn: "totalSupply()(uint256)"
  is: "172794086067806287537581"
  says: "the share supply the credential gate governs"
  for: [notes]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73"
  date: 2026-12-16
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds"
  claims: "3a676c9978258e619843735bedf335d59f2aed97339a261947c26cfc4c5c6ca2"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds at the block: the credential gate line, the Safe admin of the attester role and its three holders; family is the implementation's code hash, 12 copies listed."
  claims: "7caaf818a65a91531326bee21b2bbdea65f70eda4413c6cb3d304412ddc85da9"
related: []
---

## What happens

This fund share token checks, on every transfer, the credentials of the sender and recipient that the investor registry has registered. A forged attester key credentials any investor id, but that only passes the gate: a transfer still needs the holder's own signature or an allowance.

## Evidence

- [_update](https://etherscan.io/address/0x42975aae7a124257e7fda7f5e8382f51449b784a#code) checks both investors' credentials before any share transfer.

## Reviewer notes

### Mechanism

_update (SecurityToken.sol line 176) calls investorRegistry.checkCredentialInstrument for the sender (line 214) and the recipient (line 218) on every transfer, and skips both checks for a wallet the registry has not registered (lines 212-217). The transfer itself moves the caller's own balance (ERC20Upgradeable.sol line 123) or spends an allowance the holder gave (line 168). The registry's credentials come from the attester role. The role registry's default admin, one Safe, grants and revokes the attester role (getRoleAdmin is the default admin role); three accounts hold it at the block. Rated LOW: one known operator changes who may attest.

### Checks

- eth_getCode at block 26,639,000: 195 bytes
- EIP-1967 implementation slot at block 26,639,000: 0x83fd2337eda0855b64e7194e2f46203927eb3360
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,639,000: no answer
- the verified source of 0x83fd2337eda0855b64e7194e2f46203927eb3360 can upgrade: _authorizeUpgrade in LibreUUPSUpgradeable does not always revert
- Sourcify/Blockscout/Routescan for 0x42975aae7a124257e7fda7f5e8382f51449b784a: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0x83fd2337eda0855b64e7194e2f46203927eb3360: verified, name SecurityToken
- value at block 26,639,000: 0.00 ETH + 0 priced tokens = $0
- SecurityToken.totalSupply() at block 26,639,000: 172,794.086067806287537581 shares (18 decimals); the fund's NAV is off-chain, so no on-chain price covers the supply and the card keeps $0

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26639000.
- 2026-12-16: impact answered and confirmed by parithosh:01a25f3a-cd7a (Zhipu GLM) at block 26639000: a forged credential only passes the gate, since a transfer still needs the holder's own signature or an allowance; the other same-code instances are to be covered as copies of this card (task #3054).
