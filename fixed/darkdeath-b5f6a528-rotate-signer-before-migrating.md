---
id: darkdeath-b5f6a528-rotate-signer-before-migrating
format: 2
title: 'DarkDeath: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The whitelist mint is sold out and nobody can burn. The owner can add a burn path; then real-code signers break it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5f6a5283834f60c222a0b22af6f55e1e882a6d2'
  name: DarkDeath
  code: verified
  code_url: https://etherscan.io/address/0xb5f6a5283834f60c222a0b22af6f55e1e882a6d2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9d837c86de21c450304d13586b981f88635582d9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 40
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb5f6a5283834f60c222a0b22af6f55e1e882a6d2'
  file: contracts/dd.sol
  line: 154
  has: return owner() == data.toEthSignedMessageHash().recover(proof);
  says: isValidProof recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb5f6a5283834f60c222a0b22af6f55e1e882a6d2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb5f6a5283834f60c222a0b22af6f55e1e882a6d2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0xb5f6a5283834f60c222a0b22af6f55e1e882a6d2'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb5f6a5283834f60c222a0b22af6f55e1e882a6d2'
  fn: owner()(address)
  is: '0x9d837c86de21c450304d13586b981f88635582d9'
  says: Its owner is 0x9d837c86de21c450304d13586b981f88635582d9 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x9d837c86de21c450304d13586b981f88635582d9'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply-condition
  source: '0xb5f6a5283834f60c222a0b22af6f55e1e882a6d2'
  file: contracts/dd.sol
  lines:
  - 89
  - 92
  has: require(totalSupply() + _mintAmount <= maxSupply, 'Max supply exceeded!');
  says: mintWhitelist reverts through mintCompliance when totalSupply() reaches maxSupply
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: supply-shut
  call: '0xb5f6a5283834f60c222a0b22af6f55e1e882a6d2'
  fn: totalSupply()(uint256)
  is: 6666
  says: totalSupply() is 6666 at the block, so every whitelist mint reverts
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: supply-max
  call: '0xb5f6a5283834f60c222a0b22af6f55e1e882a6d2'
  fn: maxSupply()(uint256)
  is: 6666
  says: maxSupply is 6666 at the block
  for:
  - what
  - notes
- id: supply-no-setter
  source: '0xb5f6a5283834f60c222a0b22af6f55e1e882a6d2'
  file: contracts/dd.sol
  line: 63
  has: uint256 public maxSupply = 6666;
  says: maxSupply is written at its declaration; the set* functions never write it
  for:
  - what
  - notes
- id: reopen-burn
  source: '0xb5f6a5283834f60c222a0b22af6f55e1e882a6d2'
  file: contracts/dd.sol
  lines:
  - 121
  - 122
  has: function burnFromDeath(uint256 tokenId) public onlyMinions {
  says: The only burn needs a deaths minion; ERC721A totalSupply() subtracts burns
  for:
  - what
  - evidence-2
  - notes
- id: reopen-add
  source: '0xb5f6a5283834f60c222a0b22af6f55e1e882a6d2'
  file: contracts/dd.sol
  lines:
  - 76
  - 78
  has: function addMinion(address a) public onlyOwner {
  says: The owner can add a minion, whose burn frees a slot and reopens the mint
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-live
  nonce: '0x9d837c86de21c450304d13586b981f88635582d9'
  min: 1
  says: The owner's account has sent transactions, so it can add a minion
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Settled at the block: totalSupply() 6666 = maxSupply 6666 (no setter) reverts every mintWhitelist; only addMinion (owner, nonce 34) then burnFromDeath can free a slot."
  claims: "6bb46f9e753c8cdd76a17c8bd31e1e6b47f2912f5ded6e5516f91f6a7ebfaf9a"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: totalSupply() is 6666 = maxSupply with no setter at the block, so every whitelist mint reverts; only the owner's addMinion can free a slot"
  claims: "8b3c77e70361e90c650ebc9f07cb5a0551c9bdbae95c890957c7831220914aad"
related: []
---

## What happens

DarkDeath's whitelist mint needs its owner's ECDSA signature, but the collection is sold out and nobody can burn, so no mint can complete. The owner can add a minion whose burn frees a slot; then real code on the signer breaks the mint. EIP-7702 delegations still work.

## Evidence

- [mintWhitelist](https://etherscan.io/address/0xb5f6a5283834f60c222a0b22af6f55e1e882a6d2#code) recovers the signature with ECDSA against owner() and reverts through mintCompliance when totalSupply() reaches maxSupply.
- [addMinion and burnFromDeath](https://etherscan.io/address/0xb5f6a5283834f60c222a0b22af6f55e1e882a6d2#code) are the only way to free a slot: only the owner adds a minion and only a minion burns; maxSupply has no setter.
- totalSupply() is 6666 of 6666 at the block. The owner is [0x9d83…82d9](https://etherscan.io/address/0x9d837c86de21c450304d13586b981f88635582d9), an account without code that has sent transactions.

## Reviewer notes

### Mechanism

isValidProof (contracts/dd.sol, line 152) recovers a signer on line 154 and tests it on line 154 against its owner (owner() returns 0x9d837c86de21c450304d13586b981f88635582d9). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintCompliance (line 91) reverts 'Max supply exceeded!' at the block because totalSupply() is 6666 and maxSupply (line 63, no setter) is 6666, and the only burn, burnFromDeath (line 121), needs a deaths minion, while no addMinion call is on record in the contract's transactions. The owner, an account without code that has sent transactions, can add a minion (line 76) whose burn frees a slot; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the sold-out collection and the owner's burn path; migration notice and rating stand.
