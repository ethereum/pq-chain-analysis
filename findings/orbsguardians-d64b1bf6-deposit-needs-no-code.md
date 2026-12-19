---
id: orbsguardians-d64b1bf6-deposit-needs-no-code
format: 2
title: "Guardians whose account takes code can no longer take back their deposit"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a guardian's account takes code; then leave, the only refund, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0xd64b1bf6fcab5add75041c89f61816c2b3d5e711"
  name: "OrbsGuardians"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd64b1bf6fcab5add75041c89f61816c2b3d5e711#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: 
value:
  usd: 185178
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell guardians to leave and take back their deposit before their accounts take code."
evidence_level: onchain
checks:
- id: only-eoa
  source: "0xd64b1bf6fcab5add75041c89f61816c2b3d5e711"
  file: "OrbsGuardians.sol"
  line: 186
  has: "require(!Address.isContract(msg.sender),\"Only EOA may register as Guardian\");"
  says: "onlyEOA reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: leave-gated
  source: "0xd64b1bf6fcab5add75041c89f61816c2b3d5e711"
  file: "OrbsGuardians.sol"
  line: 249
  has: "function leave() external onlyGuardian onlyEOA {"
  says: "leave carries the onlyEOA check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: refund
  source: "0xd64b1bf6fcab5add75041c89f61816c2b3d5e711"
  file: "OrbsGuardians.sol"
  line: 266
  has: "sender.transfer(registrationDepositWei);"
  says: "leave refunds the guardian's deposit to the caller"
  for:
  - evidence-1
  - notes
- id: deposit
  call: "0xd64b1bf6fcab5add75041c89f61816c2b3d5e711"
  fn: "registrationDepositWei()(uint256)"
  is: 16000000000000000000
  says: "each guardian locks a 16 ETH deposit"
  for:
  - notes
- id: register-from-code
  call: "0xd64b1bf6fcab5add75041c89f61816c2b3d5e711"
  fn: "register(string,string)"
  args:
  - "a"
  - "b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "Only EOA may register as Guardian"
  says: "register called from an address with code reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - evidence-2
- id: leave-guardian
  call: "0xd64b1bf6fcab5add75041c89f61816c2b3d5e711"
  fn: "leave()()"
  from: "0xb0aec752b0ba2635ec15d0e662a5972e0a3035fb"
  is: "0x"
  says: "leave called from a guardian without code succeeds"
  for:
  - evidence-2
  - justification
- id: guardian-code
  code: "0xb0aec752b0ba2635ec15d0e662a5972e0a3035fb"
  is: "empty"
  says: "the guardian of the previous check has no code today"
  for:
  - evidence-2
- id: is-guardian
  call: "0xd64b1bf6fcab5add75041c89f61816c2b3d5e711"
  fn: "isGuardian(address)(bool)"
  args:
  - "0xb0aec752b0ba2635ec15d0e662a5972e0a3035fb"
  is: true
  says: "the address is a registered guardian"
  for:
  - notes
- id: guardians
  call: '0xd64b1bf6fcab5add75041c89f61816c2b3d5e711'
  data: '0xd93d7d2900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000064'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000008000000000000000000000000b0aec752b0ba2635ec15d0e662a5972e0a3035fb00000000000000000000000063aef7616882f488bca97361d1c24f05b4657ae50000000000000000000000009afc8ef233e2793b2b90ca5d70ca2e7098013142000000000000000000000000a3cbdd66267daaa4b51af6cd894c92054bb2f2c70000000000000000000000000874bc1383958e2475df73dc68c4f09658e23777000000000000000000000000d22ed48ef4533937c204ce8523c8caeddf6b5f05000000000000000000000000e9e284277648fcdb09b8efc1832c73c09b5ecf59000000000000000000000000f257ede1ce68ca4b94e18eae5cb14942cbff7d1c'
  says: the contract lists eight guardians
  for:
  - notes
  - whose
- id: deposit-in
  source: '0xd64b1bf6fcab5add75041c89f61816c2b3d5e711'
  file: OrbsGuardians.sol
  line: 212
  has: require(msg.value == registrationDepositWei, "Please provide the exact registration deposit");
  says: register takes exactly the deposit from the guardian
  for:
  - what
  - whose
  - notes
- id: leave-with-code
  call: '0xd64b1bf6fcab5add75041c89f61816c2b3d5e711'
  data: '0xd66d9e19'
  from: '0xb0aec752b0ba2635ec15d0e662a5972e0a3035fb'
  override:
    '0xb0aec752b0ba2635ec15d0e662a5972e0a3035fb':
      code: '0x00'
  reverts_with: Only EOA may register as Guardian
  says: leave from the same guardian with code reverts at the code-size check
  for:
  - what
  - evidence-2
  - justification
- id: guardian-1-code
  code: '0xb0aec752b0ba2635ec15d0e662a5972e0a3035fb'
  is: empty
  says: guardian 1 has no code
  for:
  - notes
- id: guardian-2-code
  code: '0x63aef7616882f488bca97361d1c24f05b4657ae5'
  is: empty
  says: guardian 2 has no code
  for:
  - notes
- id: guardian-3-code
  code: '0x9afc8ef233e2793b2b90ca5d70ca2e7098013142'
  is: empty
  says: guardian 3 has no code
  for:
  - notes
- id: guardian-4-code
  code: '0xa3cbdd66267daaa4b51af6cd894c92054bb2f2c7'
  is: empty
  says: guardian 4 has no code
  for:
  - notes
- id: guardian-5-code
  code: '0x0874bc1383958e2475df73dc68c4f09658e23777'
  is: empty
  says: guardian 5 has no code
  for:
  - notes
- id: guardian-6-code
  code: '0xd22ed48ef4533937c204ce8523c8caeddf6b5f05'
  is: empty
  says: guardian 6 has no code
  for:
  - notes
- id: guardian-7-code
  code: '0xe9e284277648fcdb09b8efc1832c73c09b5ecf59'
  is: empty
  says: guardian 7 has no code
  for:
  - notes
- id: guardian-8-code
  code: '0xf257ede1ce68ca4b94e18eae5cb14942cbff7d1c'
  is: empty
  says: guardian 8 has no code
  for:
  - notes
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onlyEOA (186) gates leave (249), whose transfer (266) is the source's only ETH send and pays the 16 ETH deposit; node: register from WETH and leave from the guardian given code revert"
  claims: "32e5673c89dc4a1d2a3433d2625f5c4b752714321884b19b26c1f9b42897963b"
related: []
---

## What happens

OrbsGuardians takes a 16 ETH deposit from each guardian and refunds it only in leave, which refuses any caller that has code. A guardian whose account takes code can no longer take its deposit back.

## Evidence

- The [verified source](https://etherscan.io/address/0xd64b1bf6fcab5add75041c89f61816c2b3d5e711#code) refunds a guardian's deposit only in leave, whose onlyEOA check requires the caller to have no code.
- leave called from [a guardian](https://etherscan.io/address/0xb0aec752b0ba2635ec15d0e662a5972e0a3035fb#code) succeeds; from the same address given code, it reverts "Only EOA may register as Guardian".

## Reviewer notes

### Mechanism

leave (line 249) carries onlyGuardian and onlyEOA; onlyEOA (lines 185-188) reverts with "Only EOA may register as Guardian" unless Address.isContract(msg.sender) is false, and leave refunds registrationDepositWei to the caller (line 266). register (line 203) takes exactly that deposit (line 212) from an account without code. leave's transfer is the contract's only send of ETH.

### Checks

- Header facts: this address alone, at block 26,653,800.
- At block 26,653,800: registrationDepositWei is 16 ETH; getGuardians lists 8 guardians, each with no code. register called from WETH reverts with "Only EOA may register as Guardian"; leave called from guardian 0xb0aec752b0ba2635ec15d0e662a5972e0a3035fb (no code, isGuardian true) succeeds.

### History

- 2026-12-18: filed from a scan of verified sources for caller code-size gates (#3427).
- 2026-12-18: confirmed by a second reader.
