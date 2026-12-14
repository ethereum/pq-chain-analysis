---
id: slotieethbscbridge-af323b01-signer-key
format: 2
title: Slotie WATTS bridge mints claimable WATTS on one signer's ECDSA signature
status: confirmed
severity: MEDIUM
justification: One forged signer key mints claimable WATTS at will; no upgrade, so WATTS's admin must give minting to a new bridge.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xaf323b01ed02e45478b9abce1f45f0e393182047"
  name: "SlotieEthBscBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xaf323b01ed02e45478b9abce1f45f0e393182047#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x197f307de4a57608aa63a471c943a2fe15268834"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Pause this bridge and move the WATTS minting rights to one that checks post-quantum signatures.
evidence_level: source
checks:
- id: recover
  source: '0xaf323b01ed02e45478b9abce1f45f0e393182047'
  file: contracts/SlotieEthBscBridge.sol
  line: 113
  has: address result = ECDSA.recover(message, signature);
  says: the signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: match
  source: '0xaf323b01ed02e45478b9abce1f45f0e393182047'
  file: contracts/SlotieEthBscBridge.sol
  line: 114
  has: return (signer == result);
  says: the recovered address must be the stored signer
  for:
  - what
  - evidence-1
- id: handle
  source: '0xaf323b01ed02e45478b9abce1f45f0e393182047'
  file: contracts/SlotieEthBscBridge.sol
  line: 102
  has: require(verifySignature(user, amount, randomHex, signature), "SIGNATURE NOT VERIFIED");
  says: receiving WATTS requires that signature check
  for:
  - what
  - evidence-1
- id: mint
  source: '0xaf323b01ed02e45478b9abce1f45f0e393182047'
  file: contracts/SlotieEthBscBridge.sol
  line: 105
  has: watts.mintClaimable(user, amount);
  says: a signed receipt mints claimable WATTS to the user named
  for:
  - what
  - evidence-2
  - justification
- id: self
  source: '0xaf323b01ed02e45478b9abce1f45f0e393182047'
  file: contracts/SlotieEthBscBridge.sol
  line: 80
  has: _handleReceive(msg.sender, amount, randomHex, signature);
  says: anyone can receive for itself with a signature naming it
  for:
  - what
  - evidence-2
- id: burn
  source: '0xaf323b01ed02e45478b9abce1f45f0e393182047'
  file: contracts/SlotieEthBscBridge.sol
  line: 74
  has: _burnWatts(amount);
  says: holders burn WATTS here to bridge them to the other chain
  for:
  - whose
  - evidence-2
- id: setter
  source: '0xaf323b01ed02e45478b9abce1f45f0e393182047'
  file: contracts/SlotieEthBscBridge.sol
  line: 58
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner replaces the signer, with another ECDSA key
  for:
  - evidence-3
  - notes
- id: pause
  source: '0xaf323b01ed02e45478b9abce1f45f0e393182047'
  file: contracts/SlotieEthBscBridge.sol
  line: 62
  has: function pause() external onlyOwner {
  says: the owner can pause the bridge
  for:
  - evidence-3
  - action
- id: paused
  call: '0xaf323b01ed02e45478b9abce1f45f0e393182047'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused
  for:
  - notes
- id: mintok
  call: '0x5058b77cbd029f56a11bd56326519e3ec0081cd0'
  fn: mintClaimable(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xaf323b01ed02e45478b9abce1f45f0e393182047'
  is: ''
  says: WATTS lets this bridge mint claimable WATTS at the block
  for:
  - what
  - notes
- id: mintother
  call: '0x5058b77cbd029f56a11bd56326519e3ec0081cd0'
  fn: mintClaimable(address,uint256)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: another caller cannot mint
  for:
  - notes
- id: noupgrade
  source: '0xaf323b01ed02e45478b9abce1f45f0e393182047'
  file: contracts/SlotieEthBscBridge.sol
  line: 24
  has: contract SlotieEthBscBridge is Ownable, Pausable {
  says: the bridge inherits no upgrade mechanism
  for:
  - evidence-3
  - justification
  - upgradeable
- id: wattsadmin
  call: '0x5058b77cbd029f56a11bd56326519e3ec0081cd0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x197f307de4a57608aa63a471c943a2fe15268834'
  is: true
  says: the bridge's owner holds WATTS's admin role, so it can move the minter role to another bridge
  for:
  - justification
  - action
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-75f5-7758-8658-351f94a2aa31, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settles: source lines 102-114 show ECDSA.recover against the stored signer gating watts.mintClaimable, and the node reads the bridge unpaused with the minter role live at the block."
  claims: "ffa6d238ee2c10822658e242b346f252bced1db17bf13413bb9e968ba138f471"
related: []
---

## What happens

This bridge mints claimable WATTS to a user when one stored signer signs the user, amount and a random id with ECDSA; holders burn WATTS here to bridge out. A quantum attacker who derives the signer key can sign receipts that mint any amount of WATTS to itself.

## Evidence

- [verifySignature](https://etherscan.io/address/0xaf323b01ed02e45478b9abce1f45f0e393182047#code) recovers the signature with ECDSA and compares it with the stored signer.
- [receiveWatts](https://etherscan.io/address/0xaf323b01ed02e45478b9abce1f45f0e393182047#code) then mints claimable WATTS to the caller for the signed amount.
- The [bridge](https://etherscan.io/address/0xaf323b01ed02e45478b9abce1f45f0e393182047#code) has no upgrade; setSigner installs only another ECDSA key, and the owner can pause it.

## Reviewer notes

### Mechanism

receiveWatts (SlotieEthBscBridge.sol 79-81, whenNotPaused) and operatorReceivewatts call _handleReceive (100-108): refuse a used random id, require verifySignature (110-115: ECDSA over the eth-signed hash of user, amount and id, equal to signer), then watts.mintClaimable(user, amount). bridgeWatts (70-77) burns holders' WATTS. setSigner (58), pause (62) and setWattsAddress are onlyOwner; the contract inherits Ownable and Pausable, with no upgrade. At the block the bridge is not paused, and WATTS accepts mintClaimable from it and refuses another caller. The bridge's owner holds WATTS's admin role, so it can revoke this bridge's minter role and grant it to a new bridge. Rated MEDIUM (exposure rubric, step 3): no upgrade; the fix is moving the mint right to a new bridge.

### Checks

- eth_getCode at block 26,600,000: 5,664 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,600,000: 0x197f307de4a57608aa63a471c943a2fe15268834
- Sourcify/Blockscout for 0xaf323b01ed02e45478b9abce1f45f0e393182047: verified, name SlotieEthBscBridge
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0
- Project left empty: no check names the team.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked by a second reader (task #1578): upgradeable set to no from the source, WATTS admin role read for the fix; MEDIUM kept, confirmed.
