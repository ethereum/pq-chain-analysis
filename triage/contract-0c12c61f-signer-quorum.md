---
id: contract-0c12c61f-signer-quorum
format: 2
title: "Haneul bridge committee approves releases with one ECDSA key"
status: candidate
severity: MEDIUM
justification: "One forged member key passes any release once the bridge is unpaused; an upgrade needs that member's signature."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0c12c61f4ff052d4203a81123aebe3acc0fd7dcd"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0c12c61f4ff052d4203a81123aebe3acc0fd7dcd#code
  proxy_of: "0x9e94f530b1ac1064ebcfb2fb9dd1520b4ed3d369"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Sign an upgrade that checks post-quantum signatures before the bridge reopens."
evidence_level: bytecode
checks:
- id: "hanuel"
  bytecode: "0x9e94f530b1ac1064ebcfb2fb9dd1520b4ed3d369"
  has: "48414e45554c5f4252494447455f4d455353414745"
  says: "the code hashes messages under the label HANEUL_BRIDGE_MESSAGE"
  for:
  - evidence-1
- id: "ecrecover"
  bytecode: "0x9e94f530b1ac1064ebcfb2fb9dd1520b4ed3d369"
  has: "6020604051602081039080840390855afa"
  says: "the code calls the ecrecover precompile with all remaining gas"
  for:
  - evidence-1
  - what
- id: "siglen"
  call: "0x0c12c61f4ff052d4203a81123aebe3acc0fd7dcd"
  fn: "verifySignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))"
  args: [["0x11111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111"], [1, 0, 0, 12, "0x"]]
  reverts_with: "BridgeCommittee: Invalid signature length"
  says: "a 64-byte signature is refused before recovery: the ECDSA path takes 65 bytes"
  for:
  - evidence-1
- id: "nostake"
  call: "0x0c12c61f4ff052d4203a81123aebe3acc0fd7dcd"
  fn: "verifySignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))"
  args: [["0xf0262bd2e9d85a4e52757b2ed1a7f44c62136951b3e079bc38613fd68928bdce234b4ba834cc58f8e5e1690cd5957f3ce6557696ec1d9b3d15f0554d4e571ef51b"], [1, 0, 0, 12, "0x"]]
  reverts_with: "BridgeCommittee: Signer has no stake"
  says: "a signature recovering an address with no stake is refused"
  for:
  - evidence-1
- id: "stake"
  call: "0x0c12c61f4ff052d4203a81123aebe3acc0fd7dcd"
  fn: "committeeStake(address)(uint16)"
  args: ["0x3a2da75b23968b4eae2afe481e4b9e498e416b1e"]
  is: 10000
  says: "the member 0x3a2da75b… holds 10,000 stake"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "committee-self"
  call: "0x0c12c61f4ff052d4203a81123aebe3acc0fd7dcd"
  fn: "committee()(address)"
  is: "0x0c12c61f4ff052d4203a81123aebe3acc0fd7dcd"
  says: "the contract records itself as the committee it checks"
  for:
  - what
- id: "config"
  call: "0x0c12c61f4ff052d4203a81123aebe3acc0fd7dcd"
  fn: "config()(address)"
  is: "0x0bb1ea971ce2f995413646422105d27b08cfc7d8"
  says: "its config is 0x0bb1ea971ce2f995413646422105d27b08cfc7d8"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- bridgecommittee-0c12c61f-rotate-signer-before-migrating
---

## What happens

This committee checks the signatures that the Haneul bridge needs to release tokens. It recovers each signer with ECDSA and adds up stake; one member has 10,000, enough alone. A quantum attacker who derives that key can approve releases and upgrades.

## Evidence

- [The implementation](https://etherscan.io/address/0x9e94f530b1ac1064ebcfb2fb9dd1520b4ed3d369#code) recovers each 65-byte signature with ecrecover and requires a stored stake;.
- One [member](https://etherscan.io/address/0x3a2da75b23968b4eae2afe481e4b9e498e416b1e) holds 10,000 stake; a transfer needs 3,334 and an upgrade 5,001.

## Reviewer notes

### Mechanism

The proxy 0x0c12c61f runs unverified BridgeCommittee code 0x9e94f530. initialize(address[],uint16[],uint16) writes committeeStake and committeeIndex once (Initializable slot 1); initializeConfig sets config 0x0bb1ea97 once. updateBlocklistWithSignatures (type 1) sets blocklist flags only. upgradeWithSignatures (type 5) checks signatures, chainID 12 and nonce, sets the upgrade flag in slot 2, then upgradeToAndCall installs new code; a direct upgradeToAndCall reverts Unauthorized upgrade. Creation 0xb67f6f5d... initialized the proxy with one member 0x3a2da75b..., stake 10,000, minimum 3,334. HaneulBridge proxy 0xBbc09582... records this committee and calls verifySignatures in transferBridgedTokensWithSignatures (type 0), executeEmergencyOpWithSignatures (type 2: 0x00 pauses, 0x01 unpauses) and upgradeWithSignatures (type 5); all three reach the check from an unrelated sender. Rated MEDIUM (exposure rubric, step 3): an upgrade that the committee signs.

### Checks

- eth_getCode at block 26,700,000: 212 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x9e94f530b1ac1064ebcfb2fb9dd1520b4ed3d369
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- Sourcify for 0x0c12c61f4ff052d4203a81123aebe3acc0fd7dcd: verified, name ERC1967Proxy
- Sourcify and Etherscan for 0x9e94f530b1ac1064ebcfb2fb9dd1520b4ed3d369: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

### Questions

- Is the implementation 0x9e94f530b1ac1064ebcfb2fb9dd1520b4ed3d369 upgradeable? The tool did not follow its upgrade path (its source is not verified); upgradeable says yes until a person reads it.
