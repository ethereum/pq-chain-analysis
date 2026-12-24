---
id: diamond-54c55369-signer-quorum
format: 2
title: "Second Octus vault pays out on nine relays' ECDSA signatures"
status: candidate
severity: MEDIUM
justification: "Forged relay keys withdraw what the vault holds once a new relay round opens; its admin can upgrade it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x54c55369a6900731d22eacb0df7c0253cf19dfff"
  name: "Diamond"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x54c55369a6900731d22eacb0df7c0253cf19dfff#code
  proxy_of: "0x3fe3996773a909901ae961e3f0a5e7c70168789e"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x5889d26ad270540e315b028dd39ae0ecb3de6179"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the vault so that a withdrawal also needs a post-quantum check of the relays."
evidence_level: source
checks:
- id: "bridge"
  call: "0x54c55369a6900731d22eacb0df7c0253cf19dfff"
  fn: "bridge()(address)"
  is: "0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a"
  says: "the bridge that checks the relays"
  for:
  - what
  - evidence-1
- id: "last"
  call: "0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a"
  fn: "lastRound()(uint32)"
  is: 241
  says: "round 241 is the last one set"
  for:
  - what
  - evidence-2
- id: "round"
  call: "0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a"
  data: "0x79a6d51f00000000000000000000000000000000000000000000000000000000000000f1"
  is: "0x000000000000000000000000000000000000000000000000000000006ac4e8b6000000000000000000000000000000000000000000000000000000006ad75db6000000000000000000000000000000000000000000000000000000000000000d0000000000000000000000000000000000000000000000000000000000000009"
  says: "round 241 has 13 relays and needs 9 signatures"
  for:
  - what
  - evidence-2
- id: "rotten"
  call: "0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a"
  fn: "isRoundRotten(uint32)(bool)"
  args: [241]
  is: true
  says: "the round has expired at the block"
  for:
  - what
  - evidence-2
  - justification
- id: "submitter"
  call: "0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a"
  fn: "roundSubmitter()(address)"
  is: "0xe29b04b9c6712080f79b2dac5211b18b279d5de0"
  says: "the account that can open the next round"
  for:
  - evidence-2
  - notes
- id: "admin"
  storage: "0x54c55369a6900731d22eacb0df7c0253cf19dfff"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000005889d26ad270540e315b028dd39ae0ecb3de6179"
  says: "the proxy has an admin contract that can upgrade it"
  for:
  - justification
  - action
  - notes
- id: "gov"
  call: "0x54c55369a6900731d22eacb0df7c0253cf19dfff"
  fn: "governance()(address)"
  is: "0xe29b04b9c6712080f79b2dac5211b18b279d5de0"
  says: "the governance account"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This vault pays withdrawals that enough relays of its bridge's current round have signed with ECDSA; the last round needs 9 of 13. That round has expired, so nothing passes until a new one opens. Then a quantum attacker who derives nine keys can empty the vault.

## Evidence

- The vault asks [its bridge](https://etherscan.io/address/0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a) to check the relays' signatures.
- [Round 241](https://etherscan.io/address/0xf4404070f63a7e19be0b1dd89a5fb88e12c0173a) of the bridge has 13 relays, needs 9 signatures and has expired; the round submitter can open the next.

## Reviewer notes

### Mechanism

The vault is a diamond. Its withdraw facet passes the payload and signatures to the bridge named in bridge(), which recovers each relay's signature with ECDSA and refuses an expired round. The bridge's round submitter can install new relays without signatures. A sister vault, diamond-4ab74015-relay-signatures, runs the same way with a live round. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by its admin.

### Checks

- eth_getCode at block 26,700,000: 2,296 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x3fe3996773a909901ae961e3f0a5e7c70168789e
- EIP-1967 admin slot at block 26,700,000: 0x5889d26ad270540e315b028dd39ae0ecb3de6179
- Sourcify for 0x54c55369a6900731d22eacb0df7c0253cf19dfff: verified, name TransparentUpgradeableProxy
- Sourcify for 0x3fe3996773a909901ae961e3f0a5e7c70168789e: verified, name Diamond
- value at block 26,700,000: 0.00 ETH + 1 priced token = $0
- Ruled out: a way to pass the check without the keys.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
