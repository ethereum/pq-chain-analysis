---
id: ethernals-4f8ab77e-rotate-signer-before-migrating
format: 2
title: 'Ethernals: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4f8ab77e9a839f624d5b00cf227bd61d17957840'
  name: Ethernals
  code: verified
  code_url: https://etherscan.io/address/0x4f8ab77e9a839f624d5b00cf227bd61d17957840#code
  copies: 1
  upgradeable: 'no'
  admin: '0x107dab1a4117b36128e0140a1db993d89b46708c'
value:
  usd: 180
  basis: held
activity:
  txs_90d: 50
impact: liveness
action: Replace the signer with setSignatureWallet before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4f8ab77e9a839f624d5b00cf227bd61d17957840'
  file: contracts/Ethernals.sol
  line: 56
  has: require( messageHash.recover(signature) == _signerWalet, "Unrecognizable Hash" );
  says: mintEthernals recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4f8ab77e9a839f624d5b00cf227bd61d17957840'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4f8ab77e9a839f624d5b00cf227bd61d17957840'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4f8ab77e9a839f624d5b00cf227bd61d17957840'
  file: contracts/Ethernals.sol
  line: 149
  has: function setSignatureWallet
  says: setSignatureWallet changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x9b38a4f0e758bc3c47dbeabcd98a04c1805d2f1a'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x4f8ab77e9a839f624d5b00cf227bd61d17957840'
  file: 'Ethernals.sol'
  line: 50
  has: 'require( !_paused, "Sale paused" );'
  says: 'mintEthernals reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x4f8ab77e9a839f624d5b00cf227bd61d17957840'
  fn: '_paused()(bool)'
  is: true
  says: '_paused at the block: mintEthernals is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x4f8ab77e9a839f624d5b00cf227bd61d17957840'
  file: 'Ethernals.sol'
  lines: [126, 127]
  has: 'function pause(bool val) public onlyOwner { _paused = val;'
  says: 'the owner can unpause it with pause'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x4f8ab77e9a839f624d5b00cf227bd61d17957840'
  fn: 'owner()(address)'
  is: '0x107dab1a4117b36128e0140a1db993d89b46708c'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: mintEthernals is shut at the block (_paused() read; Ethernals.sol:50); the owner can reopen it with pause (line 126); recovery against the signer, no 1271 selector."
  claims: "18cf2ae981f2b1d55a29039cfc045aadd1937d95b0e91d422f8989b491ced9df"
related: []
---

## What happens

Ethernals's mintEthernals checks the stored signer's ECDSA signature, and at the block mintEthernals is shut: the sale is paused. The owner can unpause it; then a signer that takes real code breaks mintEthernals. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintEthernals](https://etherscan.io/address/0x4f8ab77e9a839f624d5b00cf227bd61d17957840#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignatureWallet and pause](https://etherscan.io/address/0x4f8ab77e9a839f624d5b00cf227bd61d17957840#code) change the signer and reopen mintEthernals, which is shut at the block.
- The address recovered in its latest signature check on record is [0x9b38…2f1a](https://etherscan.io/address/0x9b38a4f0e758bc3c47dbeabcd98a04c1805d2f1a), an account without code.

## Reviewer notes

### Mechanism

mintEthernals (contracts/Ethernals.sol, line 48) recovers a signer on line 56 and tests it on line 56 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignatureWallet (contracts/Ethernals.sol, line 149) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _paused() is true at the block, so mintEthernals reverts (line 50). The owner, an account without code that has sent transactions, can unpause it with pause (line 126); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
