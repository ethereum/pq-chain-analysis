---
id: contract-117bfc50-7702-own-key-only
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
  address: '0x117bfc508f5fb842eb617f9e6b847d1d24ce22a5'
  code: bytecode
  code_url: https://etherscan.io/address/0x117bfc508f5fb842eb617f9e6b847d1d24ce22a5#code
  copies: 16
  family: '0xc9e78f5477b0b98c5bd6597de10e36e48ee265544ad684f4dd5a09c9e20e36be'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or move funds and switch to logic with another key, before this account takes
  real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x117bfc508f5fb842eb617f9e6b847d1d24ce22a5'
  is: delegation
  target: '0x42025f6b3330e4c322c46f81831edbfd7d752bbd'
  says: the account holds an EIP-7702 delegation to the batch-call logic
  for:
  - action
  - justification
  - what
  - whose
- id: ecself
  bytecode: '0x42025f6b3330e4c322c46f81831edbfd7d752bbd'
  has: 30916001915060a0016020604051602081039080840390855afa158015610201573d6000803e3d6000fd5b505050602060405103516001600160a01b03161461023257
  says: the code calls the ecrecover precompile with all gas and compares the result with ADDRESS, the account's
    own address, reverting otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  selector: '0x42025f6b3330e4c322c46f81831edbfd7d752bbd'
  fn: execute((address,uint256,bytes)[],uint256,bytes)
  says: the signed batch-execute function
  for:
  - evidence-1
  - what
- id: noncefn
  selector: '0x42025f6b3330e4c322c46f81831edbfd7d752bbd'
  fn: nonce()
  says: the nonce view
  for:
  - what
- id: relay
  tx: '0xf8f7ae5e17eb3118025e3fc6f616420013e54075578732d6a931869dda5ac299'
  to: '0x117bfc508f5fb842eb617f9e6b847d1d24ce22a5'
  ok: true
  says: a relayer called the account's signed execute successfully
  for:
  - evidence-2
  - what
- id: nonce
  call: '0x117bfc508f5fb842eb617f9e6b847d1d24ce22a5'
  data: '0xaffed0e0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: one signed batch has run through this logic
  for:
  - evidence-2
- id: txcount
  nonce: '0x117bfc508f5fb842eb617f9e6b847d1d24ce22a5'
  is: 112
  says: the account has sent 112 transactions with its own key
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x117bfc508f5fb842eb617f9e6b847d1d24ce22a5'
  is: 4487504490000
  says: the account holds 0.0000045 ETH
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-117bfc50, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account delegating to unverified code 0x42025f6b: a signed batch of calls runs only
    when the signature recovers to the account''s own address (no ERC-1271, no caller check, all gas). If the account
    takes that logic as real code, the batch path stops. PQ-20 migration notice, INFORMATIONAL (was LOW), bytecode
    evidence, so a candidate; its token holdings beyond ETH stay a question. Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and replay re-runs as stated; an INFORMATIONAL migration notice"
  claims: "51ea7f2adf1c1fa16024056263e21e243b5b64afb7628cef094f8b4630c91dca"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok: execute recovers to ADDRESS only (0x5cd5d233), three selectors total, relayer use logged, nonce 1, ETH matches; no duplicate."
  claims: "43e8e04e061369713ec7c36f768208807b0d866bd24c5afbca9bf411b61f3611"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run ok: execute recovers to ADDRESS only (0x5cd5d233), three selectors total, relayer use logged, nonce 1, ETH matches; no duplicate."
  claims: "884943a1d0288acc8538f94ebd8be9550ec3696e2b1196d2ee88c2a9b70020eb"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (8 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "618f3680420584d42316d86c5765d7e4d19b235676045362ae5d00ea154a32e7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 16, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "9c5c1f8c77317f9e185fef3b3cd1a3ac06f8a363bfef3f915c4fc018a0909f7d"
related: []
---

## What happens

This account delegates to logic that runs a batch of calls when a signature recovers to the account's own address. If the account takes this logic as real code, its own signatures stop counting and the logic has no other way to authorise calls. An EIP-7702 delegation keeps working.

## Evidence

- [The delegate code](https://etherscan.io/address/0x42025f6b3330e4c322c46f81831edbfd7d752bbd#code) requires the recovered signer to equal the account's own address before it runs the calls.
- [A relayed transaction](https://etherscan.io/tx/0xf8f7ae5e17eb3118025e3fc6f616420013e54075578732d6a931869dda5ac299) ran a signed batch for this account.

## Reviewer notes

### Mechanism

The account (nonce 112) holds an EIP-7702 delegation to unverified code 0x42025f6b. That code has three functions: 0x143ca9b0 (execute a batch with a deadline and a 65-byte signature), 0x4185ba74 (the hash of a batch) and 0xaffed0e0 (the nonce, at slot 0xb12a1b39...). Execute checks the deadline, requires a 65-byte signature, calls the ecrecover precompile with all gas (STATICCALL at 0x1f0), and requires the result to equal ADDRESS (0x1d7 to 0x215), else reverts 0x5cd5d233. It then increments the nonce and CALLs each target with value and data (0x318), reverting on failure. Empty calldata stops (receives ETH). No CALLER check, stored key or ERC-1271 path exists in the disassembly. As real code at this account, ecrecover under EIP-8151 returns nothing for the account itself, so execute always reverts, and EIP-3607 stops the account sending ordinary transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 accounts delegate to this code.
- Ruled out: a direct path: the disassembly has no CALLER or ORIGIN opcode and only three selectors; only 0x143ca9b0 makes an outgoing CALL.
- Ruled out: a fixed gas amount: the precompile call forwards all gas (GAS before STATICCALL at 0x1ef).
- Ruled out: a failure under EIP-8151 alone: the family's replay of tx 0x07813bc5 succeeds under the eip8151 run (another account of the same code); with the delegation in place the recovery still returns the account.
- Ruled out: other copies: 16 more addresses run this code; this card covers this account only.
- Ruled out: further holdings: the funds-locked impact stands on the ETH alone (0.0000045); the card claims no token holding, and a held token would not change the impact or the finding's shape.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed from re-run checks; the holdings question settled as a scope note (see Checks).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 17 -> 16, every account on the delegate at block 26,438,999 (#3670).
