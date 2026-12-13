---
id: contract-1e7fb727-fixed-gas-recovery
format: 2
title: A Provable random-number example's fixed 3,000-gas proof check stops it for good
status: confirmed
severity: CRITICAL
justification: The gas given to the proof check is a literal; the contract is no proxy and has no owner or setter.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e7fb727a5314c320b538276f23fbd7b0878ab1d'
  code: decompiled
  code_url: code/0x3f3e44b8b8b674efd69424f080211e79b59981e1b89b9822b50897ca824ab65b.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 26
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Take random numbers from a new deployment whose proof check forwards all gas to the recovery.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x1e7fb727a5314c320b538276f23fbd7b0878ab1d'
  has: 60208160808360006001610bb8f1
  says: a CALL to address 0x01 with a constant 3,000 (0x0bb8) gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-other
  bytecode: '0x1e7fb727a5314c320b538276f23fbd7b0878ab1d'
  has: 60015afa
  absent: true
  says: no all-gas STATICCALL to 0x01 elsewhere
  for:
  - justification
  - what
- id: cb3
  selector: '0x1e7fb727a5314c320b538276f23fbd7b0878ab1d'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Provable callbacks with a proof
  for:
  - what
- id: conn
  storage: '0x1e7fb727a5314c320b538276f23fbd7b0878ab1d'
  slot: '0x0'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector
  for:
  - what
- id: oar
  storage: '0x1e7fb727a5314c320b538276f23fbd7b0878ab1d'
  slot: '0x1'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: the stored Provable resolver
  for:
  - what
- id: no-proxy
  storage: '0x1e7fb727a5314c320b538276f23fbd7b0878ab1d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1e7fb727a5314c320b538276f23fbd7b0878ab1d'
  is: '14209518848883650'
  says: ETH held at the block
  for:
  - notes
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - evidence-2
  - what
- id: upd
  selector: '0x1e7fb727a5314c320b538276f23fbd7b0878ab1d'
  fn: update()
  says: update() is the public entry that requests a random number
  for:
  - what
- id: upd-plain
  call: '0x1e7fb727a5314c320b538276f23fbd7b0878ab1d'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  says: any address can call update(), which pays the query fee from the contract's balance
  data: '0xa2e62045'
  for:
  - notes
  - whose
- id: cbtx
  tx: '0xb3ef51a907da78fef600f8184f4bbc1566bdbec559ffabf42665d9ffe8fc17a0'
  to: '0x1e7fb727a5314c320b538276f23fbd7b0878ab1d'
  ok: true
  says: a 2019 proof callback to this contract, sent by Provable's second known sender 0x0000...324b
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-1e7fb727, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Settled again: a refuter re-ran review.refute on this already filed row (agree, unchanged), which
    set it back to refuted. Same outcome: re-rated MEDIUM to CRITICAL, PQ-14 (candidate).'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0x2e2c: the only call to 0x01 is CALL(3000); no owner, proxy or DELEGATECALL; node checks hold"
  claims: "f146b61abcb6c0a3b2d55d33a40ee47d8f997e1eaa05a6f511029c9b5cccf23a"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=operator holds: any address can call update(), which pays the query fee from the contract's balance, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "1e69064c7f539165b27a75aa415c3e0aae3732d40e69b1380d10fe6772a74b10"
related: []
---

## What happens

This unverified code requests Provable randomness via update() and checks each proof with a fixed 3,000-gas ecrecover; under EIP-8151 every proof fails and no number is delivered. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [Runtime code](https://etherscan.io/address/0x1e7fb727a5314c320b538276f23fbd7b0878ab1d#code) calls precompile 0x01 with a constant 3,000 gas.
- [A 2019 proof callback](https://etherscan.io/tx/0xb3ef51a907da78fef600f8184f4bbc1566bdbec559ffabf42665d9ffe8fc17a0) came from Provable's second known sender.

## Reviewer notes

### Mechanism

Unverified; three functions: update() (0xa2e62045, payable, open to anyone) and the two Provable __callback variants. update() reads the connector from the resolver (slot 1 holds the resolver, slot 0 the connector) and sends a randomDS query, paying the fee from the contract's balance. The proof callback (0x38bbfa50) requires msg.sender == cbAddress(), then verifies the Ledger proof; every recovery in it goes through one CALL(0x0bb8, 0x01, ...), a constant 3,000 gas (no all-gas STATICCALL to 0x01 in the code). Under EIP-8151 a recovery costs up to 6,100 gas, so the call fails and the proof is rejected. A failed proof returns without emitting generatedRandomNumber (the callback uses the return-code check; an eth_call of the 2019 callback with an overridden connector returned 0x, the stale commitment failing the proof). No proxy slot, no owner, no setter for the gas or for skipping the proof: the feature is dead for good once EIP-8151 is live. The 2019 callbacks came from 0x000042425e06...324b, one of the two known senders; the path is dormant today, not closed, since the connector admin can register a sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: no EIP-1967 slot, no owner, and the code has only update() and the two callbacks.
- Ruled out: a direct path past the recovery: the callback's only CALLER comparison is against the connector's cbAddress(), and the recovery follows it.
- Ruled out: locked funds of other parties: the 0.0142 ETH pays Provable query fees through update(), which any address can call; no bet, stake or user deposit is held.
- Ruled out: the filed format-1 fixed-signer card on this address (1e7fb727-fixed-signer): its Ledger key is checked only inside this fixed-gas recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
- 2026-12-12: value.whose set to operator and backed by the call showing the balance pays anyone's query fee, with no user deposit (task #2225).
