---
id: mysterydrops-a5df120f-rotate-signer-before-migrating
format: 2
title: 'MysteryDrops: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Token 1 is sold out and no other id read has a supply. If the owner sets one, a signer with real code breaks mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5df120f471183190831db4254c24fdc4512391b'
  name: MysteryDrops
  code: verified
  code_url: https://etherscan.io/address/0xa5df120f471183190831db4254c24fdc4512391b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x762ba8627a1f4ffc4b85595d3c0a7cae4b363499'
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
  source: '0xa5df120f471183190831db4254c24fdc4512391b'
  file: contracts/MysteryDrops.sol
  line: 129
  has: ).toEthSignedMessageHash().recover(sig);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa5df120f471183190831db4254c24fdc4512391b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa5df120f471183190831db4254c24fdc4512391b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa5df120f471183190831db4254c24fdc4512391b'
  file: contracts/MysteryDrops.sol
  line: 131
  has: require(sigRecover == signer, "Invalid Signer");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa5df120f471183190831db4254c24fdc4512391b'
  file: contracts/MysteryDrops.sol
  line: 78
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa5df120f471183190831db4254c24fdc4512391b'
  fn: signer()(address)
  is: '0x3fc9001cc8c909d08fce0fd5dd46611158ee7e8e'
  says: The signer it keeps in storage is 0x3fc9001cc8c909d08fce0fd5dd46611158ee7e8e at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x3fc9001cc8c909d08fce0fd5dd46611158ee7e8e'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply-condition
  source: '0xa5df120f471183190831db4254c24fdc4512391b'
  file: contracts/MysteryDrops.sol
  line: 116
  has: 'require(maxSupply[tokenId] > 0, "Supply not set");'
  says: A mint needs a supply set for its token id, before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: room-condition
  source: '0xa5df120f471183190831db4254c24fdc4512391b'
  file: contracts/MysteryDrops.sol
  line: 118
  has: totalSupply(tokenId) + amount <= maxSupply[tokenId],
  says: A mint needs room under the token id's supply
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: max-1
  call: '0xa5df120f471183190831db4254c24fdc4512391b'
  fn: maxSupply(uint256)(uint256)
  args:
  - '1'
  is: '50'
  says: Token id 1 has a supply of 50
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: minted-1
  call: '0xa5df120f471183190831db4254c24fdc4512391b'
  fn: totalSupply(uint256)(uint256)
  args:
  - '1'
  is: '50'
  says: All 50 of token id 1 exist at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: max-2
  call: '0xa5df120f471183190831db4254c24fdc4512391b'
  fn: maxSupply(uint256)(uint256)
  args:
  - '2'
  is: '0'
  says: Token id 2 has no supply set
  for:
  - justification
  - notes
- id: supply-setter
  source: '0xa5df120f471183190831db4254c24fdc4512391b'
  file: contracts/MysteryDrops.sol
  line: 69
  has: function setMaxSupply(uint256 tokenId, uint256 supply) external onlyOwner {
  says: Only the owner can call setMaxSupply
  for:
  - what
  - action
  - evidence-2
  - notes
- id: supply-write
  source: '0xa5df120f471183190831db4254c24fdc4512391b'
  file: contracts/MysteryDrops.sol
  line: 71
  has: maxSupply[tokenId] = supply;
  says: setMaxSupply sets a supply for any token id
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xa5df120f471183190831db4254c24fdc4512391b'
  fn: owner()(address)
  is: '0x762ba8627a1f4ffc4b85595d3c0a7cae4b363499'
  says: The owner can set a supply and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x762ba8627a1f4ffc4b85595d3c0a7cae4b363499'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x762ba8627a1f4ffc4b85595d3c0a7cae4b363499'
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
  note: "tools/verify_card.py, another model, from --prepare: mint (MysteryDrops.sol:129-131) is the only recover; token 1 sold out 50/50, id 2 unset; live EOA owner can setMaxSupply and setSigner"
  claims: "1fbd24044c2a28df6a4e6530b6a071b13f4f644853645bf9cc8c66acf16468cc"
related: []
---

## What happens

MysteryDrops's mint, its only signed function, is dormant: token 1 is sold out and no other id read has a supply. The owner can set one; then mints need the signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0xa5df120f471183190831db4254c24fdc4512391b#code) needs a supply set for the token id and room under it, then checks an ECDSA signature against the stored signer.
- [setMaxSupply and setSigner](https://etherscan.io/address/0xa5df120f471183190831db4254c24fdc4512391b#code) set a supply and replace the signer; only the owner can call them.
- Token 1 is sold out (50 of 50); the owner is [0x762b…3499](https://etherscan.io/address/0x762ba8627a1f4ffc4b85595d3c0a7cae4b363499), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/MysteryDrops.sol, line 109) recovers a signer on line 129 and tests it on line 131 against the signer it keeps in storage (signer() returns 0x3fc9001cc8c909d08fce0fd5dd46611158ee7e8e). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/MysteryDrops.sol, line 78) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint requires maxSupply[tokenId] > 0 and room under it (contracts/MysteryDrops.sol lines 116-118). Token id 1, the only one the constructor sets, holds 50 of 50; the other ids read at the block have none (id 2 shown), and maxSupply is a mapping that cannot be listed. The owner, an account without code that has sent transactions, can call setMaxSupply (lines 69-71); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states token 1 sold out with no other supply set and the owner's setMaxSupply to reopen mints; migration notice and rating stand.
