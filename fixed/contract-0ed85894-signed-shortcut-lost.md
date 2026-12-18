---
id: contract-0ed85894-signed-shortcut-lost
format: 2
title: Popsicle USDT/WETH LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ed85894924bf06d72d77e306dc62bf1a5fcd0a9'
  code: bytecode
  code_url: https://etherscan.io/address/0x0ed85894924bf06d72d77e306dc62bf1a5fcd0a9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: name
  call: '0x0ed85894924bf06d72d77e306dc62bf1a5fcd0a9'
  fn: name()(string)
  is: Popsicle LP V3 USDT/WETH
  says: the token names itself Popsicle LP V3 USDT/WETH
  for:
  - what
- id: symbol
  call: '0x0ed85894924bf06d72d77e306dc62bf1a5fcd0a9'
  fn: symbol()(string)
  is: PLP
  says: the token's symbol is PLP
  for:
  - what
- id: supply
  call: '0x0ed85894924bf06d72d77e306dc62bf1a5fcd0a9'
  fn: totalSupply()(uint256)
  is: 886618347556000000
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: permit-fn
  selector: '0x0ed85894924bf06d72d77e306dc62bf1a5fcd0a9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: typehash
  bytecode: '0x0ed85894924bf06d72d77e306dc62bf1a5fcd0a9'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code pushes the EIP-2612 Permit typehash
  for:
  - what
- id: recover
  bytecode: '0x0ed85894924bf06d72d77e306dc62bf1a5fcd0a9'
  has: 600060018686868660405160008152602001604052604051613ba69493929190615510565b6020604051602081039080840390855afa
  says: the recover routine calls precompile 0x01 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  bytecode: '0x0ed85894924bf06d72d77e306dc62bf1a5fcd0a9'
  has: 5b9050896001600160a01b0316816001600160a01b031614611e3b5760405162461bcd60e51b815260040161057c906157f1565b611e468a8a8a612da556
  says: permit requires the recovered address to equal the owner argument, then calls _approve
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0ed85894924bf06d72d77e306dc62bf1a5fcd0a9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0ed85894924bf06d72d77e306dc62bf1a5fcd0a9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0x0ed85894924bf06d72d77e306dc62bf1a5fcd0a9'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - what
- id: approve-body
  bytecode: '0x0ed85894924bf06d72d77e306dc62bf1a5fcd0a9'
  has: 5b600061097261096b612da1565b8484612da556
  says: approve calls _approve with _msgSender() and its two arguments, with no other gate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: msgsender
  bytecode: '0x0ed85894924bf06d72d77e306dc62bf1a5fcd0a9'
  has: 5b339056
  says: _msgSender() returns CALLER
  for:
  - action
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ed85894, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. The unverified Popsicle LP V3 USDT/WETH token 0x0ed85894''s permit has
    no pause check and requires the ECDSA-recovered signer (one precompile call, all gas) to equal the holder, with
    no ERC-1271; approve sets the caller''s allowance directly. A holder whose account takes real code loses permit
    only: PQ-19, INFORMATIONAL, liveness. It holds about 0.00128 WETH; whose and project are empty. Bytecode evidence
    only, so it stays a candidate. The refuter agreed with no objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass on the node: permit recovers via ecrecover and requires owner match with no ERC-1271; approve calls _approve with CALLER (0x2da1) ungated."
  claims: "32b2e7d3c254dd8cd588884e7292943190b7eedeb853c25290f27611957ba969"
related: []
---

## What happens

This Popsicle LP token (PLP, USDT/WETH) lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- permit in the [contract's code](https://etherscan.io/address/0x0ed85894924bf06d72d77e306dc62bf1a5fcd0a9#code) recovers the signer with ecrecover and requires it to equal the holder; it never asks the holder's account.
- approve in the [contract's code](https://etherscan.io/address/0x0ed85894924bf06d72d77e306dc62bf1a5fcd0a9#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. permit (selector 0xd505accf, body at 0x1d70) checks the deadline, hashes the EIP-2612 Permit typehash with the arguments and the nonce, builds the digest, and calls the recover routine at 0x3b0e: it checks s and v (27 or 28) and STATICCALLs precompile 0x01 with all remaining gas, reverting on a zero result. Back in permit (0x1e08-0x1e45) the recovered address must equal the owner argument, else it reverts; then _approve (0x2da5) writes allowance[owner][spender] (mapping slot 1) and logs Approval. approve (0x095e) calls _approve with _msgSender() (0x2da1, CALLER) and has no pause or other gate. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for it; an EIP-7702 delegation still recovers. Nothing locks: approve, transfer and withdraw are direct calls of the holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL at 0x3bb7 passes GAS, all remaining gas.
- Ruled out: an unused address: initialized() is true and totalSupply() is 886,618,347,556,000,000 at the block; the dossier lists no copies and no calls in the 90 days before the block.
- Ruled out: a gate on approve: its body (0x095e-0x0975) only calls _approve with CALLER and returns true; _approve (0x2da5-0x2e58) checks only that neither address is zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
