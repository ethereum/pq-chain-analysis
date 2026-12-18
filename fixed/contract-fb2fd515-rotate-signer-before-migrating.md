---
id: contract-fb2fd515-rotate-signer-before-migrating
format: 2
title: Withdrawal signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the owner can then set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb2fd515e35752abd79a0121a9c95e0868a80bb6'
  code: bytecode
  code_url: https://etherscan.io/address/0xfb2fd515e35752abd79a0121a9c95e0868a80bb6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x055565df3023e2f2f6fb5fdf1f22ab066abd86f2'
value:
  usd: 4805
  basis: held
activity:
  txs_90d: 21
impact: liveness
action: Set a new signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: executed
checks:
- id: signer
  call: '0xfb2fd515e35752abd79a0121a9c95e0868a80bb6'
  fn: signerAddress()(address)
  is: '0xa34abb1ab20b9aa5fa71961be09f3374bae657bd'
  says: the stored signer key
  for:
  - evidence-2
  - what
- id: setter
  selector: '0xfb2fd515e35752abd79a0121a9c95e0868a80bb6'
  fn: setSignerAddress(address)
  says: the code has an owner-only function that replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-withdraw
  bytecode: '0xfb2fd515e35752abd79a0121a9c95e0868a80bb6'
  has: 63ae57de0c
  says: the code dispatches the signed payout function 0xae57de0c
  for:
  - what
- id: owner
  call: '0xfb2fd515e35752abd79a0121a9c95e0868a80bb6'
  fn: owner()(address)
  is: '0x055565df3023e2f2f6fb5fdf1f22ab066abd86f2'
  says: the owner who can set a new signer
  for:
  - action
  - justification
- id: owner-eoa
  nonce: '0x055565df3023e2f2f6fb5fdf1f22ab066abd86f2'
  min: 1
  says: the owner is a key that has sent transactions
  for:
  - action
  - justification
- id: tx
  tx: '0x0bce8a4dcee025dfb286c17d17af85b69d910a14cd79b77df74bdb7d86374be7'
  to: '0xfb2fd515e35752abd79a0121a9c95e0868a80bb6'
  ok: true
  says: a real signed payout called this contract directly and succeeded
  for:
  - evidence-1
- id: replay
  replay: '0x0bce8a4dcee025dfb286c17d17af85b69d910a14cd79b77df74bdb7d86374be7'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer, the payout reverts
  for:
  - evidence-1
  - justification
  - what
- id: replay-7702
  replay: '0x0bce8a4dcee025dfb286c17d17af85b69d910a14cd79b77df74bdb7d86374be7'
  run: eip8151_signer_delegated
  ok: true
  says: with an EIP-7702 delegation at the signer, the payout still works
  for:
  - what
- id: allgas
  bytecode: '0xfb2fd515e35752abd79a0121a9c95e0868a80bb6'
  has: 60015afa
  says: the recovery calls the precompile with all remaining gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fb2fd515, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified keeper-payout contract: a payout request needs a signature from one stored key (0xa34a...,
    plain, never sent), and the live owner can replace it with setSignerAddress; a replay of tx 0x0bce...74be7 reverts
    with real code at the signer and works with a delegation. Re-rated from LOW to INFORMATIONAL PQ-17 (rotate first).
    Holds about $4.8k USDT. Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: the signer, setter, owner and transaction checks pass on the node, the fork replays show a revert with code at the signer and success with an EIP-7702 delegation, and setSignerAddress succeeds from the owner but reverts OwnableUnauthorizedAccount for anyone else. It breaks only if the signer migrates, so the rules make it a PQ-17 migration notice, INFORMATIONAL, with impact liveness and a correct action."
  claims: "ce49811cff4bb6ac2bfdfda54258288866d300d54375013466044cd6efdaaa59"
related: []
---

## What happens

This contract pays out tokens when a keeper submits a request signed by one stored signer key. If that signer's account moves to real code, signed requests fail until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [A real signed payout](https://etherscan.io/tx/0x0bce8a4dcee025dfb286c17d17af85b69d910a14cd79b77df74bdb7d86374be7) reverts when the signer's account has real code.
- [The contract's code](https://etherscan.io/address/0xfb2fd515e35752abd79a0121a9c95e0868a80bb6#code) stores the signer and lets the owner replace it.

## Reviewer notes

### Mechanism

Unverified code, read from a decompilation. Selector 0xae57de0c (five arguments: amount, token, recipient, a value, signature bytes) requires msg.sender to be a keeper (isKeeper), recovers the signature with ecrecover (STATICCALL to 0x01 forwarding all gas) and compares it with signerAddress (slot 6, read by 0x5b7633d0), then transfers the token. setSignerAddress (0x046dc166) is owner-only and writes slot 6. The owner is an EOA with nonce 9; ownership is two-step (transferOwnership, acceptOwnership).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery is PUSH1 1, GAS, STATICCALL, all remaining gas.
- Ruled out: ERC-1271: selector 0x1626ba7e is absent from the code.
- Ruled out: a bundled step: the replayed transaction calls this address directly with 0xae57de0c.
- Ruled out: PQ-19: the signer itself is not the caller; the caller must be a keeper and the signature is still required.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
