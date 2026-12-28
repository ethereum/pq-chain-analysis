---
id: contract-7a984235-signer-quorum
format: 2
title: "NEAR head relay accepts block producers' quantum-forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Forged producer keys pass a false NEAR head, and the code can't change; the fix is a new client its readers move to."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7a984235ee85d776eafaa1b0a09ce760748dd4a6#code
  proxy_of:
  copies: 2
  family: 98f05b387a3caac1555165638fcfa61e
  upgradeable: "no"
  admin:
value:
  usd: 4678
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point any contract that reads these heads to a light client that checks post-quantum signatures."
evidence_level: bytecode
checks:
- id: "ecrec"
  bytecode: "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"
  has: "6001600160a01b031660018280519060200120601b"
  says: "the code derives an address from a public key hash, then calls precompile 0x01 (ecrecover) on the message hash with v adjusted by 27"
  for:
  - what
- id: "chalstr"
  bytecode: "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"
  has: "43616e2774206368616c6c656e67652076616c6964207369676e6174757265"
  says: "challenge reverts with \"Can't challenge valid signature\" when the signature verifies"
  for:
  - what
  - evidence-2
- id: "lock"
  call: "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"
  fn: "lockEthAmount()(uint256)"
  is: "3000000000000000000"
  says: "a relayer locks 3 ETH"
  for:
  - what
  - evidence-2
- id: "addblock"
  selector: "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"
  fn: "addLightClientBlock(bytes)"
  says: "a relayer with a 3 ETH deposit can submit a new head"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: "deposit"
  selector: "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"
  fn: "deposit()"
  says: "sending 3 ETH deposits the lock"
  for:
  - evidence-2
- id: "nsig"
  storage: "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"
  slot: "0x19"
  is: "0x000000000000000000000000000000000000000000000000000000000000003a"
  says: "the last head has 58 stored producer signatures"
  for:
  - what
  - evidence-1
- id: "lastvalid"
  storage: "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"
  slot: "0x20"
  is: "0x00000000000000000000000000000000000000000000000000000000600b4a27"
  says: "the last head's challenge window ended at 1611352615 (January 2021)"
  for:
  - evidence-1
  - justification
- id: "verifier"
  storage: "0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"
  slot: "0x4"
  is: "0x00000000000000000000000088f975d5a1153ea92af66e7c4292576a329c04b6"
  says: "ed25519 signatures go to the verifier at 0x88f975d5"
  for:
  - what
  - notes
- id: "bal"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x7a984235ee85d776eafaa1b0a09ce760748dd4a6"]
  is: "3000000000000000000"
  says: "the contract holds 3 ETH"
  for:
  - notes
- id: test-sig
  call: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  data: '0xa3155fbb0000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6':
      stateDiff:
        '0x13da86008ba1c6922daee3e07db95305ef49ebced9f5467a0b8613fcc6b343e3': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x13da86008ba1c6922daee3e07db95305ef49ebced9f5467a0b8613fcc6b343e5': '0x8318535b54105d4a7aae60c08fc45f9687181b4fdfc625bd1a753fa7397fed75'
        '0x13da86008ba1c6922daee3e07db95305ef49ebced9f5467a0b8613fcc6b343e6': '0x3547f11ca8696646f2f3acb08e31016afac23e630c5d11f59f61fef57b0d2aa5'
        '0xb75ecc04ed35f89790e98640e901bda41eceff0cb896cf2765fb697680253750': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0xb75ecc04ed35f89790e98640e901bda41eceff0cb896cf2765fb697680253751': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xb75ecc04ed35f89790e98640e901bda41eceff0cb896cf2765fb697680253754': '0x6001d0355ee7ebf63d6fb91a60ad00907576289cbb35bb6d23f8b197fcc94564'
        '0xb75ecc04ed35f89790e98640e901bda41eceff0cb896cf2765fb697680253755': '0x11308c400f451744af4e01adb73f95f146f70f1066012a66732e9f85e849a523'
        '0xb75ecc04ed35f89790e98640e901bda41eceff0cb896cf2765fb697680253756': '0x000000000000000000000000000000000000000000000000000000000000001b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with a test key in producer 0 secp256k1 slot and its approval (stateDiff), the head signature check returns true
  for:
  - what
  - evidence-1
  - notes
- id: test-challenge
  call: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  data: '0xacb9982800000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6':
      stateDiff:
        '0x13da86008ba1c6922daee3e07db95305ef49ebced9f5467a0b8613fcc6b343e3': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x13da86008ba1c6922daee3e07db95305ef49ebced9f5467a0b8613fcc6b343e5': '0x8318535b54105d4a7aae60c08fc45f9687181b4fdfc625bd1a753fa7397fed75'
        '0x13da86008ba1c6922daee3e07db95305ef49ebced9f5467a0b8613fcc6b343e6': '0x3547f11ca8696646f2f3acb08e31016afac23e630c5d11f59f61fef57b0d2aa5'
        '0xb75ecc04ed35f89790e98640e901bda41eceff0cb896cf2765fb697680253750': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0xb75ecc04ed35f89790e98640e901bda41eceff0cb896cf2765fb697680253751': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xb75ecc04ed35f89790e98640e901bda41eceff0cb896cf2765fb697680253754': '0x6001d0355ee7ebf63d6fb91a60ad00907576289cbb35bb6d23f8b197fcc94564'
        '0xb75ecc04ed35f89790e98640e901bda41eceff0cb896cf2765fb697680253755': '0x11308c400f451744af4e01adb73f95f146f70f1066012a66732e9f85e849a523'
        '0xb75ecc04ed35f89790e98640e901bda41eceff0cb896cf2765fb697680253756': '0x000000000000000000000000000000000000000000000000000000000000001b'
        '0x0000000000000000000000000000000000000000000000000000000000000020': '0x000000000000000000000000000000000000000000000000000000006b2d08bf'
  reverts_with: Can't challenge valid signature
  says: in an open window (stateDiff on lastValidAt), the test-key signature makes the challenge revert
  for:
  - what
  - notes
- id: challenge-closed
  call: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  data: '0xacb9982800000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: No block can be challenged at this time
  says: the challenge window closed at lastValidAt in January 2021
  for:
  - evidence-1
  - notes
- id: challenge-bad
  call: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  data: '0xacb9982800000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6':
      stateDiff:
        '0x13da86008ba1c6922daee3e07db95305ef49ebced9f5467a0b8613fcc6b343e3': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x13da86008ba1c6922daee3e07db95305ef49ebced9f5467a0b8613fcc6b343e5': '0x8318535b54105d4a7aae60c08fc45f9687181b4fdfc625bd1a753fa7397fed75'
        '0x13da86008ba1c6922daee3e07db95305ef49ebced9f5467a0b8613fcc6b343e6': '0x3547f11ca8696646f2f3acb08e31016afac23e630c5d11f59f61fef57b0d2aa5'
        '0xb75ecc04ed35f89790e98640e901bda41eceff0cb896cf2765fb697680253750': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0xb75ecc04ed35f89790e98640e901bda41eceff0cb896cf2765fb697680253751': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xb75ecc04ed35f89790e98640e901bda41eceff0cb896cf2765fb697680253754': '0x6001d0355ee7ebf63d6fb91a60ad00907576289cbb35bb6d23f8b197fcc94565'
        '0xb75ecc04ed35f89790e98640e901bda41eceff0cb896cf2765fb697680253755': '0x11308c400f451744af4e01adb73f95f146f70f1066012a66732e9f85e849a523'
        '0xb75ecc04ed35f89790e98640e901bda41eceff0cb896cf2765fb697680253756': '0x000000000000000000000000000000000000000000000000000000000000001b'
        '0x0000000000000000000000000000000000000000000000000000000000000020': '0x000000000000000000000000000000000000000000000000000000006b2d08bf'
  reverts_with: 'SafeMath: subtraction overflow'
  says: 'with an invalid signature the challenge still reverts: the last submitter balance is 0'
  for:
  - notes
- id: init-guard
  call: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  fn: initWithValidators(bytes)()
  args:
  - 0x
  reverts_with: 'NearBridge: already initialized'
  says: the initialization functions are locked
  for:
  - notes
- id: add-guard
  call: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  fn: addLightClientBlock(bytes)()
  args:
  - 0x
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Balance is not enough
  says: a head submission needs a 3 ETH deposit by its sender
  for:
  - notes
- id: lock-duration
  call: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  fn: lockDuration()(uint256)
  is: 14400
  says: the challenge window is 14,400 seconds
  for:
  - notes
- id: replace-duration
  call: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  fn: replaceDuration()(uint256)
  is: 18000000000000
  says: a replacement head must be 18,000,000,000,000 nanoseconds newer
  for:
  - notes
- id: last-submitter
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x1f'
  is: '0x000000000000000000000000af2f58269304ff2647dc2cd0e6c5252287ab2540'
  says: "the last submitter is the relayer account 0xaf2f\u2026"
  for:
  - notes
- id: last-bal
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x12f129d4f56201fd5e3431f80b5eb576188dfc65d1e24b759c8c6bc0486938fb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the last submitter bond balance is 0 at the block
  for:
  - notes
- id: bps
  storage: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  slot: '0x8'
  is: '0x000000000000000000000000000000000000000000000000000000000000003a'
  says: the next epoch has 58 block producers
  for:
  - notes
- id: prover-bridge
  call: '0x051ad3f020274910065dcb421629cd2e6e5b46c4'
  fn: bridge()(address)
  is: '0x3fefc5a4b1c02f21cbc8d3613643ba0635b9a873'
  says: the live NearProver reads another bridge
  for:
  - justification
  - notes
- id: deposit-amount
  call: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  fn: deposit()()
  from: '0x7a984235ee85d776eafaa1b0a09ce760748dd4a6'
  value: 1000000000000000000
  reverts: true
  says: a deposit of less than 3 ETH reverts, so the balance is a relayer bond
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6d-0637-76e7-95f8-5a61ed7998e4, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all checks pass at block 26700000; test-key signature passes checkBlockProducerSignatureInHead and defeats challenge; LOW kept (no consumer shown, relayer bond only); whose set to operator"
  claims: "53449cf7c592486ea693d20d19f59956d2c9cd5e9379123f838b6298820f3719"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM by design, as the census rated light clients on #5908: its code can't change, so the fix is a new client its readers move to."
  claims: "f3f0ad76f0e73568446afb63c833800810f216f21f7a87db7df73e0a4fa871e9"
related:
- contract-7a984235-rotate-signer-before-migrating
---

## What happens

This contract records block heads of the NEAR chain that a relayer submits against a 3 ETH lock. A wrong producer signature lets a challenger take that lock. A quantum attacker who forges the producers' signatures can record a false head that no challenge removes.

## Evidence

- [Storage](https://etherscan.io/address/0x7a984235ee85d776eafaa1b0a09ce760748dd4a6#code) holds 58 producer signatures of the last head, stored in January 2021.
- A relayer with a 3 ETH deposit can [add a head](https://etherscan.io/address/0x7a984235ee85d776eafaa1b0a09ce760748dd4a6#code); a challenge fails when the signature verifies.

## Reviewer notes

### Mechanism

From the decompiled code and the bytecode. addLightClientBlock records a new head and its approvals without checking any signature; it requires approvals from more than two thirds of the stake. challenge(address,uint256) checks one stored signature while the window is open: an ed25519 one through the verifier in slot 4, a secp256k1 one with ecrecover. It takes the relayer's lock only when the check fails. Forged signatures of either kind survive it. No relayer has submitted a head since January 2021. Rated MEDIUM (exposure rubric, step 3) by design, as teloslightclient-d6716330 (the census on #5908): a light client exists to be read, so that nothing in use is shown to read it is use, and its code can't change. The fix is a new client that readers move to.

### Checks

- eth_getCode at block 26,700,000: 10,652 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,700,000: no answer
- Sourcify and Etherscan for 0x7a984235ee85d776eafaa1b0a09ce760748dd4a6: not verified
- value at block 26,700,000: 3.00 ETH + 1 priced token = $4,678; the 3 ETH is a relayer's deposit (balanceOf mapping, slot 35), withdrawable after the window
- signed path at the block: with a test key in producer 0's secp256k1 slot and its approval (stateDiff), checkBlockProducerSignatureInHead(0) returns true; with lastValidAt set ahead, the test signature makes challenge revert "Can't challenge valid signature"; an invalid signature reverts on the zero bond of the last submitter; at the block challenge reverts "No block can be challenged at this time"
- guards: initWithValidators reverts "NearBridge: already initialized"; addLightClientBlock from a sender with no deposit reverts "Balance is not enough"; lockDuration is 14,400 seconds; replaceDuration is 18,000,000,000,000; last submitter is 0xaf2f… with bond 0
- the live NearProver 0x051ad3f0 reads another bridge 0x3fefc5a4…
- Ruled out: a way to pass the check without the keys.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed; whose set to operator (the 3 ETH is a relayer bond); the approval count is slot 25, not slot 8.
- 2026-12-28: LOW to MEDIUM for #5908 (the census on #5908): LOW had rested on nothing being shown to read it.
