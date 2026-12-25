---
id: bridgeendpointwithswap-f28f3817-signer-quorum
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
  address: "0xf28f38176def1aee144a7120659c09d214885028"
  name: "BridgeEndpointWithSwap"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf28f38176def1aee144a7120659c09d214885028#code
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
  source: "0xf28f38176def1aee144a7120659c09d214885028"
  file: "contracts/BridgeEndpoint.sol"
  lines: [441, 442]
  has: "ECDSA.recover(proofs[i].orderHash, proofs[i].signature),"
  says: "each proof's signer must equal the address ECDSA recovers from its signature"
  for: [evidence-1, what, justification, action, notes]
- id: "role"
  source: "0xf28f38176def1aee144a7120659c09d214885028"
  file: "contracts/BridgeEndpoint.sol"
  line: 437
  has: "registry.hasRole(registry.VALIDATOR_ROLE(), proofs[i].signer),"
  says: "each signer must hold the registry's validator role"
  for: [evidence-1, what, justification, action, notes]
- id: "count"
  source: "0xf28f38176def1aee144a7120659c09d214885028"
  file: "contracts/BridgeEndpoint.sol"
  line: 425
  has: "proofs.length >= registry.requiredValidators(),"
  says: "an order needs at least the registry's required number of proofs"
  for: [evidence-1, what, notes]
- id: "registry"
  call: "0xf28f38176def1aee144a7120659c09d214885028"
  fn: "registry()(address)"
  is: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  says: "the registry this endpoint trusts"
  for: [what, notes]
- id: "required"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "requiredValidators()(uint256)"
  is: 4
  says: "4 validator signatures are required"
  for: [what, notes]
- id: "nvals"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926"]
  is: 10
  says: "10 addresses hold the validator role"
  for: [what, notes]
- id: "rotate"
  source: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  file: "contracts/BridgeRegistry.sol"
  lines: [154, 164]
  has: "function revokeValidators(address[] calldata removed) external onlyOwner {"
  says: "the registry's owner grants and revokes the validator role"
  for: [evidence-2, justification, notes]
- id: "regowner"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "owner()(address)"
  is: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  says: "the registry's owner is the multisig wallet"
  for: [evidence-2, notes]
- id: "signers"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"]
  is: 6
  says: "the multisig has 6 signers"
  for: [evidence-2, notes]
- id: "threshold"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "numConfirmationsRequired()(uint8)"
  is: 3
  says: "the multisig executes with 3 confirmations"
  for: [evidence-2, notes]
- id: "gate"
  source: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  file: "contracts/BridgeRegistry.sol"
  lines: [54, 60]
  has: "MultisigWallet(payable(owner())).isApproved(msg.sender),"
  says: "the registry accepts order writes only from callers the multisig approves"
  for: [what, notes]
- id: "notapproved"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "isApproved(address)(bool)"
  args: ["0xf28f38176def1aee144a7120659c09d214885028"]
  is: false
  says: "the multisig does not approve this endpoint"
  for: [evidence-3, what, justification, notes]
- id: "onlyone"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0x4a0c3698e72495f6d49f6ef074f2b34cac5b153c817a7cc37789cccbb873cf5d"]
  is: 1
  says: "the multisig approves one address"
  for: [evidence-3, what, notes]
- id: "other"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0x4a0c3698e72495f6d49f6ef074f2b34cac5b153c817a7cc37789cccbb873cf5d", 0]
  is: "0xb1c34a9f630edb880f289683cfac2f923b31c94d"
  says: "the approved address is another endpoint"
  for: [evidence-3, what, notes]
- id: "refused"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "setOrderSent(bytes32,bool)()"
  args: ["0xabababababababababababababababababababababababababababababababab", true]
  from: "0xf28f38176def1aee144a7120659c09d214885028"
  reverts: true
  says: "the registry refuses an order write from this endpoint"
  for: [evidence-3, what, notes]
- id: "accepted"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  from: "0xb1c34a9f630edb880f289683cfac2f923b31c94d"
  says: "the same write from the approved endpoint goes through"
  data: "0x40e7f132abababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  for: [evidence-3, what, notes]
- id: "reapprove"
  source: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  file: "contracts/MultisigWallet.sol"
  lines: [96, 105]
  has: ") public override(AccessControl, IAccessControl) onlySelf {"
  says: "the multisig grants roles, including approval, by its own executed transaction"
  for: [what, justification, notes]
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
  claims: "dd5cce5dcdfc03c299ba358deda918bf336375b430a2e2e8c3eaab79af1a3e16"
related:
- bridgeendpointwithswap-f28f3817-rotate-signer-before-migrating
---

## What happens

This bridge endpoint pays or mints tokens for an order that four of ten validators signed with ECDSA. The team's multisig doesn't approve it now, so orders revert, and it can approve it again. A quantum attacker who then derives four keys can pay itself.

## Evidence

- The [verified source](https://etherscan.io/address/0xf28f38176def1aee144a7120659c09d214885028#code) recovers each validator signature with ECDSA and needs the registry's required count.
- The registry's [owner](https://etherscan.io/address/0x65dfacfd08afdd1cc02caf3de411661603394090#code), a 3-of-6 multisig, grants and revokes validators.
- That owner approves only [another endpoint](https://etherscan.io/address/0xb1c34a9f630edb880f289683cfac2f923b31c94d); the registry refuses order writes from this one.

## Reviewer notes

### Mechanism

transferToUnwrap and transferToSwap call _validateOrder (BridgeEndpoint.sol 425-446). Each proof's signer must hold the registry's validator role and equal the address ECDSA recovers from the order hash; the registry asks for four. Then the endpoint writes the order to the registry and pays or mints. The registry refuses writes from an endpoint that the multisig (3 of 6) hasn't approved, so every signed path here reverts now; grantRole on the multisig opens it again. The same multisig replaces the validators. Not a proxy. Rated MEDIUM (exposure rubric, step 3): a new endpoint; the multisig keeps this one shut.

### Checks

- eth_getCode at block 26,700,000: 18,680 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x65dfacfd08afdd1cc02caf3de411661603394090
- Sourcify for 0xf28f38176def1aee144a7120659c09d214885028: verified, name BridgeEndpointWithSwap
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: forged signatures passing today: the registry refuses this endpoint's writes.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed MEDIUM: the team's 3-of-6 multisig approves endpoints and replaces the validators.
