---
id: dollisland-a908d579-rotate-signer-before-migrating
format: 2
title: 'DollIsland: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa908d579dfa9b53eb432452635375b033fe673a2'
  name: DollIsland
  code: verified
  code_url: https://etherscan.io/address/0xa908d579dfa9b53eb432452635375b033fe673a2#code
  copies: 1
  admin: '0xc31b2417e51401b1ea69813259a214f8dae41f1d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa908d579dfa9b53eb432452635375b033fe673a2'
  file: contracts/DollIsland.sol
  line: 94
  has: address recoveredAddress = keccak256(abi.encodePacked(msg.sender, nonce)).toEthSignedMessageHash().recover(sig
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa908d579dfa9b53eb432452635375b033fe673a2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa908d579dfa9b53eb432452635375b033fe673a2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa908d579dfa9b53eb432452635375b033fe673a2'
  file: contracts/DollIsland.sol
  line: 95
  has: return (recoveredAddress != address(0) && recoveredAddress == signer);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa908d579dfa9b53eb432452635375b033fe673a2'
  file: contracts/DollIsland.sol
  line: 124
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa908d579dfa9b53eb432452635375b033fe673a2'
  fn: signer()(address)
  is: '0xfc1639410779b148bf311fb80ab59612eb9d48b5'
  says: The signer it keeps in storage is 0xfc1639410779b148bf311fb80ab59612eb9d48b5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xfc1639410779b148bf311fb80ab59612eb9d48b5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xa908d579dfa9b53eb432452635375b033fe673a2'
  file: 'DollIsland.sol'
  line: 73
  has: 'require(presaleIsActive, "presale is not active");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xa908d579dfa9b53eb432452635375b033fe673a2'
  fn: 'presaleIsActive()(bool)'
  is: false
  says: 'presaleIsActive at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xa908d579dfa9b53eb432452635375b033fe673a2'
  file: 'DollIsland.sol'
  lines: [112, 113]
  has: 'function setPresale(bool _presaleIsActive) external onlyOwner { presaleIsActive = _presaleIsActive;'
  says: 'the owner can turn it on with setPresale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xa908d579dfa9b53eb432452635375b033fe673a2'
  fn: 'owner()(address)'
  is: '0xc31b2417e51401b1ea69813259a214f8dae41f1d'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifySignature (DollIsland.sol:94-95) matches the recovered address only to stored signer; owner-only setSigner (line 124) replaces it; signer 0xfc16\u202648b5 has no code; no 1271 path."
  claims: "a8012c426fd6f3237fa2e173a1db92631bd3c1478a46e1e50f663c8e8e7e9d91"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (presaleIsActive() read; DollIsland.sol:73); the owner can reopen it with setPresale (line 112); recovery against the signer, no 1271 selector."
  claims: "99afb45cd293dc681d4e3f9b59d35286f14ae243368b275054f6c00e3a2e1ad4"
related: []
---

## What happens

DollIsland's presaleMint checks the stored signer's ECDSA signature, and at the block presaleMint is shut: presaleIsActive is off. The owner can turn it on; then a signer that takes real code breaks presaleMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySignature](https://etherscan.io/address/0xa908d579dfa9b53eb432452635375b033fe673a2#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setPresale](https://etherscan.io/address/0xa908d579dfa9b53eb432452635375b033fe673a2#code) change the signer and reopen presaleMint, which is shut at the block.
- The signer at the block is [0xfc16…48b5](https://etherscan.io/address/0xfc1639410779b148bf311fb80ab59612eb9d48b5), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/DollIsland.sol, line 91) recovers a signer on line 94 and tests it on line 95 against the signer it keeps in storage (signer() returns 0xfc1639410779b148bf311fb80ab59612eb9d48b5). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/DollIsland.sol, line 124) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleIsActive() is false at the block, so presaleMint reverts (line 73). The owner, an account without code that has sent transactions, can turn it on with setPresale (line 112); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
