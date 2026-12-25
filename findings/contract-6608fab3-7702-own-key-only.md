---
id: contract-6608fab3-7702-own-key-only
format: 2
title: This account's own signatures stop counting if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works while the account keeps its EIP-7702 delegation; breaks only if its holder gives it real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6608fab3fee18cd56d14e90dc72f3c0fc9284bfb'
  code: bytecode
  code_url: https://etherscan.io/address/0x6608fab3fee18cd56d14e90dc72f3c0fc9284bfb#code
  copies: 1
value:
  usd: 1
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the funds out, before giving this account real code with this logic.
evidence_level: bytecode
checks:
- id: delegation
  code: '0x6608fab3fee18cd56d14e90dc72f3c0fc9284bfb'
  is: delegation
  target: '0x8caef7482c65f3bd3bfa6e060c3fec6efe120de3'
  says: the account holds an EIP-7702 delegation to the logic
  for:
  - justification
  - what
- id: ecrecover
  bytecode: '0x8caef7482c65f3bd3bfa6e060c3fec6efe120de3'
  has: 60019060a0016020604051602081039080840390855afa15
  says: isValidSignature calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: own-key
  bytecode: '0x8caef7482c65f3bd3bfa6e060c3fec6efe120de3'
  has: 6001600160a01b0381161580159061030a57506001600160a01b0381163014
  says: the recovered address must be non-zero and equal to the address the code runs at
  for:
  - action
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x8caef7482c65f3bd3bfa6e060c3fec6efe120de3'
  has: 630b135d3f60e11b
  says: on a match it returns the ERC-1271 magic value 0x1626ba7e
  for:
  - evidence-1
- id: self-gate-1
  bytecode: '0x8caef7482c65f3bd3bfa6e060c3fec6efe120de3'
  has: '33301461035357'
  says: the first batch function continues only when the caller is the account itself
  for:
  - action
  - evidence-2
  - what
- id: self-gate-2
  bytecode: '0x8caef7482c65f3bd3bfa6e060c3fec6efe120de3'
  has: '3330146104525760'
  says: the second batch function continues only when the caller is the account itself
  for:
  - action
  - evidence-2
  - what
- id: tx
  tx: '0xaa572d68cd3ce8cda936d1e521d49eee89145dd0116427be3445631941526ace'
  to: '0x6608fab3fee18cd56d14e90dc72f3c0fc9284bfb'
  ok: true
  says: the account sent execute to itself and it succeeded
  for:
  - evidence-3
- id: nonce
  nonce: '0x6608fab3fee18cd56d14e90dc72f3c0fc9284bfb'
  is: 18
  says: the account's key has sent 18 transactions
  for:
  - evidence-3
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6608fab3fee18cd56d14e90dc72f3c0fc9284bfb'
  is: 586626372460545
  says: the account holds about 0.00059 ETH
  for:
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6608fab3fee18cd56d14e90dc72f3c0fc9284bfb'
  is: 383051
  says: the account holds about 0.38 USDC
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6608fab3, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-20), candidate (bytecode only): the account is an EIP-7702
    delegation to 0x8caef748, whose isValidSignature accepts only a signature recovering to the account itself and
    whose batch functions run only for self-calls; it breaks only if the account takes this logic as real code (holds
    about $1). Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: the delegated logic accepts only signatures recovering to the account and runs batches only on self-calls, so the account breaks only if it takes this logic as real code: PQ-20 at INFORMATIONAL, candidate on bytecode evidence."
  claims: "4c26144591d2d1eeccb8679d9e86555f4f293006d0bc9729f5c12a289ccc7ffe"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate code answers isValidSignature only when the recovered address is the account itself. All 10 checks re-ran ok on the node at block 26,438,999."
  claims: "e842d8db7c592426d7c35a441deee5aed9e9bae7f8974d14407e0e0b4409904d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "87859995f9f8980dc8b2598a2b958f6275b30f7fcff2dc6ebdd4b1d5d5f6f6a7"
related: []
---

## What happens

This account delegates through EIP-7702 to logic that runs a batch of calls only when the account calls itself, and accepts a signature only if it recovers the account's own address. With this logic as real code, its signatures stop counting and its funds are stuck; the delegation keeps working.

## Evidence

- The [delegate code](https://etherscan.io/address/0x8caef7482c65f3bd3bfa6e060c3fec6efe120de3#code) answers isValidSignature only when the recovered address is the account itself.
- Both batch functions of the [delegate code](https://etherscan.io/address/0x8caef7482c65f3bd3bfa6e060c3fec6efe120de3#code) revert unless the account calls itself.
- The account ran its latest batch by sending [this transaction](https://etherscan.io/tx/0xaa572d68cd3ce8cda936d1e521d49eee89145dd0116427be3445631941526ace) to itself.

## Reviewer notes

### Mechanism

The account's code is the EIP-7702 indicator for 0x8caef748...0de3 (unverified, 3,660 bytes). isValidSignature (0x1626ba7e) takes a 65-byte signature, rejects high s, calls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x2cd) and returns 0x1626ba7e only when the recovered address is non-zero and equals ADDRESS (0x2eb-0x309); otherwise 0xffffffff. execute((address,uint256,bytes)[]) (0x3f707e6b) and 0x7580d54e both start with CALLER ADDRESS EQ (0x334, 0x433) and revert with NotSelf otherwise; execute forwards each call with all gas (0x80a). The code has no SLOAD or SSTORE, so there is no stored key and no other signer. As a delegation, EIP-8151 still recovers the account, so nothing changes. If the account took this logic as real code, isValidSignature would never match and only the account itself could start a batch.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: a second signer or stored key: the runtime code has no SLOAD or SSTORE and one call to the precompile (0x2ce); the other STATICCALL (0x899) is a token balanceOf.
- Ruled out: a break with nobody migrating: the recovery forwards all gas (GAS STATICCALL), the dossier lists no replays, and the account holds an EIP-7702 delegation, which EIP-8151 still recovers.
- Ruled out: a direct path for a migrated account: both state-changing functions require the account to call itself; no signature path runs a batch.
- Ruled out: the one other address running this code is not named in the dossier and was not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
