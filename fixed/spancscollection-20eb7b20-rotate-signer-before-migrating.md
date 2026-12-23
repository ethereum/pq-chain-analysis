---
id: spancscollection-20eb7b20-rotate-signer-before-migrating
format: 2
title: 'SpancsCollection: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Its only artwork is sold out at the block. If the owner adds one, a signer with real code breaks premint.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x20eb7b20c8d9b56859fdf3e1d86f0eba636b944f'
  name: SpancsCollection
  code: verified
  code_url: https://etherscan.io/address/0x20eb7b20c8d9b56859fdf3e1d86f0eba636b944f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x13c4d22a8dbb2559b516e10fe0de47ba4b4a03eb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x20eb7b20c8d9b56859fdf3e1d86f0eba636b944f'
  file: contracts/SpancsCollection.sol
  line: 151
  has: return messageHash.recover(signature) == owner();
  says: isWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x20eb7b20c8d9b56859fdf3e1d86f0eba636b944f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x20eb7b20c8d9b56859fdf3e1d86f0eba636b944f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  selector: '0x20eb7b20c8d9b56859fdf3e1d86f0eba636b944f'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x20eb7b20c8d9b56859fdf3e1d86f0eba636b944f'
  fn: owner()(address)
  is: '0x13c4d22a8dbb2559b516e10fe0de47ba4b4a03eb'
  says: Its owner is 0x13c4d22a8dbb2559b516e10fe0de47ba4b4a03eb at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x13c4d22a8dbb2559b516e10fe0de47ba4b4a03eb'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x20eb7b20c8d9b56859fdf3e1d86f0eba636b944f'
  file: 'contracts/SpancsCollection.sol'
  line: 124
  has: 'require(idToArtworkData[id].minted < idToArtworkData[id].editions, "SpancsCollection: This artwork is sold out!");'
  says: 'premintArtwork reverts unless the artwork has editions left'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x20eb7b20c8d9b56859fdf3e1d86f0eba636b944f'
  fn: 'getAllArtworks()((uint256,uint256,string,uint256,uint256,uint256[],uint256[],bool)[])'
  is: [[130, 0, 'Runes I', 125000000000000000, 130, [], [], true]]
  says: 'the only artwork has 130 editions and 130 minted at the block: premintArtwork is shut for it'
  for: [what, evidence-3, notes]
- id: shut-tracker
  storage: '0x20eb7b20c8d9b56859fdf3e1d86f0eba636b944f'
  slot: 11
  is: 130
  says: '_tokenIdTracker (slot 11 after ERC721, ERC721Enumerable, Ownable) is 130, all of artwork 0: no giveaway gave another id editions'
  for: [what, notes]
- id: shut-setter
  source: '0x20eb7b20c8d9b56859fdf3e1d86f0eba636b944f'
  file: 'contracts/SpancsCollection.sol'
  lines: [101, 103]
  has: 'function addArtwork(uint _editions, string memory _name, uint _price, uint[] memory _burned, uint[] memory _owned) external onlyOwner { Artwork memory artwork = Artwork(_editions, currentId, _name, _price, 0, _burned, _owned, false); idToArtworkData[currentId] = artwork;'
  says: 'the owner can add an artwork with editions with addArtwork, which reopens premintArtwork for it'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x20eb7b20c8d9b56859fdf3e1d86f0eba636b944f'
  fn: 'owner()(address)'
  is: '0x13c4d22a8dbb2559b516e10fe0de47ba4b4a03eb'
  says: 'the owner, who can call addArtwork, is an account without code'
  for: [what, evidence-3, notes]
- id: shut-owner-nonce
  nonce: '0x13c4d22a8dbb2559b516e10fe0de47ba4b4a03eb'
  min: 1
  says: 'the owner has sent transactions: it is live'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isWhitelisted requires owner() (line 151, no 1271); the only artwork has 130 of 130 minted and tracker slot 11 is 130 (no giveaway editions); live code-less owner (nonce 592) can addArtwork"
  claims: "50cc706cb9a54f77d9d635d6cad8a0974554324e77dfa9c92d4316fefc81dcf3"
related: []
---

## What happens

SpancsCollection's premint checks its owner's ECDSA signature in isWhitelisted, and at the block premint is shut: its only artwork is sold out. The owner can add an artwork; then an owner with real code breaks premint. EIP-7702 delegations still work. transferOwnership changes the signer first.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0x20eb7b20c8d9b56859fdf3e1d86f0eba636b944f#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership](https://etherscan.io/address/0x20eb7b20c8d9b56859fdf3e1d86f0eba636b944f#code) changes the signer.
- The signer is the owner [0x13c4…03eb](https://etherscan.io/address/0x13c4d22a8dbb2559b516e10fe0de47ba4b4a03eb), without code. Its one artwork is sold out; it can add one with [addArtwork](https://etherscan.io/address/0x20eb7b20c8d9b56859fdf3e1d86f0eba636b944f#code).

## Reviewer notes

### Mechanism

isWhitelisted (contracts/SpancsCollection.sol, line 148) recovers a signer on line 151 and tests it on line 151 against its owner (owner() returns 0x13c4d22a8dbb2559b516e10fe0de47ba4b4a03eb). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getAllArtworks shows one artwork with 130 of 130 editions minted, so premintArtwork reverts (line 124); _tokenIdTracker is 130, so giveaway never added editions to another id. The owner, an account without code that has sent transactions, can reopen it with addArtwork (line 101); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#515) states the shut signed path and how it reopens; migration notice and rating stand.
