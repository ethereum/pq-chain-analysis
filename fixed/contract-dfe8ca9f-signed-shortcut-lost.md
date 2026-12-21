---
id: contract-dfe8ca9f-signed-shortcut-lost
format: 2
title: Sudo Inu LP holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: 'Only a way of signing is lost: a holder whose account takes real code can still call approve itself.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdfe8ca9fccf1e0b4ddcdbce6b31bf526024525ca'
  code: bytecode
  code_url: https://etherscan.io/address/0xdfe8ca9fccf1e0b4ddcdbce6b31bf526024525ca#code
  copies: 6
  family: 5942b0bf6311791e938ef68fff95fefb
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: bytecode
checks:
- id: name
  call: '0xdfe8ca9fccf1e0b4ddcdbce6b31bf526024525ca'
  fn: name()(string)
  args: []
  is: Sudo Inu LP
  says: the token names itself Sudo Inu LP
  for:
  - what
- id: deadline
  bytecode: '0xdfe8ca9fccf1e0b4ddcdbce6b31bf526024525ca'
  has: 5b428410156118755760405162461bcd60e51b8152602060048201
  says: permit's entry first compares the deadline with the block time and reverts when it has passed
  for:
  - what
- id: typehash
  bytecode: '0xdfe8ca9fccf1e0b4ddcdbce6b31bf526024525ca'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 permit typehash
  for:
  - what
- id: recover
  bytecode: '0xdfe8ca9fccf1e0b4ddcdbce6b31bf526024525ca'
  has: 5afa15801561198d573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906119c35750876001600160a01b0316816001600160a01b0316145b
  says: permit calls ecrecover with all gas and requires the recovered address to be non-zero and equal to the owner
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  call: '0xdfe8ca9fccf1e0b4ddcdbce6b31bf526024525ca'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 115792089237316195423570985008687907853269984665640564039457584007913129639935
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: INVALID_SIGNER
  says: a permit not signed by the owner's key reaches the signer check and reverts, so no pause or earlier guard
    blocks the path
  for:
  - evidence-1
  - what
- id: expired
  call: '0xdfe8ca9fccf1e0b4ddcdbce6b31bf526024525ca'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 1
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: PERMIT_DEADLINE_EXPIRED
  says: a permit past its deadline is refused before the signature is checked
  for:
  - what
- id: no-1271
  selector: '0xdfe8ca9fccf1e0b4ddcdbce6b31bf526024525ca'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  selector: '0xdfe8ca9fccf1e0b4ddcdbce6b31bf526024525ca'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor through the legacy ERC-1271 interface
  for:
  - what
- id: approve-code
  bytecode: '0xdfe8ca9fccf1e0b4ddcdbce6b31bf526024525ca'
  has: 5b3360008181526004602090815260408083206001600160a01b038716
  says: approve writes the allowance of msg.sender, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xdfe8ca9fccf1e0b4ddcdbce6b31bf526024525ca'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any account can call approve directly at the block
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
- who: r-dfe8ca9f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Sudo Inu LP token, judged from bytecode and calls: permit checks only an ECDSA signature
    from the owner, no ERC-1271; a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL
    PQ-19 candidate; live (only deadline and nonce gate it). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover only and reverts INVALID_SIGNER (call at block), no 1271 selector; approve from any caller returns true, so the direct act remains: PQ-19"
  claims: "1edcc66c53f152281c4314449a9cf1feeb51267773a2f96e4ccbfbee142e544f"
related: []
---

## What happens

This Sudo Inu LP token lets a holder grant an allowance with an ECDSA permit signature; the path is live, gated only by a deadline and a nonce. With no ERC-1271 check, holders whose accounts take real code lose permit; an EIP-7702 delegation still works. They can still call approve.

## Evidence

- [permit](https://etherscan.io/address/0xdfe8ca9fccf1e0b4ddcdbce6b31bf526024525ca#code) recovers the signer with ecrecover and reverts with INVALID_SIGNER unless it is the owner; the code has no ERC-1271 call.
- [approve](https://etherscan.io/address/0xdfe8ca9fccf1e0b4ddcdbce6b31bf526024525ca#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. permit (0xd505accf, entry 0x1825) first reverts PERMIT_DEADLINE_EXPIRED when the deadline has passed, then increments nonces[owner] (slot 5 mapping), builds the EIP-712 digest with the permit typehash, calls the ecrecover precompile with all remaining gas (GAS before STATICCALL), and requires the result to be non-zero and equal to owner, else INVALID_SIGNER; it then writes allowance[owner][spender] (slot 4 mapping). No flag, pause or phase is read on this path; a call with a bogus signature reaches INVALID_SIGNER at the block, so no earlier guard blocks it. approve (0x095ea7b3, entry 0x0753) writes allowance[msg.sender][spender] and emits Approval with no other check.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a fixed gas amount for the recovery: the call forwards GAS, so the new recovery price breaks nothing by itself.
- Ruled out: an upgrade path: the only DELEGATECALL (multicall) targets ADDRESS, the contract itself.
- Ruled out: other addresses of this code family (6 in all) are not reviewed here; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
