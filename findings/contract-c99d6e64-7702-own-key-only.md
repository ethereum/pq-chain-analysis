---
id: contract-c99d6e64-7702-own-key-only
format: 2
title: Proposer account's signed calls stop if it takes its delegate logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc99d6e641fe5fc285564943d1869f3c821eea8f4'
  code: decompiled
  code_url: code/0x255d50c9faa519c96b119943d147cef408b29263a345de63d1aeb97c39249e9d.sol
  copies: 2
  family: '0x31380b477d09ab93688b30f5371f12077dd71e15f3b122d2d9a90f111c012028'
  admin: '0x8aa7d02ffd6d540d2f281c60697565b8e9bb9848'
value:
  usd: 288
  whose: operator
  basis: held
activity:
  txs_90d: 1312
impact: liveness
action: Keep this account's EIP-7702 delegation, or move it to logic with another key, before it takes real code.
evidence_level: executed
checks:
- id: deleg
  code: '0xc99d6e641fe5fc285564943d1869f3c821eea8f4'
  is: delegation
  target: '0x6f8d170cd09a10c0eb6d9a53ae40bab703e5f4ed'
  says: the account's code is an EIP-7702 delegation to logic 0x6f8d170c
  for:
  - justification
  - what
- id: nonce
  nonce: '0xc99d6e641fe5fc285564943d1869f3c821eea8f4'
  is: 11512
  says: the account is a key-held EOA in use (nonce 11,512)
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc99d6e641fe5fc285564943d1869f3c821eea8f4'
  is: '159474744490481941'
  says: the account holds 0.159 ETH
  for:
  - evidence-3
- id: domain
  call: '0xc99d6e641fe5fc285564943d1869f3c821eea8f4'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - TrustlessProposer
  - Custom.Spire.TrustlessProposer.1.2.1
  - '1'
  - '0xc99d6e641fe5fc285564943d1869f3c821eea8f4'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the account's logic is TrustlessProposer (Custom.Spire 1.2.1), signing under a domain bound to this account
  for:
  - what
- id: owner
  storage: '0xc99d6e641fe5fc285564943d1869f3c821eea8f4'
  slot: '0x02bba64e7430652145930adae881d691326297978bb594a18278514e41bad502'
  is: '0x0000000000000000000000008aa7d02ffd6d540d2f281c60697565b8e9bb9848'
  says: the logic's stored owner is 0x8aa7d02f...9848, not the account
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x8aa7d02ffd6d540d2f281c60697565b8e9bb9848'
  is: empty
  says: the owner has no code
  for:
  - evidence-3
  - what
- id: owner-nonce
  nonce: '0x8aa7d02ffd6d540d2f281c60697565b8e9bb9848'
  is: 2632
  says: the owner is a live key (nonce 2,632)
  for:
  - evidence-3
- id: owner-gate
  bytecode: '0x6f8d170cd09a10c0eb6d9a53ae40bab703e5f4ed'
  has: 7f02bba64e7430652145930adae881d691326297978bb594a18278514e41bad5025473ffffffffffffffffffffffffffffffffffffffff163314610801576040517f82b42900
  says: withdrawGas requires the stored owner as caller
  for:
  - evidence-3
  - what
- id: owner-pay
  bytecode: '0x6f8d170cd09a10c0eb6d9a53ae40bab703e5f4ed'
  has: 7f02bba64e7430652145930adae881d691326297978bb594a18278514e41bad5025460405160009173ffffffffffffffffffffffffffffffffffffffff169083908381818185875af1
  says: withdrawGas sends the amount to the owner with a full-gas call
  for:
  - evidence-3
  - what
- id: withdraw-sel
  selector: '0x6f8d170cd09a10c0eb6d9a53ae40bab703e5f4ed'
  fn: withdrawGas(uint256)
  says: the logic has withdrawGas
  for:
  - notes
- id: gate
  bytecode: '0x6f8d170cd09a10c0eb6d9a53ae40bab703e5f4ed'
  has: 7f0000000000000000000000009ccc2f3ecde026230e11a5c8799ac7524f2bb29416148015906109f65750333014155b15610a2d57
  says: the signed call accepts only 0x9ccc2f3e or the account itself as caller
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x6f8d170cd09a10c0eb6d9a53ae40bab703e5f4ed'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff1614610b4d576040517f37e8456b
  says: the recovered address must equal the account's own address (ADDRESS), else it reverts 0x37e8456b
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x6f8d170cd09a10c0eb6d9a53ae40bab703e5f4ed'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 reply
  for:
  - action
  - evidence-1
  - what
- id: usetx
  tx: '0xd383f43978e06dfdbd31ee5efc39eaef24fdcbf518682a1868335f4d1f335891'
  to: '0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294'
  ok: true
  says: a real call into the gated caller that runs this account's signed call, at block 26,400,206
  for:
  - evidence-2
  - what
- id: replay-ok
  replay: '0xd383f43978e06dfdbd31ee5efc39eaef24fdcbf518682a1868335f4d1f335891'
  run: eip8151
  ok: true
  says: with the delegation it still succeeds under EIP-8151
  for:
  - evidence-2
  - justification
  - what
- id: replay-code
  replay: '0xd383f43978e06dfdbd31ee5efc39eaef24fdcbf518682a1868335f4d1f335891'
  run: eip8151_self_real_code
  ok: false
  says: with the logic placed as real code at the account it reverts
  for:
  - evidence-2
  - what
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
  - what
- id: owner-wg
  call: '0xc99d6e641fe5fc285564943d1869f3c821eea8f4'
  data: '0x916575440000000000000000000000000000000000000000000000000236916f68005915'
  from: '0x8aa7d02ffd6d540d2f281c60697565b8e9bb9848'
  is: 0x
  says: the owner can withdraw the whole balance with withdrawGas
  for:
  - whose
- id: plain-wg
  bytecode: '0x6f8d170cd09a10c0eb6d9a53ae40bab703e5f4ed'
  has: 7f02bba64e7430652145930adae881d691326297978bb594a18278514e41bad5025473ffffffffffffffffffffffffffffffffffffffff163314610801576040517f82b42900
  says: 'withdrawGas reverts 0x82b42900 unless the caller is the stored owner: nobody else can'
  for:
  - whose
- id: owner-init
  bytecode: '0x6f8d170cd09a10c0eb6d9a53ae40bab703e5f4ed'
  has: 738aa7d02ffd6d540d2f281c60697565b8e9bb9848
  says: the owner 0x8aa7 is a constant in the logic, written by initialize
  for:
  - whose
- id: wg-string
  bytecode: '0x6f8d170cd09a10c0eb6d9a53ae40bab703e5f4ed'
  has: 7769746864726177476173206661696c65642e
  says: 'the code carries ''withdrawGas failed.'': the balance is gas money the owner takes back'
  for:
  - whose
- id: acct-live
  nonce: '0xc99d6e641fe5fc285564943d1869f3c821eea8f4'
  is: 12412
  at: 26538999
  says: the account key is a busy bot key, 900 more transactions in 100,000 blocks
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c99d6e64, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: users is wrong; set value.whose to operator. The 0.159 ETH is gas money of an operator''s
    bot account (nonce 11,512, 12,412 by 26,538,999) that the logic''s hard-coded owner 0x8aa7d02f…9848 can sweep
    to itself at any time with withdrawGas (call from 0x8aa7 returns, from 0xbeef reverts; owner constant at byte
    1668 set by initialize). Back it with the owner-init, wg-string, owner-wg, plain-wg and acct-live checks (for:
    whose). (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 bot account (nonce 11,512) on TrustlessProposer 1.2.1: the signed call requires the
    recovery to equal the account itself (no ERC-1271); the operator''s owner key fixed in the logic sweeps its
    gas money with withdrawGas, so nothing locks (operator). LOW -> INFORMATIONAL PQ-20, liveness. Refuter objected
    only to whose; the reader set operator with its checks and resubmitted ACCEPTED.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "b48433f1a69d832c20cb0008c1f898d352d3961e0fa01d45cb6d3c97c9ab9a37"
related: []
---

## What happens

This account runs TrustlessProposer logic through an EIP-7702 delegation, which keeps working. A gated caller forwards calls the account signed; they run only if the signature recovers to the account. As real code it could not sign or send them; a separate owner key can still withdraw its ETH.

## Evidence

- The [logic](https://etherscan.io/address/0x6f8d170cd09a10c0eb6d9a53ae40bab703e5f4ed#code) runs a signed call only when the recovery equals the account's own address, and has no ERC-1271 reply.
- [This transaction](https://etherscan.io/tx/0xd383f43978e06dfdbd31ee5efc39eaef24fdcbf518682a1868335f4d1f335891) succeeds under EIP-8151 with the delegation and reverts with the logic placed as real code at the account.
- The [account](https://etherscan.io/address/0xc99d6e641fe5fc285564943d1869f3c821eea8f4) holds 0.159 ETH; its logic's owner, a separate key, can withdraw it.

## Reviewer notes

### Mechanism

0xc99d6e64 is an EOA (nonce 11,512) whose code is the EIP-7702 indicator to 0x6f8d170cd09a10c0eb6d9a53ae40bab703e5f4ed (unverified, 6,980 bytes; its EIP-712 domain reads TrustlessProposer, version Custom.Spire.TrustlessProposer.1.2.1, bound to this account). Function 0xab98c5f8 first requires msg.sender to be 0x9ccc2f3e...b294 or the account itself (bytecode 0x9c7-0x9fb), then recovers an EIP-712 digest with the precompile (forwarding all gas), compares it with ADDRESS (pushed at 0xa69, compared at 0xb17) and reverts 0x37e8456b otherwise; only then does it call an allowed target with the signed calldata and value. The owner, at ERC-7201 slot 0x02bb...d502, is 0x8aa7d02f...9848, an EOA with nonce 2,632; withdrawGas (selector 0x91657544) requires that owner as caller (0x7f9-0x800) and sends the amount to it with a full-gas call (0x802-0x84a). The account holds only ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: funds locking: the owner 0x8aa7d02f...9848 is a separate key with no code and can withdraw the account's ETH through withdrawGas, so impact is liveness, not funds-locked.
- Ruled out: an ERC-1271 or other-key path for the signed call: the logic has no isValidSignature selector, and the recovery is compared only with ADDRESS.
- Ruled out: other steps checking the same signer: the two-week window shows 760 recoveries in 746 transactions, every one returning this account and run in this account's own code, so the real-code replay's revert is this logic's check.
- Ruled out: breaks-by-itself: the replay 0xd383...5891 succeeds under EIP-8151 alone (1,466,582 gas used against a 3,134,954 limit); the recovery forwards all gas, so no gas amount is fixed in the code.
- Ruled out: use: 1,312 transactions called this account in the 90 days to the block; the replayed one was sent by 0x8b56...9aff to the gated caller 0x9ccc...b294.
- Ruled out: copies: the study counts 3 accounts on this code; EIP-7702 accounts get no copy rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670).
