---
id: bridgeendpoint-84254da3-signer-quorum
format: 2
title: "ALEX bridge endpoint would release on four validators' ECDSA keys"
status: confirmed
severity: LOW
justification: "The registry refuses this endpoint; only its 3-of-6 owner can approve it. A newer endpoint serves the bridge now."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x84254da34abe4678017a5bf78506b48490ce4547"
  name: "BridgeEndpoint"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x84254da34abe4678017a5bf78506b48490ce4547#code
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
- id: "recover"
  source: "0x84254da34abe4678017a5bf78506b48490ce4547"
  file: "contracts/BridgeEndpoint.sol"
  lines: [328, 332]
  has: "proofs[i].signer == ECDSA.recover(proofs[i].orderHash, proofs[i].signature)"
  says: "each proof is recovered with ECDSA and compared with its stated signer"
  for:
  - evidence-1
  - what
- id: "validator"
  source: "0x84254da34abe4678017a5bf78506b48490ce4547"
  file: "contracts/BridgeEndpoint.sol"
  line: 325
  has: "registry.hasRole(registry.VALIDATOR_ROLE(), proofs[i].signer)"
  says: "each proof signer must hold the registry's validator role"
  for:
  - evidence-1
- id: "min-proofs"
  source: "0x84254da34abe4678017a5bf78506b48490ce4547"
  file: "contracts/BridgeEndpoint.sol"
  lines: [312, 315]
  has: "proofs.length >= registry.requiredValidators()"
  says: "an order needs at least the registry's required number of proofs"
  for:
  - evidence-1
  - what
- id: "required"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "requiredValidators()(uint256)"
  is: 4
  says: "the registry requires 4 validator signatures"
  for:
  - evidence-1
  - evidence-2
  - what
- id: "validator-count"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926"]
  is: 10
  says: "10 addresses hold the validator role at the block"
  for:
  - evidence-2
- id: "grant"
  source: "0x84254da34abe4678017a5bf78506b48490ce4547"
  file: "contracts/BridgeRegistry.sol"
  lines: [161, 165]
  has: "function grantValidators(address[] calldata added) external onlyOwner"
  says: "the registry owner can add validators"
  for:
  - evidence-2
  - notes
- id: "revoke"
  source: "0x84254da34abe4678017a5bf78506b48490ce4547"
  file: "contracts/BridgeRegistry.sol"
  lines: [167, 171]
  has: "function revokeValidators(address[] calldata removed) external onlyOwner"
  says: "the registry owner can remove validators"
  for:
  - evidence-2
- id: "is-approved-false"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "isApproved(address)(bool)"
  args: ["0x84254da34abe4678017a5bf78506b48490ce4547"]
  is: false
  says: "the owner wallet has not approved the endpoint"
  for:
  - what
  - justification
  - action
- id: "set-sent-reverts"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "setOrderSent(bytes32,bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001", true]
  from: "0x84254da34abe4678017a5bf78506b48490ce4547"
  reverts_with: "ALX#400"
  says: "the endpoint is refused NOT_AUTHORIZED when it marks an order sent"
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x84254da34abe4678017a5bf78506b48490ce4547"
  fn: "owner()(address)"
  is: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  says: "the owner at the block, a contract"
  for:
  - justification
  - notes
- id: "approve-owner"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  data: "0x2f2ff15d4a0c3698e72495f6d49f6ef074f2b34cac5b153c817a7cc37789cccbb873cf5d00000000000000000000000084254da34abe4678017a5bf78506b48490ce4547"
  from: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  is: "0x"
  says: "the owner multisig can approve this endpoint again"
  for: [justification, action]
- id: "approve-other"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  data: "0x2f2ff15d4a0c3698e72495f6d49f6ef074f2b34cac5b153c817a7cc37789cccbb873cf5d00000000000000000000000084254da34abe4678017a5bf78506b48490ce4547"
  from: "0x1111111111111111111111111111111111111111"
  reverts: true
  says: "another account cannot"
  for: [justification, notes]
- id: "new-endpoint"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "isApproved(address)(bool)"
  args: ["0xb1c34a9f630edb880f289683cfac2f923b31c94d"]
  is: true
  says: "the multisig approves a newer endpoint, 0xb1c34a9f"
  for: [justification, notes]
- id: "new-registry"
  call: "0xb1c34a9f630edb880f289683cfac2f923b31c94d"
  fn: "registry()(address)"
  is: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  says: "the newer endpoint uses the same registry"
  for: [justification, notes]
- id: "none-waiting"
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/67e896d501ab281303b64babf8043bfd1f55e4e9/closed-paths/README.md"
  says: "the record of the count: 110 orders accepted here, none waiting"
  for: [justification, notes]
- id: "new-pays-in"
  source: "0xb1c34a9f630edb880f289683cfac2f923b31c94d"
  file: "contracts/BridgeEndpoint.sol"
  lines: [282, 295]
  has: "function transferToUnwrap("
  says: "the newer endpoint has the function that pays an order from the other chain"
  for: [justification, notes]
- id: "new-pays-validated"
  source: "0xb1c34a9f630edb880f289683cfac2f923b31c94d"
  file: "contracts/BridgeEndpoint.sol"
  lines: [310, 328]
  has: "_validateOrder(orderHash, proofs);"
  says: "it checks the validators' signatures, then pays the order at once or stores it to be paid"
  for: [justification, notes]
- id: "owner-quorum"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "numConfirmationsRequired()(uint8)"
  is: "3"
  says: "the owner multisig acts on 3 confirmations"
  for: [justification, evidence-2, action, notes]
- id: "owner-signers"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"]
  is: "6"
  says: "6 accounts hold its signer role"
  for: [justification, evidence-2, action, notes]
- id: "owner-signer-0"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", 0]
  is: "0x7c2d68a54473d20b595ddc68a68027ac4a82e9c9"
  says: "signer 1 of 6"
  for: [justification, notes]
- id: "owner-signer-1"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", 1]
  is: "0xc475da4727ca7806a2c643f685888d0c1748d537"
  says: "signer 2 of 6"
  for: [justification, notes]
- id: "owner-signer-2"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", 2]
  is: "0xf289bbc3207322bb5531b041540ad2119c01adc2"
  says: "signer 3 of 6"
  for: [justification, notes]
- id: "owner-signer-3"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", 3]
  is: "0xdba6716a3894932518351bec639e2afabe252d7c"
  says: "signer 4 of 6"
  for: [justification, notes]
- id: "owner-signer-4"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", 4]
  is: "0x321f7d116f980fac4415262e50f674effd5ff58d"
  says: "signer 5 of 6"
  for: [justification, notes]
- id: "owner-signer-5"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "getRoleMember(bytes32,uint256)(address)"
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", 5]
  is: "0x5f8be531342d5421a980fa3c796d4c14f4a671e9"
  says: "signer 6 of 6"
  for: [justification, notes]
- id: "owner-execute"
  source: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  file: "contracts/MultisigWallet.sol"
  line: 167
  has: "transaction.numConfirmations >= numConfirmationsRequired"
  says: "the multisig executes a transaction only with that many confirmations"
  for: [justification, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: _validateOrder recovers each proof with ECDSA (328-332) and needs 4 validators; the registry refuses this endpoint (setOrderSent reverts ALX#400) and the 3-of-6 owner has not approved it"
  claims: "ad435e054892814a78fdeee65a735ab43253eaf2151f6e2b36fe994272dade1b"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: '3-of-6' now backed: numConfirmationsRequired 3, six signer-role members read, execute gated by source; the closed-path guard checks pass; LOW holds; only 'none waiting' is a skipped record"
  claims: "0c287a9848071673d074c85c327c110e555d8265b6de292bd93fcd64b9cba631"
related:
- bridgeendpoint-84254da3-rotate-signer-before-migrating
---

## What happens

This bridge endpoint releases tokens when 4 registry validators sign an order with ECDSA. The registry refuses it today, so a forged order takes nothing. If the registry's owners approve it, four derived keys and the relayer's could release tokens.

## Evidence

- The [verified source](https://etherscan.io/address/0x84254da34abe4678017a5bf78506b48490ce4547#code) recovers each proof with ECDSA and requires a validator-role signer for at least four proofs.
- The [registry](https://etherscan.io/address/0x13b72a19e221275d3d18ed4d9235f8f859626673#code) holds 10 validators, requires 4; its 3-of-6 owner can replace them but has not approved this endpoint.

## Reviewer notes

### Mechanism

transferToUnwrap (BridgeEndpoint.sol lines 191-205) requires the relayer role and the token's approved-token role, then calls _validateOrder (lines 308-337): it needs registry.requiredValidators() proofs (lines 312-315); each proof's signer must hold VALIDATOR_ROLE (lines 324-327) and equal ECDSA.recover(orderHash, signature) (lines 328-332). OZ ECDSA.recover uses ecrecover (ECDSA.sol line 139) and reverts when it returns address(0) (line 27). BridgeRegistry stores the 10-member VALIDATOR_ROLE set and requiredValidators 4; its owner, the 0x65df... MultisigWallet (3-of-6), can call onlyOwner grantValidators (BridgeRegistry.sol lines 161-165), revokeValidators (167-171) and setRequiredValidators (97-107). The multisig can call grantRole(APPROVED_ROLE, endpoint) through executeTransaction (lines 96-105, 161-187) to restart it. Rated LOW (exposure rubric; the three conditions for a closed path, the census on #5908): the registry refuses the endpoint, only its owner multisig can approve it again, and nobody is stranded, since the multisig moved its approval to a newer endpoint, 0xb1c34a9f, on the same registry. An order from the other chain is checked against that registry, so its validators can have the newer endpoint pay it (transferToUnwrap, BridgeEndpoint.sol 282-329 there). Whoever waits on the other chain has that way out. Here none waits: of 110 accepted orders, 68 are marked sent and 42 were minted to the receiver or the time lock.

### Checks

- eth_getCode at block 26,700,000: 13,671 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x65dfacfd08afdd1cc02caf3de411661603394090
- Sourcify for 0x84254da34abe4678017a5bf78506b48490ce4547: verified, name BridgeEndpoint
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader.
- 2026-12-28: LOW kept under the three conditions for a closed path (the census on #5908): the reason now names the guard, who can lift it, and why nobody waits behind it.
- 2026-12-28: LOW kept by the census's ruling of 04:31 UTC on #5908: added the source lines by which the approved newer endpoint pays orders from the other chain.
- 2026-12-28: checks read the owner multisig's six signers and its threshold of three (the census on #5996).
