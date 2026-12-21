---
id: contract-cccccc92-signed-shortcut-lost
format: 2
title: Paper Planes token holders lose permit once their accounts run real code
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks by itself: a holder who moves to real code loses only the signed permit and can still
  approve directly.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcccccc927058f34118f9a10c294d38403c6f00d5'
  code: bytecode
  code_url: https://etherscan.io/address/0xcccccc927058f34118f9a10c294d38403c6f00d5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Tell holders that permit stops for accounts that move to real code, and to approve spenders by a direct
  call instead.
evidence_level: bytecode
checks:
- id: name
  call: '0xcccccc927058f34118f9a10c294d38403c6f00d5'
  fn: name()(string)
  is: Paper Planes
  says: the token's name on chain is Paper Planes
  for:
  - what
- id: symbol
  call: '0xcccccc927058f34118f9a10c294d38403c6f00d5'
  fn: symbol()(string)
  is: PLANES
  says: the token's symbol on chain is PLANES
  for:
  - what
- id: supply
  call: '0xcccccc927058f34118f9a10c294d38403c6f00d5'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: 100,000,000 tokens are held by holders whose allowances permit sets
  for:
  - whose
- id: recover
  bytecode: '0xcccccc927058f34118f9a10c294d38403c6f00d5'
  has: '0x60015afa'
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0xcccccc927058f34118f9a10c294d38403c6f00d5'
  has: '0x6001600160a01b03168481036104765750'
  says: permit compares the recovered address with the owner argument and jumps to the ERC2612InvalidSigner revert
    when they differ
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bad-sig
  call: '0xcccccc927058f34118f9a10c294d38403c6f00d5'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  says: a permit whose signature recovers another address than the owner reverts with ERC2612InvalidSigner
  for:
  - evidence-1
- id: approve-direct
  call: '0xcccccc927058f34118f9a10c294d38403c6f00d5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a direct approve from the holder's own address succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  selector: '0xcccccc927058f34118f9a10c294d38403c6f00d5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner with code through ERC-1271
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cccccc92, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Paper Planes (PLANES) token: permit recovers ECDSA only (all gas, no ERC-1271 path)
    and reverts ERC2612InvalidSigner otherwise; direct approve works. PQ-19 migration notice, INFORMATIONAL (was
    LOW), bytecode evidence, so a candidate. Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA-only permit beside direct approve, a PQ-19 INFORMATIONAL notice from bytecode"
  claims: "f1ff049b2831515835e33d354f5dd2e446b81bfb2c9737bee4185affc43880ee"
- who: "skylenet:T-01a2652c-6324-72ea-b9e4-7e890d062a49, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26438999: permit recovers ECDSA only and reverts ERC2612InvalidSigner otherwise; a direct approve from the holder succeeds without a signature"
  claims: "f1ff049b2831515835e33d354f5dd2e446b81bfb2c9737bee4185affc43880ee"
related: []
---

## What happens

The Paper Planes (PLANES) token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account moves to real code can no longer sign permits; a direct approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xcccccc927058f34118f9a10c294d38403c6f00d5#code) recovers the signer with ECDSA and reverts unless it is the owner named in the call.
- [approve](https://etherscan.io/address/0xcccccc927058f34118f9a10c294d38403c6f00d5#code) sets the caller's own allowance and takes no signature.

## Reviewer notes

### Mechanism

The code is unverified; this reading is from the runtime bytecode. permit (0xd505accf) checks the deadline (reverts with ERC2612ExpiredSignature, 0x62791302, encoded as 0x313c8981 << 1), increments nonces(owner), hashes the EIP-712 permit struct under the domain 'Paper Planes', version 1, chain 1, this address, and calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL at 0x17ac) after the OpenZeppelin low-s check. The recovered address is compared with the owner argument (0x45b-0x46b); on a mismatch it reverts with ERC2612InvalidSigner (0x4b800e46, encoded as 0x25c00723 << 1), else it calls the internal approve. approve (0x095ea7b3) sets allowance[msg.sender][spender] with no signature. Under EIP-8151 a holder whose account has real code recovers nothing, so permit reverts for it; approve from that account still works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the isValidSignature(bytes32,bytes) selector is absent from the runtime code.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards GAS, so the higher EIP-8151 cost does not break it by itself.
- Ruled out: a proxy or other implementation: the code has no DELEGATECALL and the tool reads it as not upgradeable; it has no other copies.
- Ruled out: a tx.origin gate on approve: the runtime code has no ORIGIN opcode.
- Ruled out: a second recovery: the code has a single STATICCALL, the one to the precompile in permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
