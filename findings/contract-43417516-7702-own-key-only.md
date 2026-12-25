---
id: contract-43417516-7702-own-key-only
format: 2
title: Account's signed batches stop if it takes its delegate logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping the EIP-7702 delegation avoids
  it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43417516e73eb7ed2f907d95a404ccc41ae4a819'
  code: bytecode
  code_url: https://etherscan.io/address/0x43417516e73eb7ed2f907d95a404ccc41ae4a819#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move this account's assets out first, before giving it this logic as real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x43417516e73eb7ed2f907d95a404ccc41ae4a819'
  is: delegation
  target: '0x75f864774e8af9dc315fcd2993a614642a55b7ee'
  says: the account's code is an EIP-7702 delegation to 0x75f864774e8af9dc315fcd2993a614642a55b7ee
  for:
  - evidence-2
  - justification
  - what
- id: implcode
  code: '0x75f864774e8af9dc315fcd2993a614642a55b7ee'
  is: contract
  bytes: 4584
  says: the delegate holds 4,584 bytes of code
  for:
  - what
- id: exec
  bytecode: '0x75f864774e8af9dc315fcd2993a614642a55b7ee'
  has: 632f37da74
  says: the delegate's dispatcher pushes the batch function's selector 0x2f37da74
  for:
  - what
- id: self
  bytecode: '0x75f864774e8af9dc315fcd2993a614642a55b7ee'
  has: 306001600160a01b03166102b6
  says: the delegate's code reads ADDRESS, masks it to an address and pushes 0x02b6
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x75f864774e8af9dc315fcd2993a614642a55b7ee'
  has: 5b6001600160a01b03161461030057
  says: at a jump destination the delegate's code masks a value to an address, compares two values with EQ and jumps
    to 0x0300 if equal
  for:
  - evidence-1
  - what
- id: fwd
  bytecode: '0x75f864774e8af9dc315fcd2993a614642a55b7ee'
  has: 7342ac444795f01e747d581b5370f8f394cbe8da3c6001600160a01b031634
  says: the delegate's code pushes the constant address 0x42ac444795f01e747d581b5370f8f394cbe8da3c and the call
    value
  for:
  - what
- id: invalid
  bytecode: '0x75f864774e8af9dc315fcd2993a614642a55b7ee'
  has: 496e76616c6964207369676e6174757265
  says: the delegate's code holds the revert text "Invalid signature"
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x75f864774e8af9dc315fcd2993a614642a55b7ee'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the delegate's code staticcalls precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x75f864774e8af9dc315fcd2993a614642a55b7ee'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector 0x1626ba7e is not in the delegate's code
  for:
  - action
  - what
- id: no1271old
  bytecode: '0x75f864774e8af9dc315fcd2993a614642a55b7ee'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector 0x20c13b0b is not in the delegate's code
  for:
  - what
- id: counter
  storage: '0x43417516e73eb7ed2f907d95a404ccc41ae4a819'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000004'
  says: the account's storage slot 0 holds 4
  for:
  - evidence-3
  - what
- id: lastbatch
  logs: '0x43417516e73eb7ed2f907d95a404ccc41ae4a819'
  topic: '0x280bb3599696acbf79fb8ffcde81a57337b52500f789600fbb1cff9b4cbaba39'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000003'
  from: 23918100
  to: 23920082
  count: 1
  says: the account emitted one event with topic 0x280bb359 and index 3 in blocks 23,918,100 to 23,920,082
  for:
  - evidence-3
  - what
- id: lasttx
  tx: '0x6627c7283d65ce3b63003bac1cccef3e39fa8297cb010b5a5f5251df3444e433'
  to: '0x43417516e73eb7ed2f907d95a404ccc41ae4a819'
  ok: true
  says: the transaction called the account and succeeded
  for:
  - evidence-3
- id: nonce
  nonce: '0x43417516e73eb7ed2f907d95a404ccc41ae4a819'
  is: 101
  says: the account's nonce is 101
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x43417516e73eb7ed2f907d95a404ccc41ae4a819'
  is: '11901513298'
  says: the account's ETH balance is 11,901,513,298 wei
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-43417516, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-4 and impact: the code forwards every incoming ETH payment to 0x42ac444795f01e747d581b5370f8f394cbe8da3c
    with no signature, and the account holds $0 (11,901,513,298 wei, no priced tokens). Impact should be liveness,
    and what-4 should say only the signed batch stops, with no ''so funds lock''; what-1: the card should say that
    the delegate also forwards all ETH it receives to 0x42ac444795f01e747d581b5370f8f394cbe8da3c with no signature;
    check self: its says claims a jump to a comparison, but th (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-20) candidate on bytecode: 7702 logic''s batch runs only on the account''s
    own signature; impact liveness, as incoming ETH is forwarded on. Refuter''s three objections (impact, forwarding,
    a check''s says) were fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "0b1e342815514f444a56d4b1b095f002dd5f374be3c71d4bfeab0e7561ecf033"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run ok: batch needs self-key signature (no 1271, no unsigned path), counter 4 and last batch tx match, delegation and balance read; no duplicate."
  claims: "82f90c4409490baf27a6e10b3f21b20ba3af41dc2f21d3d1865218cd958f2488"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "ca868e7db1e147899918f8e594150dc60ba4c9dc2bd302a21d549822d10ad179"
related: []
---

## What happens

Its EIP-7702 delegate forwards all ETH received to 0x42ac444795f01e747d581b5370f8f394cbe8da3c and runs batches. A batch needs a signature recovering to the account itself; no ERC-1271 path exists. The latest ran on 2025-12-01. As real code its key stops recovering and it cannot send (EIP-3607).

## Evidence

- The [delegate's code](https://etherscan.io/address/0x75f864774e8af9dc315fcd2993a614642a55b7ee#code) compares the recovered signer with the account's own address and reverts with "Invalid signature" otherwise.
- The [account](https://etherscan.io/address/0x43417516e73eb7ed2f907d95a404ccc41ae4a819) delegates to this code and holds 0.0000000119 ETH.
- Its [fourth signed batch](https://etherscan.io/tx/0x6627c7283d65ce3b63003bac1cccef3e39fa8297cb010b5a5f5251df3444e433) ran at block 23,920,082; the batch counter is 4.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 101) whose code is the EIP-7702 indicator to unverified code 0x75f864774e8af9dc315fcd2993a614642a55b7ee (4,584 bytes, hash 0xc0d5...bb39, as in the dossier). Selector 0x2f37da74 runs a batch of calls: it checks a deadline, hashes the account's address, the caller and the counter in slot 0, recovers the signer with the ecrecover precompile with all gas, requires it to equal ADDRESS (revert "Invalid signature"), increments slot 0 and emits BatchExecuted(index, calls). The other selectors are ERC-165, the ERC-721 and ERC-1155 receive hooks and nonce() (slot 0). Plain ETH sent to the account is forwarded to the constant 0x42ac444795f01e747d581b5370f8f394cbe8da3c. No isValidSignature selector exists, and no function lets the account or anyone else run calls without the signature. As a delegation the account's key still recovers under EIP-8151; as real code it would recover nothing, and EIP-3607 would stop the account sending, so nothing could move what it holds.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: erc1271: neither 0x1626ba7e nor 0x20c13b0b is in the delegate's code; no isValidSignature path.
- Ruled out: direct-path: the only call-running function is the signed batch; the dispatcher has five selectors and a receive path that only forwards ETH to 0x42ac444795f01e747d581b5370f8f394cbe8da3c.
- Ruled out: breaks-by-itself: the recovery is a STATICCALL to the precompile with GAS (all gas), no fixed amount; the dossier lists no replays for this family.
- Ruled out: unused-implementation: this is a live EOA (nonce 101) with its own delegation, not the logic; the logic 0x75f864774e8af9dc315fcd2993a614642a55b7ee and the other address running this code are their own rows.
- Ruled out: liveness: slot 0 is 4 at the block and the BatchExecuted with index 3 is at block 23,920,082 (2025-12-01), so no signed batch ran after it; that transaction carries this account's authorization to 0x75f864774e8af9dc315fcd2993a614642a55b7ee at nonce 100, and the account's nonce is 101 at the block.
- Ruled out: holdings: the two tokens its batches moved, 0x904567252d8f48555b7447c67dca23f0372e16be (KITE) and 0xb5f7b021a78f470d31d762c1dda05ea549904fbd (RLS), have balance 0 at the block; other unpriced tokens were not listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
