---
id: salesorderupgradeable-1a0a7b0c-rotate-signer-before-migrating
format: 2
title: Sale payments stop if the order signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the order signer's account moves to real code; managers can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a0a7b0c632d383a7552aa145b90c708c68d532f'
  name: SalesOrderUpgradeable
  code: verified
  code_url: https://etherscan.io/address/0x25d0c3014454417123797eb7d91df60472261d2e#code
  proxy_of: '0x25d0c3014454417123797eb7d91df60472261d2e'
  copies: 2
  family: fa99e6b33a133d2b41b78c34ef26d2db
  upgradeable: 'yes'
  admin: '0xfe8ebe41ed5318ba7d5649d3ff6665ac87c5787c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Replace the order signer with queueOrderSigner and executeOrderSigner before its account moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x25d0c3014454417123797eb7d91df60472261d2e'
  has: 839182805260015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: cmp
  bytecode: '0x25d0c3014454417123797eb7d91df60472261d2e'
  has: '828060015416911690810361129157'
  says: the recovered address is compared with storage slot 1 and a mismatch jumps to a revert
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x25d0c3014454417123797eb7d91df60472261d2e'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - justification
  - what
- id: signer
  storage: '0x1a0a7b0c632d383a7552aa145b90c708c68d532f'
  slot: 1
  is: '0x69e8b308bd7f1c56101256f4386f8abc8429ca25'
  says: slot 1 holds the order signer
  for:
  - evidence-2
  - what
- id: signer-call
  call: '0x1a0a7b0c632d383a7552aa145b90c708c68d532f'
  fn: orderSigner()(address)
  is: '0x69e8b308bd7f1c56101256f4386f8abc8429ca25'
  says: orderSigner() returns the same key
  for:
  - notes
- id: signer-code
  code: '0x69e8b308bd7f1c56101256f4386f8abc8429ca25'
  is: empty
  says: the order signer has no code at the block
  for:
  - evidence-2
- id: treasury
  call: '0x1a0a7b0c632d383a7552aa145b90c708c68d532f'
  fn: treasury()(address)
  is: '0x7623f513f5017e9fc89db8029fa5c979843243c0'
  says: the treasury that receives payments
  for:
  - evidence-1
  - what
- id: pay-tx
  tx: '0xab417b672b49d2d336c8b21ea3a3d6167b8ce5f7e970f85ef339da944781fe0e'
  to: '0x1a0a7b0c632d383a7552aa145b90c708c68d532f'
  ok: true
  says: a signed order payment succeeded
  for:
  - evidence-1
  - what
- id: pay-log
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000004d1fbe776ed136a2babbc7d2ea5bc3dfcad0a069'
  - '0x0000000000000000000000007623f513f5017e9fc89db8029fa5c979843243c0'
  from: 26250836
  to: 26250836
  min: 1
  has: d580fb80
  says: in that block the buyer's USDT went to the treasury
  for:
  - evidence-1
  - what
- id: queue
  selector: '0x25d0c3014454417123797eb7d91df60472261d2e'
  fn: queueOrderSigner(address)
  says: the code has queueOrderSigner
  for:
  - action
  - justification
  - what
- id: execute
  selector: '0x25d0c3014454417123797eb7d91df60472261d2e'
  fn: executeOrderSigner()
  says: the code has executeOrderSigner
  for:
  - action
  - justification
  - what
- id: role-check
  bytecode: '0x25d0c3014454417123797eb7d91df60472261d2e'
  has: 5b3360009081527f06484cc59dc38e4f67c31122333a17ca81b3ca18cdf02bfc298072fa52b0316a60205260409020547f241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08
  says: the routine both signer functions call checks that the caller holds MANAGER_ROLE
  for:
  - action
  - justification
  - what
- id: manager
  call: '0x1a0a7b0c632d383a7552aa145b90c708c68d532f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0xbfef3159bddefc46b5e838212ebf4b5603fbf4b9'
  is: true
  says: the account that rotated the signer holds MANAGER_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
- id: timelock
  call: '0x1a0a7b0c632d383a7552aa145b90c708c68d532f'
  fn: CONFIG_TIMELOCK()(uint256)
  is: 86400
  says: a queued change waits 86,400 seconds, one day
  for:
  - action
  - what
- id: execute-tx
  tx: '0xc6f02705054120127c4a442789f5793b1b4c08f6ff8f983e4ccfaa449b5be1fa'
  to: '0x1a0a7b0c632d383a7552aa145b90c708c68d532f'
  ok: true
  says: executeOrderSigner succeeded
  for:
  - evidence-2
- id: rotated-log
  logs: '0x1a0a7b0c632d383a7552aa145b90c708c68d532f'
  topic: '0xa46b39a2d0c056243076dd8598411345885495e215367485cc3ebcb37f05d966'
  from: 26391042
  to: 26391042
  count: 1
  has: 69e8b308bd7f1c56101256f4386f8abc8429ca25
  says: the signer changed from 0x43da9425 to 0x69e8b308 in that block
  for:
  - evidence-2
- id: not-paused
  call: '0x1a0a7b0c632d383a7552aa145b90c708c68d532f'
  fn: paused()(bool)
  is: false
  says: payments are not paused at the block
  for:
  - notes
- id: name-src
  source: '0x25d0c3014454417123797eb7d91df60472261d2e'
  file: project/contracts/SalesOrderUpgradeable.sol
  line: 22
  has: contract SalesOrderUpgradeable is
  says: the implementation's verified source names the contract SalesOrderUpgradeable
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1a0a7b0c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-78, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sale-order payment proxy over SalesOrderUpgradeable (implementation 0x25d0c301, verified on Sourcify
    after the dossier was built): payments recover the order signature with all gas, reject zero and require the
    order signer in slot 1 (no ERC-1271 path, no unsigned payment); a manager replaces it with queueOrderSigner
    and executeOrderSigner after 86,400 seconds; rotated at block 26,391,042. PQ-17 migration notice, INFORMATIONAL
    (was LOW). Refuter agreed. Reader correction: contract.name set to SalesOrderUpgradeable with a source check
    (name-src), since verify_card found the implementation verified.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; one stored order signer a manager replaces after a delay, a PQ-17 INFORMATIONAL notice; name from verified source"
  claims: "f0998e304c6a67d54f05d5c252fa9b60e7d82d83d0de98f7cf35061501618a6b"
related: []
---

## What happens

Buyers pay for sale orders to the treasury with an order signature that the contract checks with ECDSA against one stored order signer. If that signer's account takes real code, payments stop until a manager replaces the key after a one-day delay; an EIP-7702 delegation keeps working.

## Evidence

- [A payment](https://etherscan.io/tx/0xab417b672b49d2d336c8b21ea3a3d6167b8ce5f7e970f85ef339da944781fe0e) sends the buyer's USDT to the treasury once the order signature matches the stored signer.
- A manager replaced the order signer [here](https://etherscan.io/tx/0xc6f02705054120127c4a442789f5793b1b4c08f6ff8f983e4ccfaa449b5be1fa); the new key is an account without code.

## Reviewer notes

### Mechanism

The proxy runs unverified code at 0x25d0c301. Selector 0xa7a7db30 (orderId, buyer, token, amount, issuedAt, expiresAt, signature) builds an EIP-712 digest (domain BOT-SalesOrder 1.0.0), recovers it with ECDSA.tryRecover (precompile 0x01 called with all gas, offset 0x2d22), then compares the result with storage slot 1, orderSigner (offset 0x10ba), and reverts on mismatch. It then marks the order paid and pulls the token from the buyer to the treasury (slot 0) with transferFrom, checking the treasury balance before and after. queueOrderSigner and executeOrderSigner both pass the MANAGER_ROLE check at offset 0x2417; executeOrderSigner installs the queued key after CONFIG_TIMELOCK (86,400 s). The code has no ERC-1271 call, so under EIP-8151 a signer with real code stops matching.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the implementation.
- Ruled out: a fixed gas amount: the recovery staticcall forwards GAS (bytes 60015afa).
- Ruled out: a tight sender gas limit: the latest payment used 109,507 gas of a 181,953 limit; no replay is listed for this code.
- Ruled out: a paused or retired path: paused() is false and an order was paid at block 26,250,836; the order signer was rotated at block 26,391,042 from 0x43da9425 to 0x69e8b308.
- Ruled out: the family's second address is not in the dossier; it is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
