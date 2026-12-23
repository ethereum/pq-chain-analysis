---
id: nineteenthirtyfiveapes-967ac342-rotate-signer-before-migrating
format: 2
title: 'NineteenThirtyFiveApes: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The OG mint is paused. If the owner unpauses it, a signer with real code breaks OG mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x967ac34262b25cf0fb02df5e6f850c27e272dd7c'
  name: NineteenThirtyFiveApes
  code: verified
  code_url: https://etherscan.io/address/0x967ac34262b25cf0fb02df5e6f850c27e272dd7c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6433cadcb7b9fe18b2c91cf926296f7e69046a8a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x967ac34262b25cf0fb02df5e6f850c27e272dd7c'
  file: contracts/1935Apes.sol
  line: 67
  has: require(ECDSA.recover(message, proof) == signer, "CONTRACT_MINT_NOT_ALLOWED");
  says: OGmint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x967ac34262b25cf0fb02df5e6f850c27e272dd7c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x967ac34262b25cf0fb02df5e6f850c27e272dd7c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x967ac34262b25cf0fb02df5e6f850c27e272dd7c'
  file: contracts/1935Apes.sol
  line: 123
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x967ac34262b25cf0fb02df5e6f850c27e272dd7c'
  fn: signer()(address)
  is: '0xd9ea7b04d32e3c05326fcbd43064bac5bc80e32d'
  says: The signer it keeps in storage is 0xd9ea7b04d32e3c05326fcbd43064bac5bc80e32d at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xd9ea7b04d32e3c05326fcbd43064bac5bc80e32d'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x967ac34262b25cf0fb02df5e6f850c27e272dd7c'
  file: 'contracts/1935Apes.sol'
  line: 63
  has: 'require(!OGpaused, "The contract is paused!");'
  says: 'OGmint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x967ac34262b25cf0fb02df5e6f850c27e272dd7c'
  fn: 'OGpaused()(bool)'
  is: true
  says: 'At the block OGpaused() is true, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x967ac34262b25cf0fb02df5e6f850c27e272dd7c'
  file: 'contracts/1935Apes.sol'
  lines:
  - 117
  - 119
  has: 'function setPaused(bool _paused, bool _OGpaused) public onlyOwner {'
  says: 'The owner can unpause it with setPaused'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x967ac34262b25cf0fb02df5e6f850c27e272dd7c'
  fn: 'owner()(address)'
  is: '0x6433cadcb7b9fe18b2c91cf926296f7e69046a8a'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(!OGpaused, \"The contract is paused!\");') that fails at the block ( fn: 'OGpaused()(bool)'  is: true ); the owner, an account without code, can reopen it ('function setPaused(bool _paused, bool _OGpaused) public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "d51eb4706cd0d0d219da603c3a9b5d38a39da064c5810351a96d552724631550"
related: []
---

## What happens

NineteenThirtyFiveApes checks the signer's ECDSA signature for OG mints, but the OG mint is paused. The owner can unpause it; then a signer that takes real code breaks OG mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [OGmint](https://etherscan.io/address/0x967ac34262b25cf0fb02df5e6f850c27e272dd7c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setPaused](https://etherscan.io/address/0x967ac34262b25cf0fb02df5e6f850c27e272dd7c#code) change the signer and unpause the OG mint, which is paused; only the owner can call them.
- The signer at the block is [0xd9ea…e32d](https://etherscan.io/address/0xd9ea7b04d32e3c05326fcbd43064bac5bc80e32d), an account without code.

## Reviewer notes

### Mechanism

OGmint (contracts/1935Apes.sol, line 62) recovers a signer on line 67 and tests it on line 67 against the signer it keeps in storage (signer() returns 0xd9ea7b04d32e3c05326fcbd43064bac5bc80e32d). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/1935Apes.sol, line 123) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: OGpaused() is true, so OGmint, the signed entry, reverts at line 63. The owner, an account without code that has sent transactions, can unpause it with setPaused (line 117); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
