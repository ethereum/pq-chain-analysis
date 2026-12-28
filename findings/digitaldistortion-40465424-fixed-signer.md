---
id: digitaldistortion-40465424-fixed-signer
format: 2
title: 'DigitalDistortion: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the early mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x40465424847448f7ffd74f0bfb2939c6849f81a9'
  name: DigitalDistortion
  code: verified
  code_url: https://etherscan.io/address/0x40465424847448f7ffd74f0bfb2939c6849f81a9#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe38b594bf7e0e65eb091b57715ee3059de596bc2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x40465424847448f7ffd74f0bfb2939c6849f81a9'
  file: contracts/DigitalDistortion.sol
  line: 62
  has: require(keccak256(abi.encodePacked(msg.sender)).toEthSignedMessageHash().recover(signature) == _signatureVerif
  says: earlyMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x40465424847448f7ffd74f0bfb2939c6849f81a9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x40465424847448f7ffd74f0bfb2939c6849f81a9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x40465424847448f7ffd74f0bfb2939c6849f81a9'
  file: contracts/DigitalDistortion.sol
  line: 23
  has: address private _signatureVerifier = 0x805c057A31B31c84F7759698298aD4dC6F8fA622;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x805c057a31b31c84f7759698298ad4dc6f8fa622'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x40465424847448f7ffd74f0bfb2939c6849f81a9'
  file: 'DigitalDistortion.sol'
  line: 58
  has: 'require(earlyMintIsActive, "Early minting not active");'
  says: 'earlyMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x40465424847448f7ffd74f0bfb2939c6849f81a9'
  fn: 'earlyMintIsActive()(bool)'
  is: false
  says: 'earlyMintIsActive at the block: earlyMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x40465424847448f7ffd74f0bfb2939c6849f81a9'
  file: 'DigitalDistortion.sol'
  lines: [36, 37]
  has: 'function flipEarlyMintState() public onlyOwner { earlyMintIsActive = !earlyMintIsActive;'
  says: 'the owner can turn it on with flipEarlyMintState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x40465424847448f7ffd74f0bfb2939c6849f81a9'
  fn: 'owner()(address)'
  is: '0xe38b594bf7e0e65eb091b57715ee3059de596bc2'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: "who-sends"
  source: "0x40465424847448f7ffd74f0bfb2939c6849f81a9"
  file: "contracts/DigitalDistortion.sol"
  line: 65
  has: "_safeMint(msg.sender, _totalSupply);"
  says: "earlyMint acts for its sender: allowlisted buyers send it with the signature"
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
  note: "tools/verify_card.py, another model, from --prepare: earlyMint is shut at the block (earlyMintIsActive() read; DigitalDistortion.sol:58); the owner can reopen it with flipEarlyMintState (line 36); recovery against the signer, no 1271 selector."
  claims: "fabb477ff64a8ed824fe5f8573b44e4c883bdf8e0481a1a11bdfa26f3a51dd0d"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "dd9fbc7ad1627ee3490eb8f5cf9361c8447961ffa5c52204cc2c9158fe05eebb"
related: []
---

## What happens

DigitalDistortion's earlyMint checks the ECDSA signature of a signer fixed at deployment and is shut at the block: earlyMintIsActive is off. If the owner reopens it, a signer with real code breaks it; Allowlisted buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [earlyMint](https://etherscan.io/address/0x40465424847448f7ffd74f0bfb2939c6849f81a9#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- At the block earlyMintIsActive is off; the owner can turn it on with [flipEarlyMintState](https://etherscan.io/address/0x40465424847448f7ffd74f0bfb2939c6849f81a9#code).
- The address recovered in its latest signature check on record is [0x805c…a622](https://etherscan.io/address/0x805c057a31b31c84f7759698298ad4dc6f8fa622), an account without code.

## Reviewer notes

### Mechanism

earlyMint (contracts/DigitalDistortion.sol, line 56) recovers a signer on line 62 and tests it on line 62 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _signatureVerifier is written on line 23 of contracts/DigitalDistortion.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the early mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: earlyMintIsActive() is false at the block, so earlyMint reverts (line 58). The owner, an account without code that has sent transactions, can turn it on with flipEarlyMintState (line 36); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
