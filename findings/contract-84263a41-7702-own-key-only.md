---
id: contract-84263a41-7702-own-key-only
format: 2
title: Account's signatures stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x84263a419c608bb64fdfe1cf6e6b306299b8c3a1'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x64d9de27a6d769712148e6e14118c253bbfc1633#code
  proxy_of: null
  copies: 169
  family: '0xeaf34629d2044ef771388d5a1b7367f8b0d00cf38ba471d68308e6bdd38b77fa'
  upgradeable: null
  admin: null
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: onchain
checks:
- id: deleg
  code: '0x84263a419c608bb64fdfe1cf6e6b306299b8c3a1'
  is: delegation
  target: '0x64d9de27a6d769712148e6e14118c253bbfc1633'
  says: the account's code is an EIP-7702 delegation to 0x64d9de27
  for:
  - what
  - justification
  - evidence-3
- id: nonce
  nonce: '0x84263a419c608bb64fdfe1cf6e6b306299b8c3a1'
  is: 267
  says: the account's nonce is 267
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x84263a419c608bb64fdfe1cf6e6b306299b8c3a1'
  is: '427066618365856'
  says: the account holds 0.0004 ETH
  for:
  - evidence-3
- id: own1271
  call: '0x84263a419c608bb64fdfe1cf6e6b306299b8c3a1'
  data: '0x1626ba7e2c606e0f398f814ed8e4ab386086e85186c7bfe27f420452d1b0dcc476029292000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000418d7b6ee5d872687160c8dd89dc39df5ba7c737d8805156398451a6cfc863893826e1ca7b8b40767d4b3cfaadbd7602d1982cc18456d64309e457c41b5626e5b31b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the account's ERC-1271 check accepts its own key's signature (that of its EIP-7702 authorization)
  for:
  - what
  - evidence-1
  - justification
  - action
- id: other1271
  call: '0x84263a419c608bb64fdfe1cf6e6b306299b8c3a1'
  data: '0x1626ba7e2c606e0f398f814ed8e4ab386086e85186c7bfe27f420452d1b0dcc47602929200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c1e83126f613a9a177296b5093808a08d83b4a805e5db85299d20b1e17560d6c4d6730a31729f4da4491c669db16e8fb00a824519624e3093e39184d375f0e421b00000000000000000000000000000000000000000000000000000000000000'
  is: '0xffffffff00000000000000000000000000000000000000000000000000000000'
  says: the same hash signed by another key is refused
  for:
  - what
  - evidence-1
- id: authtx
  tx: '0x2ae9c351a3c0f62d5bf413e957e7318ed7f0545f48eb4913b9e697b56cca8e99'
  ok: true
  says: the transaction that carried the account's authorization
  for:
  - evidence-1
  - notes
- id: ec
  bytecode: '0x64d9de27a6d769712148e6e14118c253bbfc1633'
  has: 60019060a0016020604051602081039080840390855afa15801561
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-2
  - notes
- id: gate-in-code
  bytecode: '0x64d9de27a6d769712148e6e14118c253bbfc1633'
  has: 00000000000000000000000095b6b59ca57825eb85ff8c37242acd3fffba5b60
  says: the delegate holds the fixed receiver 0x95b6b59c
  for:
  - notes
- id: fl-disp
  bytecode: '0x64d9de27a6d769712148e6e14118c253bbfc1633'
  has: 636b9f96ea1461040457
  says: the dispatcher sends selector 0x6b9f96ea, flush(), to its entry
  for:
  - what
  - notes
- id: fl-open
  bytecode: '0x64d9de27a6d769712148e6e14118c253bbfc1633'
  has: 5b34801561040f575f5ffd5b506101906105bd56
  says: "flush's entry checks no caller; it only refuses attached ETH, then runs the sweep"
  for:
  - what
  - notes
- id: fl-go
  bytecode: '0x64d9de27a6d769712148e6e14118c253bbfc1633'
  has: 5b6105c56110bf56
  says: the sweep starts with its ETH step
  for:
  - notes
- id: fl-bal
  bytecode: '0x64d9de27a6d769712148e6e14118c253bbfc1633'
  has: 5b477f000000000000000000000000000000000000000000000000000000000000000081116110ea57
  says: the ETH step reads the account's balance (SELFBALANCE) and goes on when it is above zero
  for:
  - what
  - notes
- id: fl-recv
  bytecode: '0x64d9de27a6d769712148e6e14118c253bbfc1633'
  has: 5b90505f6111727f00000000000000000000000095b6b59ca57825eb85ff8c37242acd3fffba5b60837f00000000000000000000000000000000000000000000000000000000000186a060405180602001604052805f81525061168d56
  says: it hands the fixed receiver 0x95b6b59c and 100,000 gas to the send routine
  for:
  - what
  - notes
- id: fl-call
  bytecode: '0x64d9de27a6d769712148e6e14118c253bbfc1633'
  has: 5b5f5f5f835160208501878988f1
  says: the send routine is a CALL with value
  for:
  - what
  - notes
- id: recv-code
  code: '0x95b6b59ca57825eb85ff8c37242acd3fffba5b60'
  is: empty
  says: the fixed receiver is an EOA, not a contract
  for: [notes]
- id: recv-nonce
  nonce: '0x95b6b59ca57825eb85ff8c37242acd3fffba5b60'
  is: 130
  says: the receiver's key has sent 130 transactions
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25bae-faff, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Confirmed as the checker of another model family (Zhipu GLM vs Claude finder). All checks re-ran ok at block 26590000, including the new code and nonce checks on the fixed receiver (an EOA with 130 transactions). Both open questions are closed in the Reviewer notes; INFORMATIONAL unchanged."
  claims: "119eaad33e43a55fc6e279815023cb9f20d1c0badde04017b3c39c41c2ca50e6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: own1271 returns 0x1626ba7e for the account's own authorization signature and other1271 0xffffffff for another key; delegation, nonce 267 and balance re-read ok"
  claims: "02414c50c11ebb9d4189c73b7ac770accb11594f3549a4a3e947579fc1496be9"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (16 ok, 2 written records). The new checks fl-disp, fl-open, fl-go, fl-bal, fl-recv and fl-call back the rewritten sentences: flush (0x6b9f96ea) checks no caller and sends the account's ETH to the fixed EOA 0x95b6b59c with a CALL with value. impact stays liveness: that exit survives real code. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "ddf7d56d405b51bdf5de5df4eb89ff883d316774ddec89386a552ee0fd7997b0"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 168 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "c552cd5637701b673e67b2cc1b6b5cc5ec5b5ef65d0d446f4937704f0d0a0eaa"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 169, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "10b2325d8ba9b39febbbf79a0e4d75e00c92a0a027a8adaf281fad1329100fd8"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. Its ERC-1271 check accepts a signature by the account's own key and refuses another key's. As real code its own key would recover nothing; anyone can call its sweep, which sends its ETH to a fixed address.

## Evidence

- The [account](https://etherscan.io/address/0x84263a419c608bb64fdfe1cf6e6b306299b8c3a1)'s ERC-1271 check accepts the signature of its own [EIP-7702 authorization](https://etherscan.io/tx/0x2ae9c351a3c0f62d5bf413e957e7318ed7f0545f48eb4913b9e697b56cca8e99) and refuses the same hash signed by another key.
- Its [delegate](https://etherscan.io/address/0x64d9de27a6d769712148e6e14118c253bbfc1633#code) is unverified bytecode that calls the ecrecover precompile.
- The [account](https://etherscan.io/address/0x84263a419c608bb64fdfe1cf6e6b306299b8c3a1) delegates to this code, has nonce 267 and holds 0.0004 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x64d9de27a6d769712148e6e14118c253bbfc1633 (unverified). From the decompiled code: two functions (0x398f3653, 0x0c3abb81) run only when the account calls itself; flush (0x6b9f96ea), open to any caller, sends the account's ETH to the fixed address 0x95b6b59ca57825eb85ff8c37242acd3fffba5b60, an EOA whose key has sent 130 transactions; isValidSignature recovers the signer. Called on the account with the hash and signature of its own EIP-7702 authorization, isValidSignature returns 0x1626ba7e; with the same hash signed by another key it returns 0xffffffff. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending; flush would still send its ETH to the fixed receiver.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 8 new accounts delegating to 0x64d9de27a6d769712148e6e14118c253bbfc1633; type-4 authorizations since 2026-10-20 show 55 accounts delegating to it at the block, and this one holds the most.
- The own-key call uses the account's authorization in transaction 0x2ae9c351a3c0f62d5bf413e957e7318ed7f0545f48eb4913b9e697b56cca8e99: the hash keccak256(0x05 || rlp([1, delegate, 266])) and its (r, s, 27 + y_parity), which recover to the account.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- The fixed receiver is in the bytecode (check gate-in-code): anything sent to the account can be forwarded there.
- The receiver and entry points read in full (2026-12-09, for #852): 0x95b6b59c…5b60 is an EOA with 130 transactions (checks recv-code, recv-nonce). flush's path is read from the code (checks fl-disp, fl-open, fl-go, fl-bal, fl-recv, fl-call).
- Copies (#3670): 169 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode and calls on the account (task #557, row 79 of the post-snapshot proxy rows of #524).
- 2026-12-09: checked for #852 by parithosh:01a25bae-faff; closed both open questions: the fixed receiver is an EOA key with 130 transactions (who holds that key is not on chain), and every entry point of the delegate is enumerated above.
- 2026-12-20: the sweep exit is backed by checks of flush's path in the delegate's code, and narrowed to the account's ETH, which is what those checks show (#3895).
- 2026-12-19: copies 8 -> 168, in use (#3670).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 168 -> 169, every account on the delegate at the block (#4188).
