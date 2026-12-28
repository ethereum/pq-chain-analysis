---
id: bridgeendpointwithswap-2df927f8-signer-quorum
format: 2
title: "ALEX swap endpoint would release on four validators' ECDSA keys"
status: confirmed
severity: LOW
justification: "The registry refuses this endpoint; only its 3-of-6 owner can approve it. A newer endpoint serves the bridge now."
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
- id: "registry"
  call: "0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4"
  fn: "registry()(address)"
  is: "0x13b72A19e221275D3d18ed4D9235F8F859626673"
  says: "this endpoint uses the registry 0x13b7…6673"
  for:
  - notes
  - justification
- id: "revert"
  call: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "setOrderValidatedBy(bytes32,address,bool)()"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001", "0x2AdeE869D14C6B0a4a6e847Df4a8C384aD746Df4", true]
  from: "0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4"
  reverts_with: "ALX#400"
  says: "the registry refuses this endpoint's order marking with NOT_AUTHORIZED"
  for:
  - notes
  - justification
- id: "sel-grant"
  selector: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "grantValidators(address[])"
  says: "the deployed registry has grantValidators"
  for:
  - notes
  - justification
- id: "sel-revoke"
  selector: "0x13b72a19e221275d3d18ed4d9235f8f859626673"
  fn: "revokeValidators(address[])"
  says: "the deployed registry has revokeValidators"
  for:
  - notes
  - justification
- id: "msig-live"
  nonce: "0xf289bbc3207322bb5531b041540ad2119c01adc2"
  min: 183
  says: "a signer of the owner multisig has sent transactions"
  for:
  - notes
  - justification
- id: "approve-owner"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  data: "0x2f2ff15d4a0c3698e72495f6d49f6ef074f2b34cac5b153c817a7cc37789cccbb873cf5d0000000000000000000000002df927f8b46d74142fa3ddbd0626c1dcc93d4ee4"
  from: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  is: "0x"
  says: "the owner multisig can approve this endpoint again"
  for: [justification, action]
- id: "approve-other"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  data: "0x2f2ff15d4a0c3698e72495f6d49f6ef074f2b34cac5b153c817a7cc37789cccbb873cf5d0000000000000000000000002df927f8b46d74142fa3ddbd0626c1dcc93d4ee4"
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
  says: "the record of the count: 22 orders accepted here, none waiting"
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
  for: [justification, action, notes]
- id: "owner-signers"
  call: "0x65dfacfd08afdd1cc02caf3de411661603394090"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70"]
  is: "6"
  says: "6 accounts hold its signer role"
  for: [justification, action, notes]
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
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateOrder needs 4 registry validators; the registry refuses this unapproved endpoint, so orders revert until the owner multisig approves it"
  claims: "926f56f5e342036ca23cf85a1ee515ef9f8fcc41dc228e3b1ec9f07253d48165"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: '3-of-6' now backed: numConfirmationsRequired 3, six signer-role members read, execute gated by source; guard checks pass; LOW holds; only 'none waiting' is a skipped record"
  claims: "26564c0ceec8d0237f5f730571f33c5daabbd0bba5d60d46fcb39675ecf0d971"
related:
- bridgeendpointwithswap-2df927f8-rotate-signer-before-migrating
---

## What happens

This bridge endpoint releases and swaps tokens when 4 registry validators sign an order with ECDSA. The registry's owner has not approved it, so a forged order takes nothing today. Once approved, four derived keys could release tokens.

## Evidence

- [_validateOrder](https://etherscan.io/address/0x2df927f8b46d74142fa3ddbd0626c1dcc93d4ee4#code) requires each signer to hold the registry's validator role and to equal the ECDSA-recovered address.

## Reviewer notes

### Mechanism

transferToSwap (BridgeEndpointWithSwap) and transferToUnwrap (BridgeEndpoint) hash the order with EIP-712 and call _validateOrder (BridgeEndpoint.sol, lines 420-449). Those registry functions are onlyApproved: the registry owner, MultisigWallet 0x65df…4090, must answer isApproved(msg.sender). The multisig (3 of 6 signers, four of which have sent transactions) can grant this endpoint APPROVED_ROLE through a transaction it executes itself, and so restart it. The registry owner rotates validators with grantValidators and revokeValidators (BridgeRegistry.sol, lines 161-171). Rated LOW (exposure rubric; the three conditions for a closed path, the census on #5908): the registry refuses the endpoint, only its owner multisig can approve it again, and nobody is stranded, since the multisig moved its approval to a newer endpoint, 0xb1c34a9f, on the same registry. An order from the other chain is checked against that registry, so its validators can have the newer endpoint pay it (transferToUnwrap, BridgeEndpoint.sol 282-329 there). Whoever waits on the other chain has that way out. Here none waits: of 22 accepted orders, 10 are marked sent and 12 were minted to the receiver or the time lock. The path is dormant at the block: the registry refuses this endpoint's order marking, so every signed order reverts, until the owner multisig, whose signers are live, approves it.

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

- 2026-12-24: confirmed by a second reader: the registry, its approval and the owner multisig read at the block; LOW kept (exposure rubric, step 3: nothing can be released through the endpoint at the block).
- 2026-12-28: LOW kept under the three conditions for a closed path (the census on #5908): the reason now names the guard, who can lift it, and why nobody waits behind it.
- 2026-12-28: LOW kept by the census's ruling of 04:31 UTC on #5908: added the source lines by which the approved newer endpoint pays orders from the other chain.
- 2026-12-28: checks read the owner multisig's six signers and its threshold of three (the census on #5996).
