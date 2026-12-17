---
id: redemptionbook-7112a4bc-eas-credential-attester
format: 2
title: Fund redemptions trust credentials from forgeable attester keys
status: confirmed
severity: LOW
justification: A forged attester key issues any investor a credential; one Safe admin decides who the attesters are.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26639000
contract:
  address: "0x7112a4bce72869dba83265bea3e4d3d7e8802945"
  name: "RedemptionBook"
  project: libre
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7112a4bce72869dba83265bea3e4d3d7e8802945#code
  proxy_of: "0x792b157cb022ec34d98dec36d52b3c33e5f3ce7a"
  copies: 12
  family: "0xc9acf0ff5965d85457541178c0f94680ee2f9fb6dd4bd2bd89ee6bc1195eb405"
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
  source: "0x792b157cb022ec34d98dec36d52b3c33e5f3ce7a"
  file: "src/books/RedemptionBook.sol"
  line: 359
  has: "_ctx.investorRegistry.checkCredentialInstrument(_investorId, _ctx.instrumentId);"
  says: "the investor's credential is checked here"
  for: [what, evidence-1]
- id: team
  source: "0x792b157cb022ec34d98dec36d52b3c33e5f3ce7a"
  file: "src/books/RedemptionBook.sol"
  line: 34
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
- id: caller-id
  source: "0x792b157cb022ec34d98dec36d52b3c33e5f3ce7a"
  file: "src/books/RedemptionBook.sol"
  lines: [81, 82]
  has: "getIdFromWallet(msg.sender)"
  says: "the redemption order is for the caller's own investor id"
  for: [what]
- id: holds-shares
  source: "0x792b157cb022ec34d98dec36d52b3c33e5f3ce7a"
  file: "src/books/RedemptionBook.sol"
  lines: [364, 366]
  has: "balanceOf(sender) < _amount"
  says: "the pipeline requires the sender to hold the shares it redeems"
  for: [what]
- id: pull
  source: "0x792b157cb022ec34d98dec36d52b3c33e5f3ce7a"
  file: "src/OrderPipeline.sol"
  lines: [201, 203]
  has: "_token.safeTransferFrom(_sender, address(this), _amount);"
  says: "the pipeline pulls the shares from the caller"
  for: [what]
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
  claims: "e43020c06f91f0d80be4d87f2905c58989286ac583742e47b29198686e16d5cf"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds at the block: the credential gate line, the Safe admin of the attester role and its three holders; family is the implementation's code hash, 12 copies listed."
  claims: "2788c90d8f5489fd8877e4a0210ea6ea347b3b32748510e1b22dab735a203f03"
related: []
---

## What happens

This book redeems fund shares only for a wallet of a credentialed investor or their dealer, pulling shares the caller itself holds. A forged attester key credentials any investor id, but that only passes the gate: no one can redeem shares they do not hold.

## Evidence

- [RedemptionBook](https://etherscan.io/address/0x7112a4bce72869dba83265bea3e4d3d7e8802945#code) checks the investor's credential for the instrument before a redemption.

## Reviewer notes

### Mechanism

The redemption path calls investorRegistry.checkCredentialInstrument (RedemptionBook.sol line 359) for the investor and instrument. The order pipeline checks the caller is a wallet of the investor's own id (line 81) or a dealer for it, requires the sender to hold the shares (line 365), and pulls them from the caller (OrderPipeline.sol line 202). The registry's credentials come from the attester role. The role registry's default admin, one Safe, grants and revokes the attester role (getRoleAdmin is the default admin role); three accounts hold it at the block. Rated LOW: one known operator changes who may attest.

### Checks

- eth_getCode at block 26,639,000: 195 bytes
- EIP-1967 implementation slot at block 26,639,000: 0x792b157cb022ec34d98dec36d52b3c33e5f3ce7a
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,639,000: no answer
- the verified source of 0x792b157cb022ec34d98dec36d52b3c33e5f3ce7a can upgrade: _authorizeUpgrade in LibreUUPSUpgradeable does not always revert
- Sourcify/Blockscout/Routescan for 0x7112a4bce72869dba83265bea3e4d3d7e8802945: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0x792b157cb022ec34d98dec36d52b3c33e5f3ce7a: verified, name RedemptionBook
- value at block 26,639,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26639000.
- 2026-12-16: impact answered and confirmed by parithosh:01a25f3a-cd7a (Zhipu GLM) at block 26639000: a forged credential only passes the gate, since the pipeline checks the caller is a wallet of the investor and holds the shares it redeems; the other same-code instances are to be covered as copies of this card (task #3054).
