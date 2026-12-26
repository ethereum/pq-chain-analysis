---
id: energybridge-5dded30f-signer-quorum
format: 2
title: "Energy Web bridge pays EWT on nine authors' ECDSA keys"
status: confirmed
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
- id: "not-paused"
  call: "0x5dded30f8cd557257ccdc4a530cb77ac45f0259d"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for:
  - what
- id: "lowering-on"
  call: "0x5dded30f8cd557257ccdc4a530cb77ac45f0259d"
  fn: "loweringEnabled()(bool)"
  is: true
  says: "lowering is enabled at the block"
  for:
  - what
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
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EnergyBridge.sol line 569 maps ecrecover to author ids and line 574 needs two thirds of 13 active authors; not paused, lowering on, and the EWT balance reads 67.97M"
  claims: "8b67de6213944bc91aeb20bf70d25bdd5a6f0850934c4304b002b78582db2734"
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

claimLower (line 376) and revertLower call _processLower, which calls _verifyConfirmations(true, ...) (line 548): for lowers every confirmation is an ecrecover mapped to an active author's T1 address (lines 569-574), and two thirds of the active authors, nine of 13, must confirm. The bridge is not paused and lowering is enabled at the block, so the signed path is live. A new author set is ECDSA again (addAuthor, removeAuthor), so rotation does not help. The owner, a Safe that needs 3 owner signatures, can upgrade the UUPS implementation (line 442). Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the owner Safe.

### Checks

- eth_getCode at block 26,700,000: 170 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xa9d38ccaadefeac4cea38d00c411254cdda59386
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0xfcf8a271d96b8e09e840d025feb33fd0b4e5d37a
- the verified source of 0xa9d38ccaadefeac4cea38d00c411254cdda59386 can upgrade: _authorizeUpgrade in EnergyBridge does not always revert
- Sourcify for 0x5dded30f8cd557257ccdc4a530cb77ac45f0259d: verified, name ERC1967Proxy
- Sourcify for 0xa9d38ccaadefeac4cea38d00c411254cdda59386: verified, name EnergyBridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Value: the 67,967,047.9 EWT it holds is not a token of tools/tokens.json, so value.usd is 0; it is what users lifted to Energy Web's network (whose: users).

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the mechanism rewritten for the quantum point, with the pause and lowering guards read.
