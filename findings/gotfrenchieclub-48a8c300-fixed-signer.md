---
id: gotfrenchieclub-48a8c300-fixed-signer
format: 2
title: 'GotFrenchieClub: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the whitelist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48a8c300a83a71917db62ffe732c4ce7448c4343'
  name: GotFrenchieClub
  code: verified
  code_url: https://etherscan.io/address/0x48a8c300a83a71917db62ffe732c4ce7448c4343#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeccf0da7bc07837d82acecedf57091af96b1e0f3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x48a8c300a83a71917db62ffe732c4ce7448c4343'
  file: contracts/gotfrenchie.sol
  line: 202
  has: address signer = ecrecover(digest, coupon.v, coupon.r, coupon.s);
  says: _isVerifiedCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x48a8c300a83a71917db62ffe732c4ce7448c4343'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x48a8c300a83a71917db62ffe732c4ce7448c4343'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x48a8c300a83a71917db62ffe732c4ce7448c4343'
  file: contracts/gotfrenchie.sol
  line: 203
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x48a8c300a83a71917db62ffe732c4ce7448c4343'
  file: contracts/gotfrenchie.sol
  line: 26
  has: address private _adminSigner = 0xD320B0c113511A3BbF190D69949CaDed4887f952;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xd320b0c113511a3bbf190d69949caded4887f952'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x48a8c300a83a71917db62ffe732c4ce7448c4343'
  file: 'gotfrenchie.sol'
  line: 210
  has: 'require(saleStatus == SaleStatus.PRESALE, "PRESALE_SALES_OFF");'
  says: 'whitelistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x48a8c300a83a71917db62ffe732c4ce7448c4343'
  fn: 'saleStatus()(uint8)'
  is: 2
  says: 'saleStatus at the block: whitelistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x48a8c300a83a71917db62ffe732c4ce7448c4343'
  file: 'gotfrenchie.sol'
  lines: [127, 128]
  has: 'function setSaleStatus(SaleStatus status) external onlyOwner { saleStatus = status;'
  says: 'the owner can set the state it needs with setSaleStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x48a8c300a83a71917db62ffe732c4ce7448c4343'
  fn: 'owner()(address)'
  is: '0xeccf0da7bc07837d82acecedf57091af96b1e0f3'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: "who-sends"
  source: "0x48a8c300a83a71917db62ffe732c4ce7448c4343"
  file: "contracts/gotfrenchie.sol"
  line: 208
  has: "function whitelistMint(address to, uint count, Coupon memory coupon) external payable {"
  says: "whitelistMint doesn't limit who sends it: any account can bring the signature"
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
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint is shut at the block (saleStatus() read; gotfrenchie.sol:210); the owner can reopen it with setSaleStatus (line 127); recovery against the signer, no 1271 selector."
  claims: "5ba47a8fa2f23d6cd4a4708176c39cde52ab800709b4c2607501bf3b9532c665"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "9f5e26d654914e3a06e19bc8c56be54539620a20ad62743c0deffd4ced028c39"
related: []
---

## What happens

GotFrenchieClub's whitelistMint checks the ECDSA signature of a signer fixed at deployment and is shut at the block: saleStatus is not in the state whitelistMint needs. If the owner reopens it, a signer with real code breaks it; Allowlisted buyers cannot make it vouch; a 7702 delegation still works.

## Evidence

- [_isVerifiedCoupon](https://etherscan.io/address/0x48a8c300a83a71917db62ffe732c4ce7448c4343#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- At the block whitelistMint is shut; the owner can reopen it with [setSaleStatus](https://etherscan.io/address/0x48a8c300a83a71917db62ffe732c4ce7448c4343#code).
- The address recovered in its latest signature check on record is [0xd320…f952](https://etherscan.io/address/0xd320b0c113511a3bbf190d69949caded4887f952), an account without code.

## Reviewer notes

### Mechanism

_isVerifiedCoupon (contracts/gotfrenchie.sol, line 197) recovers a signer on line 202 and tests it on line 203 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _adminSigner is written on line 26 of contracts/gotfrenchie.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the whitelist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleStatus() is 2 at the block, so whitelistMint reverts (line 210). The owner, an account without code that has sent transactions, can set the state it needs with setSaleStatus (line 127); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
