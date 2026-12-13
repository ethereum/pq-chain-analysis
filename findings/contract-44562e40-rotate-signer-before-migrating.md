---
id: contract-44562e40-rotate-signer-before-migrating
format: 2
title: Staking contract's oracle and admin keys must rotate before taking real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a key holder moves to real code; three admins can replace an oracle or admin
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44562e4077c98a83b410074112b4601d161b8366'
  code: bytecode
  code_url: https://etherscan.io/address/0x44562e4077c98a83b410074112b4601d161b8366#code
  copies: 1
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant a new oracle signer or admin key with three admin signatures before moving that key's account to real
  code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x44562e4077c98a83b410074112b4601d161b8366'
  has: 82805260015afa1561555a57
  says: the code calls the ecrecover precompile (address 1) with all remaining gas, the only recovery in the code
  for:
  - evidence-1
  - what
- id: ozs
  bytecode: '0x44562e4077c98a83b410074112b4601d161b8366'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the recovery is OpenZeppelin's ECDSA library (its upper bound on s), which reverts when nothing is recovered
  for:
  - what
- id: no1271
  bytecode: '0x44562e4077c98a83b410074112b4601d161b8366'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: no1271old
  bytecode: '0x44562e4077c98a83b410074112b4601d161b8366'
  has: 20c13b0b
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: slotbase
  bytecode: '0x44562e4077c98a83b410074112b4601d161b8366'
  has: 59f33120d5cf0b43c9189916b0b2a9c5d3144a010273f7ec65ef38a66c81b2d2
  says: the code holds keccak256(ORACLE_SIGNER_ROLE, 1), the storage base of the oracle signer role's members
  for:
  - what
- id: claimsig
  bytecode: '0x44562e4077c98a83b410074112b4601d161b8366'
  has: 5b90929192615457565b6001600160a01b03166000908152600080516020615573833981519152602052604090205460ff16
  says: in the claim function (selector 0xf8383932, from 0x0367) the recovered address is looked up in the oracle
    signer role
  for:
  - evidence-1
  - what
- id: stakesig
  bytecode: '0x44562e4077c98a83b410074112b4601d161b8366'
  has: 61098081612b12565b6001600160a01b03166000908152600080516020615573833981519152602052604090205460ff16
  says: in the payable stake function (selector 0x2d5d6540, from 0x1ed9) the recovered address is looked up in the
    oracle signer role
  for:
  - evidence-1
  - what
- id: randomsig
  call: '0x44562e4077c98a83b410074112b4601d161b8366'
  data: '0xecf3fc3e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006afd0f87000000000000000000000000000000000000000000000000000000006afd10b3000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x8baa579f'
  says: view 0xecf3fc3e, which recovers like stake and claim, refuses a non-oracle key's signature with InvalidSignature()
  for:
  - evidence-1
  - what
- id: oracle
  call: '0x44562e4077c98a83b410074112b4601d161b8366'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf300c5926452e34c1fc830d264dd5147d4402d86b0bc3b7cdfb18f90a669977a'
  - '0x752b33f83dee829ab33fb8b7df7986639ab738e7'
  is: true
  says: 0x752b…38e7 holds the oracle signer role
  for:
  - what
- id: oraclecode
  code: '0x752b33f83dee829ab33fb8b7df7986639ab738e7'
  is: empty
  says: the oracle signer is an account without code
  for:
  - notes
- id: admincount
  call: '0x44562e4077c98a83b410074112b4601d161b8366'
  fn: adminCount()(uint256)
  is: 6
  says: six admins
  for:
  - what
- id: threshold
  call: '0x44562e4077c98a83b410074112b4601d161b8366'
  fn: approvalThreshold()(uint256)
  is: 3
  says: three admin signatures are needed
  for:
  - action
  - justification
  - what
- id: notadmin
  call: '0x44562e4077c98a83b410074112b4601d161b8366'
  data: '0x4f461a330000000000000000000000000000000000000000000000000000000000000003f300c5926452e34c1fc830d264dd5147d4402d86b0bc3b7cdfb18f90a669977a000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041144d2c0dfa2d656b9f6736754f15f806b19484bf79e1137610484e3255f5c727642d4e9ee513301ff0f7ab76dadd6bb85dfdda9972dda8c9c92d6b3c890e7ac61c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411f8a265b5470305dcc06f664b50ed433ebbacae3732fbf9a8b4f39dfecec725e5f18a41293ad0070a2ae7ebdb7d417edd9c0531dbe1e2171a18396cdd5643b461c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x7bfa4b9f'
  says: the admin-action function (selector 0x4f461a33) refuses three signatures of keys that are not admins with
    NotAdmin()
  for:
  - what
- id: dispatch
  bytecode: '0x44562e4077c98a83b410074112b4601d161b8366'
  has: 60038103611c755750611c4b90614c70565b600414611c825750611be8565b611c8b90614e7c56
  says: in the admin-action function, action 3 jumps to the routine that grants the oracle signer role and action
    4 to the one that revokes it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: addadmin
  bytecode: '0x44562e4077c98a83b410074112b4601d161b8366'
  has: 5b60018103611bf35750611bd890614d89565b50611be4600754612c08565b6007555b
  says: in the admin-action function, action 1 runs the add-admin routine and raises adminCount (slot 7)
  for:
  - action
  - justification
  - what
- id: grantoracle
  bytecode: '0x44562e4077c98a83b410074112b4601d161b8366'
  has: 7ff300c5926452e34c1fc830d264dd5147d4402d86b0bc3b7cdfb18f90a669977a9060ff16614cfa57808352600160205260408320
  says: the routine at 0x4c70 sets the oracle signer role for the account given
  for:
  - action
  - evidence-2
  - what
- id: granttx
  tx: '0xb67121232d055f22cd8ab9bf5e41c4f207d8830e5545adbd44cb31cb0d02b58f'
  to: '0x44562e4077c98a83b410074112b4601d161b8366'
  ok: true
  says: a real admin action (selector 0x4f461a33, action 5) relayed with three admin signatures succeeded
  for:
  - evidence-2
  - justification
  - what
- id: grantlog
  logs: '0x44562e4077c98a83b410074112b4601d161b8366'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 25091456
  to: 25091456
  count: 1
  says: that action emitted RoleGranted for 0x2716…aab3
  for:
  - evidence-2
- id: claimon
  call: '0x44562e4077c98a83b410074112b4601d161b8366'
  fn: claimEnabled()(bool)
  is: true
  says: claims are enabled at the block
  for:
  - notes
- id: admin1
  call: '0x44562e4077c98a83b410074112b4601d161b8366'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x113e7dcf647df0f5269873e62f6440d86e7cd3df'
  is: true
  says: 0x113e7dcf647df0f5269873e62f6440d86e7cd3df holds the admin role
  for:
  - notes
- id: admincode1
  code: '0x113e7dcf647df0f5269873e62f6440d86e7cd3df'
  is: empty
  says: admin 0x113e7dcf647df0f5269873e62f6440d86e7cd3df has no code
  for:
  - notes
- id: admin2
  call: '0x44562e4077c98a83b410074112b4601d161b8366'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x2c9c704d369610a50337d5efacb12c5c7f51cdfc'
  is: true
  says: 0x2c9c704d369610a50337d5efacb12c5c7f51cdfc holds the admin role
  for:
  - notes
- id: admincode2
  code: '0x2c9c704d369610a50337d5efacb12c5c7f51cdfc'
  is: empty
  says: admin 0x2c9c704d369610a50337d5efacb12c5c7f51cdfc has no code
  for:
  - notes
- id: admin3
  call: '0x44562e4077c98a83b410074112b4601d161b8366'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x736e8f8911859853fddf6beee2659ae4803921e2'
  is: true
  says: 0x736e8f8911859853fddf6beee2659ae4803921e2 holds the admin role
  for:
  - notes
- id: admincode3
  code: '0x736e8f8911859853fddf6beee2659ae4803921e2'
  is: empty
  says: admin 0x736e8f8911859853fddf6beee2659ae4803921e2 has no code
  for:
  - notes
- id: admin4
  call: '0x44562e4077c98a83b410074112b4601d161b8366'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x2fedd83c5f696c4fea3221dc3f34f5f2e17c4755'
  is: true
  says: 0x2fedd83c5f696c4fea3221dc3f34f5f2e17c4755 holds the admin role
  for:
  - notes
- id: admincode4
  code: '0x2fedd83c5f696c4fea3221dc3f34f5f2e17c4755'
  is: empty
  says: admin 0x2fedd83c5f696c4fea3221dc3f34f5f2e17c4755 has no code
  for:
  - notes
- id: admin5
  call: '0x44562e4077c98a83b410074112b4601d161b8366'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xbe24c65d9e3e4eda9f2d12678fd7bf647e2bacf0'
  is: true
  says: 0xbe24c65d9e3e4eda9f2d12678fd7bf647e2bacf0 holds the admin role
  for:
  - notes
- id: admincode5
  code: '0xbe24c65d9e3e4eda9f2d12678fd7bf647e2bacf0'
  is: empty
  says: admin 0xbe24c65d9e3e4eda9f2d12678fd7bf647e2bacf0 has no code
  for:
  - notes
- id: admin6
  call: '0x44562e4077c98a83b410074112b4601d161b8366'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xb628bcd895977a19a7bc940d7419204854235016'
  is: true
  says: 0xb628bcd895977a19a7bc940d7419204854235016 holds the admin role
  for:
  - notes
- id: admincode6
  code: '0xb628bcd895977a19a7bc940d7419204854235016'
  is: empty
  says: admin 0xb628bcd895977a19a7bc940d7419204854235016 has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-44562e40, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0x44562e40 is an unverified staking contract (EIP-712 name MultipleStakeV3)
    whose stakes and claims need an ECDSA signature from the oracle signer role holder 0x752b..38e7 (no code), with
    no ERC-1271 and all gas forwarded; three of six code-less admin keys can grant a new oracle key and revoke the
    old one (actions 3 and 4 of 0x4f461a33). grantRole itself needs DEFAULT_ADMIN_ROLE, which nobody known holds,
    so the old note was wrong about the rotation path. PQ-17 migration notice, INFORMATIONAL, liveness. Whether
    endStake returns funds without an oracle signature stays an open question, so it stays a candidate. The refuter
    agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show oracle-role ECDSA recovery without ERC-1271 on stake/claim, a 3-of-6 admin threshold, and actions 3/4 granting/revoking the oracle; tx 0xb671\u2026 carried 3 signatures"
  claims: "9373ca37df88048c508fe0ab9c70100d9e6b161616922e466210a3ba40789533"
related: []
---

## What happens

Stakes and claims need an ECDSA signature from a key with the oracle signer role; admin actions need three of six admin keys. A key whose account takes real code stops counting; an EIP-7702 delegation keeps working. Three admins can grant a new oracle key or replace an admin.

## Evidence

- The [bytecode](https://etherscan.io/address/0x44562e4077c98a83b410074112b4601d161b8366#code) recovers each signature with ECDSA and checks the signer's role; a non-oracle signature gets InvalidSignature.
- [An admin action](https://etherscan.io/tx/0xb67121232d055f22cd8ab9bf5e41c4f207d8830e5545adbd44cb31cb0d02b58f) granted a role on three admin signatures; its actions 3 and 4 grant and revoke the oracle signer.

## Reviewer notes

### Mechanism

Unverified code; its EIP-712 domain is MultipleStakeV3, version 1, with OpenZeppelin AccessControl. Every recovery goes through one OpenZeppelin ECDSA routine (precompile call at 0x5536, all gas). Claim (0xf8383932) and stake (0x2d5d6540, payable) recover the signer and read _roles[ORACLE_SIGNER_ROLE][signer] through the precomputed base keccak256(role, 1) = 0x59f3...b2d2; the view 0xecf3fc3e does the same and reverts InvalidSignature(). Admin actions (0x4f461a33 and others taking bytes[]) recover each signature, require the admin role (NotAdmin()) and at least approvalThreshold signatures (NotEnoughSignatures()), sign over adminNonce, then dispatch: 1 add admin, 2 remove admin, 3 grant oracle signer, 4 revoke it, 5 grant a role, 6 revoke a role. Constructor granted ADMIN_ROLE to six EOAs and ORACLE_SIGNER_ROLE to 0x752b...38e7; all seven admin actions (adminNonce 7) ran in blocks 25,091,377 to 25,091,476.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: A fixed gas amount: the precompile call forwards all remaining gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: A signature another party holds and relies on: oracle signatures expire within MAX_SIG_WINDOW (600 s), so a user asks again after a rotation.
- Ruled out: Not in use: claimEnabled is true; a stake (tx 0xa5e413d5...4619, block 25,093,298) and a claim (tx 0x3780e691...9c35, block 25,105,639) went through other contracts to this one; no call in the 90 days to the block.
- Ruled out: grantRole and revokeRole need DEFAULT_ADMIN_ROLE; hasRole(DEFAULT_ADMIN_ROLE) is false at the block for the deployer, the six admins and the oracle signer; the constructor's logs grant only ADMIN_ROLE and ORACLE_SIGNER_ROLE.

### Questions

- Can a staker get staked funds back without an oracle signature (endStake, 0x20e9ab12, was not read)? This decides whether a migrated oracle key with no replacement would lock funds rather than stop service.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
