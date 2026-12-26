---
id: contract-0c12c61f-signer-quorum
format: 2
title: "Haneul bridge committee approves releases with one ECDSA key"
status: confirmed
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
- id: "member-code"
  code: "0x3a2da75b23968b4eae2afe481e4b9e498e416b1e"
  is: "empty"
  says: "the member's account holds no code at the block"
  for:
  - notes
  - justification
  - what
- id: "member-nonce"
  nonce: "0x3a2da75b23968b4eae2afe481e4b9e498e416b1e"
  says: "the member's account has sent no transaction"
  for:
  - notes
  - justification
  - what
  min: 0
- id: "init-revert"
  call: "0x0c12c61f4ff052d4203a81123aebe3acc0fd7dcd"
  fn: "initialize(address[],uint16[],uint16)"
  args: [["0x0000000000000000000000000000000000000001"], [1], 1]
  reverts_with: "0xf92ee8a9"
  says: "a second initialize reverts InvalidInitialization"
  for:
  - notes
  - justification
  - what
- id: "upgrade-gated"
  call: "0x0c12c61f4ff052d4203a81123aebe3acc0fd7dcd"
  fn: "upgradeToAndCall(address,bytes)"
  args: ["0x0000000000000000000000000000000000000002", "0x"]
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "CommitteeUpgradeable: Unauthorized upgrade"
  says: "a direct upgrade from an unrelated sender is refused"
  for:
  - notes
  - justification
  - what
- id: "upgrade-flag"
  storage: "0x0c12c61f4ff052d4203a81123aebe3acc0fd7dcd"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000002"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the upgrade flag in slot 2 is clear at the block"
  for:
  - notes
  - justification
  - what
- id: "upgrade-sig"
  call: "0x0c12c61f4ff052d4203a81123aebe3acc0fd7dcd"
  fn: "upgradeWithSignatures(bytes[],(uint8,uint8,uint64,uint8,bytes))"
  args: [[], [5, 0, 0, 12, "0x"]]
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "BridgeCommittee: Insufficient stake amount"
  says: "a signed upgrade with no signatures stops at the stake check"
  for:
  - notes
  - justification
  - what
- id: "type0-ok"
  call: "0x0c12c61f4ff052d4203a81123aebe3acc0fd7dcd"
  data: "0xf188949c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041220d56db2dc8fd6e1ed429884d3f1c0b7e33bc4b45aa530bd2aa2f0aef7117504ddfe00e04c6f7cb8d723f00ca9999eb54467cc1ba8fbe051d7d44a6d736c5ee1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000"
  override:
    "0x0c12c61f4ff052d4203a81123aebe3acc0fd7dcd":
      stateDiff:
        "0x9c35da83f88043b3115f30d93beacec49ca14b6238430bdff196a249c29baa80": "0x0000000000000000000000000000000000000000000000000000000000000d06"
  is: "0x"
  says: "a transfer message passes at 3,334 stake"
  for:
  - notes
  - justification
  - what
- id: "type5-ok"
  call: "0x0c12c61f4ff052d4203a81123aebe3acc0fd7dcd"
  data: "0xf188949c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004103f8ae130f0898e7a512c49db084e150ec025b846cc3b056d2de0e2e31fafbc7062a591903b758488b295a44e6b488474f48939681a7bc86bcd93625e035d8501b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000000"
  override:
    "0x0c12c61f4ff052d4203a81123aebe3acc0fd7dcd":
      stateDiff:
        "0x9c35da83f88043b3115f30d93beacec49ca14b6238430bdff196a249c29baa80": "0x0000000000000000000000000000000000000000000000000000000000001389"
  is: "0x"
  says: "an upgrade message passes at 5,001 stake"
  for:
  - notes
  - justification
  - what
- id: "bridge-committee"
  call: "0xbbc09582e1251e40643b234e9a06bca8dd517fb5"
  fn: "committee()(address)"
  is: "0x0c12c61f4ff052d4203a81123aebe3acc0fd7dcd"
  says: "the Haneul bridge records this address as its committee"
  for:
  - notes
  - justification
  - what
- id: "bridge-paused"
  call: "0xbbc09582e1251e40643b234e9a06bca8dd517fb5"
  fn: "paused()(bool)"
  is: true
  says: "the bridge is paused at the block"
  for:
  - notes
  - justification
  - what
- id: "bridge-unpause"
  call: "0xbbc09582e1251e40643b234e9a06bca8dd517fb5"
  data: "0xa6f740f60000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004109642c9613a1b0715bf0f6f08a30627d922bb0976b9e22a92df1435ed54fc9212daefd269ef64a726ba1556694ecb49496336c68128e3c856b8831675d578a9b1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000010100000000000000000000000000000000000000000000000000000000000000"
  override:
    "0x0c12c61f4ff052d4203a81123aebe3acc0fd7dcd":
      stateDiff:
        "0x9c35da83f88043b3115f30d93beacec49ca14b6238430bdff196a249c29baa80": "0x0000000000000000000000000000000000000000000000000000000000001389"
  is: "0x"
  says: "the bridge's unpause op (payload 0x01) passes at 5,001 stake while paused"
  for:
  - notes
  - justification
  - what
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
  note: "tools/verify_card.py, another model, from --prepare: Bytecode read: one member key with all stake; upgrade only by signed message; bridge paused but the same key signs unpause; MEDIUM per step 3."
  claims: "c8c5e71611b71a0703bed4541792a04f02b143ae6cc7f52d291306af18979e7a"
related:
- bridgecommittee-0c12c61f-rotate-signer-before-migrating
---

## What happens

This committee checks the signatures that the Haneul bridge needs to release tokens. It recovers each signer with ECDSA and adds up stake; one member has 10,000, enough alone. A quantum attacker who derives that key can approve releases and upgrades.

## Evidence

- [The implementation](https://etherscan.io/address/0x9e94f530b1ac1064ebcfb2fb9dd1520b4ed3d369#code) recovers each 65-byte signature with ecrecover and requires a stored stake.
- One [member](https://etherscan.io/address/0x3a2da75b23968b4eae2afe481e4b9e498e416b1e) holds 10,000 stake; a transfer needs 3,334 and an upgrade 5,001.

## Reviewer notes

### Mechanism

The proxy 0x0c12c61f runs unverified BridgeCommittee code 0x9e94f530. initialize(address[],uint16[],uint16) writes committeeStake and committeeIndex once (Initializable slot 1); initializeConfig sets config 0x0bb1ea97 once. updateBlocklistWithSignatures (type 1) sets blocklist flags only. upgradeWithSignatures (type 5) checks signatures, chainID 12 and nonce, sets the upgrade flag in slot 2, then upgradeToAndCall installs new code; a direct upgradeToAndCall reverts Unauthorized upgrade. Creation 0xb67f6f5d... initialized the proxy with one member 0x3a2da75b..., stake 10,000, minimum 3,334. HaneulBridge proxy 0xBbc09582... records this committee and calls verifySignatures in transferBridgedTokensWithSignatures (type 0), executeEmergencyOpWithSignatures (type 2: 0x00 pauses, 0x01 unpauses) and upgradeWithSignatures (type 5); all three reach the check from an unrelated sender. Rated MEDIUM (exposure rubric, step 3): an upgrade that the committee signs. The implementation is upgradeable only through upgradeWithSignatures: a direct upgradeToAndCall is refused and the upgrade flag is clear at the block. At the block the Haneul bridge records this committee and is paused, but its unpause needs 5,001 stake, which the one member key, a key account without code, holds alone; so a forged key can unpause and release.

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

- 2026-12-24: confirmed by a second reader: the member and its stake, the thresholds, the upgrade gate and the bridge's pause read at the block; the question on the upgrade path answered; MEDIUM kept (exposure rubric, step 3: an upgrade the committee signs).