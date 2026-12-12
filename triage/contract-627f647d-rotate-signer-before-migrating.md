---
id: contract-627f647d-rotate-signer-before-migrating
format: 2
title: Key-rotation registry needs both registered keys to sign a rotation
status: candidate
severity: INFORMATIONAL
justification: A rotation needs a signature from each of an account's two registered keys; if either key takes code, it cannot rotate.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x627f647d2571c439dc99540cac6e8781acf74466"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x627f647d2571c439dc99540cac6e8781acf74466#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action:
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0x627f647d2571c439dc99540cac6e8781acf74466"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile in the OZ try-recover layout, where the address is pushed 20 bytes before GAS
  for: [what, evidence-1]
- id: delay
  call: "0x627f647d2571c439dc99540cac6e8781acf74466"
  fn: DELAY()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000015180"
  says: owner changes carry an 86,400-second delay, so rotation must be scheduled early
  for: [what, notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L488
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: two-keys
  bytecode: '0x627f647d2571c439dc99540cac6e8781acf74466'
  has: '83549091506106fc906001600160a01b03168287'
  says: a proposed rotation checks one signature against the first registered key of the account (configs, slot 0)
  for: [what, evidence-1]
- id: second-key
  bytecode: '0x627f647d2571c439dc99540cac6e8781acf74466'
  has: '6001830154610715906001600160a01b03168286'
  says: and a second against its second registered key
  for: [what, evidence-1]
- id: register-shape
  selector: '0x627f647d2571c439dc99540cac6e8781acf74466'
  fn: register(address,address)
  says: an account registers its two keys with register
  for: [what, notes]
- id: execute-shape
  selector: '0x627f647d2571c439dc99540cac6e8781acf74466'
  fn: execute(address)
  says: and a pending rotation is carried out by execute after the delay
  for: [notes]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

An unverified registry lets a smart account register two plain keys and later rotate to a new key: a rotation needs a signature from each registered key, recovered with ecrecover, and runs after a day. If either key's account takes real code, that account can no longer rotate.

## Evidence

- The [code](https://etherscan.io/address/0x627f647d2571c439dc99540cac6e8781acf74466#code) carries `register(address,address)`, `execute(address)`, `getPending(address)`, `configs(address)`, `cancel()` and one ecrecover callsite.
- `DELAY()` reads 86,400 seconds at block 26,590,000 ([the account](https://etherscan.io/address/0x627f647d2571c439dc99540cac6e8781acf74466)).

## Reviewer notes

### Mechanism

register(a, b) is called by the account itself, which must have code; a and b must be distinct, non-zero and without code, and the registry asks the account back (0x6b1ab6de, then 0x9fde78ae for each key) before it accepts them. configs(account) then holds a, b and a nonce. The proposal entry 0x6510eb21 takes the account, a new key, a deadline and two signatures, among other arguments: it rebuilds an EIP-712 digest that includes the account's nonce, recovers both signatures with ecrecover and requires a and b (InvalidSignature 0x8baa579f otherwise), then stores the change as pending for DELAY. execute(account) applies it after the delay by calling the account (0x3f707e6b); cancel() lets the account drop it. A registered key whose account takes real code no longer recovers, so that account cannot rotate through this registry; register refuses keys with code from the start.

### Checks

- eth_getCode at block 26,590,000: 7,032 bytes; no EIP-7702 designator; not a proxy; Sourcify and Blockscout hold no verified source; value $0.
- The signature checks and the register guards come from the bytecode, run on a local interpreter.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).

### Questions

- Whether any account has registered by the block: the registry was deployed at block 26,513,517, and only a search of its Registered events over the 76,483 blocks up to the pinned block settles it.
- 2026-12-12: checked by casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1 (task #2006): decoded as a two-key rotation registry, not an owner-set wallet; the wrong addOwner selector dropped; the question narrowed to whether any account registered; it stays a candidate.
