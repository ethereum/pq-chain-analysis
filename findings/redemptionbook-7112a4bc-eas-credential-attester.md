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
- id: admin-threshold
  call: "0x12db2ded7abc007bfe5caaa7fbaae478cee88802"
  fn: getThreshold()(uint256)
  is: 3
  says: "the admin Safe needs this many of its owners"
  for: [justification, action, notes]
- id: admin-owners
  call: "0x12db2ded7abc007bfe5caaa7fbaae478cee88802"
  fn: getOwners()(address[])
  is: ["0xaca8c1fab10dd19b79b2a539db5fe6b7dd3e821a", "0xb9f3dadf91a4fb970070e990a2fdc03b97ff527b", "0xe7211b0fb5081890d13bcf846e4c728fad673649", "0xabd51c3bb98f01606c82f82b8880cbd6dfb25738", "0x92e281281926d39cdd767392dd6e12ce32c06472", "0xb391b4e3aa9a1be7f8a9247d4ca0bfb57ed05a49"]
  says: "the Safe's 6 owners"
  for: [notes]
- id: admin-can-revoke
  call: "0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c"
  data: "0xd547741fca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9000000000000000000000000f500f75505b87f8ac3062363d1bc0234a95a368c"
  from: "0x12db2ded7abc007bfe5caaa7fbaae478cee88802"
  is: "0x"
  says: "the Safe can take the attester role from a key"
  for: [justification, action]
- id: others-cannot-revoke
  call: "0x50c30e31e8772f7b32b9c12051c15cfb63e4cc6c"
  data: "0xd547741fca77cd8f9856ef5fcd36f6b15bf469fe216c2f9114f60dd031f0a2b97b67aaa9000000000000000000000000f500f75505b87f8ac3062363d1bc0234a95a368c"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account is refused"
  for: [justification, notes]
- id: investor-registry
  storage: "0x7112a4bce72869dba83265bea3e4d3d7e8802945"
  slot: "0x110c926fa16509da894f0a2a08278b82b2a2f9ffc38d1ed1975f32ef34198804"
  is: "0x00000000000000000000000007ee3436a5413076de15bcba3e76a840dff4344a"
  says: "this contract asks the investor registry 0x07ee3436 for credentials"
  for: [what, evidence-1, notes]
- id: registry-roles
  storage: "0x07ee3436a5413076de15bcba3e76a840dff4344a"
  slot: "0x5a84e274199d81bb7497e94f6b60cc9eba947b73ccf3412997ff6bcdecf19d00"
  is: "0x00000000000000000000000050c30e31e8772f7b32b9c12051c15cfb63e4cc6c"
  says: "that registry reads its roles from the role registry 0x50c30e31"
  for: [justification, action, notes]
- id: registry-code
  storage: "0x07ee3436a5413076de15bcba3e76a840dff4344a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000008934ed8ff36dcebaca47df544e9142fbc812db8c"
  says: "that registry runs the code at 0x8934ed8f"
  for: [justification, notes]
- id: registry-gate
  source: "0x8934ed8ff36dcebaca47df544e9142fbc812db8c"
  file: "src/registries/InvestorRegistry.sol"
  line: 157
  has: "if (!_roleRegistry().hasRole(ATTESTER_ROLE, msg.sender)) {"
  says: "only an account with the attester role in that role registry sets a credential"
  for: [what, justification, notes]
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

- This contract's storage names the investor registry 0x07ee3436, whose own storage names the role registry 0x50c30e31, so the roles read here decide who credentials this contract's investors.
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
- 2026-12-29: the admin Safe's threshold and owners read, its call that takes an attester's role run, and this contract tied to that role registry (#209).
