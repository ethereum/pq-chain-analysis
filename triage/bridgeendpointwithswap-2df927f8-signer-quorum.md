---
id: bridgeendpointwithswap-2df927f8-signer-quorum
format: 2
title: "ALEX swap endpoint would release on four validators' ECDSA keys"
status: candidate
severity: LOW
justification: "The registry has not approved this endpoint, so signed orders fail; its owner multisig can approve it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4"
  name: "BridgeEndpointWithSwap"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x65dfacfd08afdd1cc02caf3de411661603394090"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Keep this endpoint unapproved, and check post-quantum signatures in the one that replaces it."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4"
  file: "contracts/BridgeEndpoint.sol"
  lines: [440, 444]
  has: "ECDSA.recover(proofs[i].orderHash, proofs[i].signature)"
  says: "each proof's signer must equal the ECDSA-recovered address"
  for:
  - evidence-1
  - what
- id: "role"
  source: "0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4"
  file: "contracts/BridgeEndpoint.sol"
  lines: [436, 439]
  has: "registry.hasRole(registry.VALIDATOR_ROLE(), proofs[i].signer)"
  says: "each signer must hold the registry's validator role"
  for:
  - evidence-1
  - what
- id: "required"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "requiredValidators()(uint256)"
  is: "4"
  says: "the registry requires 4 validator proofs per order"
  for:
  - what
- id: "notapproved"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "isApproved(address)(bool)"
  args: ["0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4"]
  is: "false"
  says: "the owner multisig does not approve this endpoint"
  for:
  - what
  - justification
  - action
- id: "regowner"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "owner()(address)"
  is: "0x65dFacfD08AfDD1CC02Caf3DE411661603394090"
  says: "the registry owner is the team multisig 0x65df…4090"
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4"
  fn: "owner()(address)"
  is: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  says: "the owner at the block, a contract"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- bridgeendpointwithswap-2df927f8-rotate-signer-before-migrating
---

## What happens

This bridge endpoint releases and swaps tokens when 4 registry validators sign an order with ECDSA. The registry's owner has not approved it, so a forged order takes nothing today. Once approved, four derived keys could release tokens.

## Evidence

- [_validateOrder](https://etherscan.io/address/0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4#code) requires each signer to hold the registry's validator role and to equal the ECDSA-recovered address.

## Reviewer notes

### Mechanism

transferToSwap (BridgeEndpointWithSwap) and transferToUnwrap (BridgeEndpoint) hash the order with EIP-712 and call _validateOrder (BridgeEndpoint.sol, lines 420-449). Those registry functions are onlyApproved: the registry owner, MultisigWallet 0x65df…4090, must answer isApproved(msg.sender). The multisig (3 of 6 signers, four of which have sent transactions) can grant this endpoint APPROVED_ROLE through a transaction it executes itself, and so restart it. The registry owner rotates validators with grantValidators and revokeValidators (BridgeRegistry.sol, lines 161-171). Rated LOW (exposure rubric): nothing can be released through the endpoint at the block.

### Checks

- eth_getCode at block 26,700,000: 18,901 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x65dfacfd08afdd1cc02caf3de411661603394090
- Sourcify for 0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4: verified, name BridgeEndpointWithSwap
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
