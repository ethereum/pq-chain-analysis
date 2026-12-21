---
id: smerse-1bf04578-rotate-signer-before-migrating
format: 2
title: 'Smerse: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Private mint is off. If the owner turns it on, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bf04578f949b39e617c47597120b12d92a6aa2c'
  name: Smerse
  code: verified
  code_url: https://etherscan.io/address/0x1bf04578f949b39e617c47597120b12d92a6aa2c#code
  copies: 1
  admin: '0xc84ca3dd2cb86e3908ddebe2374c70287fef8c66'
value:
  usd: 45
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1bf04578f949b39e617c47597120b12d92a6aa2c'
  file: contracts/ERC721.sol
  line: 106
  has: ).toEthSignedMessageHash().recover(signature) == signer;
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1bf04578f949b39e617c47597120b12d92a6aa2c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1bf04578f949b39e617c47597120b12d92a6aa2c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1bf04578f949b39e617c47597120b12d92a6aa2c'
  file: contracts/ERC721.sol
  line: 124
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1bf04578f949b39e617c47597120b12d92a6aa2c'
  fn: signer()(address)
  is: '0xbe50b30e098a5c17c5f993b832914ba682200c20'
  says: The signer it keeps in storage is 0xbe50b30e098a5c17c5f993b832914ba682200c20 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xbe50b30e098a5c17c5f993b832914ba682200c20'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: private-condition
  source: '0x1bf04578f949b39e617c47597120b12d92a6aa2c'
  file: contracts/ERC721.sol
  line: 79
  has: 'require(privateMint, "Private mint turned off");'
  says: mintPrivate needs privateMint before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: private-off
  call: '0x1bf04578f949b39e617c47597120b12d92a6aa2c'
  fn: privateMint()(bool)
  is: 'false'
  says: privateMint is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: private-setter
  source: '0x1bf04578f949b39e617c47597120b12d92a6aa2c'
  file: contracts/ERC721.sol
  lines:
  - 136
  - 137
  has: 'function setPrivateMint(bool _privateMint) external onlyOwner { privateMint = _privateMint;'
  says: The owner can turn the private mint on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x1bf04578f949b39e617c47597120b12d92a6aa2c'
  fn: owner()(address)
  is: '0xc84ca3dd2cb86e3908ddebe2374c70287fef8c66'
  says: The owner can reopen the path and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xc84ca3dd2cb86e3908ddebe2374c70287fef8c66'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xc84ca3dd2cb86e3908ddebe2374c70287fef8c66'
  min: 1
  says: The owner's transaction count at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintPrivate needs privateMint (off, ERC721.sol:79), then signer ECDSA (line 106); owner codeless can setPrivateMint and setSigner"
  claims: "e2c1b2d65320d741b51ba6b965f27d366e92345975aec3df4d223c66e952f054"
related: []
---

## What happens

Smerse's signed mintPrivate is dormant: the private mint is off. The owner can reopen it; then the stored signer's ECDSA signature is needed and fails if that account takes real code. EIP-7702 delegations still work. setSigner can replace the signer first.

## Evidence

- [mintPrivate](https://etherscan.io/address/0x1bf04578f949b39e617c47597120b12d92a6aa2c#code) needs privateMint on before its ECDSA signature against the stored signer is accepted.
- [setPrivateMint](https://etherscan.io/address/0x1bf04578f949b39e617c47597120b12d92a6aa2c#code) reopens the path; only the owner can call it. setSigner replaces the signer.
- privateMint is off; the owner is [0xc84c…8c66](https://etherscan.io/address/0xc84ca3dd2cb86e3908ddebe2374c70287fef8c66), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/ERC721.sol, line 93) recovers a signer on line 106 and tests it on line 106 against the signer it keeps in storage (signer() returns 0xbe50b30e098a5c17c5f993b832914ba682200c20). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/ERC721.sol, line 124) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: privateMint is off and mintPrivate (line 79) needs it before the signature is checked. The owner, an account without code that has sent transactions, can reopen it with setPrivateMint (line 136); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the private-mint flag that is off and the owner's setPrivateMint that reopens it; migration notice and rating stand.
