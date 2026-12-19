---
id: shintarotoken-4abc2be2-rotate-signer-before-migrating
format: 2
title: 'ShintaroToken: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Sales are closed. If the owner reopens a sale window, a signer with real code breaks allowlist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a'
  name: ShintaroToken
  code: verified
  code_url: https://etherscan.io/address/0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a#code
  copies: 2
  family: 66b5b839438960c41369eaaff20380cc
  upgradeable: 'no'
  admin: '0x21c8c6da11f0e3477f183ba4fb15256fb7b9b9d1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace the signer with setSignerInfo before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a'
  file: contracts/shintaro2.sol
  line: 304
  has: return ecrecover(ethSignedMessageHash, v, r, s) == verifier;
  says: validSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a'
  file: contracts/shintaro2.sol
  line: 163
  has: function setSignerInfo
  says: setSignerInfo changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a'
  fn: verifier()(address)
  is: '0x046c2c915d899d550471d0a7b4d0facf79cde290'
  says: The signer it keeps in storage is 0x046c2c915d899d550471d0a7b4d0facf79cde290 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x046c2c915d899d550471d0a7b4d0facf79cde290'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a'
  file: contracts/shintaro2.sol
  line: 113
  has: require(token.start <= block.timestamp && block.timestamp <= token.end, "Sale not active");
  says: mint, the signed entry, reverts unless the token's sale window is open
  for:
  - what
  - justification
  - notes
- id: guard-state-0
  call: '0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a'
  fn: tokens(uint64)(bool,bool,uint64,uint64,uint64,uint256,uint256,uint256,string)
  args:
  - 0
  is: [false, false, 1, 100, 27, '100000000000000000', '1657238400', '1657497600', 'ipfs://QmZh7eTRton4tXDz1QKYwR6Q7CTKjreVXivnP82upJ3bFz']
  says: The sale window of token 0 ended at 1657497600 (2022-07-11)
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-1
  call: '0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a'
  fn: tokens(uint64)(bool,bool,uint64,uint64,uint64,uint256,uint256,uint256,string)
  args:
  - 1
  is: [false, false, 1, 100, 33, '100000000000000000', '1657238400', '1657497600', 'ipfs://QmNYgc62U4rEZb8KtwK5ZJyGecEpviCq9q882gRdugaxQL']
  says: The sale window of token 1 ended at 1657497600 (2022-07-11)
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-2
  call: '0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a'
  fn: tokens(uint64)(bool,bool,uint64,uint64,uint64,uint256,uint256,uint256,string)
  args:
  - 2
  is: [false, false, 1, 50, 14, '200000000000000000', '1657238400', '1657497600', 'ipfs://QmP3LC8YR6YLVQfDVfMT22cCnhNJS1J9vqv7N9BHYsKjK7']
  says: The sale window of token 2 ended at 1657497600 (2022-07-11)
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-3
  call: '0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a'
  fn: tokens(uint64)(bool,bool,uint64,uint64,uint64,uint256,uint256,uint256,string)
  args:
  - 3
  is: [false, false, 1, 50, 12, '200000000000000000', '1657238400', '1657497600', 'ipfs://Qmc14sEo7PvtT5EZH5Kp4yp3wY7J9w3txeYpm4KDZsqupx']
  says: The sale window of token 3 ended at 1657497600 (2022-07-11)
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-4
  call: '0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a'
  fn: tokens(uint64)(bool,bool,uint64,uint64,uint64,uint256,uint256,uint256,string)
  args:
  - 4
  is: [false, false, 1, 25, 3, '700000000000000000', '1657238400', '1657497600', 'ipfs://QmeDiAPYzxNqZQsFxdMTy7dEMFp4L5h3KX1NGzc7Y6dFk6']
  says: The sale window of token 4 ended at 1657497600 (2022-07-11)
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-5
  call: '0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a'
  fn: tokens(uint64)(bool,bool,uint64,uint64,uint64,uint256,uint256,uint256,string)
  args:
  - 5
  is: [false, false, 1, 10, 2, '1250000000000000000', '1657238400', '1657497600', 'ipfs://QmeZLNr2g69iKqWRGp4T9Em7ZqnWXWQgVqNniBb9VB6z1w']
  says: The sale window of token 5 ended at 1657497600 (2022-07-11)
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-6
  call: '0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a'
  fn: tokens(uint64)(bool,bool,uint64,uint64,uint64,uint256,uint256,uint256,string)
  args:
  - 6
  is: [false, false, 1, 610, 93, '0', '1655676000', '1655762400', 'ipfs://QmUb2jK4J2hY4y6y33E6HjufcFoo6Y2L5eJkJMzrmkY3W4']
  says: The sale window of token 6 ended at 1655762400 (2022-06-20)
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-7
  call: '0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a'
  fn: tokens(uint64)(bool,bool,uint64,uint64,uint64,uint256,uint256,uint256,string)
  args:
  - 7
  is: [false, false, 1, 610, 79, '0', '1655676000', '1655762400', 'ipfs://QmNfDxLnBPLLPwgbbFYjv7h3cNrRcwVNGNvCC4ttWLyCfi']
  says: The sale window of token 7 ended at 1655762400 (2022-06-20)
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: guard-state-8
  call: '0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a'
  fn: tokens(uint64)(bool,bool,uint64,uint64,uint64,uint256,uint256,uint256,string)
  args:
  - 8
  is: [false, false, 0, 0, 0, '0', '0', '0', '']
  says: Token 8 is not set up; its window is empty
  for:
  - what
  - notes
- id: guard-setter
  source: '0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a'
  file: contracts/shintaro2.sol
  lines:
  - 207
  - 211
  has: function setupActiveTime( uint64[] calldata _tokenIds, uint256[] calldata _start, uint256[] calldata _end ) external onlyOwner {
  says: The owner can open a token's sale window again with setupActiveTime
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner
  call: '0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a'
  fn: owner()(address)
  is: '0x21c8c6da11f0e3477f183ba4fb15256fb7b9b9d1'
  says: The owner, who can reopen the sale, is 0x21c8c6da11f0e3477f183ba4fb15256fb7b9b9d1
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner-code
  code: '0x21c8c6da11f0e3477f183ba4fb15256fb7b9b9d1'
  is: empty
  says: The owner is an account without code
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0x21c8c6da11f0e3477f183ba4fb15256fb7b9b9d1'
  min: 98
  says: The owner has sent transactions
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint checks the window at shintaro2.sol:113 before the signature; tokens 0-7 ended in 2022, token 8 is empty; setupActiveTime (207, onlyOwner) reopens; verifier 0x046c\u2026 has no code"
  claims: "543fc0584c8d697b9b3612cd02f2a6b3b51fbe8aef03bc8bb6777d8a9ec5973b"
related: []
---

## What happens

ShintaroToken checks the signer's ECDSA signature in validSignature for allowlist mints, but every sale window is closed. The owner can reopen one; then a signer that takes real code breaks allowlist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [validSignature](https://etherscan.io/address/0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerInfo and setupActiveTime](https://etherscan.io/address/0x4abc2be290f8bb4326ec71fed3ed322b79d9f88a#code) change the signer and reopen a sale window, and every window is closed; only the owner can call them.
- The signer at the block is [0x046c…e290](https://etherscan.io/address/0x046c2c915d899d550471d0a7b4d0facf79cde290), an account without code.

## Reviewer notes

### Mechanism

validSignature (contracts/shintaro2.sol, line 301) recovers a signer on line 304 and tests it on line 304 against the signer it keeps in storage (verifier() returns 0x046c2c915d899d550471d0a7b4d0facf79cde290). Neither isValidSignature selector is in the code, so that account is never asked. setSignerInfo (contracts/shintaro2.sol, line 163) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint, the signed entry, reverts at line 113 unless the token's sale window is open. The windows of tokens 0 to 5 ended at 1657497600 (2022-07-11) and those of tokens 6 and 7 at 1655762400 (2022-06-20); token 8 is not set up. The owner's transactions to the contract, from the explorer's full transaction list up to the block, set up only tokens 0 to 7 (setupEditions for 6 and 7, setupActiveTime for 0 to 5, no setupToken). The owner, an account without code that has sent transactions, can reopen a window with setupActiveTime (line 207, onlyOwner); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
