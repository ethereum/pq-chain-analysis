---
id: contract-000000000958-rotate-signer-before-migrating
format: 2
title: Wrapped Vanta bridge relayers must rotate keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a relayer moves its account to real code; the admin timelock can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000000000958178f32d880c9121cda1312c907a0'
  code: bytecode
  code_url: https://etherscan.io/address/0x000000000958178f32d880c9121cda1312c907a0#code
  proxy_of: '0x51cac61e9f2b51d1819e85f90fcda4becd0b1ecf'
  copies: 18
  family: 85b53618a14bb2b929124367303982fa
  upgradeable: 'yes'
  admin: '0xc2ae2bd7bb8a888d3a55a1169b6be059373e6370'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace a relayer with revokeRole and grantRole through the admin timelock before that relayer's account
  moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x51cac61e9f2b51d1819e85f90fcda4becd0b1ecf'
  has: 82805260015afa1561151157
  says: the recovery calls the ecrecover precompile (address 1) with all remaining gas, and reverts if the call
    fails
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x51cac61e9f2b51d1819e85f90fcda4becd0b1ecf'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - what
- id: no1271old
  bytecode: '0x51cac61e9f2b51d1819e85f90fcda4becd0b1ecf'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes)
  for:
  - evidence-1
  - what
- id: rolecount
  bytecode: '0x51cac61e9f2b51d1819e85f90fcda4becd0b1ecf'
  has: 5f5160206155065f395f51905f52805f526020915f5160206154465f395f51905f5260205260409160405f2054
  says: before the signature loop the code loads the relayer role constant (at code offset 0x5506) and reads that
    role's member count
  for:
  - notes
- id: rolehash
  bytecode: '0x51cac61e9f2b51d1819e85f90fcda4becd0b1ecf'
  has: e2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4
  says: the relayer role constant, keccak256("RELAYER_ROLE"), is in the implementation's code
  for:
  - evidence-1
- id: rolecheck
  bytecode: '0x51cac61e9f2b51d1819e85f90fcda4becd0b1ecf'
  has: 5b5f8481525f5160206156c65f395f51905f5288528681206001600160a01b03848116808452918a52918890205490929060ff161561471c57
  says: in the signature loop each recovered address is looked up in the role mapping; the call reverts if it lacks
    the role
  for:
  - evidence-1
  - what
- id: mintsel
  selector: '0x51cac61e9f2b51d1819e85f90fcda4becd0b1ecf'
  fn: executeMint(bytes32,address,uint256,uint256,bytes[])
  says: the implementation has executeMint, which takes a list of signatures
  for:
  - what
- id: finalsel
  selector: '0x51cac61e9f2b51d1819e85f90fcda4becd0b1ecf'
  fn: finalizeMint(bytes32)
  says: finalizeMint takes only a mint id
  for:
  - notes
- id: relayer-role
  call: '0x000000000958178f32d880c9121cda1312c907a0'
  fn: RELAYER_ROLE()(bytes32)
  is: '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  says: the relayer role id
  for:
  - notes
- id: members
  call: '0x000000000958178f32d880c9121cda1312c907a0'
  fn: getRoleMembers(bytes32)(address[])
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  is:
  - '0xecd3bc0d0dee5793fa900070dedf26bd838968b6'
  - '0xb513fcba5427478766691c046afad91233e81515'
  - '0xc3f6a4700578d8f06aa2b5a3f6f9609c66a083c6'
  says: three accounts hold the relayer role
  for:
  - what
- id: threshold
  call: '0x000000000958178f32d880c9121cda1312c907a0'
  fn: threshold()(uint256)
  is: 2
  says: the signature threshold is 2
  for:
  - what
- id: slot9
  storage: '0x000000000958178f32d880c9121cda1312c907a0'
  slot: 9
  is: 2
  says: storage slot 9, which the signature check reads, holds the threshold 2
  for:
  - notes
- id: one-sig
  call: '0x000000000958178f32d880c9121cda1312c907a0'
  data: '0x605158b436ada65ee9c4406f2484c638501f41ada6ece6f43306d91ce5fc42fc5fa9f029000000000000000000000000fb1da9cb55d3d43787f7204b5da363faae723a9b0000000000000000000000000000000000000000000000000000000011e1a2fe000000000000000000000000000000000000000000000000000000006ac9530d00000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041b341591c767bbb89ec86fb8d10d4addedd783148356e44e83d8a1b4be85a8c3277e17808202b125908b7b8772f33a171713f686aaf9e963c4966053bc3a940a81c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x592eea2aec4bc6227a735c5893e694b356738fc4'
  at: 26157045
  reverts_with: '0x12357ec6'
  says: the real mint call with only its first signature reverts
  for:
  - evidence-2
  - what
- id: two-sig
  call: '0x000000000958178f32d880c9121cda1312c907a0'
  data: '0x605158b436ada65ee9c4406f2484c638501f41ada6ece6f43306d91ce5fc42fc5fa9f029000000000000000000000000fb1da9cb55d3d43787f7204b5da363faae723a9b0000000000000000000000000000000000000000000000000000000011e1a2fe000000000000000000000000000000000000000000000000000000006ac9530d00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041b341591c767bbb89ec86fb8d10d4addedd783148356e44e83d8a1b4be85a8c3277e17808202b125908b7b8772f33a171713f686aaf9e963c4966053bc3a940a81c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041c76bf8c228d0b53080ac9f6876af2ac7d3cca9664af99495b2e5871e2e9554db0858984c19cbac73af67ec90362685fa8948cab5390268e0897f24fbee46d12e1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x592eea2aec4bc6227a735c5893e694b356738fc4'
  at: 26157045
  is: 0x
  says: the same call with its first two signatures succeeds
  for:
  - evidence-2
  - what
- id: mint-tx
  tx: '0xd5f9aa1216e165ed70ef20f7c8cd43dc2fa80b045c1ad9b88213d2f4451c3a20'
  to: '0x000000000958178f32d880c9121cda1312c907a0'
  ok: true
  says: a real executeMint with three signatures succeeded
  for:
  - evidence-2
- id: minted
  logs: '0x00000000dbc7c4dd9ca7755e8031a3c7eb3237a0'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000fb1da9cb55d3d43787f7204b5da363faae723a9b'
  from: 26157046
  to: 26157046
  count: 1
  says: that transaction minted the wrapped token to the recipient
  for:
  - evidence-2
  - what
- id: wtoken
  call: '0x000000000958178f32d880c9121cda1312c907a0'
  fn: wpearl()(address)
  is: '0x00000000dbc7c4dd9ca7755e8031a3c7eb3237a0'
  says: the token the bridge mints
  for:
  - what
- id: token-name
  call: '0x00000000dbc7c4dd9ca7755e8031a3c7eb3237a0'
  fn: name()(string)
  is: Subnet Bridge Wrapped Vanta
  says: the token is Subnet Bridge Wrapped Vanta
  for:
  - what
- id: sender-norole
  call: '0x000000000958178f32d880c9121cda1312c907a0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  - '0x592eea2aec4bc6227a735c5893e694b356738fc4'
  is: false
  says: 'the account that sent the mint holds no relayer role: the signatures authorize the mint, not the caller'
  for:
  - notes
- id: relcode1
  code: '0xecd3bc0d0dee5793fa900070dedf26bd838968b6'
  is: empty
  says: relayer 0xecd3bc0d0dee5793fa900070dedf26bd838968b6 has no code
  for:
  - notes
- id: relcode2
  code: '0xb513fcba5427478766691c046afad91233e81515'
  is: empty
  says: relayer 0xb513fcba5427478766691c046afad91233e81515 has no code
  for:
  - notes
- id: relcode3
  code: '0xc3f6a4700578d8f06aa2b5a3f6f9609c66a083c6'
  is: empty
  says: relayer 0xc3f6a4700578d8f06aa2b5a3f6f9609c66a083c6 has no code
  for:
  - notes
- id: role-admin
  call: '0x000000000958178f32d880c9121cda1312c907a0'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the relayer role is administered by the default admin role
  for:
  - action
  - justification
  - what
- id: admin-holds
  call: '0x000000000958178f32d880c9121cda1312c907a0'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc2ae2bd7bb8a888d3a55a1169b6be059373e6370'
  is: true
  says: the admin contract holds the default admin role
  for:
  - action
  - justification
  - what
- id: defadmin
  call: '0x000000000958178f32d880c9121cda1312c907a0'
  fn: defaultAdmin()(address)
  is: '0xc2ae2bd7bb8a888d3a55a1169b6be059373e6370'
  says: the default admin is the admin contract
  for:
  - notes
- id: grant-sim
  call: '0x000000000958178f32d880c9121cda1312c907a0'
  data: '0x2f2ff15de2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc40000000000000000000000000000000000000000000000000000000000000001'
  from: '0xc2ae2bd7bb8a888d3a55a1169b6be059373e6370'
  is: 0x
  says: a grant of the relayer role from the admin contract succeeds
  for:
  - action
  - justification
  - what
- id: grant-other
  call: '0x000000000958178f32d880c9121cda1312c907a0'
  data: '0x2f2ff15de2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc40000000000000000000000000000000000000000000000000000000000000001'
  from: '0x05b453b2610ba71847dade9b45b5a049bd8f5115'
  reverts_with: '0xe2517d3f'
  says: the same grant from another account reverts as unauthorized
  for:
  - notes
- id: tl-delay
  call: '0xc2ae2bd7bb8a888d3a55a1169b6be059373e6370'
  fn: getMinDelay()(uint256)
  is: 0
  says: the admin timelock's minimum delay is zero
  for:
  - notes
- id: tl-proposer
  call: '0xc2ae2bd7bb8a888d3a55a1169b6be059373e6370'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0x05b453b2610ba71847dade9b45b5a049bd8f5115'
  is: true
  says: this account holds the timelock's proposer role
  for:
  - action
  - what
- id: tl-open-exec
  call: '0xc2ae2bd7bb8a888d3a55a1169b6be059373e6370'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0x0000000000000000000000000000000000000000'
  is: true
  says: anyone may execute a scheduled timelock operation
  for:
  - notes
- id: proposer-eoa
  code: '0x05b453b2610ba71847dade9b45b5a049bd8f5115'
  is: empty
  says: the proposer is an account without code
  for:
  - notes
- id: proposer-nonce
  nonce: '0x05b453b2610ba71847dade9b45b5a049bd8f5115'
  min: 72
  says: the proposer has sent at least 72 transactions
  for:
  - notes
- id: tl-tx
  tx: '0xdd00b86bc1b92c206abcd402adcfa2493b5e25de39c329bc9748f2a5c9361727'
  to: '0xc2ae2bd7bb8a888d3a55a1169b6be059373e6370'
  ok: true
  says: the timelock executed an operation at block 26,157,290
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-12c907a0-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: executeMint (selector 0x605158b4) builds an EIP-712 digest, reads the threshold (storage slot
    9, now 2) and the relayer role''s member count (3), then for each signature calls the ecrecover precompile with
    all remaining gas through an ECDSA helper that reverts on a zero result, and reverts unless the recovered address
    holds RELAYER_ROLE. Re-running the real mint at the block before it: one signature reverts with 0x12357ec6,
    two succeed. The three relayers are accounts without code. INFORMATIONAL PQ-17 (was LOW); a candidate on bytecode
    evidence, as the author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that pass at the block (ecrecover with no ERC-1271, the relayer role check, the 2-of-3 replay, the role admin held by the timelock, a grant simulation); a relayer key that the admin can rotate fits PQ-17 INFORMATIONAL with impact liveness."
  claims: "8a6f305b1fbde1bd8af0a0e7534b79e9d405dc50958e92172b3c19e902556c01"
related: []
---

## What happens

This bridge mints Wrapped Vanta when signatures of at least two of the three relayer keys are given. A relayer whose account takes real code no longer counts; an EIP-7702 delegation keeps working. The admin timelock can replace relayers.

## Evidence

- [Its code](https://etherscan.io/address/0x51cac61e9f2b51d1819e85f90fcda4becd0b1ecf#code) recovers each signature with ecrecover and checks the relayer role; no ERC-1271.
- [A real mint](https://etherscan.io/tx/0xd5f9aa1216e165ed70ef20f7c8cd43dc2fa80b045c1ad9b88213d2f4451c3a20) succeeded; re-run with its first signature only, it reverts; with two, it succeeds.

## Reviewer notes

### Mechanism

executeMint (selector 0x605158b4) builds an EIP-712 digest, reads the threshold (storage slot 9, now 2) and the relayer role's member count (3), then for each signature calls the ecrecover precompile with all remaining gas through an ECDSA helper that reverts on a zero result, and reverts unless the recovered address holds RELAYER_ROLE. Re-running the real mint at the block before it: one signature reverts with 0x12357ec6, two succeed. The three relayers are accounts without code. RELAYER_ROLE is administered by the default admin role, held by the admin timelock (minimum delay 0, open executor); a proposer is an account without code that has sent at least 72 transactions, and the timelock executed an operation at block 26,157,290. A grant of the relayer role from the timelock succeeds; from another account it reverts as unauthorized. If a relayer's account takes real code, its signature makes the mint revert; with two of three, the other two still reach the threshold.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: an ERC-1271 path for relayers with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation.
- Ruled out: a fixed gas amount for the recovery: the precompile call gets all remaining gas.
- Ruled out: an unused implementation: this address is the proxy users call, and a real mint through it succeeded.
- Ruled out: a direct mint by the caller: the account that sent the real mint holds no relayer role, so the signatures authorize it; finalizeMint takes only a mint id.
- Ruled out: a signature another party already acted on (rechecked later): relayers sign after a deposit, and the other relayers' signatures still reach the threshold, so a relayer that migrates can be left out.

### Questions

- Do the cancel (selector 0x667d46aa) and refund (selector 0x05201b7a) paths also take relayer signatures? The decompiled code is incomplete there.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
