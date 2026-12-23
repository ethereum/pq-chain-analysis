---
id: saintrobotica-623cd32e-rotate-signer-before-migrating
format: 2
title: 'SaintRobotica: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale window has closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x623cd32e1f02fbd6e5307102d58b63cbb7a9135b'
  name: SaintRobotica
  code: verified
  code_url: https://etherscan.io/address/0x623cd32e1f02fbd6e5307102d58b63cbb7a9135b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb8c2a8ca44e96d970802dfd9261662c81c17f47d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x623cd32e1f02fbd6e5307102d58b63cbb7a9135b'
  file: SaintRobotica.sol
  line: 2137
  has: recoverAddress(msg.sender, signature) == _signerAddress,
  says: presaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x623cd32e1f02fbd6e5307102d58b63cbb7a9135b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x623cd32e1f02fbd6e5307102d58b63cbb7a9135b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x623cd32e1f02fbd6e5307102d58b63cbb7a9135b'
  file: SaintRobotica.sol
  line: 2249
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x623cd32e1f02fbd6e5307102d58b63cbb7a9135b'
  file: 'SaintRobotica.sol'
  line: 2135
  has: 'require(isPresaleActive(), "The presale is not active.");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x623cd32e1f02fbd6e5307102d58b63cbb7a9135b'
  fn: 'isPresaleActive()(bool)'
  is: false
  says: 'isPresaleActive at the block: presaleMint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x623cd32e1f02fbd6e5307102d58b63cbb7a9135b'
  file: 'SaintRobotica.sol'
  lines: [2210, 2224]
  has: 'function setSaleDates('
  says: 'the owner can set new dates with setSaleDates'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x623cd32e1f02fbd6e5307102d58b63cbb7a9135b'
  fn: 'owner()(address)'
  is: '0xb8c2a8ca44e96d970802dfd9261662c81c17f47d'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: presaleMint (SaintRobotica.sol:2137) checks an ECDSA signature against the stored _signerAddress with no ERC-1271 path; the owner (code-less, nonce 296) can replace it via setSignerAddress (2249)."
  claims: "23bc3f3273d39949bbdbc7e59f17d1be29346d9121aca495ca1d31b9a6cd7b3a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (isPresaleActive() read; SaintRobotica.sol:2135); the owner can reopen it with setSaleDates (line 2210); recovery against the signer, no 1271 selector."
  claims: "4ac6412fb210d9e28246a8dc6bb8edd69c65a0e04ea03e9aa69512e56f80ad81"
related: []
---

## What happens

SaintRobotica's presaleMint checks the stored signer's ECDSA signature and is shut at the block: the presale window closed when the sale started. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [presaleMint](https://etherscan.io/address/0x623cd32e1f02fbd6e5307102d58b63cbb7a9135b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x623cd32e1f02fbd6e5307102d58b63cbb7a9135b#code) changes the signer; only the owner can call it.
- At the block the presale window closed when the sale started; the owner can set new dates with [setSaleDates](https://etherscan.io/address/0x623cd32e1f02fbd6e5307102d58b63cbb7a9135b#code).

## Reviewer notes

### Mechanism

presaleMint (SaintRobotica.sol, line 2131) recovers a signer on line 2137 and tests it on line 2137 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (SaintRobotica.sol, line 2249) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPresaleActive() is false, since saleStartTimestamp() has passed, so presaleMint reverts at line 2135. The owner, an account without code that has sent transactions, can set new dates with setSaleDates (line 2210); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
