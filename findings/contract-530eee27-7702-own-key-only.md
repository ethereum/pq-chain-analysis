---
id: contract-530eee27-7702-own-key-only
format: 2
title: Account's funds lock if it takes its delegated batch logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x530eee2736996e2473c74f4dcda9796c7eeb9a12'
  code: decompiled
  code_url: code/0xd5f7619102b73adb76eddc247688d11b9f13169064977fd0f6f459ab0f7e3445.sol
  copies: 46058
  family: '0x768662834da6ab0a60e3cdb9732ae68af991545a2aabc7dd47f5032db5e0271f'
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d: 4
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to logic with another key, before giving this account real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x530eee2736996e2473c74f4dcda9796c7eeb9a12'
  is: delegation
  target: '0xff26b51fb5a6420453f362e26dc5e3d5adbfa208'
  says: the account's code is an EIP-7702 delegation to the unverified logic 0xff26...a208
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x530eee2736996e2473c74f4dcda9796c7eeb9a12'
  is: 1
  says: the account has nonce 1
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x530eee2736996e2473c74f4dcda9796c7eeb9a12'
  is: '1865280000000000'
  says: the account holds 0.00187 ETH
  for:
  - evidence-3
- id: own
  bytecode: '0xff26b51fb5a6420453f362e26dc5e3d5adbfa208'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146102ea57
  says: the signed batch requires the recovered address to equal ADDRESS, the account (pc 0x027d)
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0xff26b51fb5a6420453f362e26dc5e3d5adbfa208'
  has: 855afa
  says: the recovery is a STATICCALL with all remaining gas (pc 0x078a)
  for:
  - evidence-1
  - what
- id: self
  bytecode: '0xff26b51fb5a6420453f362e26dc5e3d5adbfa208'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461010a57
  says: the unsigned batch requires CALLER to equal ADDRESS (pc 0x009d)
  for:
  - action
  - evidence-2
  - what
- id: no1271
  selector: '0xff26b51fb5a6420453f362e26dc5e3d5adbfa208'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - what
- id: badsig
  call: '0x530eee2736996e2473c74f4dcda9796c7eeb9a12'
  data: '0x6171d1c90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: Invalid signature
  says: a signed batch from any caller whose signature recovers to another address reverts
  for:
  - evidence-1
  - what
- id: selfno
  call: '0x530eee2736996e2473c74f4dcda9796c7eeb9a12'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: Invalid authority
  says: the unsigned batch reverts for any caller but the account
  for:
  - evidence-2
  - what
- id: selfok
  call: '0x530eee2736996e2473c74f4dcda9796c7eeb9a12'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x530eee2736996e2473c74f4dcda9796c7eeb9a12'
  is: 0x
  says: the unsigned batch succeeds when the account calls itself
  for:
  - evidence-2
  - what
- id: btx
  tx: '0xd7ba0d0ad8dadcac18578cc12102c3413b87e93a9d44ec939ac2c4ebdc73da30'
  to: '0x530eee2736996e2473c74f4dcda9796c7eeb9a12'
  ok: true
  says: a sponsor's transaction to the account succeeded
  for:
  - evidence-3
  - what
- id: blog
  logs: '0x530eee2736996e2473c74f4dcda9796c7eeb9a12'
  topic: '0x280bb3599696acbf79fb8ffcde81a57337b52500f789600fbb1cff9b4cbaba39'
  from: 26093830
  to: 26093830
  count: 1
  says: in that block the account logged one BatchExecuted
  for:
  - evidence-3
  - what
- id: richest
  code: '0x929c5a922342fb19a6b6894e3c1ea592082e0161'
  is: delegation
  target: '0xff26b51fb5a6420453f362e26dc5e3d5adbfa208'
  says: the family's richest account in the dossier delegates to the same logic
  for:
  - notes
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
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-530eee27, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the signed digest packs msg.sender (keccak(nonce, msg.sender, calls), pc 0x01f2), so
    a signed batch can be submitted only by the caller the account named in it, not by anyone (the sponsored tx''s
    signature recovers the account with its sender 0xd082...1159 and 0x894e...37ea with any other). Say instead:
    ''A batch runs when its caller submits it with the account''s own signature naming that caller, or when the
    account calls itself.'' The rest of the card (INFORMATIONAL PQ-20, funds-locked, ac (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 delegation to unverified batch logic 0xff26...a208 (46,073 accounts; richest 0x929c...0161).
    A signed batch runs only when ECDSA recovers the account itself over a hash that names the submitting caller;
    an unsigned batch only by self-call; no stored key, no ERC-1271, no other exit. As real code the account could
    neither sign nor send: INFORMATIONAL PQ-20, funds-locked, candidate (bytecode). Refuter objected only to ''anyone
    may submit'' (the signature names the caller); the reader reworded what-2 and resubmitted ACCEPTED. Consistent
    with batchcallandsponsor-05c40a5b.'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account logic runs a signed batch only when the signature recovers to the account's own address. All 15 checks re-ran ok on the node at block 26,438,999."
  claims: "c15ffe324cc201fda473641c556be20e3a54644d6574e6eccaf23636b44e5122"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only copies (46,073 to 46,058) and family changed: the accounts on the delegate at the card's block by XATU's code changes, 300 at random read on the node."
  claims: "159b0bb6ed9f2944573d1d10c2388c700a5d653a70fda3b962ccca027b5d1ab9"
related: []
---

## What happens

This account runs unverified batch logic through an EIP-7702 delegation, which keeps working. A batch runs when its caller submits the account's own signature naming that caller, or when the account calls itself. As real code it could neither sign nor send: its funds lock.

## Evidence

- The [account logic](https://etherscan.io/address/0xff26b51fb5a6420453f362e26dc5e3d5adbfa208#code) runs a signed batch only when the signature recovers to the account's own address.
- Its unsigned batch answers "Invalid authority" to any caller but the [account](https://etherscan.io/address/0x530eee2736996e2473c74f4dcda9796c7eeb9a12) itself.
- The [account](https://etherscan.io/address/0x530eee2736996e2473c74f4dcda9796c7eeb9a12) holds 0.00187 ETH and [ran a sponsored batch](https://etherscan.io/tx/0xd7ba0d0ad8dadcac18578cc12102c3413b87e93a9d44ec939ac2c4ebdc73da30).

## Reviewer notes

### Mechanism

EOA (nonce 1) delegated by EIP-7702 to unverified logic 0xff26b51fb5a6420453f362e26dc5e3d5adbfa208 (4,643 bytes; selectors 0x3f707e6b, 0x6171d1c9 and the nonce getter 0xaffed0e0; the fallback accepts ETH). 0x6171d1c9 (calls, signature), open to any caller, hashes the storage nonce (slot 0), CALLER and the calls, recovers an eth-signed hash with OpenZeppelin-style ECDSA (STATICCALL with all gas, pc 0x078a) and requires the result to equal ADDRESS (pc 0x027d-0x02ab), else 'Invalid signature'; then it bumps the nonce and runs the calls. 0x3f707e6b (calls) requires CALLER == ADDRESS (pc 0x009d), else 'Invalid authority': the account's own transaction. No stored key, owner or ERC-1271 stands beside the own key. Sponsor 0xd0829b3b55146e4ab83546620913be6ab09b1159 sent 0xd7ba...da30, a signed batch on this account that logged BatchExecuted. As a delegation it keeps working; with this logic as real code the recovery returns nothing, nothing matches ADDRESS, and the account cannot send transactions (EIP-3607): what it holds locks.

### Checks

- Header facts: this address alone, at block 26,438,999; 46,058 accounts delegate to this code.
- Ruled out: erc1271 or stored key: no isValidSignature selector; the logic stores only a nonce and compares the recovered address with ADDRESS only.
- Ruled out: direct path for another party: the unsigned batch reverts 'Invalid authority' for any caller but the account; a signed batch whose signature recovers to another address reverts 'Invalid signature'.
- Ruled out: breaks-by-itself: the recovery forwards all gas; the family's replay 0x020a...4cb2 (another account of this logic, not cited) succeeds under EIP-8151 and reverts only with the logic as real code at that account.
- Ruled out: unused-implementation: a live EOA (nonce 1, 0.00187 ETH, a signed batch at block 26,093,830), not the logic. The dossier counts 46,073 accounts with this logic; the richest it names, 0x929c5a922342fb19a6b6894e3c1ea592082e0161 ($2,021 in the study's data, no ETH at the block), also delegates to it. EIP-7702 accounts get no per-copy rows: this row carries the family's card.
- Ruled out: related card: findings/batchcallandsponsor-05c40a5b-7702-own-key-only.md is other code (verified BatchCallAndSponsor with two fixed relayers) that logs the same BatchExecuted event; no conflict, same verdict.
- Ruled out: old card: filed LOW; an own-key notice is INFORMATIONAL and, with no exit but the own key, funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 46,073 -> 46,058, every account on the delegate at block 26,438,999 (#3670).
