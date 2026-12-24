---
id: astros-48fe8692-fixed-signer
format: 2
title: 'ASTROS: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48fe8692397772ecc0ab8f021159ccb26434da44'
  name: ASTROS
  code: verified
  code_url: https://etherscan.io/address/0x48fe8692397772ecc0ab8f021159ccb26434da44#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdd11a126e85abe70fea0d970bd1175316e7acd05'
value:
  usd: 415
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x48fe8692397772ecc0ab8f021159ccb26434da44'
  file: contracts/astros.sol
  line: 80
  has: return signer == ECDSA.recover(hash, signature);
  says: matchSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x48fe8692397772ecc0ab8f021159ccb26434da44'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x48fe8692397772ecc0ab8f021159ccb26434da44'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x48fe8692397772ecc0ab8f021159ccb26434da44'
  file: contracts/astros.sol
  line: 11
  has: address public signer = 0x3f75B46Ffd304d7676468a024202c01679f8ccFf;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x48fe8692397772ecc0ab8f021159ccb26434da44'
  fn: signer()(address)
  is: '0x3f75b46ffd304d7676468a024202c01679f8ccff'
  says: A signer fixed at deployment is 0x3f75b46ffd304d7676468a024202c01679f8ccff at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x3f75b46ffd304d7676468a024202c01679f8ccff'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: "who-sends"
  source: "0x48fe8692397772ecc0ab8f021159ccb26434da44"
  file: "contracts/astros.sol"
  line: 59
  has: "_safeMint(msg.sender, totalSupply + i + 1);"
  says: "mint acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
- id: "money"
  source: "0x48fe8692397772ecc0ab8f021159ccb26434da44"
  file: "contracts/astros.sol"
  line: 85
  has: "payable(0x7F41CFb3D9241D6f968DB494Eb0a6138001390F4).transfer("
  says: "the sale proceeds go to one fixed address"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "7241b4960f43be43473643db205ef24adafb4354c1b1cf13f1924d976c769837"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "0783430c3404688915b92bd99344e44096867e60b7463a511a388422ef36af7b"
related: []
---

## What happens

ASTROS checks an ECDSA signature in matchSigner and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Buyers cannot make it vouch; an EIP-7702 delegation keeps working. The verified source has no function that replaces the signer.

## Evidence

- [matchSigner](https://etherscan.io/address/0x48fe8692397772ecc0ab8f021159ccb26434da44#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x48fe8692397772ecc0ab8f021159ccb26434da44#code); the verified source has no function that writes it afterwards.
- The signer at the block is [0x3f75…ccff](https://etherscan.io/address/0x3f75b46ffd304d7676468a024202c01679f8ccff), an account without code.

## Reviewer notes

### Mechanism

matchSigner (contracts/astros.sol, line 75) recovers a signer on line 80 and tests it on line 80 against a signer fixed at deployment (signer() returns 0x3f75b46ffd304d7676468a024202c01679f8ccff). Neither isValidSignature selector is in the code, so that account is never asked. signer is written on line 11 of contracts/astros.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: buyers send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: a closed path: the sale is on and 495 of 5,555 tokens are minted at the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
