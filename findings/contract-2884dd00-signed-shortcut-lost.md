---
id: contract-2884dd00-signed-shortcut-lost
format: 2
title: NPC Coin permits stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval breaks, for a holder who moves to real code; approve still works by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2884dd00152e19c1476ef4dbcbd4ac209dd18d9f'
  code: bytecode
  code_url: https://etherscan.io/address/0x2884dd00152e19c1476ef4dbcbd4ac209dd18d9f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3b1470d7457ac314a7a646e01f2c1b1ff8e621f9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops for accounts with real code, and that a direct approve call still works.
evidence_level: bytecode
checks:
- id: name
  call: '0x2884dd00152e19c1476ef4dbcbd4ac209dd18d9f'
  fn: symbol()(string)
  is: NPC
  says: the token's symbol is NPC
  for:
  - what
- id: permit-sel
  selector: '0x2884dd00152e19c1476ef4dbcbd4ac209dd18d9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has an EIP-2612 permit function
  for:
  - what
- id: permit-typehash
  bytecode: '0x2884dd00152e19c1476ef4dbcbd4ac209dd18d9f'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit typehash
  for:
  - what
- id: permit-recover
  bytecode: '0x2884dd00152e19c1476ef4dbcbd4ac209dd18d9f'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code holds the low-s bound of ECDSA signature recovery
  for:
  - evidence-1
  - justification
  - what
- id: invalid-signer
  call: '0x2884dd00152e19c1476ef4dbcbd4ac209dd18d9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3b1470d7457ac314a7a646e01f2c1b1ff8e621f9'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e46'
  says: a permit whose signature recovers another address than the holder reverts with ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: expired
  call: '0x2884dd00152e19c1476ef4dbcbd4ac209dd18d9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3b1470d7457ac314a7a646e01f2c1b1ff8e621f9'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 1
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x62791302'
  says: a permit past its deadline reverts with ERC2612ExpiredSignature
  for:
  - what
- id: no-pause
  selector: '0x2884dd00152e19c1476ef4dbcbd4ac209dd18d9f'
  fn: paused()
  absent: true
  says: the code has no paused() function
  for:
  - what
- id: no-1271
  bytecode: '0x2884dd00152e19c1476ef4dbcbd4ac209dd18d9f'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-2
  - justification
  - what
- id: approve
  selector: '0x2884dd00152e19c1476ef4dbcbd4ac209dd18d9f'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2884dd00, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit with no ERC-1271 path, direct approve open; the
    refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "207465124dd0af5f9e386b458e4201cc9c74b4e53d2957dd5e82c25e2ffa93ec"
related: []
---

## What happens

The NPC token lets a holder approve a spender with an ECDSA-signed permit, and checks that the signer is the holder. The permit is live: only a deadline guards it. A holder whose account takes real code loses permit; approve by a direct call stays, and an EIP-7702 delegation keeps working.

## Evidence

- A permit with a wrong signature reverts with an invalid-signer error naming the recovered address and the holder, in the [contract's code](https://etherscan.io/address/0x2884dd00152e19c1476ef4dbcbd4ac209dd18d9f#code).
- The [code](https://etherscan.io/address/0x2884dd00152e19c1476ef4dbcbd4ac209dd18d9f#code) has no ERC-1271 call, and has a direct approve function.

## Reviewer notes

### Mechanism

Unverified bytecode with OpenZeppelin ERC20Permit shape. permit (0xd505accf) reverts ERC2612ExpiredSignature (0x62791302, pushed as 0x313c8981 << 1) when block.timestamp > deadline, builds the struct hash with the EIP-2612 permit typehash and the holder's nonce, then calls the ecrecover precompile (address 1) by STATICCALL with all gas (GAS opcode) after the low-s check (ECDSA.tryRecover, errors ECDSAInvalidSignature 0xf645eedf / InvalidSignatureLength 0xfce698f7). The recovered address is compared with the owner argument (EQ at 0x5bd) and on mismatch it reverts ERC2612InvalidSigner (0x4b800e46, pushed as 0x25c00723 << 1). There is no call to ERC-1271. approve(address,uint256) sets the allowance for msg.sender without a signature. Owner functions: only renounceOwnershipDD; no pause, no mint selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount to the precompile: the STATICCALL at 0xc19 takes GAS, all remaining gas.
- Ruled out: a pause or switch closing permit: no paused() selector, and the only guard before recovery is the deadline.
- Ruled out: a replay: the dossier lists none for this code.

### Questions

- Whose value is at stake: the owner EOA 0x3b14…21f9 holds 9,105,979.57 of 10,000,000 NPC, the rest is held by others; is this users, operator or mixed? (whose left empty.)
- The code is unverified; a reviewer should confirm the bytecode reading (OpenZeppelin ERC20Permit).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
