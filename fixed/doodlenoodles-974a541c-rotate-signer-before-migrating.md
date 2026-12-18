---
id: doodlenoodles-974a541c-rotate-signer-before-migrating
format: 2
title: 'DoodleNoodles: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMintNoodle is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x974a541c59287b8368a450ac121d275f028fc27b'
  name: DoodleNoodles
  code: verified
  code_url: https://etherscan.io/address/0x974a541c59287b8368a450ac121d275f028fc27b#code
  copies: 2
  family: 8743c7dcd10c67f9002014f244976c10
  upgradeable: 'no'
  admin: '0x5916cbaf66a7bfa2b0f2bf60c05cb16763f051f8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x974a541c59287b8368a450ac121d275f028fc27b'
  file: contracts/DoodleNoodles.sol
  line: 538
  has: address sig = ecrecover(message, _v, _r, _s);
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x974a541c59287b8368a450ac121d275f028fc27b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x974a541c59287b8368a450ac121d275f028fc27b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x974a541c59287b8368a450ac121d275f028fc27b'
  file: contracts/DoodleNoodles.sol
  line: 540
  has: require(signerAddress == sig, "Signature does not match");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x974a541c59287b8368a450ac121d275f028fc27b'
  file: contracts/DoodleNoodles.sol
  line: 515
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x974a541c59287b8368a450ac121d275f028fc27b'
  fn: signerAddress()(address)
  is: '0x5916cbaf66a7bfa2b0f2bf60c05cb16763f051f8'
  says: The signer it keeps in storage is 0x5916cbaf66a7bfa2b0f2bf60c05cb16763f051f8 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x5916cbaf66a7bfa2b0f2bf60c05cb16763f051f8'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x974a541c59287b8368a450ac121d275f028fc27b'
  file: 'DoodleNoodles.sol'
  line: 675
  has: 'require(presaleActive);'
  says: 'presaleMintNoodle reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x974a541c59287b8368a450ac121d275f028fc27b'
  fn: 'presaleActive()(bool)'
  is: false
  says: 'presaleActive at the block: presaleMintNoodle is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x974a541c59287b8368a450ac121d275f028fc27b'
  file: 'DoodleNoodles.sol'
  lines: [730, 731]
  has: 'function activatePresale() public onlyOwner { presaleActive = true;'
  says: 'the owner can turn it on with activatePresale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x974a541c59287b8368a450ac121d275f028fc27b'
  fn: 'owner()(address)'
  is: '0x5916cbaf66a7bfa2b0f2bf60c05cb16763f051f8'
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
  note: "tools/verify_card.py, another model, from --prepare: presaleMintNoodle is shut at the block (presaleActive() read; DoodleNoodles.sol:675); the owner can reopen it with activatePresale (line 730); recovery against the signer, no 1271 selector."
  claims: "61a4406370eddea9472d08e2e3cd93e93edaf8dd9fdbf4fef99d397b83331d2a"
related: []
---

## What happens

DoodleNoodles's presaleMintNoodle checks the stored signer's ECDSA signature, and at the block presaleMintNoodle is shut: presaleActive is off. The owner can turn it on; then a signer that takes real code breaks presaleMintNoodle. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0x974a541c59287b8368a450ac121d275f028fc27b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and activatePresale](https://etherscan.io/address/0x974a541c59287b8368a450ac121d275f028fc27b#code) change the signer and reopen presaleMintNoodle, which is shut at the block.
- The signer at the block is [0x5916…51f8](https://etherscan.io/address/0x5916cbaf66a7bfa2b0f2bf60c05cb16763f051f8), an account without code.

## Reviewer notes

### Mechanism

isValidAccessMessage (contracts/DoodleNoodles.sol, line 528) recovers a signer on line 538 and tests it on line 540 against the signer it keeps in storage (signerAddress() returns 0x5916cbaf66a7bfa2b0f2bf60c05cb16763f051f8). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/DoodleNoodles.sol, line 515) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleActive() is false at the block, so presaleMintNoodle reverts (line 675). The owner, an account without code that has sent transactions, can turn it on with activatePresale (line 730); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
