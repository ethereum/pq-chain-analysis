---
id: alienators-291a4654-rotate-signer-before-migrating
format: 2
title: 'ALIENATORS: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Whitelist minting is off. If the owner turns it on, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x291a4654f46d598332cb629481424a5adc645de2'
  name: ALIENATORS
  code: verified
  code_url: https://etherscan.io/address/0x291a4654f46d598332cb629481424a5adc645de2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xeb7e1f0ba2cadf73a0ef91e163457a04dc0813d2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x291a4654f46d598332cb629481424a5adc645de2'
  file: ALIENATORS.sol
  line: 1340
  has: return (recoverSigner(message, sig) == signerAddress);
  says: isValidData recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x291a4654f46d598332cb629481424a5adc645de2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x291a4654f46d598332cb629481424a5adc645de2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x291a4654f46d598332cb629481424a5adc645de2'
  file: ALIENATORS.sol
  line: 1404
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x291a4654f46d598332cb629481424a5adc645de2'
  fn: signerAddress()(address)
  is: '0x11ab585988d1664f5108c5effee1e4bd2649a2b4'
  says: The signer it keeps in storage is 0x11ab585988d1664f5108c5effee1e4bd2649a2b4 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x11ab585988d1664f5108c5effee1e4bd2649a2b4'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x291a4654f46d598332cb629481424a5adc645de2'
  file: 'ALIENATORS.sol'
  line: 1323
  has: 'require(whitelistMintEnabled, "Whitelist mint is not active yet!");'
  says: mintWhitelist, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x291a4654f46d598332cb629481424a5adc645de2'
  fn: 'whitelistMintEnabled()(bool)'
  is: false
  says: At the block whitelistMintEnabled() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x291a4654f46d598332cb629481424a5adc645de2'
  file: 'ALIENATORS.sol'
  lines:
  - 1459
  - 1460
  has: 'function setWLMintState(bool _state) public onlyOwner {'
  says: The owner can turn it on with setWLMintState
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x291a4654f46d598332cb629481424a5adc645de2'
  fn: 'owner()(address)'
  is: '0xeb7e1f0ba2cadf73a0ef91e163457a04dc0813d2'
  says: The owner is an account without code that can reopen it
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(whitelistMintEnabled, \"Whitelist mint is not active yet!\");') that fails at the block ( fn: 'whitelistMintEnabled()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setWLMintState(bool _state) public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "ec970ec821e3e432ebd2a5608caa49f8653b9d75d13191951873bd684ee105b5"
related: []
---

## What happens

ALIENATORS checks the signer's ECDSA signature for whitelist mints, but whitelist minting is off. The owner can turn it on; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isValidData](https://etherscan.io/address/0x291a4654f46d598332cb629481424a5adc645de2#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setWLMintState](https://etherscan.io/address/0x291a4654f46d598332cb629481424a5adc645de2#code) change the signer and turn whitelist minting on, which is off; only the owner can call them.
- The signer at the block is [0x11ab…a2b4](https://etherscan.io/address/0x11ab585988d1664f5108c5effee1e4bd2649a2b4), an account without code.

## Reviewer notes

### Mechanism

isValidData (ALIENATORS.sol, line 1338) recovers a signer on line 1340 and tests it on line 1340 against the signer it keeps in storage (signerAddress() returns 0x11ab585988d1664f5108c5effee1e4bd2649a2b4). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (ALIENATORS.sol, line 1404) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistMintEnabled() is false, so mintWhitelist, the signed entry, reverts at line 1323. The owner, an account without code that has sent transactions, can turn it on with setWLMintState (line 1459); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
