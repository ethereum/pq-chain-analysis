---
id: contract-a0c7b3a3-rotate-signer-before-migrating
format: 2
title: Signed call depends on an account that holds a role
status: candidate
severity: INFORMATIONAL
justification: The role holder must hand the role on before its account moves to real code; the owner address can
  grant it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa0c7b3a372468d7fef440edbf0db576e1208effe'
  code: bytecode
  code_url: https://etherscan.io/address/0xa0c7b3a372468d7fef440edbf0db576e1208effe#code
  proxy_of: '0x061fe7d8486d415e299b359c8d07c43fb0b60a46'
  copies: 1
  upgradeable: 'no'
  admin: '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0xa0c7b3a372468d7fef440edbf0db576e1208effe'
  has: 061fe7d8486d415e299b359c8d07c43fb0b60a46
  says: the runtime code of this address embeds the address 0x061fe7d8486d415e299b359c8d07c43fb0b60a46 (an EIP-1167
    clone)
  for:
  - notes
- id: sel-signed
  selector: '0x061fe7d8486d415e299b359c8d07c43fb0b60a46'
  fn: redeem(address,uint256,uint256,uint256,bytes)
  says: the code of the address this clone points to (0x061fe7d8486d415e299b359c8d07c43fb0b60a46) has a function
    with selector 0xe1d73339
  for:
  - what
- id: sel-grant
  selector: '0x061fe7d8486d415e299b359c8d07c43fb0b60a46'
  fn: grantRole(bytes32,address)
  says: the code of the address this clone points to (0x061fe7d8486d415e299b359c8d07c43fb0b60a46) has a function
    with selector 0x2f2ff15d
  for:
  - evidence-2
- id: sel-paused
  selector: '0x061fe7d8486d415e299b359c8d07c43fb0b60a46'
  fn: paused()
  says: the code of the address this clone points to (0x061fe7d8486d415e299b359c8d07c43fb0b60a46) has a function
    with selector 0x5c975abb
  for:
  - what
- id: paused
  call: '0xa0c7b3a372468d7fef440edbf0db576e1208effe'
  fn: paused()(bool)
  is: false
  says: the call to the function with selector 0x5c975abb returns false at the block
  for:
  - what
- id: owner-read
  call: '0xa0c7b3a372468d7fef440edbf0db576e1208effe'
  fn: owner()(address)
  is: '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
  says: owner() returns 0x8d980b3f2f25e84bde1d1f3446c0292642efed13 at the block
  for:
  - evidence-2
- id: has-role
  call: '0xa0c7b3a372468d7fef440edbf0db576e1208effe'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xba6cf9a243609be5b506bde0c94ab6a3afebf8b7'
  is: true
  says: the account 0xba6cf9a243609be5b506bde0c94ab6a3afebf8b7 holds role 0x9f2df0fe... at the block
  for:
  - justification
  - what
- id: grant-log
  logs: '0xa0c7b3a372468d7fef440edbf0db576e1208effe'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  from: 19320534
  to: 19320534
  has: 000000000000000000000000ba6cf9a243609be5b506bde0c94ab6a3afebf8b7
  says: a log of the role-grant event for role 0x9f2df0fe... in block 19,320,534 names this account
  for:
  - evidence-1
  - what
- id: holder-code
  code: '0xba6cf9a243609be5b506bde0c94ab6a3afebf8b7'
  is: empty
  says: the account has no code at the block
  for:
  - what
- id: holder-nonce
  nonce: '0xba6cf9a243609be5b506bde0c94ab6a3afebf8b7'
  is: 0
  says: the account has sent no transaction at the block
  for:
  - what
- id: diff-valid
  call: '0xa0c7b3a372468d7fef440edbf0db576e1208effe'
  data: '0xe1d73339000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000417b36983eaea0fb1ecf72656be15e95e4aa496833caaea2cab67e7af2c120f06f1af99dac995adedad9f9d414709a8e3f5942a4cc2ad3d470c8488927626382cb1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
  override:
    '0xa0c7b3a372468d7fef440edbf0db576e1208effe':
      stateDiff:
        '0x4720074693d8454764d1edff152f2f2e35a30c44f4a988539593d7573679645e': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the 0xe1d73339 call from the owner address, with a signature by a throwaway key that is given role 0x9f2df0fe...,
    returns without revert
  for:
  - what
- id: diff-wrongsig
  call: '0xa0c7b3a372468d7fef440edbf0db576e1208effe'
  data: '0xe1d73339000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041606856feb4bbc87825b3d665000848ce8ca2fbb978365fb8683a72929d0d8c1671009600c0ef1fd206cc8b8f2e10f9197340d5c577b3ed5bbaf5efb094aa26a61b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
  override:
    '0xa0c7b3a372468d7fef440edbf0db576e1208effe':
      stateDiff:
        '0x4720074693d8454764d1edff152f2f2e35a30c44f4a988539593d7573679645e': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'RMX: Invalid signature'
  says: 'the same call with a signature by another throwaway key, and the same override, reverts with RMX: Invalid
    signature'
  for:
  - what
- id: diff-norole
  call: '0xa0c7b3a372468d7fef440edbf0db576e1208effe'
  data: '0xe1d73339000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000417b36983eaea0fb1ecf72656be15e95e4aa496833caaea2cab67e7af2c120f06f1af99dac995adedad9f9d414709a8e3f5942a4cc2ad3d470c8488927626382cb1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
  reverts_with: 'RMX: Invalid signature'
  says: 'the same call with the first key''s signature and no override reverts with RMX: Invalid signature'
  for:
  - what
- id: grant-owner
  call: '0xa0c7b3a372468d7fef440edbf0db576e1208effe'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000f7ee659fd3307d7096b85d4196128daad318a7ec'
  from: '0x8d980b3f2f25e84bde1d1f3446c0292642efed13'
  is: 0x
  says: the call with selector 0x2f2ff15d for role 0x9f2df0fe... and a throwaway address, sent from the owner address,
    returns without revert
  for:
  - evidence-2
  - justification
- id: grant-other
  call: '0xa0c7b3a372468d7fef440edbf0db576e1208effe'
  data: '0x2f2ff15d9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6000000000000000000000000f7ee659fd3307d7096b85d4196128daad318a7ec'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: the same call sent from an unrelated address reverts
  for:
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa0c7b3a3, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The role holder must hand the role on before its account moves to real code;
    the owner address can grant it. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: diff-valid/wrongsig/norole show only a role holder's signature passes, has-role, grant-log, holder-code, holder-nonce, paused, grant-owner and grant-other read the rest."
  claims: "2fc7a2030ea62d9d923f2ba434f04b320ea89c059a864f8476485e991125f90c"
related: []
---

## What happens

The function with selector 0xe1d73339 accepts a signature from an account holding role 0x9f2df0fe. Account 0xba6cf9a243609be5b506bde0c94ab6a3afebf8b7 holds it, has no code and has sent no transaction. paused() reads false.

## Evidence

- [The role grant](https://etherscan.io/tx/0x56d66d7af318f14a39603832ccb0dafe791aeb09485d9770a3e45870d434d767) in block 19,320,534 names this account.
- The owner address can call the function with selector 0x2f2ff15d to give the role to another address; an unrelated address cannot. [Code](https://etherscan.io/address/0xa0c7b3a372468d7fef440edbf0db576e1208effe#code)

## Reviewer notes

### Mechanism

clone shows the code runs the implementation; diff-valid, diff-wrongsig and diff-norole show a signature by a throwaway key passes only when that key holds the role; has-role and grant-log name the holder; holder-code and holder-nonce read it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a role-free signed path: diff-norole reverts with RMX: Invalid signature for a key without the role.

### Questions

- Not read: every guard of the function with selector 0xe1d73339 (who may call it, the freeze check on its first argument, the expiry argument, the part after the signature check).
- Not read: whether the signature check asks an account with real code through ERC-1271; the call carries no signer address, and no source is verified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
