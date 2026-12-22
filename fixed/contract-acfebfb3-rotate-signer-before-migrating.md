---
id: contract-acfebfb3-rotate-signer-before-migrating
format: 2
title: Bridge calls stop if the witness key moves to real code before rotation
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the witness moves to real code; the admin Safe can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xacfebfb39c6811449c01b9f82c56b448a9d879da'
  code: bytecode
  code_url: https://etherscan.io/address/0xacfebfb39c6811449c01b9f82c56b448a9d879da#code
  proxy_of: '0x5c55976a6e346d6b55278100a53e461f749714e1'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 4
  basis: held
activity: {}
impact: liveness
action: Grant the witness role to a new key from the admin Safe before the current witness moves its account to
  real code.
evidence_level: bytecode
checks:
- id: execgate
  bytecode: '0x5c55976a6e346d6b55278100a53e461f749714e1'
  has: 5b5f80516020612a3a83398151915261080b81610fc256
  says: the signed bridge function first checks the caller against the role stored as a code constant (EXECUTOR_ROLE)
  for:
  - what
- id: execrole
  call: '0xacfebfb39c6811449c01b9f82c56b448a9d879da'
  fn: EXECUTOR_ROLE()(bytes32)
  is: '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  says: the executor role id, the constant the gate copies
  for:
  - what
- id: recover
  bytecode: '0x5c55976a6e346d6b55278100a53e461f749714e1'
  has: 5f6108788286610ffb565b9050610884818561102356
  says: the function recovers the signer from the digest and signature, then checks the recovered address
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0x5c55976a6e346d6b55278100a53e461f749714e1'
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: OpenZeppelin ECDSA's upper bound on s, before the call to the ecrecover precompile
  for:
  - evidence-1
  - what
- id: witness
  bytecode: '0x5c55976a6e346d6b55278100a53e461f749714e1'
  has: 5b61104d7f01e3814859e1fb52a3619fc87e5bf0e88a404a49d305aef38ab09dc39741b1a7836117af56
  says: the recovered address must hold the witness role (checkRole with the role id 0x01e3…b1a7)
  for:
  - evidence-1
  - justification
  - what
- id: witnessrole
  call: '0xacfebfb39c6811449c01b9f82c56b448a9d879da'
  fn: WITNESS_ROLE()(bytes32)
  is: '0x01e3814859e1fb52a3619fc87e5bf0e88a404a49d305aef38ab09dc39741b1a7'
  says: the witness role id the check uses
  for:
  - evidence-1
- id: typehash
  bytecode: '0x5c55976a6e346d6b55278100a53e461f749714e1'
  has: 7f427269646765286279746573206761746577617943616c6c2c75696e74323536
  says: the signed message is the EIP-712 type Bridge(bytes gatewayCall,uint256 nonce)
  for:
  - evidence-1
- id: no1271
  selector: '0x5c55976a6e346d6b55278100a53e461f749714e1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: grant
  selector: '0x5c55976a6e346d6b55278100a53e461f749714e1'
  fn: grantRole(bytes32,address)
  says: a role can be granted to a new key by the role's admin
  for:
  - action
  - justification
  - what
- id: roleadmin
  call: '0xacfebfb39c6811449c01b9f82c56b448a9d879da'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x01e3814859e1fb52a3619fc87e5bf0e88a404a49d305aef38ab09dc39741b1a7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the witness role is administered by the default admin role
  for:
  - action
  - evidence-3
  - justification
  - what
- id: haswitness
  call: '0xacfebfb39c6811449c01b9f82c56b448a9d879da'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x01e3814859e1fb52a3619fc87e5bf0e88a404a49d305aef38ab09dc39741b1a7'
  - '0x3f03f469c8cb1ede015f282a219e84016c850c8b'
  is: true
  says: 0x3f03…0c8b holds the witness role at the block
  for:
  - evidence-2
- id: witnesscode
  code: '0x3f03f469c8cb1ede015f282a219e84016c850c8b'
  is: empty
  says: the witness account has no code at the block
  for:
  - evidence-2
- id: tx1
  tx: '0xc3663fbe5d6f6ee5ae2f8c2d50da0249a05b72dc67c6c342c82adf78877a834b'
  to: '0xacfebfb39c6811449c01b9f82c56b448a9d879da'
  ok: true
  says: a signed bridge call to this proxy that succeeded
  for:
  - evidence-2
- id: digest1
  call: '0xacfebfb39c6811449c01b9f82c56b448a9d879da'
  data: '0x0a6885900000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000001a0170836920cf00000000000000000000000000000000000000000000000000000000000002a4000001ad792ebcb90000000000000000000000000000000000000000000000000000001b995b1440000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000004d4c2700000000000000000000000000000000000000000000000000000000000008d50000000000000000000000000000000000000000000000000000000000000002000000000000000000000000acfebfb39c6811449c01b9f82c56b448a9d879da000000000000000000000000acfebfb39c6811449c01b9f82c56b448a9d879da0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000833589fcd6edb6e08f4c7c32d4f71b54bda0291300000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000001b990dc8190000000000000000000000000000000000000000000000000000000000002105000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000675f8ea300000000000000000000000000000000000000000000000000000000675fe2a9d00dfeeddeadbeef765753be7f7a64d5509974b0d678e1e3149b02f400000000000000000000000000000000000000000000000000000000'
  is: '0xbf22a8357203db9495b51e778fec3a11c151d2e430a95b27211ef7d612387189'
  says: the EIP-712 digest of that transaction's gateway call and nonce
  for:
  - evidence-2
- id: rec1
  call: '0x0000000000000000000000000000000000000001'
  data: '0xbf22a8357203db9495b51e778fec3a11c151d2e430a95b27211ef7d612387189000000000000000000000000000000000000000000000000000000000000001bca0bc7ec3238b6ac04dbc72c1507ab1ff4c51dce55f6fd77881adc314b6001042b2461e7eba4544a225497f5b2ae090fa04de5b36bdbf0428f073ed24b66b8a7'
  is: '0x0000000000000000000000003f03f469c8cb1ede015f282a219e84016c850c8b'
  says: that transaction's signature over the digest recovers to 0x3f03…0c8b
  for:
  - evidence-2
- id: safeadmin
  call: '0xacfebfb39c6811449c01b9f82c56b448a9d879da'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x74ed5ed72df3bff374e4c87b8ff4bdebca954abe'
  is: true
  says: the Safe 0x74ed…4abe holds the default admin role at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: safethreshold
  call: '0x74ed5ed72df3bff374e4c87b8ff4bdebca954abe'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin Safe needs two signatures
  for:
  - action
  - evidence-3
- id: safeowners
  call: '0x74ed5ed72df3bff374e4c87b8ff4bdebca954abe'
  fn: getOwners()(address[])
  is:
  - '0xe2febd80f198f8daac35daf409a979b098755616'
  - '0xc2fcf6df3ac4c579f3a05a5c1e37ee2bb65c8328'
  - '0xb4ad366b30433fafc4b8086e478c1bb8a062435e'
  says: the admin Safe has three owners
  for:
  - notes
- id: execadmin
  call: '0xacfebfb39c6811449c01b9f82c56b448a9d879da'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the executor role is administered by the default admin role
  for:
  - evidence-3
- id: witnessgrant
  logs: '0xacfebfb39c6811449c01b9f82c56b448a9d879da'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x01e3814859e1fb52a3619fc87e5bf0e88a404a49d305aef38ab09dc39741b1a7'
  - '0x0000000000000000000000003f03f469c8cb1ede015f282a219e84016c850c8b'
  - '0x00000000000000000000000074ed5ed72df3bff374e4c87b8ff4bdebca954abe'
  from: 21412036
  to: 21412036
  count: 1
  says: the Safe granted the witness role to 0x3f03…0c8b
  for:
  - evidence-3
- id: hasexecutor
  call: '0xacfebfb39c6811449c01b9f82c56b448a9d879da'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0xd57f10d96a1b153768f6f6282c5578d09416d7ac'
  is: true
  says: 0xd57f…d7ac holds the executor role at the block
  for:
  - what
- id: execidlea
  nonce: '0xd57f10d96a1b153768f6f6282c5578d09416d7ac'
  is: 1020
  at: 23000000
  says: the executor had sent 1,020 transactions by block 23,000,000
  for:
  - what
- id: execidleb
  nonce: '0xd57f10d96a1b153768f6f6282c5578d09416d7ac'
  is: 1020
  at: 26438998
  says: the executor sent none between block 23,000,000 and block 26,438,998
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-acfebfb3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UUPS proxy (unverified implementation 0x5c55976a): executor bridge calls need an ECDSA signature
    (OZ 5 tryRecover, no ERC-1271) from a witness-role holder (0x3f03…0c8b, no code); a 2-of-3 admin Safe holds
    the role admin and can grant the witness role to a new key. PQ-17, candidate on bytecode. Admin Safe and action
    added after the first refuter; second refuter agrees. Sibling proxy 0x77c846c6… runs the same code. INFORMATIONAL
    (re-rated from LOW).'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovers with ECDSA and checks WITNESS_ROLE with no 1271 path; witness 0x3f03 has no code, and the 2-of-3 Safe holds the default admin role, which administers the witness role and can grant it"
  claims: "f1c497936e3adc7af99c1f00b2070b52b155ab9daaae777376477594d95021db"
related: []
---

## What happens

The executor's bridge calls need an ECDSA signature from a witness-role account; ERC-1271 is never asked. A witness that moves to real code stops counting until the admin Safe grants its role to a new key; EIP-7702 delegation still works. Its known executor has sent nothing since block 23,000,000.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x5c55976a6e346d6b55278100a53e461f749714e1#code) recovers the signer with ECDSA and requires it to hold the witness role.
- [A bridge call](https://etherscan.io/tx/0xc3663fbe5d6f6ee5ae2f8c2d50da0249a05b72dc67c6c342c82adf78877a834b) carries a signature that recovers to 0x3f03…0c8b, an account without code that holds the witness role.
- A 2-of-3 [Safe](https://etherscan.io/address/0x74ed5ed72df3bff374e4c87b8ff4bdebca954abe) holds the default admin role, which administers the witness and executor roles, and granted the current witness its role.

## Reviewer notes

### Mechanism

Selector 0x1318cf37 (bytes gatewayCall, bytes signature, uint256 nonce) first requires the caller to hold EXECUTOR_ROLE (0xd8aa…9e63; 0xd57f…d7ac holds it). It builds the EIP-712 digest of Bridge(bytes gatewayCall,uint256 nonce) (the view 0x0a688590 returns it), recovers the signer with OpenZeppelin 5's ECDSA.tryRecover (s-bound check, then the precompile with all remaining gas), and calls _checkRole(WITNESS_ROLE, signer). It then flips the signer's bit in a keyed nonce bitmap and passes the call on. There is no ERC-1271 path. WITNESS_ROLE (0x01e3…b1a7) is administered by DEFAULT_ADMIN_ROLE, which also gates execute(address,uint256,bytes) and _authorizeUpgrade (UUPS). grantRole and revokeRole are OpenZeppelin AccessControl, not enumerable. The deployer 0xf3b2…e863 got the default admin role at block 21,367,230 and no longer holds it; the Safe 0x74ed…4abe (Safe 1.3.0, threshold 2 of 3) holds it and granted the witness role to 0x3f03…0c8b in block 21,412,036. The executor role's admin is also the default admin role. The executor 0xd57f…d7ac has nonce 1,020 at blocks 23,000,000 and 26,438,998.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 fallback: the selector 0x1626ba7e is absent from the implementation, and recovery goes straight to tryRecover.
- Ruled out: a fixed gas amount: the precompile call forwards GAS (all remaining gas).
- Ruled out: the implementation row: 0x5c55976a… is the code behind this proxy; this card is about the proxy's own roles.
- Ruled out: the sibling proxy 0x77c846c62dc7a04cc108a5d6285ad4d1259cdf11: its EIP-1967 slot points to the same implementation at the block; its roles are its own and are not judged here.
- Ruled out: a direct path: execute(address,uint256,bytes) checks the default admin role and then makes an arbitrary call, so the admin Safe can make calls without a witness signature; the executor's signed path still breaks as described.
- Ruled out: a closed path: there is no pause or end; the executor still holds its role and the admin Safe can grant it to another account, so an idle path can restart.

### Questions

- Does any account other than 0xd57f10d96a1b153768f6f6282c5578d09416d7ac hold the executor role, and has the proxy made a signed bridge call since block 23,000,000? The RoleGranted logs for the executor role and the proxy's recent transactions answer it; the executor's nonce at block 26,438,999 read 0, which cannot be right, so the card uses block 26,438,998.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
