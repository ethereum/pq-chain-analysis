---
id: contract-bf2c2f50-7702-own-key-only
format: 2
title: Sponsored-batch account stops authorising if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the key holder moves the account to real code; an EIP-7702 delegation keeps
  working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf2c2f50f8a8564dccea0636b2ab8245d7ac4c4f'
  code: verified
  code_url: https://etherscan.io/address/0xfa9224e60a5ee72568856f107e347abb2b9c57e6#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or move what the account holds out, before the account takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0xbf2c2f50f8a8564dccea0636b2ab8245d7ac4c4f'
  is: delegation
  target: '0xfa9224e60a5ee72568856f107e347abb2b9c57e6'
  says: the account's code is an EIP-7702 delegation to SponsoredExecutor
  for:
  - action
  - justification
  - what
- id: own
  source: '0xfa9224e60a5ee72568856f107e347abb2b9c57e6'
  file: contracts/SponsoredExecutor.sol
  line: 61
  has: if (ECDSA.recover(hashExecute(calls, current, deadline), signature) != address(this)) revert InvalidSignature();
  says: execute accepts a batch only if the signature recovers to the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: self
  source: '0xfa9224e60a5ee72568856f107e347abb2b9c57e6'
  file: contracts/SponsoredExecutor.sol
  line: 68
  has: if (msg.sender != address(this)) revert NotSelf();
  says: the other entry, executeSelf, needs the account itself as the caller
  for:
  - action
- id: revert
  source: '0xfa9224e60a5ee72568856f107e347abb2b9c57e6'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: a recovery that returns nothing makes ECDSA.recover revert
  for:
  - what
- id: replay
  replay: '0xa7c6422fe66603c94a05ad4e42541e674e1f0bd0b26c9437aadf729d3c992f89'
  run: eip8151
  ok: true
  says: a real sponsored batch through this account still succeeds under EIP-8151 while the account is a delegation
  for:
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bf2c2f50, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Sponsored-batch account stops authorising if it takes real code. This account runs SponsoredExecutor
    through an EIP-7702 delegation; a sponsor relays batches of calls that the account''s own key signed. If the
    account takes real code, no signature recovers to it any more, so execute reverts. Keep the EIP-7702 delegation,
    or move what the account holds out, before the account takes real code. INFORMATIONAL PQ-20 (confirmed), kept
    from the old entry. Refuter agree.'
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (5 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "e4be40483dbb9748e5403f6879266490ad5171090b37c5618fea3b1279eecc60"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "740aec171d621c4371a2ebdb44afcab9383d3a0f90d20cd322cf6111e1c83ecb"
related: []
---

## What happens

This account runs SponsoredExecutor through an EIP-7702 delegation; a sponsor relays batches of calls that the account's own key signed. If the account takes real code, no signature recovers to it any more, so execute reverts.

## Evidence

- [execute](https://etherscan.io/address/0xfa9224e60a5ee72568856f107e347abb2b9c57e6#code) runs a batch only when the recovered signer is the account itself.
- [A sponsor's transaction](https://etherscan.io/tx/0xa7c6422fe66603c94a05ad4e42541e674e1f0bd0b26c9437aadf729d3c992f89) ran a batch through it on 2026-11-17 and still succeeds under EIP-8151.

## Reviewer notes

### Mechanism

execute (SponsoredExecutor.sol, lines 53-65) recovers the signature over the batch with ECDSA.recover and reverts InvalidSignature unless the result equals address(this), which under a 7702 delegation is the delegating account. ECDSA.recover reverts when nothing recovers. executeSelf (lines 67-70) needs msg.sender == address(this): the account sending a transaction to itself, so a holder whose account is still a delegated EOA can act without a signature. The code has no stored key, no owner, no upgrade and no ERC-1271 path. The account's only recorded use is one sponsored transaction (block 26433570), which also installed the delegation.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: no ERC-1271 or stored-key path: the source has none (SponsoredExecutor.sol, lines 53-88).
- Ruled out: the delegation keeps working: the real transaction replays successfully under EIP-8151 (code is a delegation indicator, which still recovers).
- Ruled out: the account holds no ETH at the block; its tokens are not read by a check here, so what it holds is not stated beyond ETH.
- Ruled out: the one other address running this code was not read; it is not this card's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
