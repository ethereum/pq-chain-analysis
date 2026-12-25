---
id: bridgeendpointwithswap-b304ecde-signer-quorum
format: 2
title: "XLink bridge endpoint pays orders on four of ten forgeable validator keys"
status: confirmed
severity: MEDIUM
justification: "Forged keys pay any order once approved; the multisig decides that and can replace the validators."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638"
  name: "BridgeEndpointWithSwap"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638#code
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
impact: funds-loss
action: "Approve only an endpoint that checks post-quantum validator signatures."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638"
  file: "contracts/BridgeEndpoint.sol"
  lines: [440, 444]
  has: "proofs[i].signer == ECDSA.recover(proofs[i].orderHash, proofs[i].signature)"
  says: "each proof must recover to the signer it names"
  for: [evidence-1, what, justification, action, notes]
- id: "validator-role"
  source: "0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638"
  file: "contracts/BridgeEndpoint.sol"
  lines: [436, 439]
  has: "registry.hasRole(registry.VALIDATOR_ROLE(), proofs[i].signer)"
  says: "each proof signer must hold the registry validator role"
  for: [evidence-1, what, justification, action, notes]
- id: "distinct"
  source: "0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638"
  file: "contracts/BridgeEndpoint.sol"
  lines: [430, 434]
  has: "!registry.orderValidatedBy(orderHash, proofs[i].signer)"
  says: "the same signer cannot count twice for one order"
  for: [what, notes]
- id: "threshold-src"
  source: "0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638"
  file: "contracts/BridgeEndpoint.sol"
  lines: [420, 428]
  has: "proofs.length >= registry.requiredValidators()"
  says: "_validateOrder requires at least the registry's required proofs"
  for: [what, notes]
- id: "threshold"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "requiredValidators()(uint256)"
  is: 4
  says: "the registry requires four proofs per order"
  for: [evidence-2, what, notes]
- id: "validators"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926"]
  is: 10
  says: "ten addresses hold the validator role"
  for: [evidence-2, what, notes]
- id: "ep-owner"
  call: "0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638"
  fn: "owner()(address)"
  is: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  says: "the endpoint owner is this multisig"
  for: [evidence-3, what, notes]
- id: "reg-owner"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "owner()(address)"
  is: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  says: "the registry owner is the same multisig"
  for: [evidence-2, what, justification, notes]
- id: "grant"
  source: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  file: "contracts/BridgeRegistry.sol"
  line: 154
  has: "function grantValidators(address[] calldata added) external onlyOwner"
  says: "the registry owner can add validator addresses"
  for: [evidence-2, justification, notes]
- id: "revoke"
  source: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  file: "contracts/BridgeRegistry.sol"
  line: 160
  has: "function revokeValidators(address[] calldata removed) external onlyOwner"
  says: "the registry owner can remove validator addresses"
  for: [evidence-2, justification, notes]
- id: "only-approved"
  source: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  file: "contracts/BridgeRegistry.sol"
  lines: [53, 59]
  has: "MultisigWallet(payable(owner())).isApproved(msg.sender)"
  says: "the registry accepts order writes only from an approved sender"
  for: [evidence-3, what, notes]
- id: "approved"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "isApproved(address)(bool)"
  args: ["0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638"]
  is: false
  says: "the owner multisig has not approved the endpoint"
  for: [evidence-3, what, notes]
- id: "guard"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "setOrderValidatedBy(bytes32,address,bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001", "0x2AdeE869D14C6B0a4a6e847Df4a8C384aD746Df4", true]
  from: "0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638"
  reverts_with: "ALX#400"
  says: "the registry rejects the endpoint recording a validated proof"
  for: [evidence-3, what, notes]
- id: "guard-sent"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "setOrderSent(bytes32,bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001", true]
  from: "0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638"
  reverts_with: "ALX#400"
  says: "the registry rejects the endpoint marking an order sent"
  for: [evidence-3, what, notes]
- id: "owner-threshold"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "numConfirmationsRequired()(uint8)"
  is: 3
  says: "the multisig requires three confirmations"
  for: [evidence-2, evidence-3, what, justification, notes]
- id: "owner-isapproved"
  source: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  file: "contracts/MultisigWallet.sol"
  lines: [92, 94]
  has: "return target == address(this) || hasRole(APPROVED_ROLE, target);"
  says: "isApproved accepts the wallet itself or an approved role holder"
  for: [evidence-2, evidence-3, what, justification, notes]
- id: "owner-grant-src"
  source: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  file: "contracts/MultisigWallet.sol"
  lines: [96, 105]
  has: "public override(AccessControl, IAccessControl) onlySelf"
  says: "grantRole can only be called by the wallet itself"
  for: [evidence-2, evidence-3, what, justification, notes]
- id: "unwrap-entry"
  source: "0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638"
  file: "contracts/BridgeEndpoint.sol"
  lines: [282, 310]
  has: "function transferToUnwrap("
  says: "transferToUnwrap is an external entry point"
  for: [what, notes]
- id: "unwrap-validate"
  source: "0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638"
  file: "contracts/BridgeEndpoint.sol"
  line: 310
  has: "_validateOrder(orderHash, proofs);"
  says: "transferToUnwrap validates its order with validator proofs"
  for: [evidence-1, what, notes]
- id: "swap-entry"
  source: "0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638"
  file: "contracts/BridgeEndpointWithSwap.sol"
  lines: [213, 250]
  has: "function transferToSwap("
  says: "transferToSwap is an external entry point"
  for: [what, notes]
- id: "swap-validate"
  source: "0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638"
  file: "contracts/BridgeEndpointWithSwap.sol"
  line: 250
  has: "_validateOrder(orderHash, proofs);"
  says: "transferToSwap validates its order with validator proofs"
  for: [evidence-1, what, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aada-d971-73bb-bdf4-940de3177c59, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show four of ten ECDSA validators pass an order, the endpoint is not approved, and the team's 3-of-6 multisig controls both; MEDIUM fits."
  claims: "447ffae7aaf5228c38292e7a7d29093e8847f718ebd9f9f9ed6a36a1a609a2dc"
related:
- bridgeendpointwithswap-b304ecde-rotate-signer-before-migrating
---

## What happens

This bridge endpoint pays or mints tokens for an order that four of ten validators signed with ECDSA. The team's multisig doesn't approve it now, so orders revert, and it can approve it again. A quantum attacker who then derives four keys can pay itself.

## Evidence

- The [verified source](https://etherscan.io/address/0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638#code) checks the proof signer is a validator and matches ECDSA.recover, which reverts on zero.
- The [registry](https://etherscan.io/address/0x13b72a19e221275d3d18ed4d9235f8f859626673#code) requires four proofs, lists ten validators and lets its owner replace them.
- The [owner multisig](https://etherscan.io/address/0x65dfacfd08afdd1cc02caf3de411661603394090#code) has not approved this endpoint, so validation reverts; it needs three confirmations.

## Reviewer notes

### Mechanism

transferToUnwrap (282-310) and transferToSwap (213-250) call _validateOrder (420-449). Each proof's signer must hold the registry's validator role and equal the address ECDSA recovers from the order hash; the registry asks for four. Then the endpoint writes the order to the registry and pays or mints. The registry refuses writes from an endpoint that the multisig (3 of 6) hasn't approved, so every signed path here reverts now; grantRole on the multisig opens it again. The same multisig replaces the validators. Not a proxy. Rated MEDIUM (exposure rubric, step 3): a new endpoint; the multisig keeps this one shut.

### Checks

- eth_getCode at block 26,700,000: 18,832 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x65dfacfd08afdd1cc02caf3de411661603394090
- Sourcify for 0xb304ecdec8b1b7b6d65a7a0e031fff05b559e638: verified, name BridgeEndpointWithSwap
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: forged signatures passing today: the registry refuses this endpoint's writes.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed MEDIUM: the team's 3-of-6 multisig approves endpoints and replaces the validators.
