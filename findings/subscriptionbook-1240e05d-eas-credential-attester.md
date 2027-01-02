---
id: subscriptionbook-1240e05d-eas-credential-attester
format: 2
title: Fund subscriptions trust credentials from forgeable attester keys
status: confirmed
severity: LOW
justification: A forged attester key issues any investor a credential; one Safe admin decides who the attesters are.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-15
block: 26639000
contract:
  address: "0x1240e05dd7a14037c88b0ac4b17812e105bb7a93"
  name: "SubscriptionBook"
  project: libre
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1240e05dd7a14037c88b0ac4b17812e105bb7a93#code
  proxy_of: "0xa1ed4a797ffe04a129f2d9152948c6c85bcedbc6"
  copies: 12
  family: "0x0c0c8fc22185bb26a0b0b63dd3721deaf8acf13e60b5352ae06f38d6da6dc4b3"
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
  source: "0xa1ed4a797ffe04a129f2d9152948c6c85bcedbc6"
  file: "src/books/SubscriptionBook.sol"
  line: 306
  has: "_ctx.investorRegistry.checkCredentialInstrument(_investorId, _ctx.instrumentId);"
  says: "the investor's credential is checked here"
  for: [what, evidence-1]
- id: team
  source: "0xa1ed4a797ffe04a129f2d9152948c6c85bcedbc6"
  file: "src/books/SubscriptionBook.sol"
  line: 30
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
- id: pipeline-caller
  source: "0xa1ed4a797ffe04a129f2d9152948c6c85bcedbc6"
  file: "src/OrderPipeline.sol"
  lines: [395, 399]
  has: "_checkCorrectInvestor"
  says: "the pipeline checks the caller is a wallet of the investor"
  for: [what]
- id: upfront
  source: "0xa1ed4a797ffe04a129f2d9152948c6c85bcedbc6"
  file: "src/OrderPipeline.sol"
  lines: [204, 205]
  has: "_token.safeTransferFrom(_sender, address(this), _amount);"
  says: "the pipeline takes the settlement token from the order's own sender"
  for: [what]
- id: beneficiary
  source: "0xa1ed4a797ffe04a129f2d9152948c6c85bcedbc6"
  file: "src/OrderPipeline.sol"
  lines: [253, 255]
  has: "revert IOrderPipeline_BeneficiaryIsNotInvestor();"
  says: "the beneficiary must be a wallet of the same investor"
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
  storage: "0x1240e05dd7a14037c88b0ac4b17812e105bb7a93"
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
  claims: "352745dfe53e230c31a57e9796182caebae349acf3b63f5be50eb9dbc1a0add7"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds at the block: the credential gate line, the Safe admin of the attester role and its three holders; family is the implementation's code hash, 12 copies listed."
  claims: "3c44cdbe1ea811210fe19bf6a0c3b835d4c65127d87504573ed29f074d6d85bd"
related: []
---

## What happens

This book takes subscriptions to a fund only from a wallet of a credentialed investor or their dealer, and the settlement token is paid up front. A forged attester key credentials any investor id, but that only passes the gate: the shares are bought with the subscriber's own money.

## Evidence

- [SubscriptionBook](https://etherscan.io/address/0x1240e05dd7a14037c88b0ac4b17812e105bb7a93#code) checks the investor's credential for the instrument before taking a subscription.

## Reviewer notes

### Mechanism

The subscription path calls investorRegistry.checkCredentialInstrument (SubscriptionBook.sol line 306) for the investor and instrument. The order pipeline checks the caller is a wallet of the investor (_checkCorrectInvestor, OrderPipeline.sol line 395) or a dealer for it, requires the beneficiary to be a wallet of the same investor (line 253), and takes the settlement token from the order's own sender up front (line 204). The registry's credentials come from the attester role. The role registry's default admin, one Safe, grants and revokes the attester role (getRoleAdmin is the default admin role); three accounts hold it at the block. Rated LOW: one known operator changes who may attest.

### Checks

- This contract's storage names the investor registry 0x07ee3436, whose own storage names the role registry 0x50c30e31, so the roles read here decide who credentials this contract's investors.
- eth_getCode at block 26,639,000: 195 bytes
- EIP-1967 implementation slot at block 26,639,000: 0xa1ed4a797ffe04a129f2d9152948c6c85bcedbc6
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,639,000: no answer
- the verified source of 0xa1ed4a797ffe04a129f2d9152948c6c85bcedbc6 can upgrade: _authorizeUpgrade in LibreUUPSUpgradeable does not always revert
- Sourcify/Blockscout/Routescan for 0x1240e05dd7a14037c88b0ac4b17812e105bb7a93: verified, name ERC1967Proxy
- Sourcify/Blockscout/Routescan for 0xa1ed4a797ffe04a129f2d9152948c6c85bcedbc6: verified, name SubscriptionBook
- value at block 26,639,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-16: scaffolded by tools/new_finding.py at block 26639000.
- 2026-12-16: impact answered and confirmed by parithosh:01a25f3a-cd7a (Zhipu GLM) at block 26639000: a forged credential only passes the gate, since the pipeline checks the caller is a wallet of the investor and takes the subscriber's own money up front; the other same-code instances are to be covered as copies of this card (task #3054).
- 2026-12-29: the admin Safe's threshold and owners read, its call that takes an attester's role run, and this contract tied to that role registry (#209).
