---
id: beyondland-178999e9-rotate-signer-before-migrating
format: 2
title: 'BeyondLand: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The claim counter is exhausted. If the owner raises the cap, a signer with real code breaks claims.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x178999e9ae6ebfe89452086b69b076b23e08070d'
  name: BeyondLand
  code: verified
  code_url: https://etherscan.io/address/0x178999e9ae6ebfe89452086b69b076b23e08070d#code
  copies: 1
  admin: '0xa852b17e0063431f1575ab422eafb46a6e217415'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 75
impact: liveness
action: Raise the caps with setSupply and rotate the signer with setSigner before the signer's account moves to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x178999e9ae6ebfe89452086b69b076b23e08070d'
  file: contracts/BeyondLand.sol
  line: 72
  has: return hash.toEthSignedMessageHash().recover(signature) == signer;
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x178999e9ae6ebfe89452086b69b076b23e08070d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x178999e9ae6ebfe89452086b69b076b23e08070d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: cap-check
  source: '0x178999e9ae6ebfe89452086b69b076b23e08070d'
  file: contracts/BeyondLand.sol
  line: 43
  has: require(totalLandsClaimed + numLands <= MAX_CLAIMABLE_LANDS, "Max claimable lands exceeded");
  says: the signed branch requires totalLandsClaimed plus numLands to stay under MAX_CLAIMABLE_LANDS
  for:
  - evidence-1
  - notes
  - what
- id: claim-count
  call: '0x178999e9ae6ebfe89452086b69b076b23e08070d'
  fn: totalLandsClaimed()(uint256)
  is: '2060'
  says: 2060 lands stand claimed at the block
  for:
  - evidence-1
  - justification
  - notes
  - what
- id: claim-cap
  call: '0x178999e9ae6ebfe89452086b69b076b23e08070d'
  fn: MAX_CLAIMABLE_LANDS()(uint256)
  is: '2060'
  says: the claim cap is 2060, so the signed claim can mint no amount
  for:
  - evidence-1
  - justification
  - notes
  - what
- id: claim-flag-on
  call: '0x178999e9ae6ebfe89452086b69b076b23e08070d'
  fn: claimableActive()(bool)
  is: true
  says: the claim flag is on; the counter, not the flag, is what blocks the signed claim
  for:
  - notes
- id: mint-full
  call: '0x178999e9ae6ebfe89452086b69b076b23e08070d'
  fn: totalSupply()(uint256)
  is: '3500'
  says: the collection stands at 3500, its full MAX_LANDS, so the public mint is also exhausted
  for:
  - notes
- id: supply-setter
  source: '0x178999e9ae6ebfe89452086b69b076b23e08070d'
  file: contracts/BeyondLand.sol
  lines: [156, 160]
  has: function setSupply(uint256 _maxClaimableLands, uint256 _maxPublicLands) external onlyOwner
  says: setSupply raises the claim and public caps; only the owner can call it
  for:
  - action
  - evidence-2
  - notes
- id: setter
  source: '0x178999e9ae6ebfe89452086b69b076b23e08070d'
  file: contracts/BeyondLand.sol
  line: 162
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x5e6aa6050292de8e3a478dcd287bfe7afffacfdf'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-role
  call: '0x178999e9ae6ebfe89452086b69b076b23e08070d'
  fn: owner()(address)
  is: '0xa852b17e0063431f1575ab422eafb46a6e217415'
  says: the owner is 0xa852b17e0063431f1575ab422eafb46a6e217415 at the block
  for:
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0xa852b17e0063431f1575ab422eafb46a6e217415'
  is: empty
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - notes
- id: owner-nonce
  nonce: '0xa852b17e0063431f1575ab422eafb46a6e217415'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25b3b-cda1, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settles from the re-run checks: the claim counter stands at its cap (totalLandsClaimed 2060 = MAX_CLAIMABLE_LANDS 2060) so the signed branch reverts, and the owner's account, without code, can raise the caps with setSupply (onlyOwner) and rotate the signer with setSigner."
  claims: "1dec2077f94110d635c8a6ff4202a4205d0151cfa0e572d7ee164dd48872e702"
related: []
---

## What happens

The signed claim is closed: the claim counter is at its cap, 2060 of 2060, so calls revert. The owner can raise the cap with setSupply; claims then need the stored signer's ECDSA signature, which fails if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- The signed [claim branch](https://etherscan.io/address/0x178999e9ae6ebfe89452086b69b076b23e08070d#code) requires the counter under MAX_CLAIMABLE_LANDS; totalLandsClaimed stands at 2060 of 2060, so calls revert Max claimable lands exceeded.
- [setSupply](https://etherscan.io/address/0x178999e9ae6ebfe89452086b69b076b23e08070d#code) raises the claim and public caps and [setSigner](https://etherscan.io/address/0x178999e9ae6ebfe89452086b69b076b23e08070d#code) replaces the signer; only the owner can call either.
- The owner is [0xa852…7415](https://etherscan.io/address/0xa852b17e0063431f1575ab422eafb46a6e217415), an account without code; the signer recovered in the latest signature check on record is [0x5e6a…cfdf](https://etherscan.io/address/0x5e6aa6050292de8e3a478dcd287bfe7afffacfdf), also without code.

## Reviewer notes

### Mechanism

_verify (contracts/BeyondLand.sol, line 71) recovers a signer on line 72 and tests it on line 72 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (line 162) writes it. The signed path is the claim branch (claimLands, lines 36-48): after the claimableActive check it requires totalLandsClaimed + numLands <= MAX_CLAIMABLE_LANDS on line 43, and totalLandsClaimed() is 2060, equal to MAX_CLAIMABLE_LANDS() at the block, so every call that reaches it reverts Max claimable lands exceeded. The public mint is exhausted too: totalSupply() is 3500, the full MAX_LANDS. The owner can raise both caps with setSupply (lines 156-160). Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the claim branch's counter (line 43) stands at its cap, totalLandsClaimed 2060 = MAX_CLAIMABLE_LANDS 2060, and the public mint is exhausted too (totalSupply 3500 = MAX_LANDS 3500). The owner's account, without code, has sent transactions and can raise the caps with setSupply (lines 156-160, onlyOwner) and rotate the signer with setSigner (line 162, onlyOwner). The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the exhausted claim counter and the owner's way to reopen it; migration notice and rating stand.
