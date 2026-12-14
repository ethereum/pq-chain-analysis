---
id: contract-fbf0c493-signed-shortcut-lost
format: 2
title: RepoFi permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: a holder whose account takes real code still sets allowances with
  approve.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfbf0c493fcfad9ff2ce5e014bd601a3f13b2e471'
  code: bytecode
  code_url: https://etherscan.io/address/0xfbf0c493fcfad9ff2ce5e014bd601a3f13b2e471#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that approve called directly keeps
  working.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xfbf0c493fcfad9ff2ce5e014bd601a3f13b2e471'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: typehash
  bytecode: '0xfbf0c493fcfad9ff2ce5e014bd601a3f13b2e471'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code pushes the EIP-2612 Permit typehash
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0xfbf0c493fcfad9ff2ce5e014bd601a3f13b2e471'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: erc1271-absent
  selector: '0xfbf0c493fcfad9ff2ce5e014bd601a3f13b2e471'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: erc1271-legacy-absent
  selector: '0xfbf0c493fcfad9ff2ce5e014bd601a3f13b2e471'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - evidence-1
- id: permit-ok
  call: '0xfbf0c493fcfad9ff2ce5e014bd601a3f13b2e471'
  data: '0xd505accf000000000000000000000000bbe4491f76d613b46565e9c0a6fa8c18e605c3c7000000000000000000000000000000000022d473030f116ddee9f6b43ac78ba300000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c83a2c9e793ff673cfe7ca930ff7bb114f97b0c8236845ffdcfe1be3b320f443d1df96bac08ffcb23a162a7d9b25664a3d4668f383b37cb342bc18d4cd71f23ff'
  is: 0x
  says: a permit that a test key signed for its own address goes through at the block
  for:
  - what
- id: permit-1271
  call: '0xfbf0c493fcfad9ff2ce5e014bd601a3f13b2e471'
  data: '0xd505accf000000000000000000000000bbe4491f76d613b46565e9c0a6fa8c18e605c3c7000000000000000000000000000000000022d473030f116ddee9f6b43ac78ba300000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222'
  override:
    '0xbbe4491f76d613b46565e9c0a6fa8c18e605c3c7':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0xa3b4ca5c'
  says: with code at the owner that approves any signature through ERC-1271, a permit without its ECDSA signature
    still reverts
  for:
  - action
  - justification
  - what
- id: approve-direct
  call: '0xfbf0c493fcfad9ff2ce5e014bd601a3f13b2e471'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000022d473030f116ddee9f6b43ac78ba3'
  - '1000'
  from: '0xbbe4491f76d613b46565e9c0a6fa8c18e605c3c7'
  is: true
  says: a holder sets an allowance by calling approve itself, with no signature
  for:
  - action
  - justification
  - what
- id: no-pause
  selector: '0xfbf0c493fcfad9ff2ce5e014bd601a3f13b2e471'
  fn: paused()
  absent: true
  says: the code has no pause flag
  for:
  - what
- id: no-owner
  selector: '0xfbf0c493fcfad9ff2ce5e014bd601a3f13b2e471'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: no-proxy
  storage: '0xfbf0c493fcfad9ff2ce5e014bd601a3f13b2e471'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - what
- id: approve-tx
  tx: '0x5bc94d7d7916663a6cd9a51a05283d8bb5d4050c258c2cbfef05be62cc7332a6'
  to: '0xfbf0c493fcfad9ff2ce5e014bd601a3f13b2e471'
  ok: true
  says: the deployer called approve on the token directly
  for:
  - evidence-2
- id: holder
  call: '0xfbf0c493fcfad9ff2ce5e014bd601a3f13b2e471'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8d3b9bb8ea19243a9410aa0b9d61118158b1c1b9'
  is: '776699999999999999999999999'
  says: the deployer holds all but one base unit of the supply
  for:
  - evidence-2
- id: supply
  call: '0xfbf0c493fcfad9ff2ce5e014bd601a3f13b2e471'
  fn: totalSupply()(uint256)
  is: '776700000000000000000000000'
  says: the supply is 776,700,000 REPO
  for:
  - evidence-2
- id: decimals
  call: '0xfbf0c493fcfad9ff2ce5e014bd601a3f13b2e471'
  fn: decimals()(uint8)
  is: '18'
  says: REPO has 18 decimals
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fbf0c493, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified RepoFi (REPO) token, judged from bytecode: permit accepts only an ECDSA signature, no
    ERC-1271, no owner or pause; a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL
    PQ-19 candidate; live. Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only and live (permit-ok passes at the block; permit-1271 reverts with an ERC-1271 owner; no pause/owner/proxy), and approve-direct succeeds, as PQ-19 requires"
  claims: "76430bddd5c03ed571f051b60068de9382ca66919f81f3daabf28e6d46fc1599"
related: []
---

## What happens

The RepoFi (REPO) token lets a holder set an allowance with an ECDSA-signed permit and has no ERC-1271 path. Permit is live: it has no pause and no owner, only a deadline and a nonce. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. Approve still works.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xfbf0c493fcfad9ff2ce5e014bd601a3f13b2e471#code) holds the permit typehash and calls ecrecover, and has no ERC-1271 isValidSignature selector.
- The deployer, which holds almost all of the 776,700,000 REPO supply, set an allowance with a [direct approve call](https://etherscan.io/tx/0x5bc94d7d7916663a6cd9a51a05283d8bb5d4050c258c2cbfef05be62cc7332a6).

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. permit (0xd505accf, entry at 0x15cf) requires owner and spender non-zero and deadline >= block.timestamp, increments nonces[owner], builds the EIP-712 digest from the standard permit typehash and a domain separator fixed in the code, calls ecrecover (precompile 0x01) with all remaining gas, and requires the result non-zero and equal to owner before writing the allowance and emitting Approval. There is no ERC-1271 call and no code-size branch. approve (0x095ea7b3, entry at 0x1b4c) only requires a non-zero spender and writes allowance[msg.sender][spender].

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code, and with a contract at the owner that answers the ERC-1271 magic value for anything, permit with a wrong signature reverts.
- Ruled out: a gas amount fixed in the code: the ecrecover call passes all remaining gas (PUSH1 0x01 GAS STATICCALL).
- Ruled out: a pause, owner or proxy that could close or change permit: no paused() or owner() selector, and the EIP-1967 implementation slot is empty.
- Ruled out: a rated finding: nobody else holds a REPO permit signature that is checked later; a permit is used at once by whoever submits it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
