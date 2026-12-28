---
id: contract-bf7fe109-fixed-signer
format: 2
title: eNAT router and Burn token stop if their fixed claim key takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, bridge users lose the deposit claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf7fe109f674ab1341d69e67a262e50ce87eb7c1'
  code: decompiled
  code_url: code/0x225e73e6a55eaedbe818b18f962dfd444580e89bd0f4f70e1addc9fc556b2c3d.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 17945
impact: liveness
unfixed: third-party
action: Deploy a new router and eNAT Burn token with a replaceable signer before 0x342b…0a21 takes real code.
evidence_level: executed
checks:
- id: signer
  bytecode: '0xbf7fe109f674ab1341d69e67a262e50ce87eb7c1'
  has: 342bf88482af5e58c8e2868cd8366d4e571c0a21
  says: the signer is a constant in the code
  for:
  - action
  - justification
  - what
- id: noerc1271
  bytecode: '0xbf7fe109f674ab1341d69e67a262e50ce87eb7c1'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 call
  for:
  - what
- id: sel-batch
  selector: '0xbf7fe109f674ab1341d69e67a262e50ce87eb7c1'
  fn: batchClaimDeposit((address,uint256,bytes32,uint256,uint8,uint256,uint64)[],bytes[],bytes[])
  says: batch claim entry point
  for:
  - notes
- id: signercode
  code: '0x342bf88482af5e58c8e2868cd8366d4e571c0a21'
  is: empty
  says: the signer has no code at the block
  for:
  - justification
- id: r-today
  replay: '0x55f6ae3e90eaa01cbdf0c2ec05fa6d58ab29dd17ad4fcc5cc1616a52d1faf595'
  run: eip8151
  ok: true
  says: a real claim passes under EIP-8151
  for:
  - evidence-1
  - justification
- id: r-code
  replay: '0x55f6ae3e90eaa01cbdf0c2ec05fa6d58ab29dd17ad4fcc5cc1616a52d1faf595'
  run: eip8151_signer_code
  ok: false
  says: it reverts when the signer has real code
  for:
  - evidence-1
  - what
- id: r-deleg
  replay: '0x55f6ae3e90eaa01cbdf0c2ec05fa6d58ab29dd17ad4fcc5cc1616a52d1faf595'
  run: eip8151_signer_delegated
  ok: true
  says: a delegated signer still works
  for:
  - evidence-1
  - what
- id: r-call
  bytecode: '0xbf7fe109f674ab1341d69e67a262e50ce87eb7c1'
  has: 00000000000000000000000056d06158bb8d2e42a6c5994a9a12a5c6d642f0641691632b681307
  says: the router's claim calls 0x56d0…f064 with selector 2b681307
  for:
  - action
  - what
- id: r-callb
  bytecode: '0xbf7fe109f674ab1341d69e67a262e50ce87eb7c1'
  has: 00000000000000000000000056d06158bb8d2e42a6c5994a9a12a5c6d642f0646001600160a01b031663f7568d1a
  says: the router's batch claim calls 0x56d0…f064 with selector f7568d1a
  for:
  - what
- id: b-name
  call: '0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064'
  fn: name()(string)
  is: eNAT Burn
  says: the called contract is the eNAT Burn token
  for:
  - what
- id: b-disp
  bytecode: '0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064'
  has: 2b6813071461025d57
  says: the token dispatches 2b681307 to its own claim function
  for:
  - notes
- id: b-signer
  bytecode: '0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064'
  has: 7f000000000000000000000000342bf88482af5e58c8e2868cd8366d4e571c0a216001600160a01b0316816001600160a01b031614610ac557604051632e53e0ff
  says: the token compares a recovered address with the constant key 0x342b…0a21 and reverts 2e53e0ff otherwise
  for:
  - action
  - evidence-2
  - justification
  - what
- id: b-no1271
  bytecode: '0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 in the token
  for:
  - evidence-2
  - what
- id: r-bal
  call: '0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbf7fe109f674ab1341d69e67a262e50ce87eb7c1'
  is: '0'
  says: the router holds no eNAT Burn
  for:
  - notes
- id: mint
  logs: '0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26344007
  to: 26344007
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x000000000000000000000000bf7fe109f674ab1341d69e67a262e50ce87eb7c1'
  min: 1
  says: claims mint bENAT (Transfer from zero) to the router
  for:
  - what
- id: "who-sends"
  tx: "0x52f9abe32e85670f412d710eaf512acee4ba6702a0e849551c1b0da302cf55d3"
  to: "0xbf7fe109f674ab1341d69e67a262e50ce87eb7c1"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
- id: "deposit"
  tx: "0xb1cb132a5c131d75a835f8534791088d95aae5470adea29c1bfc0cd1138134a9"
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
- who: r-bf7fe109-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified claim router: claims need a signature from the fixed key 0x342b...0a21, and the router
    forwards each claim to the eNAT Burn token 0x56d0...f064, which mints bENAT and checks the same key; nothing
    replaces it, so claims stop if that account takes code: a migration notice; the fix needs a new router and a
    new token together. Re-rated MEDIUM to INFORMATIONAL, PQ-17. The first refuter''s objections were applied; a
    second round agreed.'
related: []
---

## What happens

The router forwards each deposit claim to the eNAT Burn token, which mints bENAT; both check an ECDSA signature against one key fixed in their code. If that key's account takes real code, every claim reverts and neither can replace the key. Bridge users cannot make it vouch.

## Evidence

- [Replay](https://etherscan.io/tx/0x55f6ae3e90eaa01cbdf0c2ec05fa6d58ab29dd17ad4fcc5cc1616a52d1faf595) of a real claim succeeds under EIP-8151 and reverts once the signer has real code.
- [Token bytecode](https://etherscan.io/address/0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064#code) compares the recovered address with the same constant key.

## Reviewer notes

### Mechanism

Unverified code. The router pushes the constant 0x342bf884…0a21 and compares the address the ecrecover precompile returns with it. claimDeposit calls the eNAT Burn token 0x56d0…f064 with selector 2b681307 and batchClaimDeposit with f7568d1a. The token dispatches 2b681307 to its own claim function, recovers a signature itself, compares it with the same constant and reverts 2e53e0ff otherwise; each claim mints bENAT (Transfer from zero). Neither contract has an ERC-1271 selector, a setter or a proxy. Claims are sent by relayers. The router holds no ETH and no bENAT. Amended text: bridge users need the key's signature and lose the deposit claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). A claimer first sends the eNAT to the operator's own account, which can send it back by a plain transfer, with or without code: a refused claim leaves the deposit with the operator, not locked here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: selector 0x1626ba7e absent from the router and the token.
- Ruled out: A new router alone: the token checks the same fixed key.
- Ruled out: A rated issue: the key's holder must move to real code before anything breaks.
- Ruled out: The token 0x56d0…f064 has no card of its own in the registry.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: said where a claimer's deposit sits when the claim is refused (#6011).
