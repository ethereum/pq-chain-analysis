---
id: castersminterl1-d0fb6f1c-rotate-signer-before-migrating
format: 2
title: 'CastersMinterL1: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Its collection is not owned by this minter. If the owner hands it over, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0fb6f1cecb97c200d95b412bb28d516c2132d36'
  name: CastersMinterL1
  code: verified
  code_url: https://etherscan.io/address/0xd0fb6f1cecb97c200d95b412bb28d516c2132d36#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfff73dbf378c8fbf53f630a963c03fb8a00c64f8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd0fb6f1cecb97c200d95b412bb28d516c2132d36'
  file: src/mainnet/CastersMinterL1.sol
  line: 189
  has: if (ECDSA.recover(hashVoucher(v), sig) != signer) revert BadSignature();
  says: _redeem recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd0fb6f1cecb97c200d95b412bb28d516c2132d36'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd0fb6f1cecb97c200d95b412bb28d516c2132d36'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd0fb6f1cecb97c200d95b412bb28d516c2132d36'
  file: src/mainnet/CastersMinterL1.sol
  line: 258
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd0fb6f1cecb97c200d95b412bb28d516c2132d36'
  fn: signer()(address)
  is: '0xd91d28f7ea507fb95bf19fca75f3239f7aea1396'
  says: The signer it keeps in storage is 0xd91d28f7ea507fb95bf19fca75f3239f7aea1396 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xd91d28f7ea507fb95bf19fca75f3239f7aea1396'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-call
  source: '0xd0fb6f1cecb97c200d95b412bb28d516c2132d36'
  file: 'src/mainnet/CastersMinterL1.sol'
  line: 124
  has: 'tokenId = collection.forgeOriginal(v.to, _character(v, c));'
  says: 'mintOriginal, the signed entry, calls the collection'
  for:
  - what
  - justification
  - notes
- id: collection
  call: '0xd0fb6f1cecb97c200d95b412bb28d516c2132d36'
  fn: 'collection()(address)'
  is: '0x3ac403b45dbb12ea2344c7791fa5c5335295bcc7'
  says: 'The collection it calls'
  for:
  - what
  - evidence-2
  - notes
- id: guard-condition
  source: '0x3ac403b45dbb12ea2344c7791fa5c5335295bcc7'
  file: 'src/mainnet/CastersCharactersL1.sol'
  lines:
  - 150
  - 152
  has: 'onlyOwner'
  says: 'That collection function carries onlyOwner'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x3ac403b45dbb12ea2344c7791fa5c5335295bcc7'
  fn: 'owner()(address)'
  is: '0xfff73dbf378c8fbf53f630a963c03fb8a00c64f8'
  says: 'At the block the collection''s owner is 0xfff7…64f8, not this minter'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xd0fb6f1cecb97c200d95b412bb28d516c2132d36'
  fn: 'owner()(address)'
  is: '0xfff73dbf378c8fbf53f630a963c03fb8a00c64f8'
  says: 'The minter''s owner is the same account'
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xfff73dbf378c8fbf53f630a963c03fb8a00c64f8'
  is: 'empty'
  says: 'That account has no code'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x3ac403b45dbb12ea2344c7791fa5c5335295bcc7'
  file: 'node_modules/@openzeppelin/contracts/access/Ownable.sol'
  line: 84
  has: 'function transferOwnership(address newOwner) public virtual onlyOwner {'
  says: 'The collection''s owner can hand it over with transferOwnership'
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _redeem compares ECDSA.recover with stored signer (CastersMinterL1.sol:189), no 1271 selector; setSigner is onlyOwner with a live owner; signer 0xd91d\u20261396 has no code"
  claims: "19f9840a80405ed15bbaae090cb158116553fbfc1f2741bc2d6e86650b20b4a2"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's dormant reading holds on the node: mintOriginal, the signed entry, calls the collection; That collection function carries onlyOwner; At the block the collection's owner is 0xfff7\u202664f8, not this minter; The collection's owner can hand it over with transferOwnership; The minter's owner is the same account. Every claim of the card is backed by a check that passed; the migration notice and rating stand."
  claims: "affe7561dfa9e7c2cc540009aa9d129f74fc4b169b24fed54387a8b6abb7f4f6"
related: []
---

## What happens

CastersMinterL1 checks the signer's ECDSA signature for signed mints, but each calls a collection function only the collection's owner may call, and that owner is not this minter. The owner can hand it over; then a signer with real code breaks them. EIP-7702 delegations still work.

## Evidence

- [_redeem](https://etherscan.io/address/0xd0fb6f1cecb97c200d95b412bb28d516c2132d36#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xd0fb6f1cecb97c200d95b412bb28d516c2132d36#code) changes the signer, and only the owner can call it; the [collection](https://etherscan.io/address/0x3ac403b45dbb12ea2344c7791fa5c5335295bcc7#code) answers only its owner, the same account, which can hand it to this minter.
- The signer at the block is [0xd91d…1396](https://etherscan.io/address/0xd91d28f7ea507fb95bf19fca75f3239f7aea1396), an account without code.

## Reviewer notes

### Mechanism

_redeem (src/mainnet/CastersMinterL1.sol, line 184) recovers a signer on line 189 and tests it on line 189 against the signer it keeps in storage (signer() returns 0xd91d28f7ea507fb95bf19fca75f3239f7aea1396). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/mainnet/CastersMinterL1.sol, line 258) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintOriginal, the signed entry, calls the collection at line 124, which only the collection's owner may call (CastersCharactersL1.sol, lines 150-152); that owner is 0xfff7…64f8, not this minter, so every call reverts. That account, which also owns this minter and has sent transactions, can hand the collection to the minter with transferOwnership; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the reading for #587 states the shut signed path and who can reopen it; migration notice and rating stand.
