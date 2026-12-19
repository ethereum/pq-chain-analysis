---
id: pollcrosschainbridge-03ba1274-rotate-signer-before-migrating
format: 2
title: 'PollCrossChainBridge: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03ba12742f39f80ae4f50f5c7eec269afa75dba0'
  name: PollCrossChainBridge
  code: verified
  code_url: https://etherscan.io/address/0x03ba12742f39f80ae4f50f5c7eec269afa75dba0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6a755b19bda3081f04e8d0ef64f8046580ba11ec'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use addValidator so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x03ba12742f39f80ae4f50f5c7eec269afa75dba0'
  file: PollCrossChainBridge.sol
  line: 3745
  has: address signer = ethSignedMessageHash.recover(signature);
  says: processDeposit recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x03ba12742f39f80ae4f50f5c7eec269afa75dba0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x03ba12742f39f80ae4f50f5c7eec269afa75dba0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x03ba12742f39f80ae4f50f5c7eec269afa75dba0'
  file: PollCrossChainBridge.sol
  line: 3746
  has: require(validators[signer], "Invalid signature");
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x03ba12742f39f80ae4f50f5c7eec269afa75dba0'
  file: PollCrossChainBridge.sol
  line: 3679
  has: function addValidator
  says: addValidator changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: processDeposit recovers at line 3745 and requires validators[signer] at 3746, neither ERC-1271 selector is in the code, and the owner (an EOA) can call addValidator at line 3679."
  claims: "df0a804326d32aafd11b63bf80d2023128953523b0b204b334d6801ab9a66756"
related: []
---

## What happens

PollCrossChainBridge accepts a call to processDeposit only with an ECDSA signature of an address on the signer list it keeps. If that account takes real code its signatures are refused; an EIP-7702 delegation keeps working. addValidator changes who may sign.

## Evidence

- [processDeposit](https://etherscan.io/address/0x03ba12742f39f80ae4f50f5c7eec269afa75dba0#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [addValidator](https://etherscan.io/address/0x03ba12742f39f80ae4f50f5c7eec269afa75dba0#code) changes who may sign; only the owner can call it.

## Reviewer notes

### Mechanism

processDeposit (PollCrossChainBridge.sol, line 3714) recovers a signer on line 3745 and tests it on line 3746 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. addValidator (PollCrossChainBridge.sol, line 3679) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: Not read here: whether the signed function can still run (a sale that ended, a cap reached, a one-time call). No signature recovery by this address is on record; calls in the last 90 days were not read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
