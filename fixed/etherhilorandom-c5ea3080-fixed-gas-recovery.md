---
id: etherhilorandom-c5ea3080-fixed-gas-recovery
format: 2
title: EtherHiLo random number source rejects every oracle proof once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: The signature check gets a fixed 3,000 gas in code that cannot change, so every random number proof
  fails for good.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5ea3080090feb02003f0fa6343f78d6fa980923'
  name: EtherHiLoRandom
  code: verified
  code_url: https://etherscan.io/address/0xc5ea3080090feb02003f0fa6343f78d6fa980923#code
  copies: 3
  family: f6982e5d3e11d169ba5b1f42f713978b
  upgradeable: 'no'
  admin: '0x978a1bc9925a58efb90f38bb3d19758f840b8b63'
value:
  usd: 0
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Stop requesting random numbers from this contract; its code cannot be changed to give the check more gas.
evidence_level: source
checks:
- id: fixed-gas
  bytecode: '0xc5ea3080090feb02003f0fa6343f78d6fa980923'
  has: 6001610bb8f1
  says: the deployed code calls precompile 0x01 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fixed-gas-src
  source: '0xc5ea3080090feb02003f0fa6343f78d6fa980923'
  file: EtherHiLoRandom.sol
  line: 1088
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the recovery 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xc5ea3080090feb02003f0fa6343f78d6fa980923'
  file: EtherHiLoRandom.sol
  lines:
  - 926
  - 930
  has: (sigok, signer) = safer_ecrecover(tosignh, 27, sigr, sigs);
  says: the proof's signatures are checked through safer_ecrecover against the expected public key
  for:
  - evidence-2
  - what
- id: error-path
  source: '0xc5ea3080090feb02003f0fa6343f78d6fa980923'
  file: EtherHiLoRandom.sol
  lines:
  - 1197
  - 1198
  has: requester.incomingRandomNumberError(player);
  says: a failed proof check sends the requester an error instead of a number
  for:
  - evidence-2
  - what
- id: callback
  source: '0xc5ea3080090feb02003f0fa6343f78d6fa980923'
  file: EtherHiLoRandom.sol
  lines:
  - 1177
  - 1178
  has: require(msg.sender == oraclize_cbAddress());
  says: only the oracle's callback address can deliver a result
  for:
  - what
- id: no-proxy
  storage: '0xc5ea3080090feb02003f0fa6343f78d6fa980923'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0xc5ea3080090feb02003f0fa6343f78d6fa980923'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: oar-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the oracle's callback sender had sent 63,418 transactions by August 2021
  for:
  - what
- id: oar-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: it had sent 63,426 by January 2022
  for:
  - what
- id: oar-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: it has sent nothing since then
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
reviews: []
related:
- etherhilorandom-d9c0304a-fixed-gas-recovery
---

## What happens

It answers random number requests with the Oraclize result after checking the oracle's proof. Its signature check gives the recovery a fixed 3,000 gas, so under EIP-8151 every proof fails and each request ends in an error. The oracle's known callback sender has sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xc5ea3080090feb02003f0fa6343f78d6fa980923#code) calls the recovery with a constant 3,000 gas.
- [__callback](https://etherscan.io/address/0xc5ea3080090feb02003f0fa6343f78d6fa980923#code) reports an error to the requester whenever the proof check fails.

## Reviewer notes

### Mechanism

The same code family as 0xd9c0304ab2be9fbea827697fb2acf309a2afc5fe (the same code), whose reviewed card (etherhilorandom-d9c0304a-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-10: Written by script from the reviewed card of the same code (etherhilorandom-d9c0304a-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
