---
id: contract-92fd9f59-fixed-gas-recovery
format: 2
title: 'Lucky-number game''s random draw stops at EIP-8151: fixed 3,000 gas'
status: candidate
severity: CRITICAL
justification: 'The 3,000 gas is a constant in code that cannot change: the address is no proxy and has no upgrade
  function.'
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92fd9f597e43c1166b04bc39f9b4d139cc04802a'
  code: bytecode
  code_url: https://etherscan.io/address/0x92fd9f597e43c1166b04bc39f9b4d139cc04802a#code
  copies: 3
  family: f9496ef5df66913657977bd2ea94d43f
  upgradeable: 'no'
  admin: '0xad36fb15005e8cae2542630f7160f181c0740afb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Retire this game before EIP-8151 activates; the fixed gas in its signature check cannot be changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x92fd9f597e43c1166b04bc39f9b4d139cc04802a'
  has: 60208160808360006001610bb8f1
  says: the code calls address 0x01 with a constant 0x0bb8 (3,000) gas, the shape of Oraclize's safer_ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: callback
  selector: '0x92fd9f597e43c1166b04bc39f9b4d139cc04802a'
  fn: __callback(bytes32,string,bytes)
  says: the code has Provable's callback with a proof
  for:
  - evidence-2
  - what
- id: lucky
  call: '0x92fd9f597e43c1166b04bc39f9b4d139cc04802a'
  fn: luckyNumber()(uint256)
  is: '888'
  says: the game's lucky number is 888
  for:
  - what
- id: oar
  bytecode: '0x92fd9f597e43c1166b04bc39f9b4d139cc04802a'
  has: 731d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed
  says: the code holds Provable's mainnet resolver 0x1d3b...06ed
  for:
  - what
- id: no-proxy
  storage: '0x92fd9f597e43c1166b04bc39f9b4d139cc04802a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - action
  - evidence-2
  - justification
- id: no-upgrade
  selector: '0x92fd9f597e43c1166b04bc39f9b4d139cc04802a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x92fd9f597e43c1166b04bc39f9b4d139cc04802a'
  is: '0'
  says: the address holds no ETH
  for:
  - what
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: Provable's first sender had sent 584,553 transactions by block 12,000,000
  for:
  - what
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: and none since
  for:
  - what
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: the second sender was at 63,418 at block 13,000,000
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: it was at 63,426 at block 14,000,000 (January 2022)
  for:
  - what
- id: n2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: and has sent nothing since
  for:
  - what
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: the first known sender is not a registered callback address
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-92fd9f59, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified lucky-number investment game: checks Provable''s random proof with call(3000, 1, ...),
    no proxy slot or upgrade function, so no draw completes under EIP-8151. PQ-14 CRITICAL, re-rated from MEDIUM.
    Holds 0 ETH, 2 investors, no calls in 90 days; oracle silent since early 2022. whose left empty. Refuter agreed
    (minor: the game draws 0-999 and pays on the set lucky number; the card''s wording does not contradict this).
    Candidate on bytecode evidence.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: fixed-gas, no-proxy and no-upgrade checks settle the claim: bytecode holds the literal 3,000-gas CALL to 0x01 (Oraclize safer_ecrecover) with no update path; all other checks ok"
  claims: "5aa8239781d9af2f028d6f9b5c43765cf40a65441bb47b1ad203c6c2dd48262d"
related: []
---

## What happens

This investment game draws a lucky number from Provable's random proof, giving each signature check of the proof a fixed 3,000 gas; under EIP-8151 every check fails, so no draw completes. It holds no ETH, and Provable's two known callback senders, silent since early 2022, are not registered today.

## Evidence

- The [deployed code](https://etherscan.io/address/0x92fd9f597e43c1166b04bc39f9b4d139cc04802a#code) calls the signature precompile at address 0x01 with a constant 3,000 gas.
- The [code](https://etherscan.io/address/0x92fd9f597e43c1166b04bc39f9b4d139cc04802a#code) has Provable's proof callback and no proxy slot or upgrade function.

## Reviewer notes

### Mechanism

Unverified code; read from bytecode and a decompiler. __callback(bytes32,string,bytes) (0x38bbfa50) resolves Provable's connector through resolver 0x1d3b...06ed, requires msg.sender to be the connector's cbAddress, checks the proof prefix (L, P, 1) and verifies the Ledger random proof. The proof's signatures are recovered by the Oraclize library's safer_ecrecover: at 0x4eb3-0x4ec0 the code runs PUSH1 0x20 DUP2 PUSH1 0x80 DUP4 PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL, i.e. call(3000, 1, 0, size, 128, size, 32). Only after the proof passes does the callback hash the result, emit GenerateRandomNumber and compare the number with luckyNumber (888 at the block) to pay a prize from the balance. Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails and the proof is rejected; no draw completes. There is no update path: the EIP-1967 slot is empty and the code has no upgradeTo.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an update path for the gas: 0x0bb8 is a literal operand of the CALL to address 0x01; the EIP-1967 slot is empty and the code has no upgradeTo(address).
- Ruled out: funds locked: the address holds 0 ETH at the block; the decompiler shows an owner-only transfer(uint256) that sends the balance to the owner without a signature.
- Ruled out: a path past the proof: in the decompiled callback the random number and the prize come only after the proof checks; this rests on the decompiler and the bytecode, as the source is not verified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
