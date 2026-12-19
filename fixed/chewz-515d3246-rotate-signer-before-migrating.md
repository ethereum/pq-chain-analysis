---
id: chewz-515d3246-rotate-signer-before-migrating
format: 2
title: Mint signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Stored signer replaced by an owner function; the signed mint path reads phase 0, requires 1.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x515d324654ae8a79fcf91b57430ae175d4afb98d'
  name: ChewZ
  code: verified
  code_url: https://etherscan.io/address/0x515d324654ae8a79fcf91b57430ae175d4afb98d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x704e124075ab08e70d539153a62f397d6c9bd708'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x515d324654ae8a79fcf91b57430ae175d4afb98d'
  file: chewz.sol
  line: 15
  has: contract ChewZ is ERC721A
  says: the contract is declared ChewZ
  for:
  - name
- id: recover
  source: '0x515d324654ae8a79fcf91b57430ae175d4afb98d'
  file: chewz.sol
  line: 89
  has: address signer = ecrecover(_hashedMessage, _v, _r, _s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x515d324654ae8a79fcf91b57430ae175d4afb98d'
  file: chewz.sol
  line: 50
  has: require(signer == defender
  says: the recovered address must equal defender
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x515d324654ae8a79fcf91b57430ae175d4afb98d'
  file: chewz.sol
  line: 206
  has: function setDefender(address _defender) external onlyOwner
  says: setDefender carries onlyOwner
  for:
  - justification
  - what
- id: assign
  source: '0x515d324654ae8a79fcf91b57430ae175d4afb98d'
  file: chewz.sol
  line: 207
  has: defender = _defender;
  says: setDefender stores the new defender
  for:
  - justification
  - what
- id: phasereq
  source: '0x515d324654ae8a79fcf91b57430ae175d4afb98d'
  file: chewz.sol
  line: 46
  has: require(config.phase == 1
  says: CHEW_CHEW requires phase 1
  for:
  - justification
  - what
- id: phase
  call: '0x515d324654ae8a79fcf91b57430ae175d4afb98d'
  fn: config()(uint256,uint256,uint256,uint256,bool,bool,bool)
  args: []
  is:
  - '5000'
  - '5'
  - '9000000000000000'
  - '0'
  - 'false'
  - 'true'
  - 'false'
  says: config reads phase 0 as its fourth value
  for:
  - justification
  - what
- id: defender
  call: '0x515d324654ae8a79fcf91b57430ae175d4afb98d'
  fn: defender()(address)
  args: []
  is: '0x4D93B024dBeFdd32bA64860eEc382d3d98df8cDe'
  says: the stored defender
  for:
  - justification
  - what
- id: defcode
  code: '0x4d93b024dbefdd32ba64860eec382d3d98df8cde'
  is: empty
  says: the defender has no code
  for:
  - what
- id: defnonce
  nonce: '0x4d93b024dbefdd32ba64860eec382d3d98df8cde'
  is: 0
  says: the defender has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x515d3246, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Stored signer replaced by an owner function; the signed mint path reads
    phase 0, requires 1.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CHEW_CHEW requires phase 1 (chewz.sol:46) and signer == defender (:50) from ecrecover (:89); config() fourth field (phase) reads 0; setDefender onlyOwner (:206-207); defender has no code, nonce 0."
  claims: "54639e352b572190a3f24c812e0e722c3b358be9f802bf0132d98c2868e21ff8"
related: []
---

## What happens

CHEW_CHEW recovers its signer with ecrecover and requires it to equal the stored defender. The defender has no code and nonce 0. setDefender is marked onlyOwner and stores a new defender. The phase reads 0; CHEW_CHEW requires 1.

## Evidence

- [CHEW_CHEW](https://etherscan.io/address/0x515d324654ae8a79fcf91b57430ae175d4afb98d#code) compares the ecrecover result with the stored defender.

## Reviewer notes

### Mechanism

recover and cmp show the recovered address compared with defender; setter and assign show setDefender; phase and phasereq show the phase read against the required value.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The defender is read through defender(); defcode and defnonce read its code and nonce.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
