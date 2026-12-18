---
id: contract-4a0febaa-fixed-signer
format: 2
title: Verifying paymaster stops sponsoring once its fixed signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its own account to real code; the signer is a constant in the code
  with no setter.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4a0febaa503b3395c9bcf70230a957c3d8e80266'
  code: decompiled
  code_url: code/0x04ed3cd63d83b11d810cc70e180eed0c4c131009592c97a3c828ea1b76f78354.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Deploy a new paymaster with a new signer before signer 0x67575ef3... takes real code; a 7702 delegation
  keeps working.
evidence_level: executed
checks:
- id: signer-const
  bytecode: '0x4a0febaa503b3395c9bcf70230a957c3d8e80266'
  has: 67575ef3737dd3e4921297ba04b4ee281e4b10be
  says: the signer address is a constant in the runtime code
  for:
  - justification
  - what
- id: signer-view
  call: '0x4a0febaa503b3395c9bcf70230a957c3d8e80266'
  fn: verifyingSigner()(address)
  is: '0x67575ef3737dd3e4921297ba04b4ee281e4b10be'
  says: verifyingSigner is 0x67575ef3...
  for:
  - action
  - justification
  - what
- id: signer-eoa
  code: '0x67575ef3737dd3e4921297ba04b4ee281e4b10be'
  is: empty
  says: the signer has no code today
  for:
  - action
- id: owner
  call: '0x4a0febaa503b3395c9bcf70230a957c3d8e80266'
  fn: owner()(address)
  is: '0x4e59b44847b379578588920ca78fbf26c0b4956c'
  says: the owner is the deterministic CREATE2 deployer
  for:
  - what
  - whose
- id: withdraw-gate
  call: '0x4a0febaa503b3395c9bcf70230a957c3d8e80266'
  fn: withdrawTo(address,uint256)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can withdraw the deposit
  for:
  - what
  - whose
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4a0febaa503b3395c9bcf70230a957c3d8e80266'
  is: '45092354435911502'
  says: the paymaster's EntryPoint deposit is about 0.045 ETH
  for:
  - what
  - whose
- id: replay-today
  replay: '0xb921594239c77c20a2e5a2f7425d9597829fcc69549237d47cb80cee58476c3a'
  run: today
  ok: true
  says: the sponsored operation succeeds today
  for:
  - what
- id: replay-code
  replay: '0xb921594239c77c20a2e5a2f7425d9597829fcc69549237d47cb80cee58476c3a'
  run: eip8151_signer_code
  ok: false
  says: it reverts under EIP-8151 with code at the signer
  for:
  - evidence-1
  - justification
  - what
- id: replay-7702
  replay: '0xb921594239c77c20a2e5a2f7425d9597829fcc69549237d47cb80cee58476c3a'
  run: eip8151_signer_delegated
  ok: true
  says: it passes with an EIP-7702 delegation at the signer
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-4a0febaa, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified paymaster: the signer 0x67575ef3 is fixed in the code, so sponsorship stops if it
    takes code: a migration notice, liveness. Its 0.045 ETH deposit is already out of reach today (the owner is
    the CREATE2 deployer, which cannot call withdrawTo), independent of EIP-8151. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17. Refuter agreed.'
related: []
---

## What happens

The paymaster sponsors user operations on EntryPoint v0.6 only when a fixed signer key signs them with ECDSA. Once that key takes real code, sponsorship stops; an EIP-7702 delegation keeps working. Its 0.045 ETH deposit is already out of reach today: its owner is the CREATE2 deployer.

## Evidence

- A [sponsored operation](https://etherscan.io/tx/0xb921594239c77c20a2e5a2f7425d9597829fcc69549237d47cb80cee58476c3a) fails when the signer has real code and passes with a delegation.

## Reviewer notes

### Mechanism

Unverified VerifyingPaymaster (EntryPoint v0.6, 0x5ff137d4...). validatePaymasterUserOp (0xf465c77e) requires msg.sender == EntryPoint, recovers the paymasterAndData signature and compares it with verifyingSigner, an immutable 0x67575ef3... embedded in the runtime (PUSH32-padded). No function writes it. Owner-only functions (withdrawTo 0x205c2878, addStake, unlockStake, withdrawStake, transferOwnership) check owner(), which is 0x4e59b448..., the deterministic CREATE2 deployer, whose code only creates contracts, so nobody can withdraw the 0.045 ETH deposit today. The replay of tx 0xb921... reverts only with code at the signer and passes with an EIP-7702 delegation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the replay with code at the signer reverts.
- Ruled out: a rotation: no setter for the signer; the owner is the CREATE2 deployer, which cannot call any owner function.
- Ruled out: a lock caused by EIP-8151: the EntryPoint deposit is already unreachable today, owner-only withdrawTo and an owner that cannot call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
