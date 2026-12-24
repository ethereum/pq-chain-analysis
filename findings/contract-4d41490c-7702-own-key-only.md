---
id: contract-4d41490c-7702-own-key-only
format: 2
title: Account's signed batch calls stop if it installs this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the key holder installs this logic as real code; as a delegation it keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d41490c1118c5670f631df418c187b2afb3f375'
  code: bytecode
  code_url: https://etherscan.io/address/0x4d41490c1118c5670f631df418c187b2afb3f375#code
  copies: 573
  family: '0x4f2a1cb6cfaa45711ad3a972e33c2ac9bc21c7cb25b385fb3278171b518d3154'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or install account code that checks another key, before giving this account
  real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x4d41490c1118c5670f631df418c187b2afb3f375'
  is: delegation
  target: '0xd75ba5e163fa5dd3b764f6d5c21210de3832a6ba'
  says: the address is an account delegated by EIP-7702 to this logic
  for:
  - action
  - justification
  - what
  - whose
- id: name
  call: '0x4d41490c1118c5670f631df418c187b2afb3f375'
  fn: NAME()(string)
  is: Multicall37702Signed
  says: the logic names itself a signed multicall for EIP-7702 accounts
  for:
  - what
- id: ecrec
  bytecode: '0xd75ba5e163fa5dd3b764f6d5c21210de3832a6ba'
  has: 60015afa
  says: the code staticcalls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xd75ba5e163fa5dd3b764f6d5c21210de3832a6ba'
  has: 306001600160a01b03821603610e5f57
  says: the recovered address is compared with ADDRESS, the account itself, and a mismatch jumps to the revert
  for:
  - action
  - evidence-1
  - justification
  - what
- id: err
  bytecode: '0xd75ba5e163fa5dd3b764f6d5c21210de3832a6ba'
  has: 63145ba8f560e11b
  says: the revert raises error 0x28b751ea with the recovered address and the account's own address
  for:
  - evidence-1
  - what
- id: nonce
  nonce: '0x4d41490c1118c5670f631df418c187b2afb3f375'
  is: 11
  says: the account's key has sent transactions itself
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4d41490c1118c5670f631df418c187b2afb3f375'
  is: '16801651146000'
  says: the account holds about 0.0000168 ETH of its own
  for:
  - whose
- id: tx
  tx: '0xe70a0b896b35c318097d3368320395d6abcdd1935e710d09d002fb80c870a402'
  to: '0x4d41490c1118c5670f631df418c187b2afb3f375'
  ok: true
  says: a relayed signed sweep to this account succeeded
  for:
  - evidence-2
- id: replay-self
  replay: '0x395ee758e7cc7c1e3470d83ec2f84aaee326ba8cc574d370ef08f2e3df1aabc8'
  run: eip8151_self_real_code
  ok: false
  says: a batch call by another account running this code reverts once that account holds the logic as real code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4d41490c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegated to unverified Multicall37702Signed code whose batch and sweep act
    only when the recovered address is the account itself, with no direct-call or ERC-1271 path. Its signed calls
    stop only if it installs that logic as real code: INFORMATIONAL PQ-20 (re-rated from LOW), candidate (bytecode).
    Author and refuter agree.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg, ecrec and cmp hold: the delegate recovers via address 1 and reverts unless the signer is ADDRESS itself, a PQ-20 own-key shape"
  claims: "e0a9ebdaf4d24afa769f59db100f794ee3d487f4ac5f67c89d43a3e0620f4969"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: delegation to Multicall37702Signed that reverts unless ecrecover equals address(this), signed sweep tx succeeded, replay-self failed as claimed, no other finding filed."
  claims: "e811c6f5cd20eb7f468c7f200fdebccc0e9cd7536dcbfe08c1e8f866694cce3e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cmp and err show the signed entries revert unless the recovered signer equals ADDRESS; tx 0xe70a0b89 (selector 0x44302e68, sent by another address) succeeded; replay-self fails with real code"
  claims: "f310c38e52865b897e7fd8c5b6fe2251d486a520e0c3db5a00a4730d1d69a95e"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (9 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "975bb7d7cbe6c315768e0104ecc62e137b4de6be7fb06fb7a70863c2e535e484"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 232 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "60c83252f7195bfc5adcadc92c2ad8f0ef8f3b1b19e92b091f94a6b898b4c6e8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 573, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "6f2150340790cce18996e0e542b27e97ad1122b5b026adca13119da79f28d3dd"
related: []
---

## What happens

This account runs signed batch and sweep logic by EIP-7702 delegation; it acts only on a signature that recovers to the account's own address. If the account installs this logic as real code, its own signatures stop counting; as a delegation they keep working.

## Evidence

- The [delegate code](https://etherscan.io/address/0xd75ba5e163fa5dd3b764f6d5c21210de3832a6ba#code) recovers the signer with ecrecover and reverts unless it equals the account's own address.
- A [signed sweep](https://etherscan.io/tx/0xe70a0b896b35c318097d3368320395d6abcdd1935e710d09d002fb80c870a402) relayed to this account went through.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 11) delegated by EIP-7702 to 0xd75ba5e1…, unverified code that names itself Multicall37702Signed, version 1. Two signed entry points, 0x44302e68 (call then sweep a token or ETH) and 0xe6528386 (batch of calls), check a deadline and a stored nonce, build an EIP-712 digest with address(this) as verifying contract, recover the signer through the ecrecover precompile with all remaining gas, and compare it with ADDRESS (two sites in the runtime code, offsets 0xd67 and 0xfe8). A mismatch reverts with error 0x28b751ea(recovered, address(this)); a match increments the nonce and runs the calls. Every external call that moves value sits after that check or reverts with it. The code has no CALLER opcode, so no path for a direct call from the account itself, and no ERC-1271 call. Under EIP-8151 a delegated account still recovers, so nothing breaks while the delegation stays; if the account takes this logic as real code, ecrecover returns nothing for it and every signed call reverts. A fork replay of a batch call by another account running this code succeeds under EIP-8151 and reverts when that account holds the logic as real code.

### Checks

- Header facts: this address alone, at block 26,438,999; 576 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch: the disassembly has one STATICCALL to precompile 0x01 on the signed path and no other call before the ADDRESS comparison.
- Ruled out: a direct path: the runtime code has no CALLER opcode in its instruction stream, so nothing accepts a call from the account itself in place of the signature.
- Ruled out: a break under EIP-8151 alone: the family's replay 0x395ee758… succeeds under the eip8151 run; the recovery forwards all gas, so no fixed gas amount.
- Ruled out: the copy that holds the most per the study, 0xb153d70ca4ba5506b3f67eb682575919a6e26f02: delegated to the same code (0xef0100d75ba5…), nonce 153, 0 ETH at the block; each delegated account is its own wallet, and this address is in use itself (a signed sweep in the 90 days to the block).
- Copies (#3670): 573 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 576 -> 232, in use (#3670).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 232 -> 573, every account on the delegate at the block (#4188).
