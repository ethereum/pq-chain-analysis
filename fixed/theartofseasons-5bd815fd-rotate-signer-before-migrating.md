---
id: theartofseasons-5bd815fd-rotate-signer-before-migrating
format: 2
title: 'TheArtOfSeasons: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Summer claims are closed. If the owner reopens them, a signer with real code breaks them; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bd815fd6c096bab38b4c6553cfce3585194dff9'
  name: TheArtOfSeasons
  code: verified
  code_url: https://etherscan.io/address/0x5bd815fd6c096bab38b4c6553cfce3585194dff9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7601305829b7e97b1696778a4bf9607e644f0057'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 516
impact: liveness
action: Replace the signer with setSigSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5bd815fd6c096bab38b4c6553cfce3585194dff9'
  file: contracts/TheArtOfSeasons.sol
  line: 176
  has: .recover(signature);
  says: _verifyClaimSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5bd815fd6c096bab38b4c6553cfce3585194dff9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5bd815fd6c096bab38b4c6553cfce3585194dff9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5bd815fd6c096bab38b4c6553cfce3585194dff9'
  file: contracts/TheArtOfSeasons.sol
  line: 178
  has: if (sigSigner != signedAddr) revert InvalidSignature();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5bd815fd6c096bab38b4c6553cfce3585194dff9'
  file: contracts/TheArtOfSeasons.sol
  line: 168
  has: function setSigSigner
  says: setSigSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5bd815fd6c096bab38b4c6553cfce3585194dff9'
  fn: sigSigner()(address)
  is: '0x60d190772500faca6a32e2b88ff0cfe5d9d75142'
  says: The signer it keeps in storage is 0x60d190772500faca6a32e2b88ff0cfe5d9d75142 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x60d190772500faca6a32e2b88ff0cfe5d9d75142'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0x5bd815fd6c096bab38b4c6553cfce3585194dff9'
  file: 'contracts/TheArtOfSeasons.sol'
  line: 77
  has: 'if (!summerTokensClaimable) revert SummerTokensClaimClosed();'
  says: 'claimSummer runs only while claims are open'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-flag
  call: '0x5bd815fd6c096bab38b4c6553cfce3585194dff9'
  fn: 'summerTokensClaimable()(bool)'
  is: 'false'
  says: 'Summer claims are off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-claimed
  call: '0x5bd815fd6c096bab38b4c6553cfce3585194dff9'
  fn: 'tokensClaimed()(uint256)'
  is: '933'
  says: '933 summer tokens are claimed'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-summer-max
  source: '0x5bd815fd6c096bab38b4c6553cfce3585194dff9'
  file: 'contracts/TheArtOfSeasons.sol'
  line: 28
  has: 'uint256 public constant SUMMER_MAX_TOKEN_ID = 8564;'
  says: 'Summer token ids run to 8564'
  for:
  - notes
- id: dormant-minted
  call: '0x5bd815fd6c096bab38b4c6553cfce3585194dff9'
  fn: 'tokensMinted()(uint256)'
  is: '6304'
  says: '6304 season tokens are minted'
  for:
  - what
  - notes
- id: dormant-season-max
  source: '0x5bd815fd6c096bab38b4c6553cfce3585194dff9'
  file: 'contracts/TheArtOfSeasons.sol'
  line: 29
  has: 'uint256 public constant MAX_SEASONS_COUNT = 6304;'
  says: 'The season mint is capped at 6304'
  for:
  - what
  - notes
- id: dormant-setter
  source: '0x5bd815fd6c096bab38b4c6553cfce3585194dff9'
  file: 'contracts/TheArtOfSeasons.sol'
  line: 274
  has: 'function toggleClaiming() external onlyOwner {'
  says: 'The owner can reopen claims'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0x5bd815fd6c096bab38b4c6553cfce3585194dff9'
  fn: 'owner()(address)'
  is: '0x7601305829b7e97b1696778a4bf9607e644f0057'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0x7601305829b7e97b1696778a4bf9607e644f0057'
  is: 'empty'
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0x7601305829b7e97b1696778a4bf9607e644f0057'
  min: 1
  says: 'The owner has sent transactions by the block'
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
  note: "tools/verify_card.py, another model, from --prepare: summerTokensClaimable false; owner toggleClaiming reopens claimSummer, which needs sigSigner's signature (no code); setSigSigner; checks ok"
  claims: "9a484365692564171924ac64eac52a547dd5e95a27c65023cdf683e2d8f2a71e"
related: []
---

## What happens

TheArtOfSeasons' summer claims are dormant: the claim flag is off and the season mint is full. The owner can turn claims back on; claims then need the stored signer's ECDSA signature and fail if that signer takes real code. The owner can replace the signer first.

## Evidence

- [claimSummer](https://etherscan.io/address/0x5bd815fd6c096bab38b4c6553cfce3585194dff9#code) runs only while summer claims are open, then checks an ECDSA signature against the stored signer.
- [toggleClaiming and setSigSigner](https://etherscan.io/address/0x5bd815fd6c096bab38b4c6553cfce3585194dff9#code) reopen claims and replace the signer; only the owner can call them.
- Claims are off with 933 summer tokens claimed; the owner is [0x7601…0057](https://etherscan.io/address/0x7601305829b7e97b1696778a4bf9607e644f0057), an account without code.

## Reviewer notes

### Mechanism

_verifyClaimSignature (contracts/TheArtOfSeasons.sol, line 173) recovers a signer on line 176 and tests it on line 178 against the signer it keeps in storage (sigSigner() returns 0x60d190772500faca6a32e2b88ff0cfe5d9d75142). Neither isValidSignature selector is in the code, so that account is never asked. setSigSigner (contracts/TheArtOfSeasons.sol, line 168) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: summerTokensClaimable is false, so claimSummer fails at line 77; 933 summer tokens are claimed of ids up to 8564, and the season mint is full (6304 of 6304). The owner, an account without code that has sent transactions, can reopen claims with toggleClaiming (line 274); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed summer claims and the owner's toggleClaiming that reopens them; migration notice and rating stand.
