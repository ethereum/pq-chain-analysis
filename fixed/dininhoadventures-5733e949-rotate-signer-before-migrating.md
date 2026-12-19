---
id: dininhoadventures-5733e949-rotate-signer-before-migrating
format: 2
title: 'DininhoAdventures: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The whitelist supply is used up at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5733e9490472ac6be02a879f7c3e19eceabc24be'
  name: DininhoAdventures
  code: verified
  code_url: https://etherscan.io/address/0x5733e9490472ac6be02a879f7c3e19eceabc24be#code
  copies: 1
  upgradeable: 'no'
  admin: '0x58c7c8517a0b5ea38c8d0e199663a476d835dddd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 68
impact: liveness
action: Replace the signer with setSignerPublicKey before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5733e9490472ac6be02a879f7c3e19eceabc24be'
  file: contracts/DininhoAdventures.sol
  line: 44
  has: require(_recoverAddress(msg.sender, signature) == _signerPublicKey, "account is not whitelisted");
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5733e9490472ac6be02a879f7c3e19eceabc24be'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5733e9490472ac6be02a879f7c3e19eceabc24be'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5733e9490472ac6be02a879f7c3e19eceabc24be'
  file: contracts/DininhoAdventures.sol
  line: 91
  has: function setSignerPublicKey
  says: setSignerPublicKey changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x47ed00833d3e4735a0f9a83ad8eb795f3ecda0e6'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x5733e9490472ac6be02a879f7c3e19eceabc24be'
  file: 'DininhoAdventures.sol'
  line: 43
  has: 'require(totalSupply() < maxWhitelistSupply, "whitelist mint reached max supply");'
  says: 'whitelistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x5733e9490472ac6be02a879f7c3e19eceabc24be'
  fn: 'maxWhitelistSupply()(uint256)'
  is: 3333
  says: 'maxWhitelistSupply at the block: whitelistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x5733e9490472ac6be02a879f7c3e19eceabc24be'
  file: 'DininhoAdventures.sol'
  lines: [99, 100]
  has: 'function setMaxWhitelistSupply(uint maxWhitelistSupply_) external onlyOwner { maxWhitelistSupply = maxWhitelistSupply_;'
  says: 'the owner can raise it with setMaxWhitelistSupply'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x5733e9490472ac6be02a879f7c3e19eceabc24be'
  fn: 'owner()(address)'
  is: '0x58c7c8517a0b5ea38c8d0e199663a476d835dddd'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-supply
  call: '0x5733e9490472ac6be02a879f7c3e19eceabc24be'
  fn: 'totalSupply()(uint256)'
  is: 3333
  says: '3,333 tokens are minted'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint is shut at the block (maxWhitelistSupply() read; DininhoAdventures.sol:43); the owner can reopen it with setMaxWhitelistSupply (line 99); recovery against the signer, no 1271 selector."
  claims: "29cf49907149d78eb58725e68bcfee8944f894650f3513ba4ac1687823d7d280"
related: []
---

## What happens

DininhoAdventures's whitelistMint checks the stored signer's ECDSA signature, and at the block whitelistMint is shut: the whitelist supply is used up. The owner can raise it; then a signer that takes real code breaks whitelistMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x5733e9490472ac6be02a879f7c3e19eceabc24be#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerPublicKey and setMaxWhitelistSupply](https://etherscan.io/address/0x5733e9490472ac6be02a879f7c3e19eceabc24be#code) change the signer and reopen whitelistMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x47ed…a0e6](https://etherscan.io/address/0x47ed00833d3e4735a0f9a83ad8eb795f3ecda0e6), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (contracts/DininhoAdventures.sol, line 42) recovers a signer on line 44 and tests it on line 44 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerPublicKey (contracts/DininhoAdventures.sol, line 91) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() equals maxWhitelistSupply(), 3,333, so whitelistMint reverts at line 43. The owner, an account without code that has sent transactions, can raise it with setMaxWhitelistSupply (line 99); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
