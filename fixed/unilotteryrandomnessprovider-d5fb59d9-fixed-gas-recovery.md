---
id: unilotteryrandomnessprovider-d5fb59d9-fixed-gas-recovery
format: 2
title: UniLottery's randomness provider rejects every random seed once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: Every random-seed callback fails once the change is active, and the code has no way to be changed.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd5fb59d9402c382746abf223511fba1aefd3a268'
  name: UniLotteryRandomnessProvider
  code: verified
  code_url: https://etherscan.io/address/0xd5fb59d9402c382746abf223511fba1aefd3a268#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Stop using this provider for lottery seeds before EIP-8151 activates; its code cannot be changed.
evidence_level: source
checks:
- id: fixed-gas
  source: '0xd5fb59d9402c382746abf223511fba1aefd3a268'
  file: provableAPI_0.6.sol
  line: 1270
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the recovery precompile is called with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: fixed-gas-bytes
  bytecode: '0xd5fb59d9402c382746abf223511fba1aefd3a268'
  has: 6001610bb8f1
  says: the deployed code calls address 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
- id: verify-call
  source: '0xd5fb59d9402c382746abf223511fba1aefd3a268'
  file: provableAPI_0.6.sol
  line: 1222
  has: if (!verifySig(sha256(tosign1), sig1, sessionPubkey)) {
  says: the seed proof is accepted only if the session key's signature verifies
  for:
  - what
- id: sig-compare
  source: '0xd5fb59d9402c382746abf223511fba1aefd3a268'
  file: provableAPI_0.6.sol
  lines:
  - 1135
  - 1140
  has: (sigok, signer) = safer_ecrecover(_tosignh, 27, sigr, sigs);
  says: verifySig compares the recovered address with the session key and ignores whether the call succeeded
  for:
  - what
- id: return-2
  source: '0xd5fb59d9402c382746abf223511fba1aefd3a268'
  file: provableAPI_0.6.sol
  lines:
  - 1176
  - 1178
  has: return 2;
  says: a failed proof gives return code 2
  for:
  - what
- id: proof-required
  source: '0xd5fb59d9402c382746abf223511fba1aefd3a268'
  file: RandomProvider.sol
  lines:
  - 387
  - 388
  has: require( provable_randomDS_proofVerify__returnCode(
  says: the seed callback reverts unless the proof check returns 0
  for:
  - evidence-1
  - what
- id: seed-to-lottery
  source: '0xd5fb59d9402c382746abf223511fba1aefd3a268'
  file: RandomProvider.sol
  lines:
  - 395
  - 397
  has: .finish_randomnessProviderCallback(
  says: a verified seed is passed to the requesting lottery
  for:
  - what
- id: no-proxy
  storage: '0xd5fb59d9402c382746abf223511fba1aefd3a268'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-upgrade
  selector: '0xd5fb59d9402c382746abf223511fba1aefd3a268'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: pool-uses
  call: '0x599a3f10a5b70b164f535bd98191cf19d357539c'
  fn: randomnessProvider()(address)
  is: '0xd5fb59d9402c382746abf223511fba1aefd3a268'
  says: the UniLottery pool names this contract as its randomness provider
  for:
  - action
- id: cb1-old
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known callback sender's count at block 12,000,000
  for:
  - what
- id: cb1-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: cb2-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second known callback sender's count in August 2021
  for:
  - what
- id: cb2-2022
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count in January 2022
  for:
  - what
- id: cb2-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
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
- who: r-d5fb59d9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: UniLotteryRandomnessProvider (verified): gives the recovery precompile a fixed 3,000 gas, so
    under EIP-8151 every random-seed callback reverts; not upgradeable, and the pool stores this provider''s address
    as a fixed value. PQ-14 CRITICAL, re-rated from MEDIUM. Holds 0 ETH, no calls in 90 days; dormant because the
    connector no longer recognizes the known senders, though its admin could add one. whose empty. Refuter agreed;
    no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: seed callback requires proof check that calls ecrecover with literal 3000 gas (line 1270; bytes 6001610bb8f1), failing under EIP-8151; no proxy or upgrade path (slot empty, selector absent)"
  claims: "97a1fa109a9683414059f76732f5a801a0e5851555c39f209a6ac75ea918af89"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: candidate: every stated claim holds; value.whose could not be established from the code and the chain, so it is empty and the open question records what is missing."
  claims: "d90d4a59bd775e44527566c7ecd3b59249eb2e938fc69960282ef62c40882bce"
related: []
---

## What happens

It passes Provable oracle random seeds to UniLottery lotteries and checks each seed's signature with a fixed 3,000 gas. Under EIP-8151 that check always fails, so every seed callback reverts; scheduled pool callbacks need no signature. The oracle's known senders have sent nothing since January 2022.

## Evidence

- The [verified source](https://etherscan.io/address/0xd5fb59d9402c382746abf223511fba1aefd3a268#code) calls the signature check with a constant 3,000 gas, and the seed callback requires that check to pass.

## Reviewer notes

### Mechanism

__callback (RandomProvider.sol 365-416) requires msg.sender == provable_cbAddress(); for a LOTTERY_RANDOM_SEED request it requires provable_randomDS_proofVerify__returnCode(...) == 0 (line 387). That calls provable_randomDS_proofVerify__main, which in step 5 calls verifySig (provableAPI line 1222). verifySig calls safer_ecrecover with v=27 and v=28; safer_ecrecover calls precompile 0x01 with a literal 3,000 gas (line 1270; runtime bytes 6001610bb8f1). Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails, the address read back is the low 20 bytes of the hash left in memory, the comparison with the session key's address fails (lines 1136, 1140), main returns false, returnCode returns 2 and __callback reverts. The lottery never gets its seed through this contract. POOL_SCHEDULED_CALLBACK requests do not verify a proof and keep working. The contract is not a proxy (EIP-1967 slot empty) and has no upgrade function; nothing can change the gas amount. The pool (slot 7) is 0x599a3f10…539c, which has code and whose randomnessProvider() is this address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or upgrade path: EIP-1967 implementation slot is empty and upgradeTo(address) is absent from the runtime code.
- Ruled out: the gas check handled: the call result is returned but verifySig ignores sigok and compares the stale address, so the proof is rejected and __callback reverts (no wrong acceptance).
- Ruled out: path closed for good: the Provable connector still resolves through the OAR (getAddress() returns 0x3dbdc81a…dcf6); the known callback senders are silent since January 2022, but a sender nobody can list may exist, so the path is dormant, not closed.
- Ruled out: activity: no calls in the 90 days to the block; the contract holds 0 ETH and its pool holds 0 ETH.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

### Questions

- Whose money is at stake? The provider holds nothing and only passes verified seeds to the lotteries that name it; no check shows whose funds those lotteries move.
