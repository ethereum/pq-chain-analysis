---
id: etherhilorandom-d9c0304a-fixed-gas-recovery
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
  address: '0xd9c0304ab2be9fbea827697fb2acf309a2afc5fe'
  name: EtherHiLoRandom
  code: verified
  code_url: https://etherscan.io/address/0xd9c0304ab2be9fbea827697fb2acf309a2afc5fe#code
  copies: 3
  family: f6982e5d3e11d169ba5b1f42f713978b
  upgradeable: 'no'
  admin: '0x978a1bc9925a58efb90f38bb3d19758f840b8b63'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Stop requesting random numbers from this contract; its code cannot be changed to give the check more gas.
evidence_level: source
checks:
- id: fixed-gas
  bytecode: '0xd9c0304ab2be9fbea827697fb2acf309a2afc5fe'
  has: 6001610bb8f1
  says: the deployed code calls precompile 0x01 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fixed-gas-src
  source: '0xd9c0304ab2be9fbea827697fb2acf309a2afc5fe'
  file: EtherHiLoRandom.sol
  line: 1088
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the recovery 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xd9c0304ab2be9fbea827697fb2acf309a2afc5fe'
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
  source: '0xd9c0304ab2be9fbea827697fb2acf309a2afc5fe'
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
  source: '0xd9c0304ab2be9fbea827697fb2acf309a2afc5fe'
  file: EtherHiLoRandom.sol
  lines:
  - 1177
  - 1178
  has: require(msg.sender == oraclize_cbAddress());
  says: only the oracle's callback address can deliver a result
  for:
  - what
- id: no-proxy
  storage: '0xd9c0304ab2be9fbea827697fb2acf309a2afc5fe'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0xd9c0304ab2be9fbea827697fb2acf309a2afc5fe'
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
reviews:
- who: r-d9c0304a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: EtherHiLoRandom: its Oraclize randomDS proof check gives the recovery precompile a constant 3,000
    gas in code with no proxy or upgrade, so under EIP-8151 every proof fails and every random-number request ends
    in an error. Kept CRITICAL PQ-14 (fixed gas, no update path, whatever it holds; holds no ETH; Oraclize''s known
    senders silent since January 2022). Candidate: which game calls generateRandomNumber (logs only). Refuter agreed
    (it noted Oraclize''s connector callback address reads zero at the block but can be set again). Filed as a candidate
    under the lead''s ruling (option A): it waits for a reader of another model family (#662), listed on #209.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safer_ecrecover call(3000) (EtherHiLoRandom.sol:1088) via verifySig; failed proof calls incomingRandomNumberError (1197-1198); no proxy or upgrade"
  claims: "562bc8feef68a6243dfdf836893129fdbd7cf7792fb5bec208a6c627bb6feada"
related: []
---

## What happens

It answers random number requests with the Oraclize result after checking the oracle's proof. Its signature check gives the recovery a fixed 3,000 gas, so under EIP-8151 every proof fails and each request ends in an error. The oracle's known callback sender has sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xd9c0304ab2be9fbea827697fb2acf309a2afc5fe#code) calls the recovery with a constant 3,000 gas.
- [__callback](https://etherscan.io/address/0xd9c0304ab2be9fbea827697fb2acf309a2afc5fe#code) reports an error to the requester whenever the proof check fails.

## Reviewer notes

### Mechanism

__callback (lines 1177-1204) accepts only the oracle's callback address, then runs oraclize_randomDS_proofVerify__returnCode (979-987). Its main check (1001-1041) verifies the session key signature and the Ledger attestation with verifySig (906-932), which calls safer_ecrecover (1068-1093): call(3000, 1, ...). Under EIP-8151 a recovery costs more than 3,000 gas, the call fails, the returned buffer holds the hash instead of an address, verifySig returns false, the return code is 2, and __callback calls incomingRandomNumberError on the requester instead of incomingRandomNumber. The contract is not a proxy and has no upgrade function, so the gas amount cannot change. The owner (an account without code, nonce 424) can only move this contract's ETH (it holds none), set the callback gas and price, or self-destruct it.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an update path: no proxy slot, no upgrade function; setRNGCallbackGasConfig sets only the oracle callback gas and price, not the recovery gas (lines 1213-1216).
- Ruled out: funds held here: the contract holds 0 ETH and no priced tokens at the block; the bets live in the requesting game, which only logs show.

### Questions

- Which game contract calls generateRandomNumber here, and what does it hold? Only this contract's logs or the callers' transactions show it.
- Rated CRITICAL by a Claude author, refuter and reader: it waits for confirmation by a reader of another model family (#662), so it stays a candidate.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
