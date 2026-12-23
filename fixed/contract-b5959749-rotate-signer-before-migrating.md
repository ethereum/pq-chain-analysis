---
id: contract-b5959749-rotate-signer-before-migrating
format: 2
title: Order quote signers must be replaced before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Works until an executor key moves to real code; the owner can then mark a new key as executor.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5959749d8713343e3e7e298a06a9ac8f7b3be7a'
  code: bytecode
  code_url: https://etherscan.io/address/0xb5959749d8713343e3e7e298a06a9ac8f7b3be7a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x05b9f261e2231fe7d323df20d95064aeba5511e6'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Mark a new executor key with setExecutor before moving any executor's account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xb5959749d8713343e3e7e298a06a9ac8f7b3be7a'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the signature-recovery precompile at 0x01 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: executor-check
  bytecode: '0xb5959749d8713343e3e7e298a06a9ac8f7b3be7a'
  has: 5b6001600160a01b0381165f9081526006602052604090205490915060ff16611a22576040516282b42960e81b
  says: the recovered address is looked up in the executor mapping (slot 6) and the call reverts Unauthorized when
    it is not marked
  for:
  - evidence-1
  - justification
  - what
- id: order-path
  bytecode: '0xb5959749d8713343e3e7e298a06a9ac8f7b3be7a'
  has: 6119a0565b610b8d33306080860180359061
  says: the payable order function runs the signature routine before it pulls the caller's tokens
  for:
  - what
- id: setter
  bytecode: '0xb5959749d8713343e3e7e298a06a9ac8f7b3be7a'
  has: 5b6001600160a01b0382165f81815260066020908152604091829020805460ff191685151590811790915591519182527f9fdbc2d48b8a0db2f62663bf9312ad02f5b1f6414ad600b55a247d09aeec3ea2
  says: setExecutor writes the flag of the given address in the executor mapping (slot 6) and emits an event
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-only
  bytecode: '0xb5959749d8713343e3e7e298a06a9ac8f7b3be7a'
  has: 5b5f546001600160a01b0316331461093c57
  says: setExecutor first requires the caller to be the owner stored in slot 0
  for:
  - evidence-2
- id: setter-selector
  selector: '0xb5959749d8713343e3e7e298a06a9ac8f7b3be7a'
  fn: setExecutor(address,bool)
  says: the code exposes setExecutor(address,bool)
  for:
  - notes
- id: owner
  call: '0xb5959749d8713343e3e7e298a06a9ac8f7b3be7a'
  fn: owner()(address)
  is: '0x05b9f261e2231fe7d323df20d95064aeba5511e6'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x05b9f261e2231fe7d323df20d95064aeba5511e6'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-active
  nonce: '0x05b9f261e2231fe7d323df20d95064aeba5511e6'
  is: 1464
  says: the owner key has sent 1,464 transactions
  for:
  - notes
- id: owner-executor
  call: '0xb5959749d8713343e3e7e298a06a9ac8f7b3be7a'
  fn: executor(address)(bool)
  args:
  - '0x05b9f261e2231fe7d323df20d95064aeba5511e6'
  is: true
  says: the owner is itself marked as an executor
  for:
  - evidence-2
- id: not-paused
  call: '0xb5959749d8713343e3e7e298a06a9ac8f7b3be7a'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5959749, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified order contract: orders open only with an ECDSA quote from an executor (slot 6 mapping);
    the live owner, itself an executor, manages executors with setExecutor. PQ-17, INFORMATIONAL (re-rated from
    LOW), candidate on bytecode; open question: the other executors. Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26438999: ecrecover result must be marked in executor slot 6, owner-only setExecutor rewrites it, owner is an active codeless executor; no 0x1626ba7e"
  claims: "9fa8cadd1c71060059df90faa05eb96c5afc3695d574e687bbb1a46af234c604"
related: []
---

## What happens

This contract accepts a user's order only with a quote signed with ECDSA by an address the owner marked as an executor. An executor whose account takes real code is refused until the owner marks a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [deployed code](https://etherscan.io/address/0xb5959749d8713343e3e7e298a06a9ac8f7b3be7a#code) recovers the quote's signer and reverts unless that address is marked as an executor.
- The [owner](https://etherscan.io/address/0x05b9f261e2231fe7d323df20d95064aeba5511e6), an account without code that is itself an executor, can mark and unmark executors.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Two payable order functions (selectors 0x6e5c4098 and 0xb12e00d7) check the pause flag and a reentrancy lock, require the quote's user to be the caller, validate the quote, then call an internal routine at 0x19a0. It hashes the quote (view 0x84e72193), recovers the signer with a STATICCALL to the precompile at 0x01 with all remaining gas (0x1dcb-0x1de1), reverts InvalidSignature on the zero address, then reads executor[signer] (mapping slot 6, the public executor(address) getter) and reverts Unauthorized when it is false (0x19e8-0x1a0a). Only after that does the order function pull the user's tokens and record the order. setExecutor(address,bool) (0x0913) requires caller == owner (slot 0) and writes executor[addr] = flag (0x0963-0x098d). The owner calls it directly, so an owner whose account takes real code still can. At the block the contract is not paused, the owner is an account without code and is marked as an executor.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the routine only compares the recovered address with the executor mapping; selector 0x1626ba7e is absent.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (0x1de0), so nothing breaks at activation with nobody migrating.
- Ruled out: a signature rechecked later: the quote is checked when the user opens the order, in the same transaction; if the check fails the order is not opened and nothing is taken from the user.
- Ruled out: a pause that closes the path: paused() is false at the block, and the owner can pause or unpause.
- Ruled out: other executors: which other addresses are marked is known only from the setExecutor events, which were not read.

### Questions

- Which addresses besides the owner are marked as executors (events with topic 0x9fdbc2d48b8a0db2f62663bf9312ad02f5b1f6414ad600b55a247d09aeec3ea2), and which of them signs the quotes?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
