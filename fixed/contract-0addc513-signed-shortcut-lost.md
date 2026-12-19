---
id: contract-0addc513-signed-shortcut-lost
format: 2
title: The Best Token holders whose accounts take real code lose the signed permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed permit path, and only by moving its account to real code; a direct
  approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0addc513e3a5af71681e0f75dbbbaada4876e3b7'
  project: tokenworks
  code: bytecode
  code_url: https://etherscan.io/address/0x0addc513e3a5af71681e0f75dbbbaada4876e3b7#code
  copies: 9
  family: 154fccdc68ffeb58a9556d65fca46a5c
  upgradeable: 'no'
  admin: '0x1556bbddde99e77e88a7e547c7f6567a77a7aa78'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 46
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: clone
  code: '0x0addc513e3a5af71681e0f75dbbbaada4876e3b7'
  is: contract
  bytes: 44
  says: the address runs 44 bytes of its own runtime code
  for:
  - evidence-3
- id: clone-code
  bytecode: '0x0addc513e3a5af71681e0f75dbbbaada4876e3b7'
  has: 73d82d1528020c35d4647aac3f555f5c0abf56d1315af4
  says: the code pushes 0xd82d1528020c35d4647aac3f555f5c0abf56d131 as a constant and delegatecalls it with all gas,
    so every call runs that code
  for:
  - evidence-3
  - upgradeable
- id: impl-slot
  storage: '0x0addc513e3a5af71681e0f75dbbbaada4876e3b7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is zero, so the target is fixed in the 44 bytes and no admin can point
    the address at other code
  for:
  - upgradeable
- id: permit-sel
  selector: '0xd82d1528020c35d4647aac3f555f5c0abf56d131'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has the EIP-2612 permit entry
  for:
  - action
  - evidence-3
  - what
- id: approve-sel
  selector: '0xd82d1528020c35d4647aac3f555f5c0abf56d131'
  fn: approve(address,uint256)
  says: the code that runs has a direct approve entry
  for:
  - evidence-2
  - evidence-3
  - what
- id: permit-ok
  call: '0x0addc513e3a5af71681e0f75dbbbaada4876e3b7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000
  - 1894969479
  - 28
  - '0xccb305186efd075cf7027735506b850d2187ff466197ebc417ad9e32ae30861c'
  - '0x71db675e30c0554e43fcae79e9e1680474fab93cb7b86ff9770a25db42fcb75f'
  from: '0x00000000000000000000000000000000000000a1'
  is: 0x
  says: a valid permit signature for a test key, sent by another account, passes at the block, so permit checks
    the owner argument, not the caller
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x0addc513e3a5af71681e0f75dbbbaada4876e3b7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000
  - 1894969479
  - 28
  - '0xccb305186efd075cf7027735506b850d2187ff466197ebc417ad9e32ae30861c'
  - '0x71db675e30c0554e43fcae79e9e1680474fab93cb7b86ff9770a25db42fcb75f'
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: '0xddafbaef'
  says: the same signature under another holder is refused with the contract's InvalidPermit error
  for:
  - evidence-1
  - justification
- id: approve-ok
  call: '0x0addc513e3a5af71681e0f75dbbbaada4876e3b7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 5
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: an account approves a spender by calling directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-code
  call: '0x0addc513e3a5af71681e0f75dbbbaada4876e3b7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 5
  from: '0x00000000000000000000000000000000000000a1'
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x00'
  is: true
  says: an account that holds code approves a spender by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  bytecode: '0xd82d1528020c35d4647aac3f555f5c0abf56d131'
  has: 60015afa
  says: the one ecrecover call is given all remaining gas (PUSH1 1, GAS, STATICCALL), not a fixed amount
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xd82d1528020c35d4647aac3f555f5c0abf56d131'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xd82d1528020c35d4647aac3f555f5c0abf56d131'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-3
  - what
- id: invalid-permit
  bytecode: '0xd82d1528020c35d4647aac3f555f5c0abf56d131'
  has: ddafbaef
  says: the code carries the InvalidPermit error that a mismatched holder reverts with
  for:
  - evidence-1
- id: approve-store
  bytecode: '0xd82d1528020c35d4647aac3f555f5c0abf56d131'
  has: 335f52806034600c2055
  says: approve hashes the caller into the storage key it writes (CALLER, SHA3, SSTORE)
  for:
  - evidence-2
- id: approve-log
  bytecode: '0xd82d1528020c35d4647aac3f555f5c0abf56d131'
  has: 337f8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b92560205fa3
  says: approve emits the ERC-20 Approval event with the caller as its first indexed owner
  for:
  - evidence-2
- id: domain
  call: '0x0addc513e3a5af71681e0f75dbbbaada4876e3b7'
  fn: DOMAIN_SEPARATOR()(bytes32)
  args: []
  is: '0xa9dedde6f0b2b08e23f70a7449487c4f5cf3843074ef61f01710546809789a2e'
  says: the domain separator the token computes for itself, which the test permit signature is hashed under
  for:
  - notes
- id: tx-approve
  tx: '0x80916ee267f6568525adb6976d41241dec99920e5fd03ce8b8d1ed709f8a31f4'
  to: '0x0addc513e3a5af71681e0f75dbbbaada4876e3b7'
  ok: true
  says: a holder's approve call on this token succeeded
  for:
  - evidence-2
- id: log-approve
  logs: '0x0addc513e3a5af71681e0f75dbbbaada4876e3b7'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  topics:
  - '0x0000000000000000000000008b63b361ea078c566e0c3760cad4d53ad069bd1b'
  from: 25850276
  to: 25850276
  count: 1
  says: that call emitted Approval with the holder as the owner
  for:
  - evidence-2
- id: handler
  call: '0x0addc513e3a5af71681e0f75dbbbaada4876e3b7'
  fn: GLOBAL_DISTRIBUTION_HANDLER()(address)
  args: []
  is: '0xdf99bd1218e7eb288cffecf9775385167bb09b2d'
  says: the token names 0xdf99bd1218e7eb288cffecf9775385167bb09b2d as its global distribution handler
  for:
  - project
- id: team
  source: '0xdf99bd1218e7eb288cffecf9775385167bb09b2d'
  file: src/GlobalDistributorHandler.sol
  line: 7
  has: /// @author TokenWorks (https://token.works/)
  says: the verified source of that handler names TokenWorks as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0addc513, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The Best Token (44-byte constant-delegate clone of 0xd82d1528, 8,586 bytes, 9 addresses share the
    code): the only signed path is EIP-2612 permit, which recovers the signature with ECDSA and compares it with
    the owner argument, not the caller; approve is a direct path for the same allowance and works from an account
    with code (state override), and neither ERC-1271 selector nor EIP-3009 is present. Kept PQ-19, INFORMATIONAL:
    a holder that takes real code loses only the signed shortcut, and nothing is locked. Fix: tell holders to call
    approve directly once their account has code. Corrections: none; the refuter''s independent disassembly found
    one precompile call inside permit and no second signed function.'
- who: "reader-70"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the 44-byte constant-delegate clone and its target, permit's selector and a passing permit for its owner, a refused permit under another owner, a passing direct approve from an account with code, both ERC-1271 selectors absent, the all-gas ecrecover, the EIP-1967 slot zero, and the approve transaction with its log. PQ-19 INFORMATIONAL follows: only the signed shortcut is lost, by the holder's own migration, and approve still works."
  claims: "c1b58e02f5c7d278d7adcaa2c21542ead61aa4278c5613d04224dbf76c32c23d"
related: []
---

## What happens

The token lets a holder set a spender's allowance with an off-chain ECDSA signature (permit) or by calling approve directly. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x0addc513e3a5af71681e0f75dbbbaada4876e3b7#code) recovers the signer and requires it to equal the holder; a signature for another holder reverts InvalidPermit.
- [An approve call](https://etherscan.io/tx/0x80916ee267f6568525adb6976d41241dec99920e5fd03ce8b8d1ed709f8a31f4) from a holder set an allowance with no signature; Approval names the caller as owner.
- The address runs 44 bytes that delegate to [0xd82d1528](https://etherscan.io/address/0xd82d1528020c35d4647aac3f555f5c0abf56d131#code), whose code carries permit and approve and no ERC-1271 check.

## Reviewer notes

### Mechanism

The address runs 44 bytes that push 0xd82d1528020c35d4647aac3f555f5c0abf56d131 and delegate every call to it with all gas; the target is a constant in the code, so no admin can change what runs. The implementation is unverified, 8,586 bytes. permit (0xd505accf) reads nonces[owner], builds the EIP-2612 struct hash and hashes it under the token's own domain separator (0xa9dedde6f0b2b08e23f70a7449487c4f5cf3843074ef61f01710546809789a2e), then calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL at code offset 0x4bb). It reverts InvalidPermit (0xddafbaef) unless the recovered address equals the owner argument, and then writes the allowance. approve (0x095ea7b3) writes a storage key hashed from the caller (CALLER, SHA3, SSTORE at 0x170d) and emits the ERC-20 Approval event with the caller as owner, returning true. Neither ERC-1271 selector is in the code; the code has one ecrecover call and no delegatecall.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for holders with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code, and permit compares the recovered address only with the owner argument, so a signature for another holder reverts while the same signature for the test key passes.
- Ruled out: a fixed or capped gas amount on the recovery: the one ecrecover call is given all remaining gas (PUSH1 1, GAS, STATICCALL), so the higher recovery price cannot make it fail; this is not a gas finding.
- Ruled out: another signed path: the code has one ecrecover call, in permit's body (code offsets 0x363 to 0x528); its five other external calls carry their own selectors to the factory and other contracts, and none of them calls the recovery precompile.
- Ruled out: a signature another party already acted on and this contract re-checks later: permit uses the recovered address in the same call that sets the allowance, so this is a migration notice, not a signature re-check.
- Ruled out: an upgrade path: the target is a constant in the 44-byte code and the EIP-1967 implementation slot is zero, so no admin can point the address at other code.
- Ruled out: a transfer restriction that blocks the direct call: a real approve call succeeded in block 25,850,276 and a direct approve call returns true at the block.
- Ruled out: another copy: 9 addresses run this code; this card is about this address's own state.
- Ruled out: a sender-gas-limits issue: the study's record holds no replay of a transaction of this token.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
