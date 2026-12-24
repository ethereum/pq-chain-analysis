---
id: contract-1d299439-7702-own-key-only
format: 2
title: Signed-call account's funds lock if it takes its logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the EIP-7702 delegation keeps
  it working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d2994391fba1563111ebb94727f6c988274bd56'
  code: bytecode
  code_url: https://etherscan.io/address/0x1d2994391fba1563111ebb94727f6c988274bd56#code
  copies: 2
  family: '0x6ce79744c84f0b54d4063167d62921b4cee8675bfe3443b473319f9c6b75d9c7'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move the funds out, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x1d2994391fba1563111ebb94727f6c988274bd56'
  is: delegation
  target: '0xa644850b57ccb8f753c4409b2afb78b27c79a655'
  says: the account's code is an EIP-7702 delegation to 0xa644850b57ccb8f753c4409b2afb78b27c79a655
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: self
  bytecode: '0xa644850b57ccb8f753c4409b2afb78b27c79a655'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff1614155b156104dd5782156104d6576040517f8baa579f
  says: the runtime code compares an address with its own address (ADDRESS) and, when they differ, reverts with
    error 0x8baa579f
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  selector: '0xa644850b57ccb8f753c4409b2afb78b27c79a655'
  fn: execute((address,uint256,bytes,uint256,uint256),bytes)
  says: the runtime code has the execute selector 0x3e6fb639
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xa644850b57ccb8f753c4409b2afb78b27c79a655'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: nonce
  nonce: '0x1d2994391fba1563111ebb94727f6c988274bd56'
  is: 4
  says: the account's nonce is 4
  for:
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1d2994391fba1563111ebb94727f6c988274bd56'
  is: '27321910907751'
  says: the account's ETH balance
  for:
  - evidence-2
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1d2994391fba1563111ebb94727f6c988274bd56'
  is: '249'
  says: the account's WETH balance
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1d299439, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: a nonce of 4 on a delegated account includes at least one applied EIP-7702 authorization,
    so the account sent at most 3 transactions, not 4; say ''its nonce is 4'' or drop the count (the card was edited
    after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-20) candidate on bytecode: 7702 logic runs signed execute only when the signature
    recovers to the account itself; funds-locked as it holds ETH dust. Refuter''s one objection (nonce is not a
    transaction count) was fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "75a26c3409a9162d65d9de14e499e629ea2016f285b6606aee113f6fd11541ab"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The logic compares the recovered signer with the account's own address and reverts when they differ. All 7 checks re-ran ok on the node at block 26,438,999."
  claims: "3ea795f0b6a9d2c45cc224352600630e4b4e5a555e2e06f78924cebc9f572af8"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (7 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "50816397bce625aaa0c77e21ae19a14c28a1c23d43169fba79a9b205eb5a0887"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "f29484a4b624bb5b7e16029e02b0eb6c038a70c17f43d82e428cca050460262d"
related: []
---

## What happens

This account runs signed-call logic through an EIP-7702 delegation and its nonce is 4. A call runs only when the signature recovers to the account itself, and the logic has no ERC-1271 check. If the account takes this logic as real code, its signatures stop counting and what it holds locks.

## Evidence

- [The logic](https://etherscan.io/address/0xa644850b57ccb8f753c4409b2afb78b27c79a655#code) compares the recovered signer with the account's own address and reverts when they differ.
- [The account](https://etherscan.io/address/0x1d2994391fba1563111ebb94727f6c988274bd56) delegates to this logic and holds about 0.000027 ETH and 249 wei of WETH.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to unverified logic at 0xa644850b57ccb8f753c4409b2afb78b27c79a655 (code hash 0x2cd5d51c...ed2ed, as in the dossier). Its functions: execute((address,uint256,bytes,uint256,uint256),bytes) (0x3e6fb639), a batch variant (0xfd7015de, at most 100 calls), isNonceUsed(uint256), eip712Domain() and a constant getter, plus a plain ETH receive. Both execute paths check a deadline, then a shared routine recovers the EIP-712 signature through the ecrecover builtin with all gas (STATICCALL at 0x99a), and at 0x469 requires no recovery error and recovered == ADDRESS, else reverts 0x8baa579f (InvalidSignature); a batch entry can instead be skipped by a flag. Then it marks the nonce in a bitmap (slot 2) and CALLs the target. No CALLER opcode in the runtime code (the trailing 0x33 byte is metadata), so no unsigned self-call path, and no isValidSignature. Under EIP-8151 a recovery of an account with real code returns nothing, so as real code no call can run; and EIP-3607 stops its own transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the logic's code.
- Ruled out: an unsigned or owner path: the runtime code has no CALLER check and only the five selectors and a plain receive; no owner storage is read on the call path.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile passes GAS (all gas).
- Ruled out: breaking by itself: as a delegation the account still recovers under EIP-8151; the family has no recorded replays.
- Ruled out: copies: two other addresses delegate to the same logic; this card is this account's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670).
