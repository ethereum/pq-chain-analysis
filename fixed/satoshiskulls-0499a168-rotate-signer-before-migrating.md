---
id: satoshiskulls-0499a168-rotate-signer-before-migrating
format: 2
title: 'SatoshiSkulls: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0499a16834314cfc268643709f665d4b74ae0b1a'
  name: SatoshiSkulls
  code: verified
  code_url: https://etherscan.io/address/0x0499a16834314cfc268643709f665d4b74ae0b1a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x90ddcb3b7688d97b8859d9b53901451923063746'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0499a16834314cfc268643709f665d4b74ae0b1a'
  file: contracts/SatoshiSkulls.sol
  line: 60
  has: return keccak256(abi.encode(user, mintType)).toEthSignedMessageHash().recover(signature) == signer;
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0499a16834314cfc268643709f665d4b74ae0b1a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0499a16834314cfc268643709f665d4b74ae0b1a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0499a16834314cfc268643709f665d4b74ae0b1a'
  file: contracts/SatoshiSkulls.sol
  line: 110
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xfed26952578500f031fb27f71365f888199c8b0c'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x0499a16834314cfc268643709f665d4b74ae0b1a'
  file: 'SatoshiSkulls.sol'
  line: 46
  has: 'if(!openForPublic){'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x0499a16834314cfc268643709f665d4b74ae0b1a'
  fn: 'openForPublic()(bool)'
  is: true
  says: 'openForPublic at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x0499a16834314cfc268643709f665d4b74ae0b1a'
  file: 'SatoshiSkulls.sol'
  lines: [106, 107]
  has: 'function setOpenForPublic() public onlyOwner{ openForPublic = !openForPublic;'
  says: 'the owner can turn it off with setOpenForPublic'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x0499a16834314cfc268643709f665d4b74ae0b1a'
  fn: 'owner()(address)'
  is: '0x90ddcb3b7688d97b8859d9b53901451923063746'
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
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (openForPublic() read; SatoshiSkulls.sol:46); the owner can reopen it with setOpenForPublic (line 106); recovery against the signer, no 1271 selector."
  claims: "ead5c1da022e62bb654dea18f797167195d65e7dd44c888c11055a92ef9b8187"
related: []
---

## What happens

SatoshiSkulls's mint checks the stored signer's ECDSA signature, and at the block mint is shut: openForPublic is on. The owner can turn it off; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verify](https://etherscan.io/address/0x0499a16834314cfc268643709f665d4b74ae0b1a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setOpenForPublic](https://etherscan.io/address/0x0499a16834314cfc268643709f665d4b74ae0b1a#code) change the signer and reopen mint, which is shut at the block.
- The address recovered in its latest signature check on record is [0xfed2…8b0c](https://etherscan.io/address/0xfed26952578500f031fb27f71365f888199c8b0c), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/SatoshiSkulls.sol, line 59) recovers a signer on line 60 and tests it on line 60 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/SatoshiSkulls.sol, line 110) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: openForPublic() is true at the block, so mint reverts (line 46). The owner, an account without code that has sent transactions, can turn it off with setOpenForPublic (line 106); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
