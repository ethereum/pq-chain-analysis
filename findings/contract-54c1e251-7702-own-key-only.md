---
id: contract-54c1e251-7702-own-key-only
format: 2
title: Account's batch-call logic accepts only its own key, so real code ends it
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks while the account keeps its EIP-7702 delegation; only a move to real code ends its
  signed calls.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54c1e251fac85a4840421a9e958b32c1af669efd'
  code: bytecode
  code_url: https://etherscan.io/address/0x54c1e251fac85a4840421a9e958b32c1af669efd#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move funds and switch to logic with another key, before this account takes
  real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x54c1e251fac85a4840421a9e958b32c1af669efd'
  is: delegation
  target: '0x29440460fbdda286fe259b0b1cbfbc018d47dfda'
  says: the account holds an EIP-7702 delegation to the batch-call logic
  for:
  - action
  - justification
  - what
  - whose
- id: ecself
  bytecode: '0x29440460fbdda286fe259b0b1cbfbc018d47dfda'
  has: 5282805260015afa15610870575f519056
  says: the code calls the ecrecover precompile (address 1) with all gas and returns the recovered address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: selfcmp
  bytecode: '0x29440460fbdda286fe259b0b1cbfbc018d47dfda'
  has: 5b306001600160a01b039091160361030757
  says: the recovered address is compared with ADDRESS, the account's own address; a mismatch jumps to the InvalidSignature
    revert
  for:
  - evidence-1
- id: exec
  bytecode: '0x29440460fbdda286fe259b0b1cbfbc018d47dfda'
  has: 63440dfe2d1461010b57
  says: the dispatcher routes selector 0x440dfe2d, the signed batch-execute function
  for:
  - evidence-1
  - what
- id: nonce
  call: '0x54c1e251fac85a4840421a9e958b32c1af669efd'
  data: '0xd86f2b3c0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no signed batch under nonce key 0 has run
  for:
  - notes
- id: txcount
  nonce: '0x54c1e251fac85a4840421a9e958b32c1af669efd'
  is: 16
  says: the account has sent 16 transactions with its own key
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x54c1e251fac85a4840421a9e958b32c1af669efd'
  is: 32610144908963
  says: the account holds 0.0000326 ETH
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-54c1e251, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Account with an EIP-7702 delegation to unverified logic 0x29440460 (judged from bytecode): the
    only state-changing function, a signed batch of calls (0x440dfe2d), runs only when ecrecover returns the account''s
    own address, with no caller check and no ERC-1271 path; as real code the account could no longer authorise it,
    while the delegation keeps working. LOW to INFORMATIONAL PQ-20, a candidate on bytecode, with the account''s
    other token holdings an open question. The refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks back an ecrecover with all gas whose result must equal ADDRESS before the signed batch runs, with no caller check and no ERC-1271 path; the delegation and the live key are read on chain. The open question on other tokens keeps it a candidate. INFORMATIONAL PQ-20 fits."
  claims: "083b0df691093f9ac4f866f6bf4f25539bb8c4a61415bde2207e4552e6a0dcd2"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims' checks ok at the block: execute requires the recovered signer to equal address(this) and is the only signed entry; the token-holdings open question is not a claim."
  claims: "bed51a70bb56157019f89371d478059d98f1b20e719a92cf1155cc94903dea85"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (7 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "977196e7f072a20c79128b4acdf921bb679ace8d6c1a47028eed58614822e66b"
related: []
---

## What happens

This account delegates to logic that runs a batch of calls when a signature recovers to the account's own address. If the account takes this logic as real code, its own signatures stop counting and the logic has no other way to authorise calls. An EIP-7702 delegation keeps working.

## Evidence

- [The delegate code](https://etherscan.io/address/0x29440460fbdda286fe259b0b1cbfbc018d47dfda#code) requires the recovered signer to equal the account's own address before it runs the calls.

## Reviewer notes

### Mechanism

The account (nonce 16) holds an EIP-7702 delegation to unverified code 0x29440460. Its selectors: 0x440dfe2d (execute a batch: calls, a 2D nonce, a deadline, a token, a minimum balance and a signature), 0x85427f8b (the hash of a batch), 0xd86f2b3c (nonce by key, as in ERC-4337) and 0xf698da25 (the EIP-712 domain separator, bound to the chain id and ADDRESS). Execute requires a non-empty batch, the deadline and the current nonce, hashes the batch, and requires a 65-byte signature with low s and v of 27 or 28; it calls the ecrecover precompile with all gas (GAS, STATICCALL at 0x865) and requires the result to equal ADDRESS (0x1eb to 0x1fc), else reverts InvalidSignature (0x8baa579f). It then increments the nonce, CALLs each target with all gas (0x2aa), reverting on failure, and checks the token balance of the account against the minimum. Empty calldata stops (receives ETH). As real code at this account, ecrecover under EIP-8151 returns nothing for the account itself, so execute always reverts, and EIP-3607 stops the account sending ordinary transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path: the disassembly has no CALLER or ORIGIN opcode; only 0x440dfe2d makes an outgoing CALL, and it always needs the signature.
- Ruled out: a stored key or ERC-1271 path: the only SSTORE is the nonce, and the recovered address is compared with ADDRESS alone.
- Ruled out: a fixed gas amount: the precompile call forwards all gas (GAS before STATICCALL at 0x865).
- Ruled out: use of the signed path: nonce(0) reads 0 at the block, so no batch under nonce key 0 has run; other keys were not read.
- Ruled out: other copies: the dossier lists none.

- Ruled out: further holdings: the funds-locked impact stands on the ETH alone; the card claims no token holding, and a held token would not change the impact or the finding's shape.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed from re-run checks; the holdings question settled as a scope note (see Checks).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
