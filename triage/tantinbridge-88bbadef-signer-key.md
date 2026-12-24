---
id: tantinbridge-88bbadef-signer-key
format: 2
title: "TantinBridge takes deposits at a price one ECDSA key signs"
status: candidate
severity: LOW
justification: "A forged price only changes the fee on the caller's own deposit; two admin keys can replace the server key."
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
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

deposit (TantinBridge.sol, lines 115-239) requires checkPriceSignature (lines 285-298), which recovers keccak256(abi.encode(chainid, price, priceTimestamp)) with the Ethereum signed-message prefix through OpenZeppelin ECDSA and compares the recovered address with serverAddress (slot 3). adminSetEnv (lines 50-68), gated by onlyRole(ADMIN_ROLE), calls checkAdminSetEnvSignature (lines 300-325), which recovers keccak256(abi.encode(sigNonce, chainid, feeAddress_, serverAddress_, bridgeAddress_)) and requires superAdminAddress (slot 2, 0x0Be3957E303A37372927D0030AC5C2F6B3525836), then stores the new serverAddress (line 66). Rated LOW (exposure rubric): the signature only sets the price for the sender's own deposit, and the proxy can be upgraded.

### Checks

- eth_getCode at block 26,700,000: 2,227 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4
- EIP-1967 admin slot at block 26,700,000: 0x56ae29bca00b3d9d7377b64872bb0554efb9c02d
- Sourcify for 0x88bbadefabcd8e2bef70c85b8985b464dced4187: verified, name TransparentUpgradeableProxy
- Sourcify for 0x9e0e9569ed002c0f847502ba97bbf97d0bd43dd4: verified, name TantinBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
