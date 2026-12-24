---
id: energybridge-5dded30f-signer-quorum
format: 2
title: "Energy Web bridge pays EWT on nine authors' ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Nine forged author keys release the EWT held; the owner Safe can upgrade the bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x5dded30f8cd557257ccdc4a530cb77ac45f0259d"
  name: "EnergyBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5dded30f8cd557257ccdc4a530cb77ac45f0259d#code
  proxy_of: "0xa9d38ccaadefeac4cea38d00c411254cdda59386"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xfcf8a271d96b8e09e840d025feb33fd0b4e5d37a"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge so that a payout also needs a post-quantum signature."
evidence_level: source
checks:
- id: "ecdsa"
  source: "0xa9d38ccaadefeac4cea38d00c411254cdda59386"
  file: "contracts/EnergyBridge.sol"
  line: 569
  has: "t1AddressToId[ecrecover(msgHash, v, r, s)]"
  says: "each confirmation is recovered with ecrecover and mapped to an author id by its address"
  for:
  - evidence-1
  - what
- id: "explicit"
  source: "0xa9d38ccaadefeac4cea38d00c411254cdda59386"
  file: "contracts/EnergyBridge.sol"
  lines: [635, 637]
  has: "For lowers all confirmations are explicit"
  says: "for lowers every confirmation is a recovered signature"
  for:
  - evidence-1
- id: "claim"
  source: "0xa9d38ccaadefeac4cea38d00c411254cdda59386"
  file: "contracts/EnergyBridge.sol"
  line: 548
  has: "_verifyConfirmations(true, proofHash, lowerProof[LOWER_DATA_LENGTH:]);"
  says: "a lower (claim or revert) is verified against the authors' confirmations"
  for:
  - evidence-1
  - what
- id: "quorum"
  source: "0xa9d38ccaadefeac4cea38d00c411254cdda59386"
  file: "contracts/EnergyBridge.sol"
  line: 574
  has: "required = (numActiveAuthors * 2 + 2) / 3;"
  says: "two thirds of the active authors, rounded up, must confirm"
  for:
  - evidence-1
  - what
- id: "remove"
  source: "0xa9d38ccaadefeac4cea38d00c411254cdda59386"
  file: "contracts/EnergyBridge.sol"
  lines: [236, 263]
  has: "function removeAuthor("
  says: "removeAuthor revokes an author when the other authors confirm"
  for:
  - evidence-2
- id: "add"
  source: "0xa9d38ccaadefeac4cea38d00c411254cdda59386"
  file: "contracts/EnergyBridge.sol"
  lines: [207, 231]
  has: "function addAuthor("
  says: "addAuthor adds a new author with a new key when the authors confirm"
  for:
  - evidence-2
- id: "upgrade"
  source: "0xa9d38ccaadefeac4cea38d00c411254cdda59386"
  file: "contracts/EnergyBridge.sol"
  line: 442
  has: "function _authorizeUpgrade(address newImplementation) internal override onlyOwner {"
  says: "the owner can upgrade the implementation"
  for:
  - evidence-2
  - justification
  - action
- id: "owner"
  call: "0x5dded30f8cd557257ccdc4a530cb77ac45f0259d"
  fn: "owner()(address)"
  is: "0xfcf8a271d96b8e09e840d025feb33fd0b4e5d37a"
  says: "the owner at the block"
  for:
  - evidence-2
  - justification
  - action
- id: "active"
  call: "0x5dded30f8cd557257ccdc4a530cb77ac45f0259d"
  fn: "numActiveAuthors()(uint256)"
  is: 13
  says: "13 authors are active at the block, so 9 confirmations are required"
  for:
  - what
- id: "held"
  call: "0xb66a5d30d04f076e78ffb0d045c55846fdcde928"
  fn: "balanceOf(address)(uint256)"
  args: ["0x5dded30f8cd557257ccdc4a530cb77ac45f0259d"]
  is: 67967047904379729109150120
  says: "it holds 67,967,047.9 ERC1967Proxy -> 0x0f469c1105994c10115cc9ab115302008e72399f EnergyWebToken at the block"
  for:
  - what
  - whose
- id: "threshold"
  call: "0xfcf8a271d96b8e09e840d025feb33fd0b4e5d37a"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the owner is a Safe that needs 3 owner signatures"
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
- energybridge-5dded30f-rotate-signer-before-migrating
---

## What happens

This bridge holds the EWT that users moved to Energy Web's network, and pays it back when nine of its 13 active authors sign with ECDSA. A quantum attacker who derives nine keys can pay itself all of it.

## Evidence

- [claimLower](https://etherscan.io/address/0xa9d38ccaadefeac4cea38d00c411254cdda59386#code) needs ECDSA signatures from two thirds of the active authors and maps each recovered address to an author.
- [removeAuthor and addAuthor](https://etherscan.io/address/0xa9d38ccaadefeac4cea38d00c411254cdda59386#code) replace an author when the others confirm; the owner, a Safe that needs 3 owner signatures, can also upgrade the bridge.

## Reviewer notes

### Mechanism

claimLower (line 376) and revertLower call _processLower, which calls _verifyConfirmations(true, ...) (line 548). With five active authors migrated, eight remain and lowers fail with BadConfirmations. For addAuthor, removeAuthor, publishRoot and triggerGrowth the sender's own author id counts without a signature (line 641), so a migrated author still confirms those by sending the transaction itself. An author's T1 address is linked to its id for good and its T2 key cannot change (line 226), so rotating means removeAuthor (refused at 4 or fewer active authors, line 250) and addAuthor of a new author with a fresh T1 and T2 key. The owner, a Safe that needs 3 owner signatures, can upgrade the UUPS implementation (line 442). Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the owner Safe.

### Checks

- eth_getCode at block 26,700,000: 170 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xa9d38ccaadefeac4cea38d00c411254cdda59386
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0xfcf8a271d96b8e09e840d025feb33fd0b4e5d37a
- the verified source of 0xa9d38ccaadefeac4cea38d00c411254cdda59386 can upgrade: _authorizeUpgrade in EnergyBridge does not always revert
- Sourcify for 0x5dded30f8cd557257ccdc4a530cb77ac45f0259d: verified, name ERC1967Proxy
- Sourcify for 0xa9d38ccaadefeac4cea38d00c411254cdda59386: verified, name EnergyBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
