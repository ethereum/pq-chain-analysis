---
id: jokersbyslam-e52f3274-rotate-signer-before-migrating
format: 2
title: 'JokersBySLAM: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMint is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe52f3274779d59e98d5876cf24d263cdf1e5c290'
  name: JokersBySLAM
  code: verified
  code_url: https://etherscan.io/address/0xe52f3274779d59e98d5876cf24d263cdf1e5c290#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe2b62bc0530fa227d553dcba1335e8ba37653ff8'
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
  source: '0xe52f3274779d59e98d5876cf24d263cdf1e5c290'
  file: JokesBySLAM.sol
  line: 97
  has: require(_signer == ecrecover(prefixedHashMessage, _v, _r, _s), "Not signed by the official signer.");
  says: VerifyMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe52f3274779d59e98d5876cf24d263cdf1e5c290'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe52f3274779d59e98d5876cf24d263cdf1e5c290'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe52f3274779d59e98d5876cf24d263cdf1e5c290'
  file: JokesBySLAM.sol
  line: 144
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xfe64229c264ba92e4842454a287d741657e792fb'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xe52f3274779d59e98d5876cf24d263cdf1e5c290'
  file: 'JokesBySLAM.sol'
  line: 101
  has: 'require(status == Status.PreSale, "Jokers: Presale is not active.");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xe52f3274779d59e98d5876cf24d263cdf1e5c290'
  fn: 'status()(uint8)'
  is: 2
  says: 'status at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xe52f3274779d59e98d5876cf24d263cdf1e5c290'
  file: 'JokesBySLAM.sol'
  lines: [134, 135]
  has: 'function setStatus(Status _status) external onlyOwner { status = _status;'
  says: 'the owner can set the state it needs with setStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xe52f3274779d59e98d5876cf24d263cdf1e5c290'
  fn: 'owner()(address)'
  is: '0xe2b62bc0530fa227d553dcba1335e8ba37653ff8'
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
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (status() read; JokesBySLAM.sol:101); the owner can reopen it with setStatus (line 134); recovery against the signer, no 1271 selector."
  claims: "64b9acef945cf0ed4828714d7f08b3f6c95d5097ae3a94e512b17444a65320bc"
related: []
---

## What happens

JokersBySLAM's presaleMint checks the stored signer's ECDSA signature and is shut at the block: status is not in the state presaleMint needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [VerifyMessage](https://etherscan.io/address/0xe52f3274779d59e98d5876cf24d263cdf1e5c290#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setStatus](https://etherscan.io/address/0xe52f3274779d59e98d5876cf24d263cdf1e5c290#code) change the signer and reopen presaleMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0xfe64…92fb](https://etherscan.io/address/0xfe64229c264ba92e4842454a287d741657e792fb), an account without code.

## Reviewer notes

### Mechanism

VerifyMessage (JokesBySLAM.sol, line 91) recovers a signer on line 97 and tests it on line 97 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (JokesBySLAM.sol, line 144) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: status() is 2 at the block, so presaleMint reverts (line 101). The owner, an account without code that has sent transactions, can set the state it needs with setStatus (line 134); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
