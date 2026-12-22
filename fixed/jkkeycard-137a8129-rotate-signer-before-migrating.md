---
id: jkkeycard-137a8129-rotate-signer-before-migrating
format: 2
title: 'JKKeyCard: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x137a81298c11708006405d75bc0541a2a07c0b33'
  name: JKKeyCard
  code: verified
  code_url: https://etherscan.io/address/0x137a81298c11708006405d75bc0541a2a07c0b33#code
  copies: 1
  upgradeable: 'no'
  admin: '0xaada6e18924155bf140e6c9c26ed7ab8301d338f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x137a81298c11708006405d75bc0541a2a07c0b33'
  file: JKKeyCard.sol
  line: 75
  has: return _signerAddress == ECDSA.recover(ECDSA.toEthSignedMessageHash(_hash), _signature);
  says: matchSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x137a81298c11708006405d75bc0541a2a07c0b33'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x137a81298c11708006405d75bc0541a2a07c0b33'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x137a81298c11708006405d75bc0541a2a07c0b33'
  file: JKKeyCard.sol
  line: 113
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x3e98fa16dc0f984f30229d99b30e6d1c5174bfc1'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x137a81298c11708006405d75bc0541a2a07c0b33'
  file: 'JKKeyCard.sol'
  line: 49
  has: 'require(presaleStarted, "Presale not started");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x137a81298c11708006405d75bc0541a2a07c0b33'
  fn: 'presaleStarted()(bool)'
  is: false
  says: 'presaleStarted at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x137a81298c11708006405d75bc0541a2a07c0b33'
  file: 'JKKeyCard.sol'
  lines: [108, 110]
  has: 'function setPresaleStarted(bool _hasStarted) external onlyOwner { require(presaleStarted != _hasStarted, "presaleStarted already set"); presaleStarted= _hasStarted;'
  says: 'the owner can turn it on with setPresaleStarted'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x137a81298c11708006405d75bc0541a2a07c0b33'
  fn: 'owner()(address)'
  is: '0xaada6e18924155bf140e6c9c26ed7ab8301d338f'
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
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (presaleStarted() read; JKKeyCard.sol:49); the owner can reopen it with setPresaleStarted (line 108); recovery against the signer, no 1271 selector."
  claims: "0fb3c788035cb5bfa0cbceb0eaf44301a5106377475367b3c4a6801086c01b2b"
related: []
---

## What happens

JKKeyCard's presaleMint checks the stored signer's ECDSA signature, and at the block presaleMint is shut: presaleStarted is off. The owner can turn it on; then a signer that takes real code breaks presaleMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchSigner](https://etherscan.io/address/0x137a81298c11708006405d75bc0541a2a07c0b33#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setPresaleStarted](https://etherscan.io/address/0x137a81298c11708006405d75bc0541a2a07c0b33#code) change the signer and reopen presaleMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x3e98…bfc1](https://etherscan.io/address/0x3e98fa16dc0f984f30229d99b30e6d1c5174bfc1), an account without code.

## Reviewer notes

### Mechanism

matchSigner (JKKeyCard.sol, line 74) recovers a signer on line 75 and tests it on line 75 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (JKKeyCard.sol, line 113) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleStarted() is false at the block, so presaleMint reverts (line 49). The owner, an account without code that has sent transactions, can turn it on with setPresaleStarted (line 108); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
