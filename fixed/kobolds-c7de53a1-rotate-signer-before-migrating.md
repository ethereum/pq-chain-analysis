---
id: kobolds-c7de53a1-rotate-signer-before-migrating
format: 2
title: 'Kobolds: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'WhitelistMint is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7de53a189a02ee37ece610b15a6796a46f074ee'
  name: Kobolds
  code: verified
  code_url: https://etherscan.io/address/0xc7de53a189a02ee37ece610b15a6796a46f074ee#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbcc69a14631ed6ef2a6b97c4251c4946d1cd4efb'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 40
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc7de53a189a02ee37ece610b15a6796a46f074ee'
  file: contracts/Kobolds.sol
  line: 223
  has: if (hash.toEthSignedMessageHash().recover(signature) != signer)
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc7de53a189a02ee37ece610b15a6796a46f074ee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc7de53a189a02ee37ece610b15a6796a46f074ee'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc7de53a189a02ee37ece610b15a6796a46f074ee'
  file: contracts/Kobolds.sol
  line: 353
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x064e1721a0c5591d8040ac3c80a666a733397dac'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xc7de53a189a02ee37ece610b15a6796a46f074ee'
  file: 'Kobolds.sol'
  line: 220
  has: 'if (saleStatus != SaleStatus.WHITELIST) revert SaleNotStarted();'
  says: 'whitelistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xc7de53a189a02ee37ece610b15a6796a46f074ee'
  fn: 'saleStatus()(uint8)'
  is: 3
  says: 'saleStatus at the block: whitelistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xc7de53a189a02ee37ece610b15a6796a46f074ee'
  file: 'Kobolds.sol'
  lines: [330, 331]
  has: 'function setWhitelistOn() external onlyOwner { saleStatus = SaleStatus.WHITELIST;'
  says: 'the owner can set the state it needs with setWhitelistOn'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xc7de53a189a02ee37ece610b15a6796a46f074ee'
  fn: 'owner()(address)'
  is: '0xbcc69a14631ed6ef2a6b97c4251c4946d1cd4efb'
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
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint is shut at the block (saleStatus() read; Kobolds.sol:220); the owner can reopen it with setWhitelistOn (line 330); recovery against the signer, no 1271 selector."
  claims: "d186267285bad67374732d9d8873687abdbfd2c819041eb4a608b386dc0ea41b"
related: []
---

## What happens

Kobolds's whitelistMint checks the stored signer's ECDSA signature and is shut at the block: saleStatus is not in the state whitelistMint needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xc7de53a189a02ee37ece610b15a6796a46f074ee#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setWhitelistOn](https://etherscan.io/address/0xc7de53a189a02ee37ece610b15a6796a46f074ee#code) change the signer and reopen whitelistMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x064e…7dac](https://etherscan.io/address/0x064e1721a0c5591d8040ac3c80a666a733397dac), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (contracts/Kobolds.sol, line 215) recovers a signer on line 223 and tests it on line 223 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Kobolds.sol, line 353) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleStatus() is 3 at the block, so whitelistMint reverts (line 220). The owner, an account without code that has sent transactions, can set the state it needs with setWhitelistOn (line 330); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
