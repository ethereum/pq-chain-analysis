---
id: kegarionchainv3-4075eeb8-rotate-signer-before-migrating
format: 2
title: 'KegariOnChainV3: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The public mint is closed (mintOpen false). If reopened, a signer with real code breaks it; replace it first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4075eeb887cacd05fddcbd2cf105a1fa2e7763dc'
  name: KegariOnChainV3
  code: verified
  code_url: https://etherscan.io/address/0x4075eeb887cacd05fddcbd2cf105a1fa2e7763dc#code
  copies: 1
  admin: '0xe8821481967e2c49d77e7b142df93c40fd315bed'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4075eeb887cacd05fddcbd2cf105a1fa2e7763dc'
  file: src/KegariOnChainV3.sol
  line: 179
  has: address recovered = ecrecover(hash, v, r, s);
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4075eeb887cacd05fddcbd2cf105a1fa2e7763dc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4075eeb887cacd05fddcbd2cf105a1fa2e7763dc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x4075eeb887cacd05fddcbd2cf105a1fa2e7763dc'
  file: src/KegariOnChainV3.sol
  line: 180
  has: return recovered == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4075eeb887cacd05fddcbd2cf105a1fa2e7763dc'
  file: src/KegariOnChainV3.sol
  line: 185
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4075eeb887cacd05fddcbd2cf105a1fa2e7763dc'
  fn: signer()(address)
  is: '0x45ab3c582a015f0253da5afec8620357e2338456'
  says: The signer it keeps in storage is 0x45ab3c582a015f0253da5afec8620357e2338456 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x45ab3c582a015f0253da5afec8620357e2338456'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: d-open-cond
  source: '0x4075eeb887cacd05fddcbd2cf105a1fa2e7763dc'
  file: src/KegariOnChainV3.sol
  line: 110
  has: 'require(mintOpen, "!open");'
  says: mint requires mintOpen
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: d-open
  call: '0x4075eeb887cacd05fddcbd2cf105a1fa2e7763dc'
  fn: mintOpen()(bool)
  is: false
  says: mintOpen is false
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: d-setter
  source: '0x4075eeb887cacd05fddcbd2cf105a1fa2e7763dc'
  file: src/KegariOnChainV3.sol
  line: 188
  has: 'function openMint() external onlyOwner { mintOpen = true; }'
  says: The owner can open the mint
  for:
  - what
  - evidence-2
  - notes
- id: d-owner
  call: '0x4075eeb887cacd05fddcbd2cf105a1fa2e7763dc'
  fn: owner()(address)
  is: '0xe8821481967e2c49d77e7b142df93c40fd315bed'
  says: The owner
  for:
  - what
  - evidence-3
  - notes
- id: d-owner-code
  code: '0xe8821481967e2c49d77e7b142df93c40fd315bed'
  is: empty
  says: The owner's code at the block
  for:
  - evidence-3
  - notes
- id: d-owner-nonce
  nonce: '0xe8821481967e2c49d77e7b142df93c40fd315bed'
  min: 250
  says: The owner has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature (KegariOnChainV3.sol:179) is the only recovery; mintOpen is false and openMint/setSigner are onlyOwner; signer has no code"
  claims: "07663817216c43168486acb85c8e062ef17d3ae6df3ed5f6393c17d04a25f40b"
related: []
---

## What happens

KegariOnChainV3's public mint is dormant: mintOpen is false. The owner can open it; each mint then needs the stored signer's ECDSA signature over the artwork and fails if that signer takes real code. EIP-7702 delegations still work. The owner's own mint is not a user's path.

## Evidence

- [mint](https://etherscan.io/address/0x4075eeb887cacd05fddcbd2cf105a1fa2e7763dc#code) needs mintOpen and checks an ECDSA signature against the stored signer for each token.
- [openMint and setSigner](https://etherscan.io/address/0x4075eeb887cacd05fddcbd2cf105a1fa2e7763dc#code) open the mint and replace the signer; only the owner can call them.
- mintOpen is false; the owner is [0xe882…5bed](https://etherscan.io/address/0xe8821481967e2c49d77e7b142df93c40fd315bed), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (src/KegariOnChainV3.sol, line 168) recovers a signer on line 179 and tests it on line 180 against the signer it keeps in storage (signer() returns 0x45ab3c582a015f0253da5afec8620357e2338456). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/KegariOnChainV3.sol, line 185) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint (line 110) requires mintOpen, which is false; ownerMint, which also recovers, is owner-only and not a user's path. The owner, an account without code that has sent transactions, can call openMint (line 188); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer or the line that fixes it, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed public mint (mintOpen false) and the owner's openMint that reopens it; migration notice and rating stand.
