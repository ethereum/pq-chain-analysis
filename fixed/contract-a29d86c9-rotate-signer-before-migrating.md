---
id: contract-a29d86c9-rotate-signer-before-migrating
format: 2
title: Dice game bets stop if its bet signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the stored bet signer's account takes real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2'
  code: bytecode
  code_url: https://etherscan.io/address/0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2#code
  copies: 1
  upgradeable: 'no'
  admin: '0xad482f549affa8227b2659025c5faf999dd8f903'
value:
  usd: 127
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the bet signer with setSecretSigner before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: msg
  bytecode: '0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2'
  has: 4543445341207369676e6174757265206973206e6f742076616c69642e
  says: the code reverts with 'ECDSA signature is not valid.' when the recovered address differs from the signer
  for:
  - evidence-1
  - justification
  - what
- id: place
  bytecode: '0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2'
  has: 63227ada37
  says: the bet-placing function that checks the signature is in the code
  for:
  - what
- id: setter
  selector: '0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2'
  fn: setSecretSigner(address)
  says: the code has the owner function that replaces the secret signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2'
  fn: secretSigner()(address)
  is: '0x42bc9395C0a4EcC08Db0A0EC75a3A71d056B191a'
  says: a secret signer is set at the block
  for:
  - action
  - what
- id: owner
  call: '0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2'
  fn: owner()(address)
  is: '0xAD482F549aFfa8227b2659025c5FAF999DD8F903'
  says: the owner is set
  for:
  - justification
  - what
- id: ownercode
  code: '0xad482f549affa8227b2659025c5faf999dd8f903'
  is: empty
  says: the owner is a plain account that can call the setter
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - notes
- id: locked
  call: '0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2'
  fn: lockedInBets()(uint128)
  is: '59400000000000000'
  says: 0.0594 ETH is locked in pending bets
  for:
  - whose
- id: refund
  selector: '0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2'
  fn: refundBet(uint256)
  says: bets return through refundBet, which needs no signature; opening a bet has no such path
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a29d86c9-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: The card does not state that the game is dormant (last signed bet at block 10,095,291 in 2020;
    0 calls in 90 days); a dormant contract that a live owner could restart must say so; whose could be ''mixed'':
    0.0594 of the 0.0705 ETH is players'' locked bets (the card was edited after this answer)'
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified dice game (read from bytecode and a decompile): a bet opens only with an ECDSA signature
    from the stored secret signer, a key account, no ERC-1271; the owner, a live key account, sets a new one with
    setSecretSigner. Re-rated from LOW to INFORMATIONAL PQ-17; a candidate on bytecode evidence. The refuter''s
    objection on whose is taken: mixed, since 0.0594 ETH of the 0.0705 ETH held is locked in players'' pending bets.
    Its dormancy point is not taken: no check on the card''s block backs it without a wide log read.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bytecode holds the signature revert and the owner-only setSecretSigner, the stored signer is an EOA and the owner is a plain account, so the card is a correctly rated PQ-17 INFORMATIONAL migration notice; it stays a candidate with its open question."
  claims: "7e69c24169537c78c5372f893c971dd40bbfb5e9724731fd5ac9a589c7b718d6"
related: []
---

## What happens

This unverified dice game accepts a bet only with an ECDSA signature from its stored secret signer. If that signer's account takes real code, new bets fail; an EIP-7702 delegation keeps working. The owner, a plain account, can set a new signer.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0xa29d86c94d8a2025349a7ee2fc23eccd11b005b2#code) holds the revert 'ECDSA signature is not valid.' and the owner function setSecretSigner.

## Reviewer notes

### Mechanism

Decompiled: placeBet (selector 0x227ada37) hashes the commit data, calls ecrecover with the given v, r, s and requires the result to equal the stored secretSigner, else reverts 'ECDSA signature is not valid.'. setSecretSigner (0xd702087f) is owner-only and replaces secretSigner. secretSigner() and croupier() both return 0x42bc...191a at the block; owner() is an account without code with nonce 91.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the final ERC-1271 selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas for the recovery: the scanner found no constant gas and none is in the decompiled call.

### Questions

- The contract has had no calls in 90 days and its last recoveries in the public table are from 2020; is the game still operated?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
