---
id: contract-564bea2f-rotate-signer-before-migrating
format: 2
title: Bet signatures stop if the owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner's account takes real code; the owner can pass ownership to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x564bea2fcaed693f1fd40817ca6c9cbb4b7e4ff1'
  code: bytecode
  code_url: https://etherscan.io/address/0x564bea2fcaed693f1fd40817ca6c9cbb4b7e4ff1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfb0e7bb994748fbbd0854f96b214eae4840cdf0c'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call transferOwnership to a new key before moving the owner's account to real code.
evidence_level: bytecode
checks:
- id: ec
  bytecode: '0x564bea2fcaed693f1fd40817ca6c9cbb4b7e4ff1'
  has: 5afa15801561150a573d6000803e3d6000fd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff16611532610d94565b73ffffffffffffffffffffffffffffffffffffffff16146115bb57
  says: the recovery runs with all gas and its result is compared with the answer of an internal getter
  for:
  - evidence-1
  - what
- id: ownerget
  bytecode: '0x564bea2fcaed693f1fd40817ca6c9cbb4b7e4ff1'
  has: 5b60008060009054906101000a900473ffffffffffffffffffffffffffffffffffffffff16905090565b
  says: that getter returns the address in storage slot 0, the owner
  for:
  - evidence-1
  - what
- id: owner
  call: '0x564bea2fcaed693f1fd40817ca6c9cbb4b7e4ff1'
  fn: owner()(address)
  is: '0xfb0e7bb994748fbbd0854f96b214eae4840cdf0c'
  says: the owner is this address
  for:
  - evidence-1
  - justification
  - what
- id: ownercode
  code: '0xfb0e7bb994748fbbd0854f96b214eae4840cdf0c'
  is: empty
  says: the owner's account holds no code at the block
  for:
  - what
- id: placebet
  selector: '0x564bea2fcaed693f1fd40817ca6c9cbb4b7e4ff1'
  fn: placeBet(uint256,uint256,uint256,uint256,bool,bytes32,bytes32)
  says: placeBet takes the signature parts as its last two arguments
  for:
  - what
- id: msg
  bytecode: '0x564bea2fcaed693f1fd40817ca6c9cbb4b7e4ff1'
  has: 4543445341207369676e6174757265206973206e6f742076616c69642e
  says: the contract carries the revert reason for a bad signature
  for:
  - what
- id: transfer
  call: '0x564bea2fcaed693f1fd40817ca6c9cbb4b7e4ff1'
  fn: transferOwnership(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0xfb0e7bb994748fbbd0854f96b214eae4840cdf0c'
  is: 0x
  says: the owner can call transferOwnership at the block (read-only simulation)
  for:
  - action
  - justification
  - what
- id: notowner
  call: '0x564bea2fcaed693f1fd40817ca6c9cbb4b7e4ff1'
  fn: transferOwnership(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can call it
  for:
  - action
  - justification
  - what
- id: tx
  tx: '0x2339caf4b8f01a342c5b0f3c3fd3db307527da8b36eb69f668cc09a4ce2165bb'
  to: '0x564bea2fcaed693f1fd40817ca6c9cbb4b7e4ff1'
  ok: true
  says: a placeBet call by the owner succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-564bea2f, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: 'agree: title: ''Dice game'' is inferred from the placeBet name only (minor); card does not say the contract
    is dormant since April 2022 (the card was edited after this answer)'
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified betting contract (placeBet recovers an ECDSA signature and compares it with the stored
    owner, a plain account that replaces itself with transferOwnership; the old row named the wrong setter setWealthTaxIncrementThreshold;
    last bet April 2022; holds 0.0004 ETH, 0.0002 ETH of it in open bets): INFORMATIONAL PQ-17 notice, candidate
    (unverified; that the recovery is reached only from placeBet rests on bytecode, a question on the card). Refuter
    agreed with two minor objections: the title''s ''Dice game'' was inferred from the placeBet name alone, so I
    changed the title to ''Bet signatures stop if the owner''s account takes real code''; dormancy (since April
    2022) is in the header and the evidence''s dated transaction. whose null.'
related: []
---

## What happens

The contract checks an ECDSA signature against its owner's address when a bet is placed. If the owner's account takes real code, that check fails; an EIP-7702 delegation keeps working. The owner can first hand ownership to another key.

## Evidence

- [Code at the address](https://etherscan.io/address/0x564bea2fcaed693f1fd40817ca6c9cbb4b7e4ff1#code) compares the recovered signer with the stored owner.
- [A bet the owner placed in April 2022](https://etherscan.io/tx/0x2339caf4b8f01a342c5b0f3c3fd3db307527da8b36eb69f668cc09a4ce2165bb) went through.

## Reviewer notes

### Mechanism

Unverified code, read from its bytecode. placeBet(uint256,uint256,uint256,uint256,bool,bytes32,bytes32) hashes the commit data and calls the ecrecover precompile with v fixed to 27 (0x1b), the two bytes32 arguments as r and s, and all remaining gas (GAS then STATICCALL). It reverts 'ECDSA signature is not valid.' unless the recovered address equals owner(), the slot-0 Ownable getter. transferOwnership(address) is the OpenZeppelin Ownable setter, owner-only. No ERC-1271 branch exists near the recovery. The one real placeBet (block 14,589,439) was sent by the owner itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the call forwards all gas (GAS before STATICCALL), so no gas fault.
- Ruled out: an ERC-1271 path: none in the bytecode around the recovery; the owner account is a plain account at the block.
- Ruled out: the setter named in the old card (setWealthTaxIncrementThreshold) does not replace a key; the real route is transferOwnership.
- Ruled out: other recoveries: a scan of the opcodes finds one STATICCALL in the runtime code.

### Questions

- Is the recovery reached only from placeBet? Read from bytecode, no verified source or decompilation.
- No call in the 90 days before the block per the dossier; no check re-runs it (needs logs). Held: 0.0004 ETH, 0.0002 ETH locked in bets: whose money is not shown, so whose is empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
