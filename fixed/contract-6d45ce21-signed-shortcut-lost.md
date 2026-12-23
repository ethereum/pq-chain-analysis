---
id: contract-6d45ce21-signed-shortcut-lost
format: 2
title: Safe owners whose accounts take real code lose signed policy approval
status: candidate
severity: INFORMATIONAL
justification: A migrated owner loses only this signed path; once deployed, the Safe sets its policy by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d45ce21cbdaaabe88eff26762a08b32974bffca'
  code: bytecode
  code_url: https://etherscan.io/address/0x6d45ce21cbdaaabe88eff26762a08b32974bffca#code
  proxy_of: '0x06b3a62361cc494e96c7052983107aebce632234'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Once an owner's account takes real code, deploy the Safe and call setPolicy from it instead of collecting
  signatures.
evidence_level: bytecode
checks:
- id: tx-approval
  tx: '0x78b13431bf82a20ca4f7d623cf7feb53513e7cae62158c5456ae7faff02bbcf4'
  to: '0x6d45ce21cbdaaabe88eff26762a08b32974bffca'
  ok: true
  says: the policy approval for Safe 0x11d1..5543 by owners 0xf1a2..82f1 and 0xd5f0..ac78 was sent to this proxy
    and succeeded
  for:
  - evidence-1
  - what
- id: digest
  call: '0x6d45ce21cbdaaabe88eff26762a08b32974bffca'
  data: '0x987c17b800000000000000000000000011d1fed748a64998efc1497abbf93ffc9b465543000000000000000000000000f1a25ac4bc8b1063362273018bfb3efad20982f1000000000000000000000000f1a25ac4bc8b1063362273018bfb3efad20982f1000000000000000000000000d5f051bf790323aa49096293252f3efe5a81ac78000000000000000000000000000000000000000000000000000000006cd0911a0000000000000000000000000000000000000000000000000000000000000000'
  is: '0xc01c3b3c2c2b71c4f7044d65c134b2e7de7c7a35d0f51933580a3048c2414b46'
  says: the contract's own helper gives the message both owners signed in that approval (account, owners, expiry,
    nonce 0)
  for:
  - what
- id: recover-owner1
  call: '0x0000000000000000000000000000000000000001'
  data: '0xc01c3b3c2c2b71c4f7044d65c134b2e7de7c7a35d0f51933580a3048c2414b46000000000000000000000000000000000000000000000000000000000000001b3c669cd4a00a78a3a4c59a08bab66b4d84406486c1f52251413b543e95ec367f4de667881b81162c35dd115e1bb9d52e6c466509f064676b5422bc809caed250'
  is: '0x000000000000000000000000f1a25ac4bc8b1063362273018bfb3efad20982f1'
  says: the approval's first signature over that message recovers the first owner named in the call, 0xf1a2..82f1
  for:
  - evidence-1
  - what
- id: recover-owner2
  call: '0x0000000000000000000000000000000000000001'
  data: '0xc01c3b3c2c2b71c4f7044d65c134b2e7de7c7a35d0f51933580a3048c2414b46000000000000000000000000000000000000000000000000000000000000001cbdea042236aa5a0e47ff81bca76f9380c245068be208c81dbf4624343d2a7a837b3c5dc4da688df50a45cd5e47704ba21727af1af3d4c9e0f5ff0ec703a8df4a'
  is: '0x000000000000000000000000d5f051bf790323aa49096293252f3efe5a81ac78'
  says: the approval's second signature recovers the second owner named in the call, 0xd5f0..ac78
  for:
  - evidence-1
  - what
- id: policy-stored
  call: '0x6d45ce21cbdaaabe88eff26762a08b32974bffca'
  fn: policies(address)(address,address,uint64,bool)
  args:
  - '0x11d1fed748a64998efc1497abbf93ffc9b465543'
  is:
  - '0xf1a25ac4bc8b1063362273018bfb3efad20982f1'
  - '0xd5f051bf790323aa49096293252f3efe5a81ac78'
  - 1825607962
  - false
  says: the policy that approval set for Safe 0x11d1..5543 is stored and not revoked at the block
  for:
  - evidence-1
  - what
- id: safe-undeployed
  code: '0x11d1fed748a64998efc1497abbf93ffc9b465543'
  is: empty
  says: 'the Safe that policy belongs to has no code at the block: it is not yet deployed'
  for:
  - action
  - evidence-1
  - what
- id: cmp-owner1
  bytecode: '0x06b3a62361cc494e96c7052983107aebce632234'
  has: 6001600160a01b03888116911603611f7e57
  says: after the first recovery the code reverts unless the recovered address equals the first owner argument (calldata
    0x24)
  for:
  - evidence-2
  - what
- id: cmp-owner2
  bytecode: '0x06b3a62361cc494e96c7052983107aebce632234'
  has: 6001600160a01b036064358116911603611f6c57
  says: after the second recovery the code reverts unless the recovered address equals the second owner argument
    (calldata 0x64)
  for:
  - evidence-2
  - what
- id: ecrecover-site
  bytecode: '0x06b3a62361cc494e96c7052983107aebce632234'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas, with no branch on the signer's
    code
  for:
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x06b3a62361cc494e96c7052983107aebce632234'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: no-1271-legacy
  selector: '0x06b3a62361cc494e96c7052983107aebce632234'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - evidence-2
  - justification
  - what
- id: setpolicy-sel
  selector: '0x06b3a62361cc494e96c7052983107aebce632234'
  fn: setPolicy(address,address,uint64)
  says: the code has setPolicy(address,address,uint64)
  for:
  - action
  - evidence-3
- id: direct-setpolicy
  call: '0x6d45ce21cbdaaabe88eff26762a08b32974bffca'
  data: '0x7cbadb15000000000000000000000000f1a25ac4bc8b1063362273018bfb3efad20982f1000000000000000000000000d5f051bf790323aa49096293252f3efe5a81ac78000000000000000000000000000000000000000000000000000000006cd0911a'
  from: '0x11d1fed748a64998efc1497abbf93ffc9b465543'
  is: ''
  says: called by the Safe's own address with no signature, setPolicy with the same policy succeeds at the block
  for:
  - action
  - evidence-3
  - justification
- id: replay-8151
  replay: '0x78b13431bf82a20ca4f7d623cf7feb53513e7cae62158c5456ae7faff02bbcf4'
  run: eip8151
  ok: false
  says: the real policy approval, replayed under EIP-8151 alone with no signer migrating, reverts
  for:
  - notes
- id: replay-8151-today
  replay: '0x78b13431bf82a20ca4f7d623cf7feb53513e7cae62158c5456ae7faff02bbcf4'
  run: today
  ok: true
  says: the same replay without the change reproduces the real receipt
  for:
  - notes
- id: replay2-8151
  replay: '0x9f58a62b4e40516a502f7c2e234638ce1fe769c333a3f337c1d9eab8d48eccba'
  run: eip8151
  ok: false
  says: a second real approval also reverts under EIP-8151 alone
  for:
  - notes
- id: deployed-refused
  call: '0x6d45ce21cbdaaabe88eff26762a08b32974bffca'
  data: '0x8bbd3a19000000000000000000000000ca11bde05977b3631167028862be2a173976ca11000000000000000000000000f1a25ac4bc8b1063362273018bfb3efad20982f1000000000000000000000000f1a25ac4bc8b1063362273018bfb3efad20982f1000000000000000000000000d5f051bf790323aa49096293252f3efe5a81ac78000000000000000000000000000000000000000000000000000000006cd0911a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001a0000000000000000000000000000000000000000000000000000000000000022000000000000000000000000000000000000000000000000000000000000000413c669cd4a00a78a3a4c59a08bab66b4d84406486c1f52251413b543e95ec367f4de667881b81162c35dd115e1bb9d52e6c466509f064676b5422bc809caed2501b000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bdea042236aa5a0e47ff81bca76f9380c245068be208c81dbf4624343d2a7a837b3c5dc4da688df50a45cd5e47704ba21727af1af3d4c9e0f5ff0ec703a8df4a1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000ef4c89216d3b663ff387bd606891a7546d954faf01ff47c6ba4c3ad48c7e73dcac3a0310f920ace1de0f4a07d6c88298a966c2530000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000536d0040000000000000000000000000000000000000000000000000000000000000244b63e800d00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000b08d58187c8b243db47605752babb409029a5f4e000000000000000000000000000000000000000000000000000000000000016000000000000000000000000018cf6e0c2c7c120a8228991e5bcc4cf6680d49890000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000f1a25ac4bc8b1063362273018bfb3efad20982f1000000000000000000000000d5f051bf790323aa49096293252f3efe5a81ac7800000000000000000000000000000000000000000000000000000000000000a48d0dc49f0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000300000000000000000000000018cf6e0c2c7c120a8228991e5bcc4cf6680d4989000000000000000000000000fb4138a93e84c1082e081ca5749a39049273c83000000000000000000000000069f152b1a5dc10af4577a553d4ba5e82c96317c60000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x6f8285aa'
  says: the signed approval with a deployed account (one with code) reverts 0x6f8285aa before any recovery
  for:
  - action
  - justification
  - what
- id: extcodesize-branch
  bytecode: '0x06b3a62361cc494e96c7052983107aebce632234'
  has: 3b610fff57
  says: EXTCODESIZE of the account, jump to the 0x6f8285aa revert when it has code
  for:
  - what
- id: direct
  call: '0x6d45ce21cbdaaabe88eff26762a08b32974bffca'
  data: '0x7cbadb15000000000000000000000000f1a25ac4bc8b1063362273018bfb3efad20982f1000000000000000000000000d5f051bf790323aa49096293252f3efe5a81ac78000000000000000000000000000000000000000000000000000000006cd0911a'
  from: '0x11d1fed748a64998efc1497abbf93ffc9b465543'
  is: ''
  says: setPolicy from the account itself succeeds with no signature
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6d45ce21, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself/severity/justification: both real approvals revert under EIP-8151 alone (dossier
    replays); a rated finding or another root issue is missing, cause (tight sender gas vs code) unseparated; what-1:
    the signed path accepts only Safes with no code (EXTCODESIZE -> revert 0x6f8285aa), not ''also'' undeployed
    ones; what-2: ''a 7702 delegation keeps working'' is contradicted by the delegated replay, which reverts under
    EIP-8151; action: an undeployed Safe cannot call setPolicy; the action mu (the card was edited after this answer)'
- who: reader-16, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A YamataOneClick proxy (unverified implementation 0x06b3a623) that stores a policy for a two-owner
    Safe when both owners named in the call sign by ECDSA, only for a Safe not yet deployed. Moved from signer-upgrade-only
    (the old one-stored-signer claim was wrong) to signed-shortcut-lost, INFORMATIONAL PQ-19: a migrated owner loses
    only this signed path; once deployed, the Safe sets its policy itself. Reader corrections on the refuter''s
    objections: ''also for'' an undeployed Safe is now ''only for''; the EIP-7702 clause was dropped (the delegated
    replay reverts too); the action says to deploy the Safe first; and the refuter''s severity objection is right
    that both real approvals revert under EIP-8151 alone, which is the sender gas-limit failure now carried by the
    added row sender-gas-limits|0x6d45ce21, as ruled_out says.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover-owner1/2, cmp-owner1/2, ecrecover-site and no-1271 show an ECDSA-only check against the named owners; direct-setpolicy shows the Safe's own call sets the same policy"
  claims: "720914b0f94fd7bb14329a71561d6bd06a042586f71aa16551260968fdec8f42"
related: []
---

## What happens

This contract keeps a policy for each two-owner Safe and sets it when both owners named in the call sign with ECDSA, only for a Safe not yet deployed. An owner whose account takes real code can no longer sign here.

## Evidence

- [A policy approval](https://etherscan.io/tx/0x78b13431bf82a20ca4f7d623cf7feb53513e7cae62158c5456ae7faff02bbcf4) on 2026-11-07 recovers both owners of a Safe not yet deployed and stores its policy.
- The [code](https://etherscan.io/address/0x06b3a62361cc494e96c7052983107aebce632234#code) recovers each signature with ecrecover and has no ERC-1271 check.
- [setPolicy](https://etherscan.io/address/0x6d45ce21cbdaaabe88eff26762a08b32974bffca) sets the policy of whoever calls it, with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code (read from bytecode). Selector 0x8bbd3a19 takes an account A, owner X (arg 2), a policy address P, owner D (arg 4), an expiry, a nonce, two 65-byte signatures and Safe deployment data; it requires A to have no code and A to be the CREATE2 address of that data, whose initializer must be Safe setup (0xb63e800d). Selector 0x47ce9058 does the same for a deployed Safe, reading getOwners() and getThreshold(). Both then require exactly two owners, threshold 2, X != D and {X, D} equal to the owners, and A's nonce (mapping at slot 3). The EIP-712 digest is keccak(0x1901, slot 0 separator, keccak(typehash 0xa5c2..bd41, A, X, P, D, expiry, nonce)); the helper 0x987c17b8 returns it. OpenZeppelin's ECDSA.tryRecover calls the precompile with all gas; the first signature must recover to X, the second to D. Then the nonce is increased and the policy (P, D, expiry) is stored for A with event 0xaad435c2. setPolicy(address,address,uint64) stores the same for msg.sender with no signature (expiry in the future, both addresses non-zero). No path asks a signer with code through ERC-1271.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The old claim of one stored signer replaceable only by an upgrade: the recovered addresses are compared with the call's arguments X and D, which must be the account's two Safe owners; slot 4 holds upgradeOwner (0x2c5b3b32d3075f29b1eff92dbe2120d962074f1c, an account with no code and nonce 0), which only gates upgradeToAndCall.
- Ruled out: An ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the code; the code-size reads are on the account (the undeployed path requires it empty), on the Safe before getOwners, and in the upgrade.
- Ruled out: An unused implementation: this proxy itself took 5 approvals in the trace window and holds policies for at least four Safes, each with no code at the block.
- Ruled out: The replay with code at the first owner fails too, but it is not cited: the plain EIP-8151 run of the same transaction already fails.
- Ruled out: The approvals failing by themselves: both real approvals (0x78b13431..bcf4, 0x9f58a62b..ccba) revert when replayed under EIP-8151 with nobody migrating, and also with a 7702 delegation at the signer; their senders' limits leave about 2,170 gas over today's use. That sender gas-limit failure is the row sender-gas-limits|0x6d45ce21cbdaaabe88eff26762a08b32974bffca, not this card.

### Questions

- Which team runs this contract: its eip712Domain() names it YamataOneClick, and no verified source or team page names a team.
- Whether the Safe these accounts deploy (factory 0xef4c89216d3b663ff387bd606891a7546d954faf in the approval's data, not read here) lets an owner with real code approve the Safe's own setPolicy call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
