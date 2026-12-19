---
id: bananaclaimable-4e59a694-rotate-signer-before-migrating
format: 2
title: 'BananaClaimable: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Claims are stopped by an emergency flag. If the owner clears the flag, a signer with real code breaks signed claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4e59a6944ec90917a71d226227b458bfa7a9f86f'
  name: BananaClaimable
  code: verified
  code_url: https://etherscan.io/address/0x4e59a6944ec90917a71d226227b458bfa7a9f86f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x243a183302c5f2cffc8b842cae7fb2f7de742806'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Before a signer's account moves to real code, use setSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x4e59a6944ec90917a71d226227b458bfa7a9f86f'
  file: contracts/banana/BananaClaimable.sol
  line: 72
  has: .recover(signature);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4e59a6944ec90917a71d226227b458bfa7a9f86f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4e59a6944ec90917a71d226227b458bfa7a9f86f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x4e59a6944ec90917a71d226227b458bfa7a9f86f'
  file: contracts/banana/BananaClaimable.sol
  line: 73
  has: require(signers[recover], "NOT_SIGNER");
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4e59a6944ec90917a71d226227b458bfa7a9f86f'
  file: contracts/banana/BananaClaimable.sol
  line: 29
  has: function setSigner
  says: setSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xbb75a1b5185dae862aaf821701a2217a6eccbfbf'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x4e59a6944ec90917a71d226227b458bfa7a9f86f'
  file: 'contracts/banana/BananaClaimable.sol'
  line: 53
  has: 'require(!emergency, "EMERGENCY");'
  says: claim, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x4e59a6944ec90917a71d226227b458bfa7a9f86f'
  fn: 'emergency()(bool)'
  is: true
  says: At the block emergency() is true, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x4e59a6944ec90917a71d226227b458bfa7a9f86f'
  file: 'contracts/banana/BananaClaimable.sol'
  lines:
  - 34
  - 35
  has: 'function setEmergency(bool emergency_) external onlyOwner {'
  says: The owner can clear the flag with setEmergency
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x4e59a6944ec90917a71d226227b458bfa7a9f86f'
  fn: 'owner()(address)'
  is: '0x243a183302c5f2cffc8b842cae7fb2f7de742806'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(!emergency, \"EMERGENCY\");') that fails at the block ( fn: 'emergency()(bool)'  is: true ); the owner, an account without code, can reopen it ('function setEmergency(bool emergency_) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "212f9669e4e7bbb36f59e412d6063a0223ff70d972402d7610e98e23dbd2fcbb"
related: []
---

## What happens

BananaClaimable checks the signer's ECDSA signature for signed claims, but the contract is in emergency mode. The owner can clear the flag; then a signer that takes real code breaks signed claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verify](https://etherscan.io/address/0x4e59a6944ec90917a71d226227b458bfa7a9f86f#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setSigner and setEmergency](https://etherscan.io/address/0x4e59a6944ec90917a71d226227b458bfa7a9f86f#code) change who may sign and clear the emergency flag, which is set; only the owner can call them.
- The address recovered in its latest signature check on record is [0xbb75…bfbf](https://etherscan.io/address/0xbb75a1b5185dae862aaf821701a2217a6eccbfbf), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/banana/BananaClaimable.sol, line 61) recovers a signer on line 72 and tests it on line 73 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/banana/BananaClaimable.sol, line 29) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: emergency() is true, so claim, the signed entry, reverts at line 53. The owner, an account without code that has sent transactions, can clear the flag with setEmergency (line 34); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
