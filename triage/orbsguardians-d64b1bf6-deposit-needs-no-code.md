---
id: orbsguardians-d64b1bf6-deposit-needs-no-code
format: 2
title: "Guardians who move their account to code can never take back their deposit"
status: candidate
severity: INFORMATIONAL
justification: "Nothing breaks unless a guardian moves its account to code; then leave, the only refund, refuses it."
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
action: "Tell guardians to leave and take back their deposit before moving their account to code; only leave refunds it."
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
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

OrbsGuardians takes a 16 ETH deposit from each guardian and refunds it only in leave, which refuses any caller that has code. A guardian whose account moves to code can never take the deposit back, and the contract has no other refund path.

## Evidence

- The [verified source](https://etherscan.io/address/0xd64b1bf6fcab5add75041c89f61816c2b3d5e711#code) refunds a guardian's deposit only in leave, whose onlyEOA check requires the caller to have no code.
- leave called from [a guardian](https://etherscan.io/address/0xb0aec752b0ba2635ec15d0e662a5972e0a3035fb#code) succeeds; register from a contract reverts "Only EOA may register as Guardian".

## Reviewer notes

### Mechanism

leave (line 249) carries onlyGuardian and onlyEOA; onlyEOA (lines 185-188) reverts with "Only EOA may register as Guardian" unless Address.isContract(msg.sender) is false, and leave refunds registrationDepositWei to the caller (line 266). register (line 203) takes the same deposit from an account without code. No other function refunds a deposit or moves the contract's balance. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: registrationDepositWei is 16 ETH; 8 guardians hold it (128 ETH). register called from WETH reverts with "Only EOA may register as Guardian"; leave called from guardian 0xb0aec752b0ba2635ec15d0e662a5972e0a3035fb (no code, isGuardian true) succeeds. Value read: $185,178. No guardian holds code or a delegation at the block.

### History

- 2026-12-18: filed from a scan of verified sources for caller code-size gates (#3427).
