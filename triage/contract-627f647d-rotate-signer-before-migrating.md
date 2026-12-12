---
id: contract-627f647d-rotate-signer-before-migrating
format: 2
title: Unverified key registry with an ecrecover rotation path, no registrations seen
status: candidate
severity: INFORMATIONAL
justification: No Registered event since deployment; an ecrecover signer with real code is refused.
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
  says: a proposed rotation checks one signature against the first key of the account (configs, slot 0)
  for: [what, evidence-1]
- id: second-key
  bytecode: '0x627f647d2571c439dc99540cac6e8781acf74466'
  has: '6001830154610715906001600160a01b03168286'
  says: and a second against its second key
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
- id: get-pending-shape
  selector: "0x627f647d2571c439dc99540cac6e8781acf74466"
  fn: getPending(address)
  says: a pending rotation can be read with getPending
  for: [evidence-1]
- id: configs-shape
  selector: "0x627f647d2571c439dc99540cac6e8781acf74466"
  fn: configs(address)
  says: an account's keys are read with configs
  for: [evidence-1]
- id: cancel-shape
  selector: "0x627f647d2571c439dc99540cac6e8781acf74466"
  fn: cancel()
  says: an account can drop a pending rotation with cancel
  for: [evidence-1]
- id: before-deployment
  code: "0x627f647d2571c439dc99540cac6e8781acf74466"
  at: 26513516
  is: empty
  says: no code at the address one block before the first log window
  for: [evidence-3, notes]
- id: at-deployment
  code: "0x627f647d2571c439dc99540cac6e8781acf74466"
  at: 26513517
  is: contract
  says: the registry's code is present at 26,513,517, the first block of the log windows
  for: [evidence-3, notes]
- id: no-registrations-01
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26513517
  to: 26515516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,513,517 to 26,515,516
  for: [what, evidence-3, notes]
- id: no-registrations-02
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26515517
  to: 26517516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,515,517 to 26,517,516
  for: [what, evidence-3, notes]
- id: no-registrations-03
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26517517
  to: 26519516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,517,517 to 26,519,516
  for: [what, evidence-3, notes]
- id: no-registrations-04
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26519517
  to: 26521516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,519,517 to 26,521,516
  for: [what, evidence-3, notes]
- id: no-registrations-05
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26521517
  to: 26523516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,521,517 to 26,523,516
  for: [what, evidence-3, notes]
- id: no-registrations-06
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26523517
  to: 26525516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,523,517 to 26,525,516
  for: [what, evidence-3, notes]
- id: no-registrations-07
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26525517
  to: 26527516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,525,517 to 26,527,516
  for: [what, evidence-3, notes]
- id: no-registrations-08
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26527517
  to: 26529516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,527,517 to 26,529,516
  for: [what, evidence-3, notes]
- id: no-registrations-09
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26529517
  to: 26531516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,529,517 to 26,531,516
  for: [what, evidence-3, notes]
- id: no-registrations-10
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26531517
  to: 26533516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,531,517 to 26,533,516
  for: [what, evidence-3, notes]
- id: no-registrations-11
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26533517
  to: 26535516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,533,517 to 26,535,516
  for: [what, evidence-3, notes]
- id: no-registrations-12
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26535517
  to: 26537516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,535,517 to 26,537,516
  for: [what, evidence-3, notes]
- id: no-registrations-13
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26537517
  to: 26539516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,537,517 to 26,539,516
  for: [what, evidence-3, notes]
- id: no-registrations-14
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26539517
  to: 26541516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,539,517 to 26,541,516
  for: [what, evidence-3, notes]
- id: no-registrations-15
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26541517
  to: 26543516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,541,517 to 26,543,516
  for: [what, evidence-3, notes]
- id: no-registrations-16
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26543517
  to: 26545516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,543,517 to 26,545,516
  for: [what, evidence-3, notes]
- id: no-registrations-17
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26545517
  to: 26547516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,545,517 to 26,547,516
  for: [what, evidence-3, notes]
- id: no-registrations-18
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26547517
  to: 26549516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,547,517 to 26,549,516
  for: [what, evidence-3, notes]
- id: no-registrations-19
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26549517
  to: 26551516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,549,517 to 26,551,516
  for: [what, evidence-3, notes]
- id: no-registrations-20
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26551517
  to: 26553516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,551,517 to 26,553,516
  for: [what, evidence-3, notes]
- id: no-registrations-21
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26553517
  to: 26555516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,553,517 to 26,555,516
  for: [what, evidence-3, notes]
- id: no-registrations-22
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26555517
  to: 26557516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,555,517 to 26,557,516
  for: [what, evidence-3, notes]
- id: no-registrations-23
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26557517
  to: 26559516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,557,517 to 26,559,516
  for: [what, evidence-3, notes]
- id: no-registrations-24
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26559517
  to: 26561516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,559,517 to 26,561,516
  for: [what, evidence-3, notes]
- id: no-registrations-25
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26561517
  to: 26563516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,561,517 to 26,563,516
  for: [what, evidence-3, notes]
- id: no-registrations-26
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26563517
  to: 26565516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,563,517 to 26,565,516
  for: [what, evidence-3, notes]
- id: no-registrations-27
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26565517
  to: 26567516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,565,517 to 26,567,516
  for: [what, evidence-3, notes]
- id: no-registrations-28
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26567517
  to: 26569516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,567,517 to 26,569,516
  for: [what, evidence-3, notes]
- id: no-registrations-29
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26569517
  to: 26571516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,569,517 to 26,571,516
  for: [what, evidence-3, notes]
- id: no-registrations-30
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26571517
  to: 26573516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,571,517 to 26,573,516
  for: [what, evidence-3, notes]
- id: no-registrations-31
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26573517
  to: 26575516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,573,517 to 26,575,516
  for: [what, evidence-3, notes]
- id: no-registrations-32
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26575517
  to: 26577516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,575,517 to 26,577,516
  for: [what, evidence-3, notes]
- id: no-registrations-33
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26577517
  to: 26579516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,577,517 to 26,579,516
  for: [what, evidence-3, notes]
- id: no-registrations-34
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26579517
  to: 26581516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,579,517 to 26,581,516
  for: [what, evidence-3, notes]
- id: no-registrations-35
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26581517
  to: 26583516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,581,517 to 26,583,516
  for: [what, evidence-3, notes]
- id: no-registrations-36
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26583517
  to: 26585516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,583,517 to 26,585,516
  for: [what, evidence-3, notes]
- id: no-registrations-37
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26585517
  to: 26587516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,585,517 to 26,587,516
  for: [what, evidence-3, notes]
- id: no-registrations-38
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26587517
  to: 26589516
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,587,517 to 26,589,516
  for: [what, evidence-3, notes]
- id: no-registrations-39
  logs: "0x627f647d2571c439dc99540cac6e8781acf74466"
  topic: "0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  from: 26589517
  to: 26590000
  count: 0
  says: the registry emitted no Registered event (topic 0xa47563c4…60dda3) in blocks 26,589,517 to 26,590,000
  for: [what, evidence-3, notes]
- id: registered-topic
  bytecode: "0x627f647d2571c439dc99540cac6e8781acf74466"
  has: "a47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3"
  says: the code holds the topic of the event Registered(address,address,address)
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

An unverified registry carries register, execute, getPending, configs and cancel functions and an ecrecover call. It emitted no Registered event since its deployment; whether that means nobody registered is open.

## Evidence

- The [code](https://etherscan.io/address/0x627f647d2571c439dc99540cac6e8781acf74466#code) carries `register(address,address)`, `execute(address)`, `getPending(address)`, `configs(address)`, `cancel()` and an ecrecover call.
- `DELAY()` reads 86,400 seconds at block 26,590,000 ([the account](https://etherscan.io/address/0x627f647d2571c439dc99540cac6e8781acf74466)).
- No `Registered` event (topic 0xa47563c4…60dda3) from the registry in blocks 26,513,517 to 26,590,000, from its deployment ([the registry's events](https://etherscan.io/address/0x627f647d2571c439dc99540cac6e8781acf74466#events)).

## Reviewer notes

### Mechanism

The code carries the functions and the ecrecover call named in Evidence (selector and bytecode checks); what they do is read from the unverified bytecode, which no check here replays. The absence of a Registered event rests only on the logs checks below.

### Checks

- eth_getCode at block 26,590,000: 7,032 bytes; no EIP-7702 designator; not a proxy; Sourcify and Blockscout hold no verified source; value $0.
- The registry's code is empty at block 26,513,516 and present at 26,513,517. From there, 39 windows of at most 2,000 blocks to 26,590,000 (76,483 blocks) read no `Registered` event (topic 0xa47563c41dab010f91a8ef9dc7ac2bcdfa0ef2af697e575048e71e6eec60dda3); the code holds that topic. No check shows that register() emits it.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-12: #2128: no Registered event in 26,513,517 to 26,590,000 (39 windows, bounded by code checks at 26,513,516 and 26,513,517); no Registered event since deployment.
- 2026-12-12: #2128: reviewer reject (unproven) fixed: selector checks for getPending, configs, cancel; dropped the callsite count; added deployment-block checks; trimmed notes to what checks read.
- 2026-12-12: #2128: second reviewer reject (unproven) fixed: Mechanism and Checks cut to what checks read (no unchecked selector values, no register key guards, no 'plain' keys).
- 2026-12-12: #2128: third reviewer reject (unproven): claim restated to what the logs and topic checks read; a topic-less logs check is not a registry kind (build.py needs topic), so the topic windows are kept.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).

- 2026-12-12: #2128: fourth reviewer round: What happens and Mechanism now say only what the selector, bytecode, code and logs checks read; the behaviour of register, execute and cancel is an open question.

- 2026-12-12: #2128: fifth reviewer round rejected 'dormant' (no check shows register() emits the event): the entry stays in triage as a candidate with that one question; the wording no longer says dormant.

### Questions

- What do register, execute and cancel do (a rotation needing a signature from each of two registered keys, recovered with ecrecover, is a reading of the bytecode, not a check)? Does register() emit Registered? No registry check reads that, so the card does not say whether any account has registered.
