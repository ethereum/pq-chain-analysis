---
id: contract-9b622048-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: a holder whose account takes real code can still call approve
  itself.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b6220481eeea4fea652ced8e60ee467f1b7edc7'
  code: bytecode
  code_url: https://etherscan.io/address/0x9b6220481eeea4fea652ced8e60ee467f1b7edc7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9502bb3128924cdf2631a88cb852b476c0a32faa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly, as permit has no ERC-1271 path
  for them.
evidence_level: bytecode
checks:
- id: name
  call: '0x9b6220481eeea4fea652ced8e60ee467f1b7edc7'
  fn: name()(string)
  is: Tether USD
  says: the token names itself Tether USD
  for:
  - what
- id: permitok
  call: '0x9b6220481eeea4fea652ced8e60ee467f1b7edc7'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001be9d63f11d4d2d6cf199fa68dcbbde43890dcd70bc2812f3a28f4a2e3d55b6aa81ca0e2c3fa16a8e09de821766c22e8926a9f246e7d9c5b090e5a84cc41e89175'
  is: 0x
  says: a permit signed with ECDSA by holder 0x7e5f…5bdf (deadline in 2100, nonce 0) succeeds
  for:
  - evidence-1
  - what
- id: permitpaused
  call: '0x9b6220481eeea4fea652ced8e60ee467f1b7edc7'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001be9d63f11d4d2d6cf199fa68dcbbde43890dcd70bc2812f3a28f4a2e3d55b6aa81ca0e2c3fa16a8e09de821766c22e8926a9f246e7d9c5b090e5a84cc41e89175'
  is: 0x
  override:
    '0x9b6220481eeea4fea652ced8e60ee467f1b7edc7':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000010000000000000000000000000000000000000000'
        '0x1ee3ed21b56d8893fddb3057560a04650de42a5fb5724a3c117a4d8541f006cb': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same permit succeeds with the paused flag set and the holder locked
  for:
  - evidence-1
  - what
- id: pausednow
  call: '0x9b6220481eeea4fea652ced8e60ee467f1b7edc7'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: badsig
  call: '0x9b6220481eeea4fea652ced8e60ee467f1b7edc7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x9502bb3128924cdf2631a88cb852b476c0a32faa'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000037369670000000000000000000000000000000000000000000000000000000000'
  says: a permit whose signature does not recover to the holder reverts with sig
  for:
  - evidence-2
  - what
- id: expired
  call: '0x9b6220481eeea4fea652ced8e60ee467f1b7edc7'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x9502bb3128924cdf2631a88cb852b476c0a32faa'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '1'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0x203d82d8'
  says: a permit past its deadline reverts before the signature is checked
  for:
  - what
- id: ecr
  bytecode: '0x9b6220481eeea4fea652ced8e60ee467f1b7edc7'
  has: 5f600182868686
  says: permit pushes the ecrecover precompile address 1 as the call target
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x9b6220481eeea4fea652ced8e60ee467f1b7edc7'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  call: '0x9b6220481eeea4fea652ced8e60ee467f1b7edc7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - '1000000'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: any holder can approve a spender by a direct call
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9b622048, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified token naming itself Tether USD (name() only; nothing shows Tether runs it), judged from
    bytecode: permit checks only ECDSA, no ERC-1271; a holder whose account takes real code loses permit and keeps
    approve. INFORMATIONAL PQ-19 candidate; live (the pause flag and per-holder lock do not guard permit, shown
    by an override call). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permitok/permitpaused show ECDSA permit live despite pause and lock (slot 5 key verified), no1271 shows no ERC-1271, approve call shows direct path remains"
  claims: "e23392ad017b15d945907a24cb7476f1381c03923578124eecc28fa8957ec773"
related: []
---

## What happens

This token, named Tether USD, lets holders set allowances by a signed permit, checked by ECDSA alone with no ERC-1271. Permit is live: each permit's deadline and signature guard it, and the owner's pause or lock does not. A holder whose account takes real code loses permit but can call approve.

## Evidence

- [permit](https://etherscan.io/address/0x9b6220481eeea4fea652ced8e60ee467f1b7edc7#code) sets a holder's allowance on its ECDSA signature, also with the token paused and the holder locked.
- The [code](https://etherscan.io/address/0x9b6220481eeea4fea652ced8e60ee467f1b7edc7#code) has no ERC-1271 isValidSignature selector; a wrong signature reverts with "sig".
- [approve](https://etherscan.io/address/0x9b6220481eeea4fea652ced8e60ee467f1b7edc7#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

Unverified bytecode. permit (0xd505accf, body at 0x1744) reverts 0x203d82d8 when block.timestamp > deadline, hashes PERMIT_TYPEHASH (the standard EIP-2612 Permit type) with owner, spender, value, nonces[owner]++ (slot 6) and deadline under the domain separator, calls the ecrecover precompile with all gas (STATICCALL at 0x1885), requires recovered != 0 and == owner (else revert "sig"), then writes allowance (slot 2) and emits Approval. It reads neither the paused flag (slot 4, byte 20; setPaused) nor the locked mapping (slot 5; setLocked): a call with both overridden to true still succeeds. The code makes no other external call, and has no ERC-1271 selector. approve (0x095ea7b3, 0x07e6) writes allowance[msg.sender][spender] with no guard.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent, and the only external call in the code is the STATICCALL to the precompile.
- Ruled out: a fixed gas amount: the precompile call forwards all gas (GAS before STATICCALL), so nothing breaks under the change with nobody migrating; no replay is listed.
- Ruled out: a closed path: paused() is false at the block, and permit ignores pause and lock; the deadline is per permit.
- Ruled out: holdings: the address holds no ETH and none of its own token at the block; no card claim depends on what it holds, so none is made.
- Ruled out: the name: the token's name() is Tether USD, read from the chain; this is not a claim that Tether runs it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
