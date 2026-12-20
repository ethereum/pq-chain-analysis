---
id: contract-7b0f74a5-fixed-gas-recovery
format: 2
title: A 1,168-copy wallet's two-signature payout fails for good under EIP-8151
status: candidate
severity: CRITICAL
justification: The STATICCALL to the precompile gets a fixed 3,072 gas; no proxy or upgrade path exists.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7b0f74a533e3c6b582c69b6a75ffc16d603dd638'
  code: decompiled
  code_url: code/0x08b417379dea69621e151474a028a33ed19219a26491e1387695cf7e130d59e1.sol
  copies: 1168
  family: cb74eed3c5a8d79fc97559dd179a9eb0
  upgradeable: 'no'
  name: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: null
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x7b0f74a533e3c6b582c69b6a75ffc16d603dd638'
  has: 6001610c00fa
  says: the precompile is called with a fixed 3,072 gas
  for:
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x7b0f74a533e3c6b582c69b6a75ffc16d603dd638'
  has: 63f063042d811461005c57639d55b53f811461006657637065cb4881146100705763173825d9811461007a57637fb372b0811461008457632f54bf6e811461008e5763c19d93fb8114610098
  says: the dispatcher lists the two payouts, three owner setters and two getters
  for:
  - what
- id: owner-check
  bytecode: '0x7b0f74a533e3c6b582c69b6a75ffc16d603dd638'
  has: '805415811517'
  says: the first recovered signer's storage flag must be non-zero
  for:
  - evidence-2
  - what
- id: priv-check
  bytecode: '0x7b0f74a533e3c6b582c69b6a75ffc16d603dd638'
  has: '90506003815414158115'
  says: the second recovered signer's storage flag must equal 3
  for:
  - evidence-2
  - what
- id: execute
  bytecode: '0x7b0f74a533e3c6b582c69b6a75ffc16d603dd638'
  has: 6024356044356000808a61010684865af1
  says: after both recoveries, the call's destination and calldata come from the signed message, forwarding all
    remaining gas
  for:
  - evidence-2
  - what
- id: addowner
  bytecode: '0x7b0f74a533e3c6b582c69b6a75ffc16d603dd638'
  has: '600435600081541415303314151715'
  says: adding an owner requires the slot to be empty and the caller to be this contract
  for:
  - what
- id: rmowner
  bytecode: '0x7b0f74a533e3c6b582c69b6a75ffc16d603dd638'
  has: '600435600181541415303314151715'
  says: removing an owner requires the flag to be 1 and the caller to be this contract
  for:
  - what
- id: selfcall
  bytecode: '0x7b0f74a533e3c6b582c69b6a75ffc16d603dd638'
  has: 6024356044356000808a
  says: the call's destination is CALLDATALOAD(0x24), not a hardcoded address, so it can be set to this contract
    itself
  for:
  - what
- id: no-proxy
  storage: '0x7b0f74a533e3c6b582c69b6a75ffc16d603dd638'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews: []
related:
- contract-5ee190e8-fixed-gas-recovery
---

## What happens

A copy of a 1,168-wallet family: an owner and a privileged co-signer must each sign a payout. Both go through a STATICCALL given a fixed 3,072 gas, so every recovery fails and no payout runs. The owner setters run only through that same gated call, so a key cannot be rotated either.

## Evidence

- [Runtime bytecode](https://etherscan.io/address/0x7b0f74a533e3c6b582c69b6a75ffc16d603dd638#code) gives the ecrecover precompile a fixed 3,072 gas at a STATICCALL.
- [0x9d55b53f](https://etherscan.io/address/0x7b0f74a533e3c6b582c69b6a75ffc16d603dd638#code) checks one recovered address against any owner flag and a second against flag 3, then calls the signed destination.

## Reviewer notes

### Mechanism

The same code family as 0x5ee190e83ed4f83182da958c10582d60849486af (the same code), whose reviewed card (contract-5ee190e8-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Given to the script for this address and asked through the card's checks that name them: its two keys, the address arguments of its creating transaction 0x927c144f88bc3908fa499175ca23570811b27a29e2683f163dc31d9127544db7.
- Left out here: whose, because its balance, 0 ETH, is not the card's, on which whose money it is was judged.
- Left out here: action, because it names what the card's address holds, which this copy holds differently.
- Left out with those parts: check o1.
- Left out with those parts: check o2.
- Left out with those parts: check c1.
- Left out with those parts: check c2.
- Left out with those parts: check bal.

### History

- 2026-12-09: Written by script from the reviewed card of the same code (contract-5ee190e8-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
