---
id: renaissance-e8094d11-rotate-signer-before-migrating
format: 2
title: 'Renaissance: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Its last token sells unsigned. If a sale needs a signature again, a signer with real code breaks it; it is replaceable.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8094d112d60af0ef41a82048e1dea3aa0e25671'
  name: Renaissance
  code: verified
  code_url: https://etherscan.io/address/0xe8094d112d60af0ef41a82048e1dea3aa0e25671#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3b1bd4c99c059ed58155240fd01d6fc86a430d4d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before a signer's account moves to real code, use setSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xe8094d112d60af0ef41a82048e1dea3aa0e25671'
  file: packages/contracts/src/ERC721Base.sol
  line: 180
  has: address addr = ECDSA.recover(digest, data.signature);
  says: _verifyMintSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe8094d112d60af0ef41a82048e1dea3aa0e25671'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe8094d112d60af0ef41a82048e1dea3aa0e25671'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe8094d112d60af0ef41a82048e1dea3aa0e25671'
  file: packages/contracts/src/ERC721Base.sol
  line: 181
  has: return approvedSigners[addr] && addr != address(0);
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe8094d112d60af0ef41a82048e1dea3aa0e25671'
  file: packages/contracts/src/ERC721Base.sol
  line: 195
  has: function setSigner
  says: setSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signed-only
  source: '0xe8094d112d60af0ef41a82048e1dea3aa0e25671'
  file: packages/contracts/src/Renaissance.sol
  line: 234
  has: if (tokenData.requiresSig && !_verifyMintSignature(baseId, to, signature)) {
  says: a sale asks for a signature only when the token needs one; bids and editions test the same flag (lines 337 and 497)
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: sells-from-artist
  source: '0xe8094d112d60af0ef41a82048e1dea3aa0e25671'
  file: packages/contracts/src/ERC721Base.sol
  line: 135
  has: require(artist == _ownerOf[id], "WRONG_FROM");
  says: every sale and settlement transfers a token the artist's account holds
  for:
  - what
  - evidence-3
  - notes
- id: artist
  call: '0xe8094d112d60af0ef41a82048e1dea3aa0e25671'
  fn: artist()(address)
  is: '0xd2839e6d35efae479bcc932fe2779f97a24177af'
  says: the artist's account the sales transfer from
  for:
  - evidence-3
  - notes
- id: artist-holds-one
  call: '0xe8094d112d60af0ef41a82048e1dea3aa0e25671'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd2839e6d35efae479bcc932fe2779f97a24177af'
  is: 1
  says: the artist's account holds one token of this contract
  for:
  - what
  - evidence-3
  - notes
- id: last-token
  call: '0xe8094d112d60af0ef41a82048e1dea3aa0e25671'
  fn: ownerOf(uint256)(address)
  args:
  - 1
  is: '0xd2839e6d35efae479bcc932fe2779f97a24177af'
  says: that token is ID 1, the only one left to sell
  for:
  - what
  - evidence-3
  - notes
- id: last-token-unsigned
  call: '0xe8094d112d60af0ef41a82048e1dea3aa0e25671'
  fn: tokenRequiresOffChainSignatureToCollect(uint256)(bool)
  args:
  - 1
  is: false
  says: ID 1 needs no signature, so neither its sale nor a bid on it checks one
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: conditions-setter
  source: '0xe8094d112d60af0ef41a82048e1dea3aa0e25671'
  file: packages/contracts/src/Renaissance.sol
  lines:
  - 701
  - 713
  has: function setTokenSaleConditions(
  says: the owner or an admin can make a listed token need a signature
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xe8094d112d60af0ef41a82048e1dea3aa0e25671'
  fn: owner()(address)
  is: '0x3b1bd4c99c059ed58155240fd01d6fc86a430d4d'
  says: the owner, who can change a token's sale conditions and replace a signer
  for:
  - action
  - evidence-2
  - evidence-3
  - notes
- id: owner-code
  code: '0x3b1bd4c99c059ed58155240fd01d6fc86a430d4d'
  is: empty
  says: the owner is an account without code, which can act
  for:
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: ECDSA-only signer check (ERC721Base.sol:180-181), setSigner and setTokenSaleConditions owner-gated; all sales transfer from artist, who holds only unsigned ID 1"
  claims: "53d0a2d62b4ddeff8ff86c0765e2653c8abed282decceff003f6d27645337322"
related: []
---

## What happens

Renaissance's only token left to sell, ID 1, needs no signature, so no sale or bid checks one. If the team makes a sale need a signature again, buyers need a listed signer's ECDSA signature, refused if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [_verifyMintSignature](https://etherscan.io/address/0xe8094d112d60af0ef41a82048e1dea3aa0e25671#code) recovers the signature with ECDSA against the signer list; a sale asks for it only when the token needs a signature.
- [setTokenSaleConditions and setSigner](https://etherscan.io/address/0xe8094d112d60af0ef41a82048e1dea3aa0e25671#code) make a sale need a signature and replace a signer; only the owner or an admin can call them.
- The artist's account [0xd283…77af](https://etherscan.io/address/0xd2839e6d35efae479bcc932fe2779f97a24177af) holds only ID 1, which needs no signature; the owner is [0x3b1b…0d4d](https://etherscan.io/address/0x3b1bd4c99c059ed58155240fd01d6fc86a430d4d), an account without code.

## Reviewer notes

### Mechanism

_verifyMintSignature (packages/contracts/src/ERC721Base.sol, line 162) recovers a signer on line 180 and tests it on line 181 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (packages/contracts/src/ERC721Base.sol, line 195) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: every sale and settlement transfers from the artist's account (ERC721Base.sol, line 135), which holds one token, ID 1, and ID 1 needs no signature, so its sale and bids on its auction skip the check (lines 234 and 337). The owner, an account without code that has sent transactions, or an admin can make it need one with setTokenSaleConditions (line 701), or list a new token; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that the only token left to sell needs no signature and that the owner or an admin can make a sale need one again; migration notice and rating stand.
