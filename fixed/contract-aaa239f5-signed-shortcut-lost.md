---
id: contract-aaa239f5-signed-shortcut-lost
format: 2
title: ANO holders whose accounts take real code lose gasless permit approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xaaa239f566e55bc75e7235dfe6ca075b0c742a83'
  code: bytecode
  code_url: https://etherscan.io/address/0xaaa239f566e55bc75e7235dfe6ca075b0c742a83#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Approve spenders with a direct approve call instead of a permit signature once your account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xaaa239f566e55bc75e7235dfe6ca075b0c742a83'
  fn: name()(string)
  args: []
  is: ANONIMO
  says: the token's name is ANONIMO
  for:
  - what
- id: symbol
  call: '0xaaa239f566e55bc75e7235dfe6ca075b0c742a83'
  fn: symbol()(string)
  args: []
  is: ANO
  says: the token's symbol is ANO
  for:
  - what
- id: supply
  call: '0xaaa239f566e55bc75e7235dfe6ca075b0c742a83'
  fn: totalSupply()(uint256)
  args: []
  is: '21000000000000000000000000'
  says: 21 million ANO are held by holders
  for:
  - whose
- id: permit-sel
  selector: '0xaaa239f566e55bc75e7235dfe6ca075b0c742a83'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - what
- id: approve-sel
  selector: '0xaaa239f566e55bc75e7235dfe6ca075b0c742a83'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - evidence-2
- id: recover-cmp
  bytecode: '0xaaa239f566e55bc75e7235dfe6ca075b0c742a83'
  has: 5afa158015610606573d5f803e3d5ffd5b5050604051601f1901519150506001600160a01b0381161580159061063c5750896001600160a01b0316816001600160a01b031614
  says: a STATICCALL with all gas to the recovery, then recovered != 0 and recovered == owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-reverts
  call: '0xaaa239f566e55bc75e7235dfe6ca075b0c742a83'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: INVALID_SIGNATURE
  says: a signature that does not recover the owner is refused
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0xaaa239f566e55bc75e7235dfe6ca075b0c742a83'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-aaa239f5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ANONIMO (ANO) token: permit has one ecrecover (all gas) and requires the result to
    equal the owner argument and be non-zero, with no ERC-1271 path and no pause; direct approve works from any
    caller. A holder whose account takes real code loses permit only. Re-rated LOW to INFORMATIONAL PQ-19; a candidate
    on bytecode evidence. Refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: permit's recovered address must equal the owner argument and a mismatch reverts, no ERC-1271 path, direct approve works; name and symbol read ANONIMO/ANO. Candidate on bytecode; INFORMATIONAL PQ-19 fits."
  claims: "13157ca78e3d8b3319ee6c7c1b9728ae1eeaaaeada889ad76d10fc55589743a8"
related: []
---

## What happens

The ANONIMO (ANO) token lets a holder approve a spender with an ECDSA permit signature. The recovered address must equal the owner named in the call, so a holder whose account takes real code cannot sign permits; an EIP-7702 delegation still can. Such a holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0xaaa239f566e55bc75e7235dfe6ca075b0c742a83#code) recovers the signer with ecrecover and reverts with INVALID_SIGNATURE unless it is the owner argument.
- [approve](https://etherscan.io/address/0xaaa239f566e55bc75e7235dfe6ca075b0c742a83#code) sets an allowance for the caller with no signature.

## Reviewer notes

### Mechanism

Unverified bytecode, read by disassembly. Selector 0xd505accf (permit) checks the deadline against TIMESTAMP, builds the EIP-712 digest (0x1901 prefix, domain separator, struct hash with the stored nonce), and calls precompile 0x01 with STATICCALL forwarding all gas (GAS opcode, no fixed amount). It then requires recovered != 0 and recovered == owner argument, else reverts with INVALID_SIGNATURE, and sets the allowance. Selector 0x095ea7b3 (approve) sets the allowance of CALLER with no signature. No owner, admin or proxy logic; the code cannot change.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none; the only signature check is the ecrecover comparison with the owner argument.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL forwards GAS, so nothing breaks under the change by itself.
- Ruled out: a signature held and acted on by another party: a permit is used in the same call that checks it; nothing is checked later.
- Ruled out: the code was not in use: 9 transactions called it in the 90 days to the block (dossier lead, not cited on the card).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
