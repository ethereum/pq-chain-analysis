---
id: bridgeendpointwithswap-e7909712-signer-quorum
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
  address: "0xe79097127b837ef3c90302496c42d105aaf9ef2c"
  name: "BridgeEndpointWithSwap"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe79097127b837ef3c90302496c42d105aaf9ef2c#code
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
- id: "recover"
  source: "0xe79097127b837ef3c90302496c42d105aaf9ef2c"
  file: "contracts/BridgeEndpoint.sol"
  lines: [460, 464]
  has: "ECDSA.recover(proofs[i].orderHash, proofs[i].signature)"
  says: "each proof's signer must equal the address ECDSA recovers from the order hash"
  for: [evidence-1, what, justification, action, notes]
- id: "role"
  source: "0xe79097127b837ef3c90302496c42d105aaf9ef2c"
  file: "contracts/BridgeEndpoint.sol"
  line: 457
  has: "registry.hasRole(registry.VALIDATOR_ROLE(), proofs[i].signer)"
  says: "each signer must hold the registry's validator role"
  for: [evidence-1, what, justification, action, notes]
- id: "required"
  source: "0xe79097127b837ef3c90302496c42d105aaf9ef2c"
  file: "contracts/BridgeEndpoint.sol"
  line: 445
  has: "proofs.length >= registry.requiredValidators()"
  says: "an order needs at least the registry's required number of proofs"
  for: [evidence-1, what, notes]
- id: "setvalidated"
  source: "0xe79097127b837ef3c90302496c42d105aaf9ef2c"
  file: "contracts/BridgeEndpoint.sol"
  line: 466
  has: "registry.setOrderValidatedBy(orderHash, proofs[i].signer, true);"
  says: "validating an order writes to the registry"
  for: [what, notes]
- id: "unwrap"
  source: "0xe79097127b837ef3c90302496c42d105aaf9ef2c"
  file: "contracts/BridgeEndpoint.sol"
  line: 330
  has: "_validateOrder(orderHash, proofs);"
  says: "transferToUnwrap checks the validator proofs first"
  for: [what, notes]
- id: "mint"
  source: "0xe79097127b837ef3c90302496c42d105aaf9ef2c"
  file: "contracts/BridgeEndpoint.sol"
  lines: [332, 348]
  has: "IBurnable(token).mint(address(this), amount);"
  says: "a validated order mints burnable tokens, otherwise queues an order"
  for: [what, notes]
- id: "registry"
  call: "0xe79097127b837ef3c90302496c42d105aaf9ef2c"
  fn: "registry()(address)"
  is: "0x13b72A19e221275D3d18ed4D9235F8F859626673"
  says: "the registry this endpoint trusts"
  for: [what, notes]
- id: "reqval"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "requiredValidators()(uint256)"
  is: 4
  says: "four proofs are required"
  for: [what, notes]
- id: "nval"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926"]
  is: 10
  says: "ten addresses hold the validator role"
  for: [what, notes]
- id: "grant"
  source: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  file: "contracts/BridgeRegistry.sol"
  lines: [150, 166]
  has: "function grantValidators(address[] calldata added) external onlyOwner"
  says: "the registry owner adds validators"
  for: [evidence-2, justification, notes]
- id: "revoke"
  source: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  file: "contracts/BridgeRegistry.sol"
  lines: [150, 166]
  has: "function revokeValidators(address[] calldata removed) external onlyOwner"
  says: "the registry owner removes validators"
  for: [evidence-2, justification, notes]
- id: "rowner"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "owner()(address)"
  is: "0x65dFacfD08AfDD1CC02Caf3DE411661603394090"
  says: "the registry owner is the team multisig"
  for: [evidence-2, justification, notes]
- id: "conf"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "numConfirmationsRequired()(uint8)"
  is: 3
  says: "the multisig needs three confirmations"
  for: [evidence-2, notes]
- id: "nsig"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"]
  is: 6
  says: "the multisig has six signers"
  for: [evidence-2, notes]
- id: "onlyapproved"
  source: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  file: "contracts/BridgeRegistry.sol"
  lines: [54, 60]
  has: "MultisigWallet(payable(owner())).isApproved(msg.sender)"
  says: "the registry's order writes accept only callers the owner multisig approves"
  for: [evidence-3, what, notes]
- id: "isapproved"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "isApproved(address)(bool)"
  args: ["0xe79097127b837ef3c90302496c42d105aaf9ef2c"]
  is: false
  says: "this endpoint is not approved at the block"
  for: [evidence-3, what, notes]
- id: "refused"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "setOrderValidatedBy(bytes32,address,bool)()"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001", "0x2adee869d14c6b0a4a6e847df4a8c384ad746df4", true]
  from: "0xe79097127b837ef3c90302496c42d105aaf9ef2c"
  reverts_with: "ALX#400"
  says: "the registry refuses the write when this endpoint makes it"
  for: [evidence-3, what, notes]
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
  claims: "cde1eebe7662c68ce65c1e7ff662a93b8e31e04972a9ffdc039ad6e790300172"
related:
- bridgeendpointwithswap-e7909712-rotate-signer-before-migrating
---

## What happens

This bridge endpoint pays or mints tokens for an order that four of ten validators signed with ECDSA. The team's multisig doesn't approve it now, so orders revert, and it can approve it again. A quantum attacker who then derives four keys can pay itself.

## Evidence

- [_validateOrder](https://etherscan.io/address/0xe79097127b837ef3c90302496c42d105aaf9ef2c#code) needs the registry's required count of proofs, each from a validator and recovered with ECDSA.
- [grantValidators and revokeValidators](https://etherscan.io/address/0x13b72a19e221275d3d18ed4d9235f8f859626673#code) let the registry's owner, a 3-of-6 multisig, replace validators.
- [isApproved](https://etherscan.io/address/0x65dfacfd08afdd1cc02caf3de411661603394090#readContract) is false for this endpoint, so the registry refuses the writes its signed orders need.

## Reviewer notes

### Mechanism

transferToUnwrap (302-350) and transferToSwap (266-343) call _validateOrder (440-469). Each proof's signer must hold the registry's validator role and equal the address ECDSA recovers from the order hash; the registry asks for four. Then the endpoint writes the order to the registry and pays or mints. The registry refuses writes from an endpoint that the multisig (3 of 6) hasn't approved, so every signed path here reverts now; grantRole on the multisig opens it again. The same multisig replaces the validators. Not a proxy. Rated MEDIUM (exposure rubric, step 3): a new endpoint; the multisig keeps this one shut.

### Checks

- eth_getCode at block 26,700,000: 20,167 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x65dfacfd08afdd1cc02caf3de411661603394090
- Sourcify for 0xe79097127b837ef3c90302496c42d105aaf9ef2c: verified, name BridgeEndpointWithSwap
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: forged signatures passing today: the registry refuses this endpoint's writes.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed MEDIUM: the team's 3-of-6 multisig approves endpoints and replaces the validators.
