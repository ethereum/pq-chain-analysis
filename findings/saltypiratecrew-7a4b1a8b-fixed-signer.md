---
id: saltypiratecrew-7a4b1a8b-fixed-signer
format: 2
title: 'SaltyPirateCrew: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7a4b1a8bb6e40cbce837fb72603c8a4a20d0b3e1'
  name: SaltyPirateCrew
  code: verified
  code_url: https://etherscan.io/address/0x7a4b1a8bb6e40cbce837fb72603c8a4a20d0b3e1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x510f48bd365ec58f58d7978a362f0ae2e3b7c953'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 14
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x7a4b1a8bb6e40cbce837fb72603c8a4a20d0b3e1'
  file: contracts/SaltyPirateCrew.sol
  line: 45
  has: .recover(signature) == signer;
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7a4b1a8bb6e40cbce837fb72603c8a4a20d0b3e1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7a4b1a8bb6e40cbce837fb72603c8a4a20d0b3e1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x7a4b1a8bb6e40cbce837fb72603c8a4a20d0b3e1'
  file: contracts/SaltyPirateCrew.sol
  line: 36
  has: signer = _signer;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x510f48bd365ec58f58d7978a362f0ae2e3b7c953'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x7a4b1a8bb6e40cbce837fb72603c8a4a20d0b3e1'
  file: 'SaltyPirateCrew.sol'
  line: 98
  has: 'require(currentState == ContractState.PRESALE1, "First presale not in session");'
  says: 'firstPresale reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x7a4b1a8bb6e40cbce837fb72603c8a4a20d0b3e1'
  fn: 'currentState()(uint8)'
  is: 0
  says: 'currentState at the block: firstPresale is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x7a4b1a8bb6e40cbce837fb72603c8a4a20d0b3e1'
  file: 'SaltyPirateCrew.sol'
  lines: [62, 63]
  has: 'function setContractState(ContractState _newState) external onlyOwner { currentState = _newState;'
  says: 'the owner can set a presale state with setContractState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x7a4b1a8bb6e40cbce837fb72603c8a4a20d0b3e1'
  fn: 'owner()(address)'
  is: '0x510f48bd365ec58f58d7978a362f0ae2e3b7c953'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0x7a4b1a8bb6e40cbce837fb72603c8a4a20d0b3e1'
  file: 'SaltyPirateCrew.sol'
  line: 117
  has: 'require(currentState == ContractState.PRESALE2, "Second presale not in session");'
  says: 'secondPresale, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: "who-sends"
  source: "0x7a4b1a8bb6e40cbce837fb72603c8a4a20d0b3e1"
  file: "contracts/SaltyPirateCrew.sol"
  line: 110
  has: "_safeMint(msg.sender, tokenId);"
  says: "firstPresale acts for its sender: presale buyers send it with the signature"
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
  note: "tools/verify_card.py, another model, from --prepare: firstPresale is shut at the block (currentState() read; SaltyPirateCrew.sol:98); the owner can reopen it with setContractState (line 62); recovery against the signer, no 1271 selector."
  claims: "7d626e27a226f8c9e25bfc55751d6e1084e76746a045b37dd2ca9ed0bbb0f7ff"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover and no-1271 checks show one ECDSA signer fixed at deployment; the card reads its signed path's state at the block; holders can't vouch and nothing is held behind it: liveness"
  claims: "06420d6c9811397ba12f6b5ae20c7109cb49cba84fde2156d11a602bc0f60b55"
related: []
---

## What happens

SaltyPirateCrew's firstPresale checks the ECDSA signature of a signer fixed at deployment and is shut at the block: the contract is paused (state 0). If the owner reopens it, a signer with real code breaks it; Presale buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [_verify](https://etherscan.io/address/0x7a4b1a8bb6e40cbce837fb72603c8a4a20d0b3e1#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- At the block the contract is paused (state 0); the owner can set a presale state with [setContractState](https://etherscan.io/address/0x7a4b1a8bb6e40cbce837fb72603c8a4a20d0b3e1#code).
- The address recovered in its latest signature check on record is [0x510f…c953](https://etherscan.io/address/0x510f48bd365ec58f58d7978a362f0ae2e3b7c953), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/SaltyPirateCrew.sol, line 42) recovers a signer on line 45 and tests it on line 45 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signer is written on line 36 of contracts/SaltyPirateCrew.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: presale buyers need the key's signature and lose the presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: currentState() is 0, PAUSED, so firstPresale and secondPresale revert at lines 98 and 117. The owner, an account without code that has sent transactions, can set a presale state with setContractState (line 62); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
