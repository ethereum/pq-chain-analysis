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
unfixed: no-vouch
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
- id: validate-sel
  bytecode: '0x4a0febaa503b3395c9bcf70230a957c3d8e80266'
  has: 'f465c77e'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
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
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "2c325ce54aacc14780911ab5befb13af1c48ef80f2d7c61b0ab01a37825f134e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-read at the block: the signer can't be replaced by a direct call, so no-vouch stays under the ruling on #5704"
  claims: "2c87379b36adf57c88d3e89e172f3cf0a9520dd16513613c2fe32c0f14541542"
related: []
---

## What happens

The paymaster sponsors user operations on EntryPoint v0.6 only when a fixed signer key signs them with ECDSA. Once that key takes real code, sponsorship stops; no vouch can be set in the bundler's validation. Its 0.045 ETH deposit is out of reach today: its owner is the CREATE2 deployer.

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
- Stays `no-vouch`: the signer is fixed in the code (`signer-const`), so nobody can replace it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: read again under the ruling on #5704; `no-vouch` stays.
