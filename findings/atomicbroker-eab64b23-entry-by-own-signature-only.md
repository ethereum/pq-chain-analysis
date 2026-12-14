---
id: atomicbroker-eab64b23-entry-by-own-signature-only
format: 2
title: Switcheo swap makers whose accounts take real code can no longer create swaps
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker moves its account to real code; swaps it already created still execute or
  cancel.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeab64b2320a1fc1e65f4c7253385ec18e4b4313b'
  name: AtomicBroker
  project: switcheo
  code: verified
  code_url: https://etherscan.io/address/0xeab64b2320a1fc1e65f4c7253385ec18e4b4313b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Create any swap still needed before moving the maker's account to real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: recover
  source: '0xeab64b2320a1fc1e65f4c7253385ec18e4b4313b'
  file: AtomicBroker.sol
  line: 1810
  has: return ecrecover(prefixedHash, _v, _r, _s);
  says: the swap signature is recovered with ecrecover only
  for:
  - justification
  - what
- id: maker
  source: '0xeab64b2320a1fc1e65f4c7253385ec18e4b4313b'
  file: AtomicBroker.sol
  line: 1528
  has: _recoverAddress(msgHash, _v, _r, _s) == _maker
  says: createSwap requires the recovered address to equal the maker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: coordonly
  source: '0xeab64b2320a1fc1e65f4c7253385ec18e4b4313b'
  file: AtomicBroker.sol
  lines:
  - 1501
  - 1502
  has: onlyCoordinator
  says: createSwap can be called only by the Broker's coordinator
  for:
  - action
  - evidence-1
  - what
- id: lock
  source: '0xeab64b2320a1fc1e65f4c7253385ec18e4b4313b'
  file: AtomicBroker.sol
  lines:
  - 1541
  - 1549
  has: broker.spendFrom(
  says: createSwap moves the maker's Broker balance to this contract
  for:
  - what
- id: execute
  source: '0xeab64b2320a1fc1e65f4c7253385ec18e4b4313b'
  file: AtomicBroker.sol
  line: 1622
  has: sha256(abi.encodePacked(sha256(_preimage))) == _hashedSecret
  says: executeSwap pays out on the preimage, without a signature
  for:
  - justification
- id: cancel
  source: '0xeab64b2320a1fc1e65f4c7253385ec18e4b4313b'
  file: AtomicBroker.sol
  line: 1694
  has: _expiryTime <= now
  says: cancelSwap refunds after expiry, without a signature
  for:
  - justification
- id: broker
  call: '0xeab64b2320a1fc1e65f4c7253385ec18e4b4313b'
  fn: broker()(address)
  is: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  says: the Broker this contract settles through
  for:
  - notes
- id: coord
  call: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  fn: coordinator()(address)
  is: '0x1f8cdd31345faa00bbdf946fa257b7feb706b535'
  says: the coordinator allowed to call createSwap
  for:
  - what
- id: coordcode
  code: '0x1f8cdd31345faa00bbdf946fa257b7feb706b535'
  is: empty
  says: the coordinator account has no code
  for:
  - what
- id: coordnonce
  nonce: '0x1f8cdd31345faa00bbdf946fa257b7feb706b535'
  is: 127924
  says: the coordinator has sent 127,924 transactions
  for:
  - notes
- id: state
  call: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  fn: state()(uint8)
  is: 1
  says: the Broker is in its Inactive state
  for:
  - notes
- id: spender
  call: '0xba3ed686cc32ffa8664628b1e96d8022e40543de'
  fn: whitelistedSpenders(address)(bool)
  args:
  - '0xeab64b2320a1fc1e65f4c7253385ec18e4b4313b'
  is: true
  says: this contract is still a whitelisted spender of the Broker
  for:
  - notes
- id: lastswap
  tx: '0xba8915281d86c2a6767b1e8a4bdc8048675ea47496c1f27944870f1d18336791'
  to: '0xeab64b2320a1fc1e65f4c7253385ec18e4b4313b'
  ok: true
  says: a createSwap transaction from the coordinator at block 8,711,385
  for:
  - evidence-2
  - what
- id: lastlogs
  logs: '0xeab64b2320a1fc1e65f4c7253385ec18e4b4313b'
  topic: '0x8fdd4312601e56c11831f8c000540bf66966b7c19933ec42f44d81e56cd3df36'
  from: 8709386
  to: 8711385
  count: 8
  says: eight swaps were created in blocks 8,709,386 to 8,711,385
  for:
  - evidence-2
  - what
- id: nonerecent
  logs: '0xeab64b2320a1fc1e65f4c7253385ec18e4b4313b'
  topic: '0x8fdd4312601e56c11831f8c000540bf66966b7c19933ec42f44d81e56cd3df36'
  from: 26437000
  to: 26438999
  count: 0
  says: no swap was created in the 2,000 blocks before the pinned block
  for:
  - what
- id: team
  source: '0xeab64b2320a1fc1e65f4c7253385ec18e4b4313b'
  file: AtomicBroker.sol
  line: 1397
  has: // The Switcheo Broker contract
  says: the verified source names Switcheo as the team behind the Broker it uses
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eab64b23, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Moved to entry-by-own-signature-only (PQ-21), INFORMATIONAL: AtomicBroker createSwap needs the
    maker''s ECDSA signature, submitted by the coordinator in the same call; no direct way. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "9855951b0c36fe77bf49e4088d4650aa7c0a2c364290254b497c4bed5176874e"
related: []
---

## What happens

The coordinator locks a maker's exchange balance into a swap only with the maker's ECDSA signature. A maker whose account takes real code can no longer create swaps; an EIP-7702 delegation still works. Dormant: the last swap shown dates from October 2019, but the coordinator can still create swaps.

## Evidence

- [createSwap](https://etherscan.io/address/0xeab64b2320a1fc1e65f4c7253385ec18e4b4313b#code) is callable only by the coordinator and requires the recovered signer to equal the maker.
- [A swap created by the coordinator](https://etherscan.io/tx/0xba8915281d86c2a6767b1e8a4bdc8048675ea47496c1f27944870f1d18336791) on 10 October 2019, the last in the window read.

## Reviewer notes

### Mechanism

createSwap (lines 1488-1577) is guarded by onlyCoordinator (lines 1451-1457), which compares the caller with coordinator() of the Switcheo Broker 0xba3ed686cc32ffa8664628b1e96d8022e40543de. It hashes the swap terms, recovers an EIP-191 signed hash with ecrecover (lines 1803-1811) and requires the result to equal _maker (lines 1527-1530), then moves the maker's Broker balance to this contract with spendFrom (lines 1542-1549). executeSwap (1592-1658) pays the taker to anyone who gives the preimage, and cancelSwap (1680-1772) refunds the maker to anyone after expiry; neither recovers a signature. No other function creates a swap, and the maker cannot call createSwap itself. At the block the Broker's state() is 1 (Inactive), which createSwap and spendFrom do not check, and this contract is still a whitelisted spender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 or code-size path for makers with real code: _recoverAddress uses ecrecover only (lines 1803-1811).
- Ruled out: A direct call by the maker: createSwap is onlyCoordinator (line 1502).
- Ruled out: A signature rechecked later: the maker's signature is checked in the same call that locks its funds (lines 1527-1549); executeSwap and cancelSwap check no signature, so swaps already created are not affected.
- Ruled out: A fixed gas amount: ecrecover is called through Solidity with all gas (line 1810).
- Ruled out: A closed path: the coordinator 0x1f8cdd31345faa00bbdf946fa257b7feb706b535 has no code and a nonce of 127,924, and createSwap does not check the Broker's Inactive state.
- Ruled out: The Broker 0xba3ed686cc32ffa8664628b1e96d8022e40543de also recovers maker and withdrawer signatures; that is its own contract and row, not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
