---
id: ethertroopers-e0a2e8a4-fixed-signer
format: 2
title: 'EtherTroopers: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the whitelist mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0a2e8a4d94e0c395e88aad7c9074d73a115885d'
  name: EtherTroopers
  code: verified
  code_url: https://etherscan.io/address/0xe0a2e8a4d94e0c395e88aad7c9074d73a115885d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x888888740d8fec8768ad254741bd973b668e60f0'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 52
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xe0a2e8a4d94e0c395e88aad7c9074d73a115885d'
  file: contracts/Ethertroopers.sol
  line: 63
  has: recover(keccak256(abi.encode("\x19Ethereum Signed Message EtherTroopers:\n32", timestamp, limit, _msgSender())
  says: mintWithWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe0a2e8a4d94e0c395e88aad7c9074d73a115885d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe0a2e8a4d94e0c395e88aad7c9074d73a115885d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xe0a2e8a4d94e0c395e88aad7c9074d73a115885d'
  file: contracts/Ethertroopers.sol
  line: 32
  has: address private _signingAuthority = 0x8753fD9b83f0C713CdbD19D21a3b448035d6E5ce;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x8753fd9b83f0c713cdbd19d21a3b448035d6e5ce'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xe0a2e8a4d94e0c395e88aad7c9074d73a115885d'
  file: 'Ethertroopers.sol'
  line: 58
  has: 'require(presaleActive, "Presale sale is not active");'
  says: 'mintWithWhitelist reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xe0a2e8a4d94e0c395e88aad7c9074d73a115885d'
  fn: 'presaleActive()(bool)'
  is: false
  says: 'presaleActive at the block: mintWithWhitelist is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xe0a2e8a4d94e0c395e88aad7c9074d73a115885d'
  file: 'Ethertroopers.sol'
  lines: [118, 119]
  has: 'function togglePresale() external onlyOwner { presaleActive = !presaleActive;'
  says: 'the owner can turn it on with togglePresale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xe0a2e8a4d94e0c395e88aad7c9074d73a115885d'
  fn: 'owner()(address)'
  is: '0x888888740d8fec8768ad254741bd973b668e60f0'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: "who-sends"
  source: "0xe0a2e8a4d94e0c395e88aad7c9074d73a115885d"
  file: "contracts/Ethertroopers.sol"
  line: 72
  has: "_mint(_msgSender(), totalSupply);"
  says: "mintWithWhitelist acts for its sender: allowlisted buyers send it with the signature"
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
  note: "tools/verify_card.py, another model, from --prepare: mintWithWhitelist is shut at the block (presaleActive() read; Ethertroopers.sol:58); the owner can reopen it with togglePresale (line 118); recovery against the signer, no 1271 selector."
  claims: "4e04c218fe04de18d3de77219981b356b347fee67d689d7a914da8b0adf21977"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "39ddce71b0d8d56a92e4b35930ea8d44ab21a3ae58b7c04cadee5cf771e60a9e"
related: []
---

## What happens

EtherTroopers's mintWithWhitelist checks the ECDSA signature of a signer fixed at deployment and is shut at the block: presaleActive is off. If the owner reopens it, a signer with real code breaks it; Allowlisted buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [mintWithWhitelist](https://etherscan.io/address/0xe0a2e8a4d94e0c395e88aad7c9074d73a115885d#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- At the block presaleActive is off; the owner can turn it on with [togglePresale](https://etherscan.io/address/0xe0a2e8a4d94e0c395e88aad7c9074d73a115885d#code).
- The address recovered in its latest signature check on record is [0x8753…e5ce](https://etherscan.io/address/0x8753fd9b83f0c713cdbd19d21a3b448035d6e5ce), an account without code.

## Reviewer notes

### Mechanism

mintWithWhitelist (contracts/Ethertroopers.sol, line 55) recovers a signer on line 63 and tests it on line 63 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _signingAuthority is written on line 32 of contracts/Ethertroopers.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the whitelist mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleActive() is false at the block, so mintWithWhitelist reverts (line 58). The owner, an account without code that has sent transactions, can turn it on with togglePresale (line 118); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
