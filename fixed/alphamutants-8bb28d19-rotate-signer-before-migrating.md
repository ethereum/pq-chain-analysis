---
id: alphamutants-8bb28d19-rotate-signer-before-migrating
format: 2
title: 'AlphaMutants: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Both signed sales are off. If the owner starts them, a signer with real code breaks genesis and whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8bb28d196bb061196d3bd6f4043ba5fa567339dc'
  name: AlphaMutants
  code: verified
  code_url: https://etherscan.io/address/0x8bb28d196bb061196d3bd6f4043ba5fa567339dc#code
  copies: 2
  family: d69a94be68e5e596e5565cfce291c07d
  upgradeable: 'no'
  admin: '0x4c34594d2edd3fd152b062ed25ec92626bd8b002'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeAdmin before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8bb28d196bb061196d3bd6f4043ba5fa567339dc'
  file: Whitelist.sol
  line: 95
  has: address hashAddr = hash.recover(_sig);
  says: checkWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8bb28d196bb061196d3bd6f4043ba5fa567339dc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8bb28d196bb061196d3bd6f4043ba5fa567339dc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x8bb28d196bb061196d3bd6f4043ba5fa567339dc'
  file: Whitelist.sol
  line: 96
  has: bool validHash = invalidHash[_rawHash];
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8bb28d196bb061196d3bd6f4043ba5fa567339dc'
  file: Whitelist.sol
  line: 60
  has: function changeAdmin
  says: changeAdmin changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8bb28d196bb061196d3bd6f4043ba5fa567339dc'
  fn: whitelistAdmin()(address)
  is: '0x98b3652b89c62849c40ae5991fe863d5d4de320f'
  says: The signer it keeps in storage is 0x98b3652b89c62849c40ae5991fe863d5d4de320f at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x98b3652b89c62849c40ae5991fe863d5d4de320f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x8bb28d196bb061196d3bd6f4043ba5fa567339dc'
  file: 'AlphaMutants.sol'
  line: 172
  has: 'require(hasGenesisSaleStarted, "Genesis drop hasn''t started");'
  says: mintGenesis, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x8bb28d196bb061196d3bd6f4043ba5fa567339dc'
  fn: 'hasGenesisSaleStarted()(bool)'
  is: false
  says: At the block hasGenesisSaleStarted() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x8bb28d196bb061196d3bd6f4043ba5fa567339dc'
  file: 'AlphaMutants.sol'
  lines:
  - 152
  - 153
  has: 'function startGenesisSale() public onlyOwner {'
  says: The owner can start them with startGenesisSale
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x8bb28d196bb061196d3bd6f4043ba5fa567339dc'
  fn: 'owner()(address)'
  is: '0x4c34594d2edd3fd152b062ed25ec92626bd8b002'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: wl-condition
  source: '0x8bb28d196bb061196d3bd6f4043ba5fa567339dc'
  file: 'AlphaMutants.sol'
  line: 193
  has: 'require(hasWLSaleStarted, "Drop hasn''t started");'
  says: mintMultiWLNFT, the other signed entry, also needs its sale started
  for:
  - what
  - evidence-2
  - notes
- id: wl-state
  call: '0x8bb28d196bb061196d3bd6f4043ba5fa567339dc'
  fn: 'hasWLSaleStarted()(bool)'
  is: false
  says: At the block hasWLSaleStarted() is false, so that entry reverts too
  for:
  - what
  - evidence-2
  - notes
- id: wl-setter
  source: '0x8bb28d196bb061196d3bd6f4043ba5fa567339dc'
  file: 'AlphaMutants.sol'
  lines:
  - 144
  - 145
  has: 'function startWLSale() public onlyOwner {'
  says: The owner can start the whitelist sale with startWLSale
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(hasGenesisSaleStarted, \"Genesis drop hasn''t started\");') that fails at the block ( fn: 'hasGenesisSaleStarted()(bool)'  is: false ); the owner, an account without code, can reopen it ('function startGenesisSale() public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "42ce37703f00d4112222a0eaf265037b43a4aa2bd81773ba68b1d1dca4a88429"
related: []
---

## What happens

AlphaMutants checks the signer's ECDSA signature for genesis and whitelist mints, but both sales are off. The owner can start them; then a signer that takes real code breaks genesis and whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [checkWhitelisted](https://etherscan.io/address/0x8bb28d196bb061196d3bd6f4043ba5fa567339dc#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [changeAdmin and startGenesisSale](https://etherscan.io/address/0x8bb28d196bb061196d3bd6f4043ba5fa567339dc#code) change the signer and start the genesis sale, which is off; only the owner can call them.
- The signer at the block is [0x98b3…320f](https://etherscan.io/address/0x98b3652b89c62849c40ae5991fe863d5d4de320f), an account without code.

## Reviewer notes

### Mechanism

checkWhitelisted (Whitelist.sol, line 86) recovers a signer on line 95 and tests it on line 96 against the signer it keeps in storage (whitelistAdmin() returns 0x98b3652b89c62849c40ae5991fe863d5d4de320f). Neither isValidSignature selector is in the code, so that account is never asked. changeAdmin (Whitelist.sol, line 60) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: hasGenesisSaleStarted() is false, so mintGenesis, the signed entry, reverts at line 172. The owner, an account without code that has sent transactions, can start them with startGenesisSale (line 152); the path is not closed for good. mintMultiWLNFT, the other signed entry, is shut the same way (hasWLSaleStarted() is false, line 193) and reopened with startWLSale (line 144).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
