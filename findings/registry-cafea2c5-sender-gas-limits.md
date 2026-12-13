---
id: registry-cafea2c5-sender-gas-limits
format: 2
title: Nexus Mutual joins sent with tight gas limits fail once EIP-8151 is live
status: candidate
severity: LOW
justification: A real join fails under EIP-8151 on its sender's gas limit; a higher limit avoids it, so it is low.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcafea2c575550512582090aa06d0a069e7236b9e'
  name: Registry
  project: nexus-mutual
  code: verified
  code_url: https://etherscan.io/address/0xcafeac64cbe73e6e8973b52cdae8982de6fb500e#code
  proxy_of: '0xcafeac64cbe73e6e8973b52cdae8982de6fb500e'
  copies: 2
  family: 0972218b464c483401b1ff1c68664a14
  upgradeable: 'yes'
  admin: '0xcafea6063d4ec6b045d9676e58897c1f0882ca32'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 3163
impact: liveness
action: Re-estimate the gas limit of join transactions under EIP-8151's higher signature-check cost before the fork.
evidence_level: executed
checks:
- id: recover
  source: '0xcafeac64cbe73e6e8973b52cdae8982de6fb500e'
  file: contracts/modules/governance/Registry.sol
  lines:
  - 131
  - 133
  has: require(membersMeta.kycAuthAddress == signer, InvalidSignature());
  says: join recovers the signer of the member's address and requires it to equal the stored KYC key
  for:
  - evidence-1
  - what
- id: fee
  source: '0xcafeac64cbe73e6e8973b52cdae8982de6fb500e'
  file: contracts/modules/governance/Registry.sol
  lines:
  - 123
  - 128
  has: require(msg.value == JOIN_FEE, InvalidJoinFee());
  says: the joining sender pays the join fee, which join forwards to the pool
  for:
  - whose
- id: all-gas
  source: '0xcafeac64cbe73e6e8973b52cdae8982de6fb500e'
  file: '@openzeppelin/contracts-v4/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover builtin, which forwards all remaining gas
  for:
  - action
  - evidence-1
  - justification
- id: pause-mod
  source: '0xcafeac64cbe73e6e8973b52cdae8982de6fb500e'
  file: contracts/modules/governance/Registry.sol
  lines:
  - 44
  - 49
  has: require(config & maskWithGlobal == 0, Paused(config, mask));
  says: join runs only while membership and the global pause are off
  for:
  - what
- id: unpaused
  call: '0xcafea2c575550512582090aa06d0a069e7236b9e'
  fn: isPaused(uint256)(bool)
  args:
  - 8
  is: false
  says: membership is not paused at the block
  for:
  - what
- id: kyc
  call: '0xcafea2c575550512582090aa06d0a069e7236b9e'
  fn: getKycAuthAddress()(address)
  is: '0x176c27973e0229501d049de626d50918dda24656'
  says: the KYC key is set at the block
  for:
  - what
- id: kyc-code
  code: '0x176c27973e0229501d049de626d50918dda24656'
  is: empty
  says: the KYC key has no code at the block
  for:
  - notes
- id: project
  source: '0xcafeac64cbe73e6e8973b52cdae8982de6fb500e'
  file: contracts/modules/governance/Registry.sol
  line: 61
  has: EIP712("NexusMutualRegistry"
  says: the verified code names Nexus Mutual in its signing domain
  for:
  - project
  - what
- id: tx
  tx: '0xcd4418a814964e686891b55bad5204239f697208f675fb193beef13304dba66b'
  to: '0xcafea2c575550512582090aa06d0a069e7236b9e'
  ok: true
  says: a real join to this address succeeded
  for:
  - evidence-2
  - what
  - whose
- id: rep-today
  replay: '0xcd4418a814964e686891b55bad5204239f697208f675fb193beef13304dba66b'
  run: today
  ok: true
  says: the replay engine reproduces the join today
  for:
  - evidence-2
  - justification
  - what
- id: rep-8151
  replay: '0xcd4418a814964e686891b55bad5204239f697208f675fb193beef13304dba66b'
  run: eip8151
  ok: false
  says: under EIP-8151, with the same gas limit, the join reverts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rep-other
  replay: '0x7423cc309d9869e14620eaae1298cc15f53d9624d56f5eff9447a155d8d104b1'
  run: eip8151
  ok: true
  says: a join sent with a higher gas limit passes under EIP-8151
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cafea2c5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: 0xcafea2c5 is Nexus Mutual''s Registry proxy: join() checks a KYC signature with ECDSA; real join
    0xcd4418a8 was sent with 168,745 gas and reverts under EIP-8151 at that limit, while a matching join uses 169,366
    under EIP-8151 and ecrecover gets all remaining gas, so a higher sender limit fixes it. PQ-18, LOW kept, candidate:
    no more-gas replay of that transaction. The KYC-key notice is this address''s existing card. Refuter agrees;
    no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: join's ecrecover check forwards all gas (ECDSA.sol:157); node shows tx 0xcd4418a8 succeeded, membership unpaused; stated replays: reverts under EIP-8151 at same limit, higher-limit join passes"
  claims: "6e0107e259be632b5c3a595ccb8767726337a8c0c6434bf96509d46ae7092de9"
related: []
---

## What happens

Nexus Mutual's registry admits a member when the join call carries a signature from its stored KYC key, checked with ECDSA. Membership is not paused at the block. EIP-8151 makes that check cost more, and a real join sent with a tight gas limit then reverts.

## Evidence

- [join](https://etherscan.io/address/0xcafeac64cbe73e6e8973b52cdae8982de6fb500e#code) recovers the signer with ECDSA and requires it to equal the stored KYC key.
- [This join](https://etherscan.io/tx/0xcd4418a814964e686891b55bad5204239f697208f675fb193beef13304dba66b) succeeded, and reverts when replayed with EIP-8151 at the same gas limit.

## Reviewer notes

### Mechanism

join (Registry.sol, lines 123-143) checks that membership is not paused, takes the 0.002 ETH fee, forwards it to the pool, then recovers the signer of the member's address with EIP-712 and OpenZeppelin ECDSA and requires it to equal membersMeta.kycAuthAddress. ECDSA calls the ecrecover builtin, which forwards all remaining gas (ECDSA.sol line 157), so the contract fixes no gas amount; a recovery that runs out of gas returns zero and join reverts with InvalidSignature. Transaction 0xcd4418a8 called join directly, its own sender as member, with a gas limit of 168,745; it used 166,258 gas on the replay engine today, and under EIP-8151 it reverts. A join with a gas limit of 253,129 (0x7423cc30) passes under EIP-8151, using 169,366 instead of 166,266. No other signature is checked in the transaction. The KYC key 0x176c2797 has no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount in the contract: ECDSA uses the ecrecover builtin, which forwards all remaining gas (ECDSA.sol line 157).
- Ruled out: another signed step in the failing transaction: it calls join on this address directly and join checks only the KYC signature (lines 123-143).
- Ruled out: a closed path: membership is not paused at the block (isPaused(8) is false) and the KYC key is set.
- Ruled out: a separate migration notice for the KYC key: replay 0x7423cc30 reverts when the key holds real code and passes with an EIP-7702 delegation; the governor can replace the key with setKycAuthAddress (line 184). That is its own card, not folded here.

### Questions

- The dossier has no eip8151_more_gas replay of transaction 0xcd4418a8, so that a higher gas limit fixes that same transaction rests on ecrecover forwarding all gas and on another join passing with a higher limit; how much more gas it needs is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
