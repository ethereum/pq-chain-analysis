---
id: contract-3378932e-signer-key
format: 2
title: "Message core accepts messages on one guardian's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged guardian key fakes any message and picks the next guardians; that guardian can sign in a new set."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3378932e90dbf0724edfd470f5b2ead2333d89eb"
  name: "Implementation"
  project:
  label:
  code: verified
  code_url: "https://etherscan.io/address/0xf7c74241c02e649e206838cce6d16b9ba4509021#code"
  proxy_of: "0xf7c74241c02e649e206838cce6d16b9ba4509021"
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
action: "Upgrade the core to check post-quantum guardian signatures."
evidence_level: source
checks:
- id: "ecrecover"
  source: "0xf7c74241c02e649e206838cce6d16b9ba4509021"
  file: "contracts/Messages.sol"
  line: 116
  has: "address signatory = ecrecover(hash, sig.v, sig.r, sig.s);"
  says: "each signature is recovered with ecrecover"
  for:
  - evidence-1
  - what
- id: "compare"
  source: "0xf7c74241c02e649e206838cce6d16b9ba4509021"
  file: "contracts/Messages.sol"
  line: 134
  has: "if(signatory != guardianSet.keys[sig.guardianIndex]){"
  says: "the recovered address is compared with the stored guardian key"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0xf7c74241c02e649e206838cce6d16b9ba4509021"
  file: "contracts/Governance.sol"
  line: 79
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: "a new guardian set can be submitted"
  for:
  - evidence-2
  - justification
  - action
- id: "currentset"
  source: "0xf7c74241c02e649e206838cce6d16b9ba4509021"
  file: "contracts/Governance.sol"
  line: 198
  has: "if (vm.guardianSetIndex != getCurrentGuardianSetIndex()) {"
  says: "governance messages must be signed by the current guardian set"
  for:
  - evidence-2
  - justification
  - action
- id: "set0"
  call: "0x3378932e90dbf0724edfd470f5b2ead2333d89eb"
  fn: "getGuardianSet(uint32)((address[],uint32))"
  args: ["0"]
  is: [["0xe38331ee9c9717ec7c5861b20d95a7dd5a8187cd"], 0]
  says: "set 0 holds one key"
  for:
  - what
- id: "upgrade"
  source: "0xf7c74241c02e649e206838cce6d16b9ba4509021"
  file: "contracts/Governance.sol"
  line: 27
  has: "function submitContractUpgrade(bytes memory _vm) public {"
  says: "a governance message signed by the guardian set upgrades the implementation"
  for:
  - upgradeable
  - justification
  - notes
  - name
- id: "set-index"
  call: "0x3378932e90dbf0724edfd470f5b2ead2333d89eb"
  fn: "getCurrentGuardianSetIndex()(uint32)"
  is: "0"
  says: "the first guardian set is the one in force"
  for:
  - notes
- id: "guardian-code"
  code: "0xe38331ee9c9717ec7c5861b20d95a7dd5a8187cd"
  is: "empty"
  says: "the one guardian key has no code"
  for:
  - notes
- id: "recent-message"
  logs: "0x3378932e90dbf0724edfd470f5b2ead2333d89eb"
  topic: "0x6eb224fb001ed210e379b335e35efe88672a8ce935d981a6896b27ffdf52a3b2"
  from: 26511643
  to: 26511643
  count: 1
  says: "it published a message at block 26,511,643, so it is in use"
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: verifySignatures (Messages.sol 116-134) compares ecrecover with the one stored guardian; upgrade needs that guardian's message; a message at block 26,511,643"
  claims: "badad5a0b0d609c12fcc96169c03da62a69ef5ce26d10e40c61900d5ae0f06d4"
related:
- implementation-3378932e-rotate-signer-before-migrating
---

## What happens

This contract checks messages from other chains against a list of guardians, which holds one key. A quantum attacker who derives that key can fake any message, name itself the next guardian, and deceive every contract that trusts this one.

## Evidence

- [verifySignatures](https://etherscan.io/address/0xf7c74241c02e649e206838cce6d16b9ba4509021#code) recovers each signature with ecrecover and compares it with the guardian key at the given index.
- [submitNewGuardianSet](https://etherscan.io/address/0xf7c74241c02e649e206838cce6d16b9ba4509021#code) installs a new set only for a message signed by the current set.

## Reviewer notes

### Mechanism

setter and currentset show the replacement path. Rated MEDIUM (exposure rubric, step 3): a contract upgrade that the guardian signs. At the block the first set, one key without code and no expiry, is in force, so the check is live. The fix is an upgrade, and the upgrade message must carry the guardian key's own signature. It is in use: its latest message before the block was published at block 26,511,643.

### Checks

- eth_getCode at block 26,700,000: 680 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xf7c74241c02e649e206838cce6d16b9ba4509021
- EIP-1967 admin slot empty; the implementation upgrades itself through submitContractUpgrade, a governance message the guardian set signs
- Routescan: the proxy verified as Wormhole, the implementation as Implementation
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: its source is now verified, so the name, code and source checks follow it; the implementation upgrades through a guardian-signed message, so upgradeable is yes; MEDIUM kept (exposure rubric, step 3).