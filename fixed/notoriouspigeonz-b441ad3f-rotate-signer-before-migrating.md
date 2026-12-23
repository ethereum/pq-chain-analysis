---
id: notoriouspigeonz-b441ad3f-rotate-signer-before-migrating
format: 2
title: 'NotoriousPigeonz: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The whitelist mint is over. If the owner moves the public sale later, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb441ad3fba218de23ac682d2263558ff1f7442cc'
  name: NotoriousPigeonz
  code: verified
  code_url: https://etherscan.io/address/0xb441ad3fba218de23ac682d2263558ff1f7442cc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x00b3e78b691f8fcada3e74abf57c32dae3c89e7d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setWhitelistSignerAccount before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb441ad3fba218de23ac682d2263558ff1f7442cc'
  file: contracts/4_Pigeonz.sol
  line: 122
  has: return ECDSA.recover(ethSignedMessageHash, signature) == whitelistSignerAccount;
  says: verifyWhitelistSpot recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb441ad3fba218de23ac682d2263558ff1f7442cc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb441ad3fba218de23ac682d2263558ff1f7442cc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb441ad3fba218de23ac682d2263558ff1f7442cc'
  file: contracts/4_Pigeonz.sol
  line: 215
  has: function setWhitelistSignerAccount
  says: setWhitelistSignerAccount changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xb441ad3fba218de23ac682d2263558ff1f7442cc'
  fn: whitelistSignerAccount()(address)
  is: '0xea60106204c06f666859fb6860025b145da0fd7c'
  says: The signer it keeps in storage is 0xea60106204c06f666859fb6860025b145da0fd7c at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xea60106204c06f666859fb6860025b145da0fd7c'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xb441ad3fba218de23ac682d2263558ff1f7442cc'
  file: 'contracts/4_Pigeonz.sol'
  line: 73
  has: 'require(isWhitelistMintActive(), "Whitelist mint is over");'
  says: 'whitelistMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xb441ad3fba218de23ac682d2263558ff1f7442cc'
  fn: 'isWhitelistMintActive()(bool)'
  is: false
  says: 'At the block isWhitelistMintActive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xb441ad3fba218de23ac682d2263558ff1f7442cc'
  file: 'contracts/4_Pigeonz.sol'
  lines:
  - 176
  - 177
  has: 'function setPublicSaleDate(uint256 _date) public onlyOwner() {'
  says: 'The owner can move the public sale later with setPublicSaleDate'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xb441ad3fba218de23ac682d2263558ff1f7442cc'
  fn: 'owner()(address)'
  is: '0x00b3e78b691f8fcada3e74abf57c32dae3c89e7d'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isWhitelistMintActive(), \"Whitelist mint is over\");') that fails at the block ( fn: 'isWhitelistMintActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setPublicSaleDate(uint256 _date) public onlyOwner() {'). Every claim is backed by a check that passed on the node."
  claims: "a254bad3ad6b35df89dd01b688ea97044a756bad1b5bffc815bfe86ff060be43"
related: []
---

## What happens

NotoriousPigeonz checks the signer's ECDSA signature for whitelist mints, but the public sale has replaced the whitelist mint. The owner can move the public sale later; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifyWhitelistSpot](https://etherscan.io/address/0xb441ad3fba218de23ac682d2263558ff1f7442cc#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setWhitelistSignerAccount and setPublicSaleDate](https://etherscan.io/address/0xb441ad3fba218de23ac682d2263558ff1f7442cc#code) change the signer and move the public sale later, which ended the whitelist mint; only the owner can call them.
- The signer at the block is [0xea60…fd7c](https://etherscan.io/address/0xea60106204c06f666859fb6860025b145da0fd7c), an account without code.

## Reviewer notes

### Mechanism

verifyWhitelistSpot (contracts/4_Pigeonz.sol, line 119) recovers a signer on line 122 and tests it on line 122 against the signer it keeps in storage (whitelistSignerAccount() returns 0xea60106204c06f666859fb6860025b145da0fd7c). Neither isValidSignature selector is in the code, so that account is never asked. setWhitelistSignerAccount (contracts/4_Pigeonz.sol, line 215) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isWhitelistMintActive() is false, so whitelistMint, the signed entry, reverts at line 73. The owner, an account without code that has sent transactions, can move the public sale later with setPublicSaleDate (line 176); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
