---
id: fineurotoken-f11ff54a-rotate-signer-before-migrating
format: 2
title: 'FinEuroToken: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf11ff54ab912d47d6bfb5445c0a8318a9c47400c'
  name: FinEuroToken
  code: verified
  code_url: https://etherscan.io/address/0xf11ff54ab912d47d6bfb5445c0a8318a9c47400c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x915a5fb55b6748ae84c68bd81e98a8dbec1f28c2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setValidator so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0xf11ff54ab912d47d6bfb5445c0a8318a9c47400c'
  file: contracts/FinEuroToken.sol
  line: 85
  has: address signer = digest.recover(signature);
  says: mintWithSig recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf11ff54ab912d47d6bfb5445c0a8318a9c47400c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf11ff54ab912d47d6bfb5445c0a8318a9c47400c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf11ff54ab912d47d6bfb5445c0a8318a9c47400c'
  file: contracts/FinEuroToken.sol
  line: 86
  has: require(validators[signer], "Invalid validator sig");
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf11ff54ab912d47d6bfb5445c0a8318a9c47400c'
  file: contracts/FinEuroToken.sol
  line: 53
  has: function setValidator
  says: setValidator changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: entry
  selector: '0xf11ff54ab912d47d6bfb5445c0a8318a9c47400c'
  fn: mintWithSig((string,string,address,uint256,uint256),bytes)
  says: the code has mintWithSig, the function the signed path enters through
  for:
  - notes
- id: guard-none
  source: '0xf11ff54ab912d47d6bfb5445c0a8318a9c47400c'
  file: contracts/FinEuroToken.sol
  lines:
  - 73
  - 99
  has: function mintWithSig
  says: 'guard: none between the entry and the recovery'
  for:
  - notes
- id: pause-hook
  source: '0xf11ff54ab912d47d6bfb5445c0a8318a9c47400c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Pausable.sol'
  line: 30
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: _mint reaches a whenNotPaused check through ERC20Pausable _update
  for:
  - notes
- id: paused
  call: '0xf11ff54ab912d47d6bfb5445c0a8318a9c47400c'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm ECDSA-only validator minting, owner-controlled signer rotation and an unpaused path; no duplicate is filed."
  claims: "1abccf5ef99eb64d1a393daa4d5fd46fd797c5345106e973f46168958b1fa3d7"
related: []
---

## What happens

FinEuroToken accepts a call to mintWithSig only with an ECDSA signature of an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setValidator changes who may sign.

## Evidence

- [mintWithSig](https://etherscan.io/address/0xf11ff54ab912d47d6bfb5445c0a8318a9c47400c#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setValidator](https://etherscan.io/address/0xf11ff54ab912d47d6bfb5445c0a8318a9c47400c#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

mintWithSig (contracts/FinEuroToken.sol, line 73) recovers a signer on line 85 and tests it on line 86 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setValidator (contracts/FinEuroToken.sol, line 53) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: The signed path through mintWithSig is open at the block: no guard on stored state stands between it and the recovery, and the pause check that _mint reaches through _update (contracts/FinEuroToken.sol line 113, ERC20Pausable line 30) is off, since paused() returns false at the block. No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
