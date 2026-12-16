---
id: librecoregateway-2096d120-eas-credential-attester
format: 2
title: Cross-chain fund transfers trust credentials from forgeable attester keys
status: confirmed
severity: LOW
justification: A forged attester key issues any investor a credential; one Safe admin decides who the attesters are.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26639000
contract:
  address: "0x2096d120f75175bf22a3ef9bde215179aa98d75d"
  name: "LibreCoreGateway"
  project: libre
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2096d120f75175bf22a3ef9bde215179aa98d75d#code
  proxy_of: "0xcbf5bc14b0ccb505f61ff6139467baf1987d1045"
  copies: 1
  family:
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
  source: "0xcbf5bc14b0ccb505f61ff6139467baf1987d1045"
  file: "src/gateway/LibreCoreGateway.sol"
  line: 92
  has: "investorRegistry.checkCredentialInstrumentForCrossChain("
  says: "bridging fund shares first checks the investor's credential"
  for: [what, evidence-1]
- id: lock
  source: "0xcbf5bc14b0ccb505f61ff6139467baf1987d1045"
  file: "src/gateway/LibreCoreGateway.sol"
  line: 74
  has: "function lockAndBridge(TokenTransfer calldata transferDetails) external whenNotPaused {"
  says: "lockAndBridge moves fund shares to another chain"
  for: [what, evidence-1]
- id: investor-registry
  call: "0x2096d120f75175bf22a3ef9bde215179aa98d75d"
  fn: "getInvestorRegistry()(address)"
  is: "0x07ee3436a5413076de15bcba3e76a840dff4344a"
  says: "the investor registry this gateway asks"
  for: [what, notes]
- id: team
  source: "0xcbf5bc14b0ccb505f61ff6139467baf1987d1045"
  file: "src/utils/LibreUUPSUpgradeable.sol"
  line: 12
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
  source: "0xcbf5bc14b0ccb505f61ff6139467baf1987d1045"
  file: "src/gateway/LibreCoreGateway.sol"
  lines: [86, 89]
  has: "getIdFromWallet(msg.sender)"
  says: "the bridge order is for the caller's own investor id"
  for: [what]
- id: pulls-caller
  source: "0xcbf5bc14b0ccb505f61ff6139467baf1987d1045"
  file: "src/gateway/LibreCoreGateway.sol"
  lines: [110, 111]
  has: "token.transferFrom(msg.sender, address(this), transferDetails.amount);"
  says: "the gateway pulls the shares from the caller via an allowance"
  for: [what]
- id: receiver
  source: "0xcbf5bc14b0ccb505f61ff6139467baf1987d1045"
  file: "src/gateway/LibreCoreGateway.sol"
  lines: [101, 105]
  has: "isValidCrossChainAddress"
  says: "the destination address must be registered for the same investor"
  for: [what]
- id: unlock-roles
  source: "0xcbf5bc14b0ccb505f61ff6139467baf1987d1045"
  file: "src/gateway/LibreCoreGateway.sol"
  lines: [130, 131]
  has: "_checkRoleHasAccess(_senderRole);"
  says: "the inbound unlock checks a gateway role, not a credential"
  for: [notes]
- id: unlock-receiver
  source: "0xcbf5bc14b0ccb505f61ff6139467baf1987d1045"
  file: "src/gateway/LibreCoreGateway.sol"
  lines: [145, 149]
  has: "getIdFromWallet(receiver)"
  says: "the inbound unlock pays a wallet the registry registers for the same investor"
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
  claims: "76d9062e4069841eaef0d63d2184818d8a93d5a06b86322130a44c733d17cabe"
related: []
---

## What happens

This gateway bridges fund shares to other chains only for a wallet of a credentialed investor, pulling the caller's own shares to a cross-chain address of the same investor. A forged attester key credentials any investor id, but that only passes the gate: the bridged shares are the caller's own.

## Evidence

- [lockAndBridge](https://etherscan.io/address/0x2096d120f75175bf22a3ef9bde215179aa98d75d#code) checks the investor's cross-chain credential before locking and bridging shares.

## Reviewer notes

### Mechanism

lockAndBridge (LibreCoreGateway.sol line 74) calls investorRegistry.checkCredentialInstrumentForCrossChain (line 92), which accepts an EAS credential the attester role issued, then pulls the shares from the caller via an allowance (line 111). The inbound unlock checks a gateway role, not a credential (line 131), and pays a wallet the registry registers for the same investor (line 145). The role registry's default admin, one Safe, grants and revokes the attester role (getRoleAdmin is the default admin role); three accounts hold it at the block. Rated LOW: one known operator changes who may attest.

### Checks

- eth_getCode at block 26,639,000: 195 bytes
- EIP-1967 implementation slot at block 26,639,000: 0xcbf5bc14b0ccb505f61ff6139467baf1987d1045
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,639,000: no answer
- the verified source of 0xcbf5bc14b0ccb505f61ff6139467baf1987d1045 can upgrade: _authorizeUpgrade in LibreUUPSUpgradeable does not always revert
- Sourcify/Blockscout/Routescan for 0x2096d120f75175bf22a3ef9bde215179aa98d75d: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0xcbf5bc14b0ccb505f61ff6139467baf1987d1045: verified, name LibreCoreGateway
- value at block 26,639,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26639000.
- 2026-12-16: impact answered and confirmed by parithosh:01a25f3a-cd7a (Zhipu GLM) at block 26639000: a forged credential only passes the gate, since the gateway pulls the caller's own shares to a receiver registered for the same investor; the other same-code instances are to be covered as copies of this card (task #3054).
