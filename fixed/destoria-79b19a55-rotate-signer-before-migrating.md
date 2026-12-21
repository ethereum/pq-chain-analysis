---
id: destoria-79b19a55-rotate-signer-before-migrating
format: 2
title: 'Destoria: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'MintPrivate is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79b19a55022585ed0ceba3890495e5fcd0b76a72'
  name: Destoria
  code: verified
  code_url: https://etherscan.io/address/0x79b19a55022585ed0ceba3890495e5fcd0b76a72#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf293c8955b44b6996d4894eda454435e07f35b77'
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
  source: '0x79b19a55022585ed0ceba3890495e5fcd0b76a72'
  file: contracts/Destoria.sol
  line: 116
  has: ).toEthSignedMessageHash().recover(signature) == signer;
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x79b19a55022585ed0ceba3890495e5fcd0b76a72'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x79b19a55022585ed0ceba3890495e5fcd0b76a72'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x79b19a55022585ed0ceba3890495e5fcd0b76a72'
  file: contracts/Destoria.sol
  line: 131
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x79b19a55022585ed0ceba3890495e5fcd0b76a72'
  fn: signer()(address)
  is: '0xfaf5bb7435cfa7cf2ead7c8873818434b8557c68'
  says: The signer it keeps in storage is 0xfaf5bb7435cfa7cf2ead7c8873818434b8557c68 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xfaf5bb7435cfa7cf2ead7c8873818434b8557c68'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x79b19a55022585ed0ceba3890495e5fcd0b76a72'
  file: 'Destoria.sol'
  line: 74
  has: 'require(privateMint, "Private mint turned off");'
  says: 'mintPrivate reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x79b19a55022585ed0ceba3890495e5fcd0b76a72'
  fn: 'privateMint()(bool)'
  is: false
  says: 'privateMint at the block: mintPrivate is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x79b19a55022585ed0ceba3890495e5fcd0b76a72'
  file: 'Destoria.sol'
  lines: [147, 148]
  has: 'function setPrivateMint(bool _privateMint) external onlyOwner { privateMint = _privateMint;'
  says: 'the owner can turn it on with setPrivateMint'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x79b19a55022585ed0ceba3890495e5fcd0b76a72'
  fn: 'owner()(address)'
  is: '0xf293c8955b44b6996d4894eda454435e07f35b77'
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
  note: "tools/verify_card.py, another model, from --prepare: mintPrivate is shut at the block (privateMint() read; Destoria.sol:74); the owner can reopen it with setPrivateMint (line 147); recovery against the signer, no 1271 selector."
  claims: "7c0b2524f52f8df148ac9788f81f1df07ec4c838758427b313976e32dd00934d"
related: []
---

## What happens

Destoria's mintPrivate checks the stored signer's ECDSA signature, and at the block mintPrivate is shut: privateMint is off. The owner can turn it on; then a signer that takes real code breaks mintPrivate. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verify](https://etherscan.io/address/0x79b19a55022585ed0ceba3890495e5fcd0b76a72#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setPrivateMint](https://etherscan.io/address/0x79b19a55022585ed0ceba3890495e5fcd0b76a72#code) change the signer and reopen mintPrivate, which is shut at the block.
- The signer at the block is [0xfaf5…7c68](https://etherscan.io/address/0xfaf5bb7435cfa7cf2ead7c8873818434b8557c68), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/Destoria.sol, line 103) recovers a signer on line 116 and tests it on line 116 against the signer it keeps in storage (signer() returns 0xfaf5bb7435cfa7cf2ead7c8873818434b8557c68). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Destoria.sol, line 131) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: privateMint() is false at the block, so mintPrivate reverts (line 74). The owner, an account without code that has sent transactions, can turn it on with setPrivateMint (line 147); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
