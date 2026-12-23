---
id: loonyface-87bbf741-rotate-signer-before-migrating
format: 2
title: 'LoonyFace: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'mintCount equals mintLimit; the owner can raise mintLimit with setMintLimit before a signer takes code.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87bbf741930b3b02ef61186fdbdc423f4ea1d8e9'
  name: LoonyFace
  code: verified
  code_url: https://etherscan.io/address/0x87bbf741930b3b02ef61186fdbdc423f4ea1d8e9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfbbdbe3bd9d7de6392f3c07e1fe5154e5bf7d8e0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 100
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x87bbf741930b3b02ef61186fdbdc423f4ea1d8e9'
  file: contracts/loonyFace.sol
  line: 354
  has: return signer == recoverSigner(hash, signature);
  says: matchAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x87bbf741930b3b02ef61186fdbdc423f4ea1d8e9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x87bbf741930b3b02ef61186fdbdc423f4ea1d8e9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x87bbf741930b3b02ef61186fdbdc423f4ea1d8e9'
  file: contracts/loonyFace.sol
  line: 50
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x87bbf741930b3b02ef61186fdbdc423f4ea1d8e9'
  fn: signer()(address)
  is: '0x956e09208c07caacab72f2cca39b3ed0769fecc8'
  says: The signer it keeps in storage is 0x956e09208c07caacab72f2cca39b3ed0769fecc8 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x956e09208c07caacab72f2cca39b3ed0769fecc8'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cap-condition
  source: '0x87bbf741930b3b02ef61186fdbdc423f4ea1d8e9'
  file: 'contracts/loonyFace.sol'
  line: 216
  has: 'mintCount + quantity <= mintLimit,'
  says: 'whiteListMint, the signed entry, also requires mintCount below mintLimit'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cap-closed-count
  call: '0x87bbf741930b3b02ef61186fdbdc423f4ea1d8e9'
  fn: 'mintCount()(uint256)'
  is: 900
  says: 'mintCount is 900 at the block'
  for:
  - what
  - evidence-3
  - notes
- id: cap-closed-limit
  call: '0x87bbf741930b3b02ef61186fdbdc423f4ea1d8e9'
  fn: 'mintLimit()(uint256)'
  is: 900
  says: 'mintLimit is 900 at the block, equal to mintCount'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: cap-setter
  source: '0x87bbf741930b3b02ef61186fdbdc423f4ea1d8e9'
  file: 'contracts/loonyFace.sol'
  lines:
  - 82
  - 83
  has: 'function setMintLimit(uint256 _mintLimit) public onlyOwner {'
  says: 'The owner can raise mintLimit'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x87bbf741930b3b02ef61186fdbdc423f4ea1d8e9'
  fn: 'owner()(address)'
  is: '0xfbbdbe3bd9d7de6392f3c07e1fe5154e5bf7d8e0'
  says: 'Its owner is 0xfbbdbe3b…e5154e5bf7d8e0 at the block'
  for:
  - action
  - evidence-2
  - evidence-3
  - notes
  - what
- id: owner-code
  code: '0xfbbdbe3bd9d7de6392f3c07e1fe5154e5bf7d8e0'
  is: 'empty'
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-2
  - evidence-3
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
  note: "tools/verify_card.py, another model, from --prepare: brief checks hold: mintCount equals mintLimit 900; owner (no code, nonce 57 on node) can setMintLimit and setSigner"
  claims: "30a0a012dbd3711676092bd3400bad182d68e5985d35fe92362a272296153f4a"
related: []
---

## What happens

LoonyFace checks an ECDSA signature in matchAddressSigner and accepts only the signer it keeps in storage. whiteListMint, the signed entry, also needs mintCount below mintLimit; they are equal. The owner can raise mintLimit and replace the signer first.

## Evidence

- [matchAddressSigner](https://etherscan.io/address/0x87bbf741930b3b02ef61186fdbdc423f4ea1d8e9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintLimit and setSigner](https://etherscan.io/address/0x87bbf741930b3b02ef61186fdbdc423f4ea1d8e9#code) raise the cap and replace the signer; only the owner can call them.
- mintCount and mintLimit are both 900; the owner is [0xfbbd…d8e0](https://etherscan.io/address/0xfbbdbe3bd9d7de6392f3c07e1fe5154e5bf7d8e0), an account without code.

## Reviewer notes

### Mechanism

matchAddressSigner (contracts/loonyFace.sol, line 349) recovers a signer on line 354 and tests it on line 354 against the signer it keeps in storage (signer() returns 0x956e09208c07caacab72f2cca39b3ed0769fecc8). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/loonyFace.sol, line 50) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintCount() and mintLimit() are both 900, so whiteListMint's capacity check (line 216) fails. The owner, an account without code that has sent transactions, can raise mintLimit (line 82); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states mintCount==mintLimit==900 and owner can raise the limit and how it reopens; migration notice and rating stand.
