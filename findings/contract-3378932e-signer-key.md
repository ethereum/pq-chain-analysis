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
  name:
  project:
  label:
  code: "bytecode"
  code_url: "https://etherscan.io/address/0xf7c74241c02e649e206838cce6d16b9ba4509021#code"
  proxy_of: "0xf7c74241c02e649e206838cce6d16b9ba4509021"
  copies: 1
  family:
  upgradeable:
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
  file: "Implementation.sol"
  line: 959
  has: "address signatory = ecrecover(hash, sig.v, sig.r, sig.s);"
  says: "each signature is recovered with ecrecover"
  for:
  - evidence-1
  - what
- id: "compare"
  source: "0xf7c74241c02e649e206838cce6d16b9ba4509021"
  file: "Implementation.sol"
  line: 977
  has: "if(signatory != guardianSet.keys[sig.guardianIndex]){"
  says: "the recovered address is compared with the stored guardian key"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0xf7c74241c02e649e206838cce6d16b9ba4509021"
  file: "Implementation.sol"
  line: 1708
  has: "function submitNewGuardianSet(bytes memory _vm) public {"
  says: "a new guardian set can be submitted"
  for:
  - evidence-2
  - justification
  - action
- id: "currentset"
  source: "0xf7c74241c02e649e206838cce6d16b9ba4509021"
  file: "Implementation.sol"
  line: 1827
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
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: One guardian key checks messages and signs the next set and a core upgrade; that upgrade by its own governance can change the scheme, so MEDIUM holds."
  claims: "fe9b700886d6f4950aa5b8ce724ce70751ef322c798b7f4c4bfff7a8306a6d07"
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

setter and currentset show the replacement path. Rated MEDIUM (exposure rubric, step 3): a contract upgrade that the guardian signs.

### Checks

- eth_getCode at block 26,700,000: 680 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xf7c74241c02e649e206838cce6d16b9ba4509021
- EIP-1967 admin slot empty and no upgrade function in the implementation; upgradeable left empty
- Sourcify and Etherscan (a Similar Match only) for 0x3378932e90dbf0724edfd470f5b2ead2333d89eb: not verified; Etherscan shows only a Similar Match of m_7c0fafc4384551f063e05aee704ab943b8b53ab3, a lead
- Sourcify and Etherscan (a Similar Match only) for 0xf7c74241c02e649e206838cce6d16b9ba4509021: not verified; Etherscan shows only a Similar Match of m_8682d491207960f564e195ce50ed898cdef5007c, a lead
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed by the lead (#5272), as a reader of the finder's family while no reader of another family was free (the owners, 2026-12-09); the rating holds under R1/R2 (the owner, 2026-12-25).
