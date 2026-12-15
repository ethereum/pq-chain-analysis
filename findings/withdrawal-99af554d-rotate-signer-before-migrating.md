---
id: withdrawal-99af554d-rotate-signer-before-migrating
format: 2
title: 'Withdrawal: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99af554d6d9baf9d4056122e42f18cf28951eee4'
  name: Withdrawal
  code: verified
  code_url: https://etherscan.io/address/0x99af554d6d9baf9d4056122e42f18cf28951eee4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfc05c21151a1d31f4bb4a738502cecdbcaf1233c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setAllowedSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x99af554d6d9baf9d4056122e42f18cf28951eee4'
  file: contracts/Withdrawal.sol
  line: 116
  has: address actualSigner = ecrecover(messageHash, sig.v, sig.r, sig.s);
  says: multipleWithdrawal recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x99af554d6d9baf9d4056122e42f18cf28951eee4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x99af554d6d9baf9d4056122e42f18cf28951eee4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x99af554d6d9baf9d4056122e42f18cf28951eee4'
  file: contracts/Withdrawal.sol
  line: 117
  has: if (order.signer != actualSigner) revert InvalidOrder();
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x99af554d6d9baf9d4056122e42f18cf28951eee4'
  file: contracts/Withdrawal.sol
  line: 66
  has: function setAllowedSigner
  says: setAllowedSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: entry
  selector: '0x99af554d6d9baf9d4056122e42f18cf28951eee4'
  fn: withdrawal((address,address,address,address,uint256,uint256,uint256),(uint8,bytes32,bytes32))
  says: the code has withdrawal, the function the signed path enters through
  for:
  - notes
- id: guard-1a
  call: '0x99af554d6d9baf9d4056122e42f18cf28951eee4'
  fn: paused()(bool)
  is: false
  says: 'guard: !paused() holds at the block'
  for:
  - notes
- id: guard-1
  source: '0x99af554d6d9baf9d4056122e42f18cf28951eee4'
  file: '@openzeppelin/contracts/security/Pausable.sol'
  line: 52
  has: 'require(!paused(), "Pausable: paused");'
  says: 'guard: !paused() holds at the block'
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
- who: "reader-129"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateOrder recovers ecrecover directly and requires the recovered address to equal order.signer and be in allowedSigners, with no ERC-1271 path; setAllowedSigner (onlyOwner) changes the list and the contract is unpaused."
  claims: "34cb0f175eea9c92f5b12cdd7d20e90704d98a76056b3a938d75a6e6f85b2ecf"
related: []
---

## What happens

Withdrawal accepts a call to multipleWithdrawal only with an ECDSA signature of an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. setAllowedSigner changes who may sign.

## Evidence

- [multipleWithdrawal](https://etherscan.io/address/0x99af554d6d9baf9d4056122e42f18cf28951eee4#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setAllowedSigner](https://etherscan.io/address/0x99af554d6d9baf9d4056122e42f18cf28951eee4#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

multipleWithdrawal (contracts/Withdrawal.sol, line 104) recovers a signer on line 116 and tests it on line 117 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setAllowedSigner (contracts/Withdrawal.sol, line 66) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: The signed path through withdrawal is open at the block: !paused() (@openzeppelin/contracts/security/Pausable.sol, line 52; paused() is False) hold. No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
