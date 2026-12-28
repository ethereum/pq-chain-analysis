---
id: contract-bf7fe109-fixed-signer
format: 2
title: "eNAT deposits can't be claimed once the router's fixed key takes real code"
status: confirmed
severity: CRITICAL
justification: "Users who already paid in would lose the tokens due to them: the key is fixed, and nothing here replaces it or pays."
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
impact: funds-locked
unfixed: third-party
action: "Send back or settle every open eNAT deposit and deploy a replacement with another key before 0x342b…0a21 takes real code."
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
- id: deposit
  tx: "0x273c7abd0c626213cbddef85069919517c6a906bd34a4544167b9e169a5a03ac"
  to: "0x342bf88482af5e58c8e2868cd8366d4e571c0a21"
  ok: true
  says: "a user's eNAT deposit to the operator, 41 blocks before the replayed claim, which names this transaction's hash"
  for:
  - what
  - justification
  - evidence-3
  - notes
- id: payout
  tx: "0xc25d38926103f2688df4095f99af84652fa8aa298a422af1f4e43f679ffee7cc"
  to: "0x342bf88482af5e58c8e2868cd8366d4e571c0a21"
  ok: true
  says: "the operator moves eNAT only by a transaction of its own that carries the transfer as data"
  for:
  - action
  - notes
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
- who: "skylenet:T-01a2bcc5-a7da-72ae-b313-1e44bd3df342, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode/decompiled code show the router and eNAT Burn both recover the same fixed key 0x342b..., claim mints bENAT, and no setter, owner or upgrade exists."
  claims: "610e5aaf963ee6d4a3a4565f5841d2697352dc7f06842de67374d55668c04039"
related: []
---

## What happens

Users send eNAT to the operator's account, then claim tokens for it here with the operator's signature. The router and the token both check one key fixed in their code. If that account takes real code, every claim reverts, nothing replaces the key, and no function gives the deposits back.

## Evidence

- [Replay](https://etherscan.io/tx/0x55f6ae3e90eaa01cbdf0c2ec05fa6d58ab29dd17ad4fcc5cc1616a52d1faf595) of a real claim succeeds under EIP-8151 and reverts once the signer has real code.
- [Token bytecode](https://etherscan.io/address/0x56d06158bb8d2e42a6c5994a9a12a5c6d642f064#code) compares the recovered address with the same constant key.
- A user's [eNAT deposit](https://etherscan.io/tx/0x273c7abd0c626213cbddef85069919517c6a906bd34a4544167b9e169a5a03ac) goes to the operator's own account first; the replayed claim names its hash.

## Reviewer notes

### Mechanism

Unverified code. The router pushes the constant 0x342bf884…0a21 and compares the address the ecrecover precompile returns with it. claimDeposit calls the eNAT Burn token 0x56d0…f064 with selector 2b681307 and batchClaimDeposit with f7568d1a. The token dispatches 2b681307 to its own claim function, recovers a signature itself, compares it with the same constant and reverts 2e53e0ff otherwise; each claim mints bENAT (Transfer from zero). Neither contract has an ERC-1271 selector, a setter or a proxy. Claims are sent by relayers. The router holds no ETH and no bENAT. Amended text: bridge users need the key's signature and lose the deposit claim when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Money behind the signature: a user first sends eNAT to the operator's account, by a transaction that carries the transfer as data, and the operator then signs. The replayed claim names the hash of its deposit, 0x273c…03ac. So a refused signature leaves a deposit with the operator that no function here pays out or returns. The operator can send eNAT back only by a transaction of its own, which nobody can count on and an account with real code can't start today. No setter, admin or upgrade exists: CRITICAL.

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
- 2026-12-28: #6037: INFORMATIONAL to CRITICAL after the census reading: users pay in before they get the signature, and nothing replaces the key. The deposit check now names one from before the block, and "with or without code" was wrong and is gone.
