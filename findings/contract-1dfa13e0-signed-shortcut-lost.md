---
id: contract-1dfa13e0-signed-shortcut-lost
format: 2
title: MIMIR holders whose accounts take real code lose signed approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder whose account takes real code; a direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1dfa13e05d29b41dfb662397b581349c8c8bf3fd'
  code: bytecode
  code_url: https://etherscan.io/address/0x1dfa13e05d29b41dfb662397b581349c8c8bf3fd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 28
impact: liveness
action: Submit pending permits before a holder account moves to real code; after that, use approve directly.
evidence_level: bytecode
checks:
- id: name
  call: '0x1dfa13e05d29b41dfb662397b581349c8c8bf3fd'
  fn: symbol()(string)
  is: MIMIR
  says: the token's symbol is MIMIR
  for:
  - what
- id: permit-fn
  selector: '0x1dfa13e05d29b41dfb662397b581349c8c8bf3fd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: approve-fn
  selector: '0x1dfa13e05d29b41dfb662397b581349c8c8bf3fd'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: recover
  bytecode: '0x1dfa13e05d29b41dfb662397b581349c8c8bf3fd'
  has: 60015afa15610350576001600160a01b035f5116
  says: permit calls the ecrecover precompile (address 1) with all remaining gas and takes the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0x1dfa13e05d29b41dfb662397b581349c8c8bf3fd'
  has: 5b1415905082856102ed56
  says: the recovered address is compared with the holder; a mismatch jumps to the revert
  for:
  - evidence-1
  - justification
  - what
- id: bad-sig
  call: '0x1dfa13e05d29b41dfb662397b581349c8c8bf3fd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 99999999999
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x8041c72e'
  says: a signature that does not recover to the holder is refused
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x1dfa13e05d29b41dfb662397b581349c8c8bf3fd'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-oz
  bytecode: '0x1dfa13e05d29b41dfb662397b581349c8c8bf3fd'
  has: 0b135d3f
  absent: true
  says: the code holds no shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1dfa13e05d29b41dfb662397b581349c8c8bf3fd'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-body
  bytecode: '0x1dfa13e05d29b41dfb662397b581349c8c8bf3fd'
  has: 6001600160a01b0360243591335f52600260205260405f208282165f526020528260405f2055
  says: approve writes the caller's own allowance for the spender in the allowance mapping (slot 2)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x1dfa13e05d29b41dfb662397b581349c8c8bf3fd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 5
  from: '0x000000000000000000000000000000000000dEaD'
  is: true
  says: a holder's direct approve succeeds without any signature
  for:
  - action
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1dfa13e0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-74, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: MIMIR (unverified, read from bytecode, stays a candidate): permit calls ecrecover with all gas
    and reverts with 0x8041c72e unless it returns the owner; no ERC-1271 selector in any form; approve stays a direct
    call. Migration notice under PQ-19, INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed; I reworded
    the action so it no longer suggests permit keeps working after migration.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode: permit (0x1ab-0x335) checks only the deadline, staticcalls ecrecover, requires holder match, writes slot-2 allowance; approve writes caller's slot-2 allowance; no 1271 selectors."
  claims: "d4c09bc2d05b9f01e8ec658a979adda59a796f147f1af8fccea745c5ad3d9cb7"
related: []
---

## What happens

The MIMIR token sets an allowance by the holder's ECDSA signature (permit) or by a direct approve. Permit accepts only a signature that recovers to the holder, never asking the account. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0x1dfa13e05d29b41dfb662397b581349c8c8bf3fd#code) calls the ecrecover precompile and reverts unless the result is the holder; the code has no ERC-1271 call.
- [approve](https://etherscan.io/address/0x1dfa13e05d29b41dfb662397b581349c8c8bf3fd#code) sets the caller's own allowance and emits Approval, with no signature.

## Reviewer notes

### Mechanism

Unverified code (4,075 bytes), read from its bytecode and a decompiler's output. permit (selector 0xd505accf) reverts after the deadline, bumps the holder's nonce in mapping slot 3, hashes a typed message (its type hash is 0xd2b598ae..., not the usual EIP-2612 one) under the domain separator, and calls the ecrecover precompile (address 1) with all remaining gas. The result must be non-zero and equal the holder, else it reverts with error 0x8041c72e; then it writes allowance[holder][spender] in mapping slot 2 and emits Approval. approve (0x095ea7b3) writes allowance[caller][spender] in the same slot 2 mapping and emits Approval, with no signature. The code has one call to the precompile.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither the final selector 0x1626ba7e, its shifted form 0x0b135d3f, nor the legacy 0x20c13b0b is in the code, and the code has no EXTCODESIZE opcode branch read in the disassembly.
- Ruled out: a fixed gas amount for the recovery: the precompile call passes GAS (all remaining gas), so the recovery's higher price breaks nothing by itself.
- Ruled out: a proxy or copies: the tool reads no proxy and the family has one address; the dossier lists no replay that fails under EIP-8151.
- Ruled out: transfer and transferFrom ask another contract (0xc9f4ba8cac2763110eb05ac4779e8985776e0aef) about the sender before moving tokens; that call involves no signature and is not part of this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
