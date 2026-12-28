---
id: samurai2088-e64213b7-fixed-signer
format: 2
title: 'Samurai2088: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe64213b7bfbcb14c2f9cdfdd55eabd5aef17f6aa'
  name: Samurai2088
  code: verified
  code_url: https://etherscan.io/address/0xe64213b7bfbcb14c2f9cdfdd55eabd5aef17f6aa#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5f374ac8d0ba8a044e251aec01c16fc12010e5a3'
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
  source: '0xe64213b7bfbcb14c2f9cdfdd55eabd5aef17f6aa'
  file: contracts/Samurai2088.sol
  line: 133
  has: address recoveredAddress = ECDSA.recover(digest, ticketSignature);
  says: preSaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe64213b7bfbcb14c2f9cdfdd55eabd5aef17f6aa'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe64213b7bfbcb14c2f9cdfdd55eabd5aef17f6aa'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe64213b7bfbcb14c2f9cdfdd55eabd5aef17f6aa'
  file: contracts/Samurai2088.sol
  line: 134
  has: require(recoveredAddress == _ticketSigningAddress, "Invalid signature");
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0xe64213b7bfbcb14c2f9cdfdd55eabd5aef17f6aa'
  file: contracts/Samurai2088.sol
  line: 41
  has: _ticketSigningAddress = ticketSigningAddress;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x57a1c35204d9fd4142b679e79ffe54e2b97e83ac'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xe64213b7bfbcb14c2f9cdfdd55eabd5aef17f6aa'
  file: 'Samurai2088.sol'
  lines: [126, 129]
  has: 'require( mintState == MintState.PRESALE, "Only available during presale" );'
  says: 'preSaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xe64213b7bfbcb14c2f9cdfdd55eabd5aef17f6aa'
  fn: 'mintState()(uint8)'
  is: 2
  says: 'mintState at the block: preSaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xe64213b7bfbcb14c2f9cdfdd55eabd5aef17f6aa'
  file: 'Samurai2088.sol'
  lines: [74, 75]
  has: 'function setMintState(MintState newState) public onlyOwner { mintState = newState;'
  says: 'the owner can set the presale state with setMintState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xe64213b7bfbcb14c2f9cdfdd55eabd5aef17f6aa'
  fn: 'owner()(address)'
  is: '0x5f374ac8d0ba8a044e251aec01c16fc12010e5a3'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: "who-sends"
  source: "0xe64213b7bfbcb14c2f9cdfdd55eabd5aef17f6aa"
  file: "contracts/Samurai2088.sol"
  line: 130
  has: "address sender = _msgSender();"
  says: "preSaleMint acts for its sender: presale buyers send it with the signature"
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
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preSaleMint is shut at the block (mintState() read; Samurai2088.sol:126); the owner can reopen it with setMintState (line 74); recovery against the signer, no 1271 selector."
  claims: "b5514de6409f0761fda9648957ff0d247ff30b161efcbf8730919b383147af36"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "07a9ba06d200a0acc87a5a1f97909012f4be3794949e788346cd120d57db4dfe"
related: []
---

## What happens

Samurai2088's preSaleMint checks the ECDSA signature of a signer fixed at deployment and is shut at the block: the mint is in state 2, past the presale. If the owner reopens it, a signer with real code breaks it; Presale buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [preSaleMint](https://etherscan.io/address/0xe64213b7bfbcb14c2f9cdfdd55eabd5aef17f6aa#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- At the block the mint is in state 2, past the presale; the owner can set the presale state with [setMintState](https://etherscan.io/address/0xe64213b7bfbcb14c2f9cdfdd55eabd5aef17f6aa#code).
- The address recovered in its latest signature check on record is [0x57a1…83ac](https://etherscan.io/address/0x57a1c35204d9fd4142b679e79ffe54e2b97e83ac), an account without code.

## Reviewer notes

### Mechanism

preSaleMint (contracts/Samurai2088.sol, line 121) recovers a signer on line 133 and tests it on line 134 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _ticketSigningAddress is written on line 41 of contracts/Samurai2088.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: presale buyers need the key's signature and lose the presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintState() is 2, not PRESALE, so preSaleMint reverts at line 126. The owner, an account without code that has sent no transaction and is presumed live, can set the presale state with setMintState (line 74); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
