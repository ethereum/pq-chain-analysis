---
id: contract-f57760c0-sender-gas-limits
format: 2
title: Fungo Puzzle mints sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: Minters set each mint's gas limit; two real mints with under 3,100 gas to spare fail under EIP-8151.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  code: decompiled
  code_url: code/0x154829128d155a03721d65d11d9354c41ec79b69e1394a104cc67fcb63598f39.sol
  copies: 1
  admin: '0xe0d0ec6b4ae25bc16849eacebbf7cb99ffd5f9f7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 595
impact: liveness
action: Re-estimate or pad the gas limit of mint transactions after EIP-8151 activates; today's estimates leave
  too little spare.
evidence_level: executed
checks:
- id: code
  code: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  is: contract
  says: the address holds contract code
  for:
  - evidence-2
- id: rec-gas
  bytecode: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  has: 60015afa
  says: 'the recovery is a STATICCALL to address 1 given GAS: the code fixes no gas amount'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-sel
  bytecode: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  has: 639de6e558
  says: the code dispatches the mint selector 0x9de6e558 that both transactions call
  for:
  - what
- id: name
  call: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  fn: name()(string)
  is: Fungo Puzzle
  says: the token's name on chain is Fungo Puzzle
  for:
  - what
- id: signer-slot
  storage: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  slot: 12
  is: '0xf6c03082a485f52093abc297fc59c63e0adaefdc'
  says: the stored signer key in slot 12
  for:
  - what
- id: signer
  call: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  fn: signer()(address)
  is: '0xf6c03082a485f52093abc297fc59c63e0adaefdc'
  says: signer() returns the stored key
  for:
  - what
- id: signer-code
  code: '0xf6c03082a485f52093abc297fc59c63e0adaefdc'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: paused
  call: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: minted
  call: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  fn: minted()(uint256)
  is: 476
  says: 476 tokens are minted at the block
  for:
  - notes
- id: max
  call: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  fn: maxTotal()(uint256)
  is: 3333
  says: the cap is 3,333 tokens
  for:
  - notes
- id: owner
  call: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  fn: owner()(address)
  is: '0xe0d0ec6b4ae25bc16849eacebbf7cb99ffd5f9f7'
  says: the owner at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xe0d0ec6b4ae25bc16849eacebbf7cb99ffd5f9f7'
  is: 5
  says: the owner has sent 5 transactions
  for:
  - notes
- id: tx1
  tx: '0x63d229be5150b8312f22ae9ed0a584ff05db5252b533db4107ecf293d6378a7b'
  to: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  ok: true
  says: a mint sent by its minter 0x412b...b6ce, limit 163,685, gasUsed 161,238, succeeded
  for:
  - evidence-1
  - justification
  - what
- id: tx2
  tx: '0xc1530f6fb468af6b0b9e10d8e6f0a039dafeae01d19e426c57798f3726774d76'
  to: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  ok: true
  says: a mint sent by its minter 0x508b...3549, limit 145,293, gasUsed 144,138, succeeded
  for:
  - justification
  - what
- id: s1-code
  code: '0x412b39c9fb62ebbc74cfc044c04cdbbb1077b6ce'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'the first minter is an account with an EIP-7702 delegation: it sends its own transactions and sets their
    gas limit'
  for:
  - action
  - justification
- id: s2-code
  code: '0x508bcbc1f9637f41d2a7be9bee364b23e6003549'
  is: empty
  says: 'the second minter has no code: it sets its own gas limit'
  for:
  - action
  - justification
- id: r1-today
  replay: '0x63d229be5150b8312f22ae9ed0a584ff05db5252b533db4107ecf293d6378a7b'
  run: today
  ok: true
  says: the first mint succeeds replayed as sent, 161,238 gas
  for:
  - evidence-1
  - what
- id: r1-8151
  replay: '0x63d229be5150b8312f22ae9ed0a584ff05db5252b533db4107ecf293d6378a7b'
  run: eip8151
  ok: false
  says: under EIP-8151 the first mint runs out of gas at its limit of 163,685
  for:
  - action
  - evidence-1
  - justification
  - what
- id: r1-deleg
  replay: '0x63d229be5150b8312f22ae9ed0a584ff05db5252b533db4107ecf293d6378a7b'
  run: eip8151_signer_delegated
  ok: false
  says: 'it runs out of gas the same with the signer delegated, which still recovers: gas'
  for:
  - evidence-1
- id: r1-code
  replay: '0x63d229be5150b8312f22ae9ed0a584ff05db5252b533db4107ecf293d6378a7b'
  run: eip8151_signer_code
  ok: false
  says: 'with real code at the signer the mint reverts: the recovered address is checked against the signer'
  for:
  - what
- id: r2-today
  replay: '0xc1530f6fb468af6b0b9e10d8e6f0a039dafeae01d19e426c57798f3726774d76'
  run: today
  ok: true
  says: the second mint succeeds replayed as sent, 144,138 gas
  for:
  - what
- id: r2-8151
  replay: '0xc1530f6fb468af6b0b9e10d8e6f0a039dafeae01d19e426c57798f3726774d76'
  run: eip8151
  ok: false
  says: under EIP-8151 the second mint runs out of gas at its limit of 145,293
  for:
  - action
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 adds 3,100 gas to a recovery of a cold address, 200 of a warm one
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f57760c0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Fungo Puzzle''s mint gives the signature check all remaining gas; two real mints left under 3,100
    gas spare and run out under EIP-8151: LOW under PQ-18, a sender''s gas limit. Stays a candidate: the more-gas
    replay was not run. Refuter agreed; no reader corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node: limits 163,685/145,293, gasUsed 161,238/144,138, empty access lists, so spare 2,447/1,155 is under the 3,100 cold surcharge; the 0x01 call is given GAS (60015afa, once)"
  claims: "1aa7847927e0c220d975d427413e33e09d0bd99f1f5f657da6bfba273702fd7b"
related: []
---

## What happens

This NFT contract mints when the minter sends a ticket signed by a stored signer key, recovered with ecrecover; the code fixes no gas amount for the recovery. Under EIP-8151 two real mints, sent by their minters with little gas to spare, run out of gas; both succeed today.

## Evidence

- [A real mint](https://etherscan.io/tx/0x63d229be5150b8312f22ae9ed0a584ff05db5252b533db4107ecf293d6378a7b) succeeds replayed today and runs out of gas under EIP-8151 at its limit of 163,685, also with the signer delegated.
- [The contract's code](https://etherscan.io/address/0xf57760c0f36cd701d46baea3c4319a69a7c16df7#code) is unverified; its one signature recovery calls address 1 with all remaining gas.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and a decompiler's output. The mint function (selector 0x9de6e558, arguments: two hashes, minter, deadline, signature) reverts while paused, requires msg.sender to be the named minter and the deadline not passed, builds an EIP-712 ticket hash and recovers it with a STATICCALL to address 1 given GAS (bytes 60015afa, once in the code). The recovered address must be the stored signer (slot 12, 0xf6c0...dfdc, an account without code): the replay with real code at the signer reverts. Then it mints the next token. At the block the sale is open: paused() is false, minted() is 476 of maxTotal() 3,333. Tx 0x63d229be (block 26,423,862) from 0x412b...b6ce (an EIP-7702 delegated account) and tx 0xc1530f6f (block 26,429,098) from 0x508b...3549 (no code) are direct mints by the minter itself, value 0; limits 163,685 and 145,293, gasUsed 161,238 and 144,138 (2,447 and 1,155 spare). The only logs in each are this contract's. Under EIP-8151 the cold signer's recovery costs up to 3,100 more, and both replays run out of gas at their limits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the only call to address 1 is given GAS (bytes 60015afa, once).
- Ruled out: a bundled signature: each transaction is the minter's direct call of this contract, its logs are only this contract's, and the code makes one recovery.
- Ruled out: a claim about every mint: only these two mints' margins are measured; limits padded by more than the extra recovery cost, or estimated after activation, pass.
- Ruled out: the signer key's own migration notice (the replay with real code at the signer reverts; the owner 0xe0d0...f9f7, an account without code and nonce 5, can replace the signer with an owner-only setter, selector 0x6c19e783) is a separate notice for this address, not folded here.
- Ruled out: that more gas fixes it is not measured: the dossier has no eip8151_more_gas run; it rests on the recovery being given all remaining gas, so the card stays a candidate.

### Questions

- Replay 0x63d229be5150b8312f22ae9ed0a584ff05db5252b533db4107ecf293d6378a7b with run eip8151_more_gas: the dossier has only today, eip8151, eip8151_signer_code and eip8151_signer_delegated, so the gas this mint needs under EIP-8151 is not measured.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
