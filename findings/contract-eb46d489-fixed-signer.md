---
id: contract-eb46d489-fixed-signer
format: 2
title: Payment contract's signed call stops if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, payers lose the signed payment and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeb46d489a5e0e75c79587b164f3ec396bf211989'
  code: decompiled
  code_url: code/0x732b1137cef3959a6085e9954bebba3ec52c469ecd99543f1008604b3b9f1ebd.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x5501ce099aef51b1ec5baf4177678fd9fe788b17'
value:
  usd: 71
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep signing key 0x6cff9a61… off real code, or deploy a new payment contract with a new signer before moving
  it.
evidence_level: bytecode
checks:
- id: signer
  bytecode: '0xeb46d489a5e0e75c79587b164f3ec396bf211989'
  has: 736cff9a61050dd4fa574dcca3523d686a024bc755611d3756
  says: the signed function passes the constant 0x6cff9a61… to the signature check routine
  for:
  - action
  - evidence-1
  - justification
  - what
- id: eq
  bytecode: '0xeb46d489a5e0e75c79587b164f3ec396bf211989'
  has: 5b6001600160a01b03161461097357
  says: the routine requires the recovered address to equal that address, else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: msg
  bytecode: '0xeb46d489a5e0e75c79587b164f3ec396bf211989'
  has: 7369676e617475726520696e76616c6964
  says: the revert reason is 'signature invalid'
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0xeb46d489a5e0e75c79587b164f3ec396bf211989'
  has: 60019060a0016020604051602081039080840390855afa
  says: ECDSA recovery calls the precompile with all remaining gas
  for:
  - what
- id: sel
  bytecode: '0xeb46d489a5e0e75c79587b164f3ec396bf211989'
  has: 63e27693b1
  says: the signed function's selector is in the dispatcher
  for:
  - what
- id: tx
  tx: '0x3e64277e7215b78cd395143f589277dbe6dd41fd3216b4430c988f15bbd6a8da'
  to: '0xeb46d489a5e0e75c79587b164f3ec396bf211989'
  ok: true
  says: a call to the signed function succeeded
  for:
  - evidence-2
- id: scode
  code: '0x6cff9a61050dd4fa574dcca3523d686a024bc755'
  is: empty
  says: the signing key has no code at the block
  for:
  - action
  - justification
  - what
- id: snonce
  nonce: '0x6cff9a61050dd4fa574dcca3523d686a024bc755'
  is: 0
  says: the signing key has never sent a transaction
  for:
  - action
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xeb46d489a5e0e75c79587b164f3ec396bf211989'
  is: 71100000
  says: the contract holds 71.1 USDT
  for:
  - whose
  - notes
- id: owner
  call: '0xeb46d489a5e0e75c79587b164f3ec396bf211989'
  fn: owner()(address)
  is: '0x5501ce099aef51b1ec5baf4177678fd9fe788b17'
  says: the contract's owner
  for:
  - notes
- id: "who-sends"
  tx: "0x04a37759d2ca32c52effb31a6ce74078f48d95e0c2547605eca61ab840b4b746"
  to: "0xeb46d489a5e0e75c79587b164f3ec396bf211989"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
- id: team-amount
  storage: '0xeb46d489a5e0e75c79587b164f3ec396bf211989'
  slot: '0x2'
  is: '0x00000000000000000000000000000000000000000000000000000000043ce660'
  says: the whole 71.1 USDT held is the team's amount (slot 2 = 71,100,000), so whose is operator
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eb46d489, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract (71 USDT): the signed function 0xe27693b1 recovers against a signer pushed
    as a constant in the code, so it stops if that key takes real code; withdrawals check the caller, so nothing
    locks. Re-rated HIGH to INFORMATIONAL, PQ-17. Candidate: who holds the key (never sent a transaction) stays
    open. Refuter agreed with no objection.'
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: selector 0xe27693b1 passes constant 0x6cff9a61 to check reverting signature invalid (bytecode), no setter or proxy; tx succeeded; holds 71.1 USDT (team); signer no code; payers lose, unfixed third-party"
  claims: "3e3036a99f940c800257ca1d17f6289e41ded1fd6d63caf5f031d9c8e9b1fdf8"
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: selector 0xe27693b1 passes constant 0x6cff9a61 to check reverting signature invalid (bytecode), no setter or proxy; tx succeeded; holds 71.1 USDT (team); signer no code; payers lose, unfixed third-party"
  claims: "f2f46d138a36dfcc07e574b0d9676743300f637565e41991f58b78aef4b52523"
related: []
---

## What happens

This payment contract runs its signed function only with an ECDSA signature from one address written into its code. If that key's account takes real code, the function reverts for everyone and payers can't make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [The contract's code](https://etherscan.io/address/0xeb46d489a5e0e75c79587b164f3ec396bf211989#code) passes the constant signer to a check that reverts with 'signature invalid' on a mismatch.
- [A signed call](https://etherscan.io/tx/0x3e64277e7215b78cd395143f589277dbe6dd41fd3216b4430c988f15bbd6a8da) to the function succeeded.

## Reviewer notes

### Mechanism

Unverified code (revert strings 'ValueMattersPayment: …'), read from the disassembly. Selector 0xe27693b1 builds a message, then at 0x14b0 pushes the constant 0x6cff9a61050dd4fa574dcca3523d686a024bc755 and jumps to routine 0x1d37. That routine requires the address to be nonzero, hashes the message with the eth_sign prefix, recovers with OpenZeppelin ECDSA (staticcall to the precompile with all remaining gas) and requires the result to equal the constant, else reverts 'signature invalid'. This is the only call site of the routine. The signer is a PUSH20 constant: no setter changes it and the contract is not a proxy. Amended text: payers need the key's signature and lose the signed payment when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery staticcall forwards all remaining gas.
- Ruled out: locked funds: refWithdraw and the team withdrawal check msg.sender, not a signature (decompiled code), so the USDT stays withdrawable.
- Ruled out: an ERC-1271 path for a signer with code: none in the routine.
- Ruled out: a way to replace the signer: it is a constant in the code and the contract is not a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: whose filled in from the team amount (slot 2).
