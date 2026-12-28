---
id: contract-c3dcdfb7-fixed-signer
format: 2
title: eNAT Wrapped stops wrapping if its fixed operator's account takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, holders lose the wrap and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3dcdfb76ee8575e923bef9240cf58a9a7a222e0'
  code: decompiled
  code_url: code/0x2b60d5999d39c744b3df05779d71d80efd571fd921cc913b56d71239158d8d9f.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 297
impact: liveness
unfixed: third-party
action: Before operator 0x342b...0a21 moves to real code, deploy a new wrapper with another operator key; this one
  cannot change it.
evidence_level: bytecode
checks:
- id: const
  bytecode: '0xc3dcdfb76ee8575e923bef9240cf58a9a7a222e0'
  has: 7f000000000000000000000000342bf88482af5e58c8e2868cd8366d4e571c0a21
  says: the operator 0x342b...0a21 is a constant in the code
  for:
  - action
  - justification
  - what
- id: cmp
  bytecode: '0xc3dcdfb76ee8575e923bef9240cf58a9a7a222e0'
  has: 7f000000000000000000000000342bf88482af5e58c8e2868cd8366d4e571c0a216001600160a01b0316816001600160a01b0316146112da57604051632e53e0ff
  says: the recovered address is compared with the operator; a mismatch reverts 0x2e53e0ff
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecall
  bytecode: '0xc3dcdfb76ee8575e923bef9240cf58a9a7a222e0'
  has: 2081039080840390855afa
  says: the recovery is an all-gas staticcall to the precompile
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0xc3dcdfb76ee8575e923bef9240cf58a9a7a222e0'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - what
- id: notproxy
  code: '0xc3dcdfb76ee8575e923bef9240cf58a9a7a222e0'
  is: contract
  says: the address runs its own code
  for:
  - justification
- id: signercode
  code: '0x342bf88482af5e58c8e2868cd8366d4e571c0a21'
  is: empty
  says: the operator has no code at the block
  for:
  - action
- id: txto
  tx: '0x6955fbde6878643c528cdbbe371d230f91e28aeaffcf84b1db7f819e74cca5f5'
  to: '0xc3dcdfb76ee8575e923bef9240cf58a9a7a222e0'
  ok: true
  says: the replayed wrap is sent straight to this contract
  for:
  - evidence-2
- id: withcode
  replay: '0x6955fbde6878643c528cdbbe371d230f91e28aeaffcf84b1db7f819e74cca5f5'
  run: eip8151_signer_code
  ok: false
  says: the wrap fails with real code at the operator
  for:
  - evidence-2
  - what
- id: delegated
  replay: '0x6955fbde6878643c528cdbbe371d230f91e28aeaffcf84b1db7f819e74cca5f5'
  run: eip8151_signer_delegated
  ok: true
  says: the wrap still succeeds with a delegation at the operator
  for:
  - evidence-2
  - what
- id: today
  replay: '0x6955fbde6878643c528cdbbe371d230f91e28aeaffcf84b1db7f819e74cca5f5'
  run: today
  ok: true
  says: the wrap succeeds today
  for:
  - evidence-2
  - what
- id: "who-sends"
  tx: "0xeb13e91f0a4fcb5d20eac73e21e86a7e5ed29d92174662c5fc69a38ee018b24b"
  to: "0xc3dcdfb76ee8575e923bef9240cf58a9a7a222e0"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
- id: "deposit"
  tx: "0xb6961411cabce7adf3eb6c5b027e1724bf5eeaa6ce2edbbf41a9263735d8b7cd"
  to: "0x342bf88482af5e58c8e2868cd8366d4e571c0a21"
  ok: true
  says: "a claimer's deposit went to the operator's own account, not to this contract"
  for:
  - notes
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-c3dcdfb7, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified eNAT Wrapped: both wrap functions share one routine that checks the signature against
    a constant operator, with no ERC-1271 route and no setter; a real wrap replayed fails with code at the operator
    and passes with a delegation: a migration notice. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
related: []
---

## What happens

Its wrap functions accept an item only with a signature recovered to the operator 0x342b...0a21, a constant in the code, and revert otherwise. If that account takes real code, every wrap reverts until a new deployment; there is no ERC-1271 route. Holders cannot make it vouch.

## Evidence

- The [runtime code](https://etherscan.io/address/0xc3dcdfb76ee8575e923bef9240cf58a9a7a222e0#code) compares the recovered address with PUSH32 0x342b...0a21 and reverts 0x2e53e0ff on a mismatch.
- A replay of [a wrap](https://etherscan.io/tx/0x6955fbde6878643c528cdbbe371d230f91e28aeaffcf84b1db7f819e74cca5f5) sent to this contract fails with real code at the operator and passes with a delegation.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly and the decompiler. wrap(uint256,bytes32,bytes) (0xdf176317) checks that the signed item names the caller, the token and an unexpired deadline, hashes it under EIP-712 ('eNAT Wrapped'), recovers the signer with an all-gas staticcall to address 1, and at 0x1289 compares it with the PUSH32 constant 0x342bf88482af5e58c8e2868cd8366d4e571c0a21; a match jumps to 0x12da, a mismatch reverts with 0x2e53e0ff. The batch entry 0xca93aae9 runs the same check (every recovery in the traced window, 411 in 49 transactions, returned 0x342b...0a21). The constant has no setter and the code is not a proxy. The contract holds no ETH or tokens at the block. Amended text: holders need the key's signature and lose the wrap when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). A claimer first sends the eNAT to the operator's own account, which can send it back by a plain transfer, with or without code: a refused claim leaves the deposit with the operator, not locked here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A direct path for the operator: the caller checks compare the caller with the item's recipient, not with the operator.
- Ruled out: An ERC-1271 route: no 0x1626ba7e selector in the code.
- Ruled out: A way to replace the operator: it is a PUSH32 constant; the code is not a proxy.
- Ruled out: The sender-gas-limits issue on this address has its own card and is not folded in here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: said where a claimer's deposit sits when the claim is refused (#6011).
