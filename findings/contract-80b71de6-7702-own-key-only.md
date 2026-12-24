---
id: contract-80b71de6-7702-own-key-only
format: 2
title: Account's funds lock if it takes its unverified batch logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80b71de669db5c578dec47831af517dcdec2788f'
  code: decompiled
  code_url: code/0x41c8c381022d3779801adea7858dc8948ad7a32f788f4717af8f0ba9281234c1.sol
  copies: 17889
  family: '0x3a5572df30f2eec4f23826091925baaebf8ba13949bcca4d7ef93dc3bfa3eaf3'
value:
  usd: 786
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x80b71de669db5c578dec47831af517dcdec2788f'
  is: delegation
  target: '0x34fff33dc9c0ead473a1878923b3858d8ed04dfb'
  says: the account's code is an EIP-7702 delegation to the unverified batch logic
  for:
  - action
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x80b71de669db5c578dec47831af517dcdec2788f'
  is: '435743427574262694'
  says: the account holds 0.436 ETH
  for:
  - evidence-3
  - whose
- id: bnonce
  call: '0x80b71de669db5c578dec47831af517dcdec2788f'
  fn: nonce()(uint256)
  is: '56'
  says: 56 batches have run through the logic at this account
  for:
  - evidence-3
- id: tx
  tx: '0x0d50f314f94b21a0c29912a951a116949188750a3b410acce657c16734f9d37c'
  to: '0x90502666e33d71483302f81c8349a6185572db42'
  ok: true
  says: a relayer's batch at block 25,831,026, which calls this account, succeeded
  for:
  - evidence-3
- id: ownkey
  bytecode: '0x34fff33dc9c0ead473a1878923b3858d8ed04dfb'
  has: 6001600160a01b038116301461018d57
  says: the recovered signer is compared with the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: recover
  bytecode: '0x34fff33dc9c0ead473a1878923b3858d8ed04dfb'
  has: 855afa
  says: the recovery is a staticcall that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: selfonly
  bytecode: '0x34fff33dc9c0ead473a1878923b3858d8ed04dfb'
  has: 3330146100d457
  says: the unsigned batch checks that the caller is the account itself
  for:
  - action
  - evidence-2
  - what
  - whose
- id: badsig
  call: '0x80b71de669db5c578dec47831af517dcdec2788f'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid signature
  says: a signed batch whose signature recovers another address reverts
  for:
  - evidence-1
  - what
- id: selfno
  call: '0x80b71de669db5c578dec47831af517dcdec2788f'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid authority
  says: the unsigned batch reverts for any caller but the account
  for:
  - evidence-2
  - what
- id: selfok
  call: '0x80b71de669db5c578dec47831af517dcdec2788f'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x80b71de669db5c578dec47831af517dcdec2788f'
  is: 0x
  says: the unsigned batch succeeds when the account calls itself
  for:
  - what
- id: no1271
  selector: '0x34fff33dc9c0ead473a1878923b3858d8ed04dfb'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic answers no ERC-1271 request
  for:
  - evidence-2
  - what
- id: no4337a
  selector: '0x34fff33dc9c0ead473a1878923b3858d8ed04dfb'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  absent: true
  says: the logic has no ERC-4337 v0.7 validateUserOp
  for:
  - evidence-2
  - what
- id: no4337b
  selector: '0x34fff33dc9c0ead473a1878923b3858d8ed04dfb'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  absent: true
  says: the logic has no ERC-4337 v0.6 validateUserOp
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-80b71de6, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card leaves it empty and prints ''whose funds not established''; the 0.436 ETH ($786)
    is the account''s own balance, moved only by its own key, so value.whose should be ''users''. Every other part
    holds. (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 delegation to unverified batch logic 0x34ff...4dfb (17,890 accounts; richest 0x705f...cbb9).
    Signed execute recovers an EIP-712 digest and requires the account itself; unsigned execute only by self-call;
    no stored key, ERC-1271 or validateUserOp. As real code the account could neither sign nor send: INFORMATIONAL
    PQ-20, funds-locked, candidate (bytecode); re-rated from LOW. Refuter objected only to whose being empty; the
    reader set users (only the account''s own key moves the balance) and resubmitted ACCEPTED.'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The logic reverts a signed batch unless the recovered signer is the account; anyone may submit it. All 15 checks re-ran ok on the node at block 26,438,999."
  claims: "93b3493fd229577f8e87ba7a5b1487b808eb65d3bf1341033d13c99cb9fd345c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (17,890 to 17,889) and family changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "184195aa63d136b241a8af20793578f4fa1d861c2d2eee1597616b58818daff2"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A signed batch runs only if ECDSA recovers the account itself; an unsigned batch runs only when the account calls itself. As real code it could not sign, and EIP-3607 blocks it from sending: funds lock.

## Evidence

- The [logic](https://etherscan.io/address/0x34fff33dc9c0ead473a1878923b3858d8ed04dfb#code) reverts a signed batch unless the recovered signer is the account; anyone may submit it.
- The [logic](https://etherscan.io/address/0x34fff33dc9c0ead473a1878923b3858d8ed04dfb#code) has no ERC-1271 or user-operation function, and its unsigned batch is for the account only.
- The account holds 0.436 ETH, has run 56 batches, and was in a relayer's [batch](https://etherscan.io/tx/0x0d50f314f94b21a0c29912a951a116949188750a3b410acce657c16734f9d37c) at block 25,831,026.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 56) whose code is the EIP-7702 indicator to 0x34fff33dc9c0ead473a1878923b3858d8ed04dfb, 3,266 bytes of unverified code with three selectors: 0x3f707e6b execute((address,uint256,bytes)[]), 0x6171d1c9 execute((address,uint256,bytes)[],bytes) and 0xaffed0e0 nonce(). Read from the disassembly: execute(calls) requires CALLER == ADDRESS ('Invalid authority', offset 0x8c). execute(calls, signature) has no caller check; it builds an EIP-712 digest over the calls and the stored nonce (domain bound to address(this)), recovers it with OpenZeppelin ECDSA (STATICCALL to precompile 1 with all remaining gas, offset 0x9d3) and requires the result to equal ADDRESS ('Invalid signature', offset 0x142). Both then bump the nonce in slot 0 and run each call. Unknown selectors and plain transfers stop without effect. The code keeps no key besides the account itself, and has no isValidSignature or validateUserOp. As 7702 delegate code it keeps working; as real code the recovery of the account returns nothing, so no signed batch passes, and EIP-3607 stops the account sending the self-call.

### Checks

- Header facts: this address alone, at block 26,438,999; 17,889 accounts delegate to this code.
- Ruled out: breaks-by-itself: the recovery forwards all remaining gas; the family's replays 0xaa8a...5a02 and 0x4b74...4e48 succeed under EIP-8151 alone (other accounts of the same code); 0x4b74...4e48 reverts only with real code at that account, so it is not cited for this address.
- Ruled out: erc1271: the selectors isValidSignature(bytes32,bytes) and both validateUserOp forms are absent from the logic's code.
- Ruled out: a relayer gate or stored key: the signed batch has no caller check (a call from 0x1111111111111111111111111111111111111111 reaches the signature check) and the only storage read is the nonce in slot 0.
- Ruled out: whose: the relayer's batch sends USDC and USDT from several accounts of this code to one address, 0xbca3039a18c0d2f2f84ba8a028c67290bc045afa; no check shows whether the keys belong to end users or to one service, so whose is left empty.
- Ruled out: the old LOW card 80b71de6-7702-own-key-only described this address; this card replaces it at INFORMATIONAL.
- Ruled out: Copies: 17,889 accounts delegate to this code; the dossier's richest is 0x705f7ec551b80ed226eefb35f4af1078134afcb9 (about $21,545), not judged here; EIP-7702 accounts get no copy rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 17,890 -> 17,889, every account on the delegate at block 26,438,999 (#3670).
