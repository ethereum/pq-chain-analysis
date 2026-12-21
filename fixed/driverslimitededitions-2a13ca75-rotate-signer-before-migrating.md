---
id: driverslimitededitions-2a13ca75-rotate-signer-before-migrating
format: 2
title: 'DriversLimitedEditions: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing is left to sell. If a signed sale is listed again, a signer with real code breaks it; it can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a13ca75851eb518375d6e9cf7d1441bcf4a8258'
  name: DriversLimitedEditions
  code: verified
  code_url: https://etherscan.io/address/0x2a13ca75851eb518375d6e9cf7d1441bcf4a8258#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3b1bd4c99c059ed58155240fd01d6fc86a430d4d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x2a13ca75851eb518375d6e9cf7d1441bcf4a8258'
  file: packages/contracts/src/ERC721Base.sol
  line: 166
  has: address addr = ECDSA.recover(digest, data.signature);
  says: _verifyMintSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2a13ca75851eb518375d6e9cf7d1441bcf4a8258'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2a13ca75851eb518375d6e9cf7d1441bcf4a8258'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x2a13ca75851eb518375d6e9cf7d1441bcf4a8258'
  file: packages/contracts/src/ERC721Base.sol
  line: 167
  has: return approvedSigners[addr] && addr != address(0);
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x2a13ca75851eb518375d6e9cf7d1441bcf4a8258'
  file: packages/contracts/src/ERC721Base.sol
  line: 181
  has: function setSigner
  says: setSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signed-only
  source: '0x2a13ca75851eb518375d6e9cf7d1441bcf4a8258'
  file: packages/contracts/src/DriversLimitedEditions.sol
  line: 238
  has: if (tokenData.requiresSig && !_verifyMintSignature(baseId, to, signature)) {
  says: a sale asks for a signature only when the token needs one
  for:
  - what
  - evidence-1
  - notes
- id: sells-from-artist
  source: '0x2a13ca75851eb518375d6e9cf7d1441bcf4a8258'
  file: packages/contracts/src/ERC721Base.sol
  line: 121
  has: require(everfresh == _ownerOf[id], "WRONG_FROM");
  says: every sale and settlement transfers a token the artist's account holds
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: artist
  call: '0x2a13ca75851eb518375d6e9cf7d1441bcf4a8258'
  fn: everfresh()(address)
  is: '0xbb3444a06e9928dda9a739cdab3e0c5cf6890099'
  says: the artist's account the sales transfer from
  for:
  - evidence-3
  - notes
- id: artist-empty
  call: '0x2a13ca75851eb518375d6e9cf7d1441bcf4a8258'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbb3444a06e9928dda9a739cdab3e0c5cf6890099'
  is: 0
  says: the artist's account holds no token of this contract, so no sale can transfer one
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: auction-count
  source: '0x2a13ca75851eb518375d6e9cf7d1441bcf4a8258'
  file: packages/contracts/src/DriversLimitedEditions.sol
  line: 754
  has: ++activeAuctions;
  says: every auction created adds one to the count; only a cancellation, a settlement or an early sale removes it
  for:
  - notes
- id: no-auction
  call: '0x2a13ca75851eb518375d6e9cf7d1441bcf4a8258'
  fn: activeAuctions()(uint256)
  is: 0
  says: no auction is running, so no bid can be placed
  for:
  - what
  - evidence-3
  - notes
- id: list-setter
  source: '0x2a13ca75851eb518375d6e9cf7d1441bcf4a8258'
  file: packages/contracts/src/DriversLimitedEditions.sol
  lines:
  - 621
  - 628
  has: function addTokenForSale(
  says: the owner or an admin can list a new token that needs a signature
  for:
  - what
  - action
  - evidence-2
  - notes
- id: list-mints
  source: '0x2a13ca75851eb518375d6e9cf7d1441bcf4a8258'
  file: packages/contracts/src/DriversLimitedEditions.sol
  line: 654
  has: _mint(everfresh, baseId);
  says: a newly listed token is minted to the artist's account, so it can be sold
  for:
  - what
  - notes
- id: owner
  call: '0x2a13ca75851eb518375d6e9cf7d1441bcf4a8258'
  fn: owner()(address)
  is: '0x3b1bd4c99c059ed58155240fd01d6fc86a430d4d'
  says: the owner, who can list a token and replace a signer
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
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: ERC721Base.sol:166-167 checks ECDSA.recover against approvedSigners with no 1271 path; setSigner (line 181) can rotate it and the owner is a live EOA (nonce 883)."
  claims: "77e1319d11491177b03b0fa4e05c73499ab27e55b637b84c1635fe4c40c03bc5"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: every sale/settle transfers from everfresh (balance 0), activeAuctions is 0, signed bids need an admin-created auction; live EOA owner can list and setSigner"
  claims: "f4e2c0328772df4772f09b9d108a012b9df5312be4619f757c7d2c72af973569"
related: []
---

## What happens

DriversLimitedEditions has nothing left to sell: the artist's account it sells from holds no token and no auction runs. If the team lists a new token that needs a signature, buyers need a listed signer's ECDSA signature, refused if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [_verifyMintSignature](https://etherscan.io/address/0x2a13ca75851eb518375d6e9cf7d1441bcf4a8258#code) recovers the signature with ECDSA against the signer list; a sale asks for it only when the token needs a signature.
- [addTokenForSale and setSigner](https://etherscan.io/address/0x2a13ca75851eb518375d6e9cf7d1441bcf4a8258#code) list a new token and replace a signer; only the owner or an admin can call them.
- The artist's account [0xbb34…0099](https://etherscan.io/address/0xbb3444a06e9928dda9a739cdab3e0c5cf6890099) holds no token and no auction runs; the owner is [0x3b1b…0d4d](https://etherscan.io/address/0x3b1bd4c99c059ed58155240fd01d6fc86a430d4d), an account without code.

## Reviewer notes

### Mechanism

_verifyMintSignature (packages/contracts/src/ERC721Base.sol, line 148) recovers a signer on line 166 and tests it on line 167 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (packages/contracts/src/ERC721Base.sol, line 181) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: every sale and settlement transfers from the artist's account (ERC721Base.sol, line 121), which holds no token, and activeAuctions() is 0, so no auction takes bids (each one created counts on line 754 until it is cancelled, settled or sold early). The owner, an account without code that has sent transactions, or an admin can list a new token that needs a signature with addTokenForSale (line 621), which mints it to the artist; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that nothing is left to sell (the artist's account is empty, no auction runs) and that the owner or an admin can list a signed sale again; migration notice and rating stand.
