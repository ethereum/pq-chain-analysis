---
id: launchpack-37b580e8-fixed-signer
format: 2
title: 'Launchpack: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x37b580e86a023e2a893929483e23c07c193f38e8'
  name: Launchpack
  code: verified
  code_url: https://etherscan.io/address/0x37b580e86a023e2a893929483e23c07c193f38e8#code
  copies: 2
  family: 'c737f4f22a8e8da6ae54e2bf027b4061'
  upgradeable: 'no'
  admin: '0xf99613b4ae868b1ab1219ba4faf933da928ea8ec'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x37b580e86a023e2a893929483e23c07c193f38e8'
  file: Launchpack.sol
  line: 94
  has: address signerMint = signatureSignerMint(_to, _tokensURI, _timestamp, msg.value, v, r, s);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x37b580e86a023e2a893929483e23c07c193f38e8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x37b580e86a023e2a893929483e23c07c193f38e8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x37b580e86a023e2a893929483e23c07c193f38e8'
  file: Launchpack.sol
  line: 95
  has: require(signerMint == SignerAddress, "Not authorized to mint");
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x37b580e86a023e2a893929483e23c07c193f38e8'
  file: Launchpack.sol
  line: 23
  has: address private constant SignerAddress = 0x4AeA7b69ABb482e34BDd1D8C7A6B8dcA44F65775;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x4aea7b69abb482e34bdd1d8c7a6b8dca44f65775'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply-condition
  source: '0x37b580e86a023e2a893929483e23c07c193f38e8'
  file: 'Launchpack.sol'
  line: 91
  has: 'require(maxSupply >= _tokenIdTracker.current() + _tokensURI.length, "SoldOut");'
  says: 'mint, the signed entry, requires maxSupply to cover the next mint'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: counter-slot
  storage: '0x37b580e86a023e2a893929483e23c07c193f38e8'
  slot: 7
  is: '0x00000000000000000000000000000000000000000000000000000000000001ea'
  says: 'the mint counter is 490 at the block'
  for:
  - what
  - evidence-3
  - notes
- id: supply-slot
  storage: '0x37b580e86a023e2a893929483e23c07c193f38e8'
  slot: 11
  is: '0x00000000000000000000000000000000000000000000000000000000000001ea'
  says: 'maxSupply is 490 at the block, equal to the counter'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: supply-setter
  source: '0x37b580e86a023e2a893929483e23c07c193f38e8'
  file: 'Launchpack.sol'
  lines:
  - 52
  - 53
  has: 'function setMaxSupply(uint256 _maxSupply) public onlyOwner {'
  says: 'The owner can raise maxSupply and reopen mint'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x37b580e86a023e2a893929483e23c07c193f38e8'
  fn: 'owner()(address)'
  is: '0xf99613b4ae868b1ab1219ba4faf933da928ea8ec'
  says: 'Its owner is 0xf99613b4…a928ea8ec at the block'
  for:
  - action
  - evidence-2
  - evidence-3
  - notes
  - what
- id: owner-code
  code: '0xf99613b4ae868b1ab1219ba4faf933da928ea8ec'
  is: 'empty'
  says: 'the owner''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-2
  - evidence-3
  - notes
- id: "who-sends"
  source: "0x37b580e86a023e2a893929483e23c07c193f38e8"
  file: "Launchpack.sol"
  line: 88
  has: "function mint(address _to, string[] memory _tokensURI, uint256 _timestamp, uint8 v, bytes32 r, bytes32 s) public payable {"
  says: "mint doesn't limit who sends it: any account can bring the signature"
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
  rating: HIGH
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: brief checks hold: SignerAddress is a constant (line 23), maxSupply equals counter 490, owner (no code) can setMaxSupply to reopen mint"
  claims: "4504be2f6482030d05055a0896a8ac2e8c69c0763763f383442e10f625bfb20e"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "b82b4208b46c9530176801d972203472624df2f46875929daf4234589d954c9f"
related: []
---

## What happens

Launchpack accepts calls to mint only with an ECDSA signature of a signer fixed at deployment. mint is sold out: maxSupply equals the counter. The owner can raise maxSupply and reopen it; the signer has no setter, so it must not take real code. Minters cannot make it vouch.

## Evidence

- [mint](https://etherscan.io/address/0x37b580e86a023e2a893929483e23c07c193f38e8#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- [setMaxSupply](https://etherscan.io/address/0x37b580e86a023e2a893929483e23c07c193f38e8#code) raises the cap and reopens mint; only the owner can call it. The signer has no setter.
- mint is sold out: maxSupply equals the counter (490); the owner is [0xf996…a8ec](https://etherscan.io/address/0xf99613b4ae868b1ab1219ba4faf933da928ea8ec), an account without code.

## Reviewer notes

### Mechanism

mint (Launchpack.sol, line 88) recovers a signer on line 94 and tests it on line 95 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. SignerAddress is written on line 23 of Launchpack.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: minters need the key's signature and lose the mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: maxSupply (slot 11) equals the mint counter (slot 7), both 490, so mint's SoldOut check fails. The owner, an account without code, can raise maxSupply (line 52) and reopen it; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states mint is sold out and the owner can raise maxSupply and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
