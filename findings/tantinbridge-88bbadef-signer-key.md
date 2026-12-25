---
id: tantinbridge-88bbadef-signer-key
format: 2
title: "TantinBridge takes deposits at a price one ECDSA key signs"
status: confirmed
severity: LOW
justification: "A forged price only changes the fee on the caller's own deposit; its admin key can replace the server key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x88bbadefabcd8e2bef70c85b8985b464dced4187"
  name: "TantinBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x88bbadefabcd8e2bef70c85b8985b464dced4187#code
  proxy_of: "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x56ae29bca00b3d9d7377b64872bb0554efb9c02d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the contract to check a post-quantum signature, or drop the signed price."
evidence_level: source
checks:
- id: "price-recover"
  source: "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4"
  file: "contracts/TantinBridge.sol"
  lines: [293, 295]
  has: "messageHash.toEthSignedMessageHash().recover("
  says: "checkPriceSignature recovers the price signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "price-compare"
  source: "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4"
  file: "contracts/TantinBridge.sol"
  line: 297
  has: "return recoverAddress == serverAddress;"
  says: "checkPriceSignature accepts only the stored serverAddress"
  for:
  - evidence-1
  - what
- id: "rotate-fn"
  source: "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4"
  file: "contracts/TantinBridge.sol"
  line: 50
  has: "function adminSetEnv("
  says: "adminSetEnv is the function that sets the server key"
  for:
  - evidence-2
  - justification
  - action
- id: "rotate-role"
  source: "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4"
  file: "contracts/TantinBridge.sol"
  line: 55
  has: "external onlyRole(ADMIN_ROLE)"
  says: "adminSetEnv requires an ADMIN_ROLE holder"
  for:
  - evidence-2
  - justification
  - action
- id: "rotate-set"
  source: "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4"
  file: "contracts/TantinBridge.sol"
  line: 66
  has: "serverAddress = serverAddress_;"
  says: "adminSetEnv replaces serverAddress"
  for:
  - evidence-2
- id: "rotate-sig"
  source: "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4"
  file: "contracts/TantinBridge.sol"
  line: 319
  has: "bool res = recoverAddress == superAdminAddress;"
  says: "adminSetEnv requires a signature from superAdminAddress"
  for:
  - evidence-2
- id: "deposit-fn"
  source: "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4"
  file: "contracts/TantinBridge.sol"
  line: 115
  has: "function deposit("
  says: "deposit is the external function that takes the price signature"
  for:
  - what
- id: "deposit-price"
  source: "0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4"
  file: "contracts/TantinBridge.sol"
  lines: [138, 141]
  has: "require( checkPriceSignature(priceSignature, price, priceTimestamp), \"price signature error\" );"
  says: "deposit requires a valid price signature before it continues"
  for:
  - what
- id: "server-state"
  call: "0x88bbadefabcd8e2bef70c85b8985b464dced4187"
  fn: "serverAddress()(address)"
  is: "0xB73d3e1db1d422B3534fB48298Fe317aa751E097"
  says: "the stored serverAddress at the block is 0xB73d3e1db1d422B3534fB48298Fe317aa751E097"
  for:
  - what
- id: "server-slot"
  storage: "0x88bbadefabcd8e2bef70c85b8985b464dced4187"
  slot: "0x3"
  is: "0x000000000000000000000000b73d3e1db1d422b3534fb48298fe317aa751e097"
  says: "slot 3 holds serverAddress, the slot the simulation replaces"
  for:
  - what
- id: "super-admin-role"
  call: "0x88bbadefabcd8e2bef70c85b8985b464dced4187"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0x0be3957e303a37372927d0030ac5c2f6b3525836"]
  is: true
  says: "the superAdminAddress key also holds ADMIN_ROLE, so it alone can call adminSetEnv with its own signature"
  for:
  - justification
  - evidence-2
- id: "super-admin-live"
  nonce: "0x0be3957e303a37372927d0030ac5c2f6b3525836"
  min: 29
  says: "that key has sent 29 transactions"
  for:
  - justification
- id: "proxy-admin-owner"
  call: "0x56ae29bca00b3d9d7377b64872bb0554efb9c02d"
  fn: "owner()(address)"
  is: "0xf71a3a38e5c9159885ae7298d013185f495c1971"
  says: "the proxy admin that can upgrade the bridge is owned by 0xf71a...1971"
  for:
  - action
- id: "proxy-admin-owner-live"
  nonce: "0xf71a3a38e5c9159885ae7298d013185f495c1971"
  min: 77
  says: "the upgrade key has sent 77 transactions, so the upgrade path is live"
  for:
  - action
  - notes
- id: "deposits"
  call: "0x88bbadefabcd8e2bef70c85b8985b464dced4187"
  fn: "localNonce()(uint256)"
  is: 24
  says: "24 deposits have gone through the contract"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The server key's ECDSA signature only sets the price used for the depositor's own fee; one live admin key can replace the server key and a live key can upgrade the proxy: LOW fits."
  claims: "39dd666b5457564260e73c0cfa243596641ab60ab5202017e3ddd2934c2fb8eb"
related:
- tantinbridge-88bbadef-rotate-signer-before-migrating
---

## What happens

TantinBridge asks for a price signed by one server key before it takes a deposit, and uses it to work out the fee. A quantum attacker who derives that key can deposit at a price it chooses and pay less. It can't take tokens with that signature.

## Evidence

- The [verified source](https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code) checks each deposit's price signature with ECDSA against serverAddress.
- [adminSetEnv](https://etherscan.io/address/0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4#code) replaces serverAddress when an ADMIN_ROLE holder supplies a superAdminAddress signature.

## Reviewer notes

### Mechanism

deposit (TantinBridge.sol, lines 115-239) requires checkPriceSignature (lines 285-298), which recovers keccak256(abi.encode(chainid, price, priceTimestamp)) with the Ethereum signed-message prefix through OpenZeppelin ECDSA and compares the recovered address with serverAddress (slot 3). adminSetEnv (lines 50-68), gated by onlyRole(ADMIN_ROLE), calls checkAdminSetEnvSignature (lines 300-325), which recovers keccak256(abi.encode(sigNonce, chainid, feeAddress_, serverAddress_, bridgeAddress_)) and requires superAdminAddress (slot 2, 0x0Be3957E303A37372927D0030AC5C2F6B3525836), then stores the new serverAddress (line 66). The fee goes to feeAddress, so a forged price only lowers what the operator earns. Rated LOW (exposure rubric): nothing can be taken through the signature, and the proxy can be upgraded.

### Checks

- eth_getCode at block 26,700,000: 2,227 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4
- EIP-1967 admin slot at block 26,700,000: 0x56ae29bca00b3d9d7377b64872bb0554efb9c02d
- Sourcify for 0x88bbadefabcd8e2bef70c85b8985b464dced4187: verified, name TransparentUpgradeableProxy
- Sourcify for 0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4: verified, name TantinBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: superAdminAddress 0x0be3...5836 holds ADMIN_ROLE (granted at block 22,395,391) and has sent 29 transactions; the proxy admin is owned by 0xf71a...1971, a key with 77 transactions that also holds DEFAULT_ADMIN_ROLE. localNonce is 24, the last deposit at block 22,480,752; the bridge holds no ETH.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at LOW; one key, not two, replaces the server key; added the role, upgrade and deposit checks.
