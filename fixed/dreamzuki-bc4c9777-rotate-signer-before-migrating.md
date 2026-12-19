---
id: dreamzuki-bc4c9777-rotate-signer-before-migrating
format: 2
title: 'DreamZuki: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbc4c9777c22fe519fd890bc6961ff1554c3f13ac'
  name: DreamZuki
  code: verified
  code_url: https://etherscan.io/address/0xbc4c9777c22fe519fd890bc6961ff1554c3f13ac#code
  copies: 2
  family: c5c6f352f075930348a96f12cb0e2d7f
  upgradeable: 'no'
  admin: '0x556ef5ea4076ad66a92418df008cefdc703e1ea2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 118
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbc4c9777c22fe519fd890bc6961ff1554c3f13ac'
  file: src/DreamZuki.sol
  line: 203
  has: return ECDSA.recover(keccak256(abi.encodePacked(msg.sender, quantity, uint256(status))), signature) == _signer
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbc4c9777c22fe519fd890bc6961ff1554c3f13ac'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbc4c9777c22fe519fd890bc6961ff1554c3f13ac'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbc4c9777c22fe519fd890bc6961ff1554c3f13ac'
  file: src/DreamZuki.sol
  line: 78
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x2762ae52ead8ebd5037490d25e169e3ca0b750ca'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xbc4c9777c22fe519fd890bc6961ff1554c3f13ac'
  file: 'DreamZuki.sol'
  line: 140
  has: 'if (status == State.CLOSED) revert SaleClosed();'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xbc4c9777c22fe519fd890bc6961ff1554c3f13ac'
  fn: 'status()(uint8)'
  is: 0
  says: 'status at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xbc4c9777c22fe519fd890bc6961ff1554c3f13ac'
  file: 'DreamZuki.sol'
  lines: [74, 75]
  has: 'function setState(uint256 state) external onlyOwner { status = State(state);'
  says: 'the owner can set the state it needs with setState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xbc4c9777c22fe519fd890bc6961ff1554c3f13ac'
  fn: 'owner()(address)'
  is: '0x556ef5ea4076ad66a92418df008cefdc703e1ea2'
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
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (status() read; DreamZuki.sol:140); the owner can reopen it with setState (line 74); recovery against the signer, no 1271 selector."
  claims: "d7524c263e751c6a47539b9ee3f26a8a38cd3ad8b810c08c28e7c7ea1d287358"
related: []
---

## What happens

DreamZuki's mint checks the stored signer's ECDSA signature, and at the block mint is shut: status is not in the state mint needs. The owner can set the state it needs; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0xbc4c9777c22fe519fd890bc6961ff1554c3f13ac#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setState](https://etherscan.io/address/0xbc4c9777c22fe519fd890bc6961ff1554c3f13ac#code) change the signer and reopen mint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x2762…50ca](https://etherscan.io/address/0x2762ae52ead8ebd5037490d25e169e3ca0b750ca), an account without code.

## Reviewer notes

### Mechanism

_verify (src/DreamZuki.sol, line 202) recovers a signer on line 203 and tests it on line 203 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/DreamZuki.sol, line 78) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: status() is 0 at the block, so mint reverts (line 140). The owner, an account without code that has sent transactions, can set the state it needs with setState (line 74); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
