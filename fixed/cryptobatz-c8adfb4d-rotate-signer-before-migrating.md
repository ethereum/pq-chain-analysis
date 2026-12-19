---
id: cryptobatz-c8adfb4d-rotate-signer-before-migrating
format: 2
title: 'CryptoBatz: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale window has ended at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc8adfb4d437357d0a656d4e62fd9a6d22e401aa0'
  name: CryptoBatz
  code: verified
  code_url: https://etherscan.io/address/0xc8adfb4d437357d0a656d4e62fd9a6d22e401aa0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb7776fa6df9000570d64b050eab370fde6b31ce1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 595
impact: liveness
action: Replace the signer with setWhitelistSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc8adfb4d437357d0a656d4e62fd9a6d22e401aa0'
  file: contracts/CryptoBatz.sol
  line: 245
  has: address signer = digest.recover(signature);
  says: buyPresale recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc8adfb4d437357d0a656d4e62fd9a6d22e401aa0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc8adfb4d437357d0a656d4e62fd9a6d22e401aa0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc8adfb4d437357d0a656d4e62fd9a6d22e401aa0'
  file: contracts/CryptoBatz.sol
  line: 247
  has: signer != address(0) && signer == whitelistSigner,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc8adfb4d437357d0a656d4e62fd9a6d22e401aa0'
  file: contracts/CryptoBatz.sol
  line: 407
  has: function setWhitelistSigner
  says: setWhitelistSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc8adfb4d437357d0a656d4e62fd9a6d22e401aa0'
  fn: whitelistSigner()(address)
  is: '0x99270a325f35746ed948aab1d0c95dbebf279f75'
  says: The signer it keeps in storage is 0x99270a325f35746ed948aab1d0c95dbebf279f75 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x99270a325f35746ed948aab1d0c95dbebf279f75'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xc8adfb4d437357d0a656d4e62fd9a6d22e401aa0'
  file: 'CryptoBatz.sol'
  lines: [220, 223]
  has: 'require( block.timestamp >= _config.startTime && block.timestamp < _config.endTime, "Presale is not active" );'
  says: 'buyPresale reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xc8adfb4d437357d0a656d4e62fd9a6d22e401aa0'
  fn: 'presaleConfig()(uint32,uint32,uint32,uint256)'
  is: [1642633200, 1642719600, 8000, 88000000000000000]
  says: 'presaleConfig at the block: buyPresale is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xc8adfb4d437357d0a656d4e62fd9a6d22e401aa0'
  file: 'CryptoBatz.sol'
  lines: [425, 437]
  has: 'function configurePresale(uint256 startTime, uint256 endTime) external onlyOwner { uint32 _startTime = startTime.toUint32(); uint32 _endTime = endTime.toUint32(); require(0 < _startTime, "Invalid time"); require(_startTime < _endTime,'
  says: 'the owner can set a new window, after moving the Dutch auction later with configurePresale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xc8adfb4d437357d0a656d4e62fd9a6d22e401aa0'
  fn: 'owner()(address)'
  is: '0xb7776fa6df9000570d64b050eab370fde6b31ce1'
  says: 'the owner is a contract (a multisig)'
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
  note: "tools/verify_card.py, another model, from --prepare: buyPresale is shut at the block (presaleConfig() read; CryptoBatz.sol:220); the owner can reopen it with configurePresale (line 425); recovery against the signer, no 1271 selector."
  claims: "8bf0d0cbb0529a34859e029f8669955e7690c7fb2eb2a372c675d435ade0fbae"
related: []
---

## What happens

CryptoBatz's buyPresale checks the stored signer's ECDSA signature and is shut at the block: the presale window ended in January 2022. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [buyPresale](https://etherscan.io/address/0xc8adfb4d437357d0a656d4e62fd9a6d22e401aa0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhitelistSigner and configurePresale](https://etherscan.io/address/0xc8adfb4d437357d0a656d4e62fd9a6d22e401aa0#code) change the signer and reopen buyPresale, which is shut at the block.
- The signer at the block is [0x9927…9f75](https://etherscan.io/address/0x99270a325f35746ed948aab1d0c95dbebf279f75), an account without code.

## Reviewer notes

### Mechanism

buyPresale (contracts/CryptoBatz.sol, line 213) recovers a signer on line 245 and tests it on line 247 against the signer it keeps in storage (whitelistSigner() returns 0x99270a325f35746ed948aab1d0c95dbebf279f75). Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistSigner (contracts/CryptoBatz.sol, line 407) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleConfig() ends at 1642719600 (January 2022), so buyPresale reverts at line 220. The owner, a contract, can set a new window with configurePresale (line 425) once configureDutchAuction (line 443) moves the auction start later; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
