---
id: fishbowlheads-0297669b-rotate-signer-before-migrating
format: 2
title: 'FishbowlHeads: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0297669bb8d705a9ec5e34d4a1cbde57348d7cfe'
  name: FishbowlHeads
  code: verified
  code_url: https://etherscan.io/address/0x0297669bb8d705a9ec5e34d4a1cbde57348d7cfe#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3c7ca11233b64ea07458b47aa5d3562c35007775'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0297669bb8d705a9ec5e34d4a1cbde57348d7cfe'
  file: contracts/FishbowlHeads.sol
  line: 165
  has: address recovered = ecrecover(
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0297669bb8d705a9ec5e34d4a1cbde57348d7cfe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0297669bb8d705a9ec5e34d4a1cbde57348d7cfe'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x0297669bb8d705a9ec5e34d4a1cbde57348d7cfe'
  file: contracts/FishbowlHeads.sol
  line: 173
  has: _signer == recovered;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0297669bb8d705a9ec5e34d4a1cbde57348d7cfe'
  file: contracts/FishbowlHeads.sol
  line: 265
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x0855e6f37bfaf196c7cac88ce19b83854f510e6c'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x0297669bb8d705a9ec5e34d4a1cbde57348d7cfe'
  file: 'FishbowlHeads.sol'
  line: 92
  has: 'require(_presaleIsActive, "Pre-Sale not active yet");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x0297669bb8d705a9ec5e34d4a1cbde57348d7cfe'
  fn: '_presaleIsActive()(bool)'
  is: false
  says: '_presaleIsActive at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x0297669bb8d705a9ec5e34d4a1cbde57348d7cfe'
  file: 'FishbowlHeads.sol'
  lines: [74, 75]
  has: 'function startPresale(bool state) external onlyOwner { _presaleIsActive = state;'
  says: 'the owner can turn it on with startPresale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x0297669bb8d705a9ec5e34d4a1cbde57348d7cfe'
  fn: 'owner()(address)'
  is: '0x3c7ca11233b64ea07458b47aa5d3562c35007775'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (_presaleIsActive() read; FishbowlHeads.sol:92); the owner can reopen it with startPresale (line 74); recovery against the signer, no 1271 selector."
  claims: "bfcd3c8b577c4938d7a5843a5ebb935ff255123db60fc7e94d825f4762a170df"
related: []
---

## What happens

FishbowlHeads's presaleMint checks the stored signer's ECDSA signature, and at the block presaleMint is shut: _presaleIsActive is off. The owner can turn it on; then a signer that takes real code breaks presaleMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verify](https://etherscan.io/address/0x0297669bb8d705a9ec5e34d4a1cbde57348d7cfe#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and startPresale](https://etherscan.io/address/0x0297669bb8d705a9ec5e34d4a1cbde57348d7cfe#code) change the signer and reopen presaleMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x0855…0e6c](https://etherscan.io/address/0x0855e6f37bfaf196c7cac88ce19b83854f510e6c), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/FishbowlHeads.sol, line 147) recovers a signer on line 165 and tests it on line 173 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/FishbowlHeads.sol, line 265) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _presaleIsActive() is false at the block, so presaleMint reverts (line 92). The owner, an account without code that has sent transactions, can turn it on with startPresale (line 74); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
