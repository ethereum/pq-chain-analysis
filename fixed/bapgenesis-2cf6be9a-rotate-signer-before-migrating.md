---
id: bapgenesis-2cf6be9a-rotate-signer-before-migrating
format: 2
title: 'BAPGenesis: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The mint reverts (cap below minted) and its signature gate is off; the owner can reopen both; replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  name: BAPGenesis
  code: verified
  code_url: https://etherscan.io/address/0x2cf6be9aac1c7630d5a23af88c28275c70eb8819#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3689540e39ac2e01f15942b099dba0fe14d471c2'
value:
  usd: 530
  basis: held
activity:
  txs_90d: 414
impact: liveness
action: Raise the cap, turn the whitelist phase on and replace the signer with setSecret before the signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  file: contracts/BAPGenesis.sol
  line: 383
  has: signer = ecrecover(hash, v, r, s);
  says: _verifyHashSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  file: contracts/BAPGenesis.sol
  line: 385
  has: return secret == signer;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  file: contracts/BAPGenesis.sol
  line: 186
  has: function setSecret
  says: setSecret changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  fn: secret()(address)
  is: '0xb1bbe302bb74f45564258a8eb00e7852230a33ff'
  says: The signer it keeps in storage is 0xb1bbe302bb74f45564258a8eb00e7852230a33ff at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xb1bbe302bb74f45564258a8eb00e7852230a33ff'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mint-condition
  source: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  file: contracts/BAPGenesis.sol
  line: 111
  has: require(maxSupply >= tokenAmount + _totalMinted(), "Supply limit");
  says: mint reverts when the minted count reaches the cap
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: mint-closed
  call: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  fn: minted()(uint256)
  is: '10501'
  says: the minted count is 10,501 at the block, above the cap read below
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: mint-cap
  call: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  fn: maxSupply()(uint256)
  is: '10500'
  says: the cap is 10,500 at the block, below the minted count
  for:
  - what
  - evidence-1
  - notes
- id: mint-cap-setter
  source: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  file: contracts/BAPGenesis.sol
  line: 219
  has: function setMaxSupply(uint256 _totalSupply) external onlyOwner {
  says: the owner can raise the cap; it must stay at or above the minted count (line 220)
  for:
  - what
  - action
  - evidence-2
  - notes
- id: phase-condition
  source: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  file: contracts/BAPGenesis.sol
  line: 341
  has: if (!whitelisted) {
  says: _verify returns true on the next line without checking a signature while the whitelist phase is off
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: phase-closed
  call: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  fn: whitelisted()(bool)
  is: false
  says: the whitelist phase is off at the block, so the signature gate is inactive
  for:
  - what
  - evidence-1
  - notes
- id: phase-setter
  source: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  file: contracts/BAPGenesis.sol
  line: 198
  has: function setWhitelisted(bool _whitelisted) external onlyOwner {
  says: the owner can turn the whitelist phase on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x2cf6be9aac1c7630d5a23af88c28275c70eb8819'
  fn: owner()(address)
  is: '0x3689540e39ac2e01f15942b099dba0fe14d471c2'
  says: The owner is an account without code that can reopen the mint and replace the signer
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0x3689540e39ac2e01f15942b099dba0fe14d471c2'
  min: 1
  says: the owner has sent transactions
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
- who: "parithosh:01a25b3b-cda1, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Mint closure re-read at the block: minted 10,501 above maxSupply 10,500 (line 111) and whitelisted false skips the signature (line 341); owner-settable cap and phase reopen it."
  claims: "331d05338040c33a36e0b112e42ec406accbb7d812b881397f056db279523f17"
related: []
---

## What happens

The mint's signature gate is off and its cap is below the minted count, so no mint runs at the block. The owner can raise the cap and turn the gate on; then mints need an ECDSA signature of the stored signer, which fails if that account takes real code. An EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x2cf6be9aac1c7630d5a23af88c28275c70eb8819#code) reverts at the block: the cap (maxSupply 10,500) is below the minted count (10,501), and the whitelist phase is off, so no signature is checked.
- [setSecret, setWhitelisted and setMaxSupply](https://etherscan.io/address/0x2cf6be9aac1c7630d5a23af88c28275c70eb8819#code) replace the signer, switch the phase on and raise the cap; only the owner can call them.
- The signer at the block is [0xb1bb…33ff](https://etherscan.io/address/0xb1bbe302bb74f45564258a8eb00e7852230a33ff), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/BAPGenesis.sol, line 103) requires the sale open (line 109, true) and then the cap: line 111 requires maxSupply >= tokenAmount + the minted count, and at the block maxSupply is 10,500 while the minted count is 10,501, so every mint reverts. It then calls _verify (line 113), which returns true without checking a signature while the whitelist phase is off (lines 341-342; whitelisted() is false). setWhitelisted (line 198) switches the phase on; setMaxSupply (line 219) raises the cap, which must stay at or above the minted count (line 220); setSecret (line 186) writes the signer. _verifyHashSignature (line 356) recovers a signer on line 383 and tests it on line 385 against the signer it keeps in storage (secret() returns 0xb1bbe302bb74f45564258a8eb00e7852230a33ff). Neither isValidSignature selector is in the code, so that account is never asked. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint reverts on the cap (line 111): maxSupply is 10,500 against a minted count of 10,501, and _verify (line 341) returns true without a signature while the whitelist phase is off. The owner, an account without code that has sent transactions, can raise the cap with setMaxSupply (line 219) and turn the phase on with setWhitelisted (line 198); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the closed mint (the cap is below the minted count and the signature gate is off) and the owner's way to reopen it; migration notice and rating stand.
