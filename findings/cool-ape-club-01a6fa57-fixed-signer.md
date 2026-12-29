---
id: cool-ape-club-01a6fa57-fixed-signer
format: 2
title: 'Cool_Ape_Club: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the private mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01a6fa5769b13302e82f1385e18baef7e913d0a7'
  name: Cool_Ape_Club
  code: verified
  code_url: https://etherscan.io/address/0x01a6fa5769b13302e82f1385e18baef7e913d0a7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x836a45494458271c26920f6da35c3489e5a943a4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 77
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x01a6fa5769b13302e82f1385e18baef7e913d0a7'
  file: Cool_Ape_Club.sol
  line: 1409
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x01a6fa5769b13302e82f1385e18baef7e913d0a7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x01a6fa5769b13302e82f1385e18baef7e913d0a7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x01a6fa5769b13302e82f1385e18baef7e913d0a7'
  file: Cool_Ape_Club.sol
  line: 1396
  has: address private _signerAddress = 0xE95c6ee4c7d6B15b842f4eDCd7DcAc237018f13b;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x01a6fa5769b13302e82f1385e18baef7e913d0a7'
  file: 'Cool_Ape_Club.sol'
  line: 1429
  has: 'require(privateLive, "MINT_CLOSED");'
  says: 'privateMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x01a6fa5769b13302e82f1385e18baef7e913d0a7'
  fn: 'privateLive()(bool)'
  is: false
  says: 'privateLive at the block: privateMint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x01a6fa5769b13302e82f1385e18baef7e913d0a7'
  file: 'Cool_Ape_Club.sol'
  lines: [1455, 1456]
  has: 'function togglePrivateMintStatus() external onlyOwner { privateLive = !privateLive;'
  says: 'the owner can turn it on with togglePrivateMintStatus'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x01a6fa5769b13302e82f1385e18baef7e913d0a7'
  fn: 'owner()(address)'
  is: '0x836a45494458271c26920f6da35c3489e5a943a4'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
- id: "who-sends"
  source: "0x01a6fa5769b13302e82f1385e18baef7e913d0a7"
  file: "Cool_Ape_Club.sol"
  line: 1439
  has: "_safeMint(msg.sender, _tokensMinted.current());"
  says: "privateMint acts for its sender: allowlisted buyers send it with the signature"
  for:
  - what
  - justification
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: privateMint is shut at the block (privateLive() read; Cool_Ape_Club.sol:1429); the owner can reopen it with togglePrivateMintStatus (line 1455); recovery against the signer, no 1271 selector."
  claims: "49d075d527089cb4834be49c318b650fdf5d616c2d0763114b50b28d2f66be9c"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "3a15fd3fcfdb4d46d714cf0d0fe6258235b8c0290ec7611a06f5eba35f97e170"
related: []
---

## What happens

Cool_Ape_Club's privateMint checks the ECDSA signature of a signer fixed at deployment and is shut at the block: privateLive is off. If the owner reopens it, a signer with real code breaks it; Allowlisted buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x01a6fa5769b13302e82f1385e18baef7e913d0a7#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x01a6fa5769b13302e82f1385e18baef7e913d0a7#code); the verified source has no function that writes it afterwards.
- At the block privateLive is off; the owner can turn it on with [togglePrivateMintStatus](https://etherscan.io/address/0x01a6fa5769b13302e82f1385e18baef7e913d0a7#code).

## Reviewer notes

### Mechanism

matchAddresSigner (Cool_Ape_Club.sol, line 1404) recovers a signer on line 1409 and tests it on line 1409 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _signerAddress is written on line 1396 of Cool_Ape_Club.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the private mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: privateLive() is false at the block, so privateMint reverts (line 1429). The owner, an account without code that has sent transactions, can turn it on with togglePrivateMintStatus (line 1455); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
