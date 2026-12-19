---
id: unilotteryrandomnessprovider-87cbf8b6-fixed-gas-recovery
format: 2
title: UniLottery randomness provider can no longer check its oracle's proofs
status: candidate
severity: CRITICAL
justification: Its signature check gets a fixed 3,000 gas, so it fails under the new price, and the code cannot
  change.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87cbf8b62e4d268a103ce1f7b3a49694ca18375d'
  name: UniLotteryRandomnessProvider
  code: verified
  code_url: https://etherscan.io/address/0x87cbf8b62e4d268a103ce1f7b3a49694ca18375d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: fixed-gas
  source: '0x87cbf8b62e4d268a103ce1f7b3a49694ca18375d'
  file: UniLotteryRandomnessProvider.sol
  line: 1275
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the recovery precompile gets a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: bytecode-gas
  bytecode: '0x87cbf8b62e4d268a103ce1f7b3a49694ca18375d'
  has: 610bb8f1
  says: the deployed code pushes 3,000 as the gas of a call
  for:
  - evidence-1
  - justification
  - what
- id: verify-sig
  source: '0x87cbf8b62e4d268a103ce1f7b3a49694ca18375d'
  file: UniLotteryRandomnessProvider.sol
  lines:
  - 1140
  - 1146
  has: (sigok, signer) = safer_ecrecover(_tosignh, 27, sigr, sigs);
  says: the proof's signature is accepted only when the recovered address equals the key's address
  for:
  - what
- id: verify-call
  source: '0x87cbf8b62e4d268a103ce1f7b3a49694ca18375d'
  file: UniLotteryRandomnessProvider.sol
  lines:
  - 1710
  - 1711
  has: require( provable_randomDS_proofVerify__returnCode(
  says: a lottery seed is delivered only when the proof checks out
  for:
  - evidence-2
  - what
- id: callback
  source: '0x87cbf8b62e4d268a103ce1f7b3a49694ca18375d'
  file: UniLotteryRandomnessProvider.sol
  lines:
  - 1716
  - 1722
  has: finish_randomnessProviderCallback(
  says: the checked random number is passed to the requesting lottery
  for:
  - what
- id: no-proxy
  storage: '0x87cbf8b62e4d268a103ce1f7b3a49694ca18375d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0x87cbf8b62e4d268a103ce1f7b3a49694ca18375d'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: oar-old-a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: the first known sender's count
  for:
  - what
- id: oar-old-b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: oar-new-a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: the second known sender in August 2021
  for:
  - what
- id: oar-new-b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: the second sender in January 2022
  for:
  - what
- id: oar-new-c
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
- who: r-87cbf8b6, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: UniLottery randomness provider: its oracle-proof check gives ecrecover a constant 3,000 gas,
    so no seed reaches a lottery; no proxy and no upgrade or setter for that call, so CRITICAL PQ-14 (fixed gas,
    no update path, whatever it holds); the oracle''s known senders have sent nothing since January 2022, which
    the card says. Re-rated from MEDIUM. Stays a candidate with its question (whether a lottery still waits on it;
    its pool 0xec0eb8d8 holds about 2.42 ETH). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: safer_ecrecover gives precompile 1 call(3000,...) (line 1275, 610bb8f1 in bytecode); __callback requires the proof check (1710) and alone delivers seeds; no proxy or upgrade"
  claims: "0f933e8004743c9930638ecfbd2388f7d4155227008964c976d23f228018cbae"
related: []
---

## What happens

This contract hands random seeds from the Provable oracle to UniLottery lotteries after checking the oracle's signed proof. Each signature check gets a fixed 3,000 gas, so under the new price every proof fails and no seed is delivered. The oracle's known senders have sent nothing since January 2022.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x87cbf8b62e4d268a103ce1f7b3a49694ca18375d#code) calls the signature precompile with a constant 3,000 gas.
- [__callback](https://etherscan.io/address/0x87cbf8b62e4d268a103ce1f7b3a49694ca18375d#code) reverts a lottery's seed when the proof check fails.

## Reviewer notes

### Mechanism

__callback (lines 1685-1739) accepts calls from the Provable callback address. For a lottery seed request it requires provable_randomDS_proofVerify__returnCode to return 0; that runs provable_randomDS_proofVerify__main (1199-1235), which calls verifySig (1125-1147) and, for a new session key, __sessionKeyValidity. verifySig recovers through safer_ecrecover (1258-1279), which calls precompile 1 with call(3000, ...). Under EIP-8151 the recovery costs more than 3,000 gas, the call fails, addr is read back as the hash's low bytes, the comparison with the public key's address fails, and the callback reverts. The scheduled pool callback path checks no proof and is not affected. The contract is initialized: its pool slot holds 0xec0eb8d8..., which has code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy or upgrade path: the EIP-1967 slot is empty and there is no upgradeTo selector.
- Ruled out: a handled failure: verifySig ignores the call's success flag and compares the returned word with the key's address, so a failed call is a failed check (lines 1140-1146).
- Ruled out: not in use: the pool slot is set (initialize ran) and the pool has code; but the Provable connector's cbAddress() returns zero at the block and the known callback senders are silent, so the path may already be dormant. The connector's owner could still set a sender, so the path is not closed for good.

### Questions

- Does any UniLottery lottery still wait on a seed from this provider, and do lotteries or the pool hold user funds that depend on it?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
