---
id: contract-99f5a2e5-7702-own-key-only
format: 2
title: Account's ETH locks if it takes its delegate logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99f5a2e5d81f22ddb130f4a194584532a3dc3c2e'
  code: decompiled
  code_url: code/0xecf589a0921da0ebff4c66e3b94f86c40ceb4e50177f7ce503331ea03de485b2.sol
  copies: 1
  admin: '0x99f5a2e5d81f22ddb130f4a194584532a3dc3c2e'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 1187
impact: funds-locked
action: Keep this account's EIP-7702 delegation, or withdraw its ETH and move to logic with another key, before
  it takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x99f5a2e5d81f22ddb130f4a194584532a3dc3c2e'
  is: delegation
  target: '0x36138d8270dc3e22b107a60d134d449a2535a4f7'
  says: the account's code is an EIP-7702 delegation to logic 0x36138d82
  for:
  - action
  - justification
  - what
- id: nonce
  nonce: '0x99f5a2e5d81f22ddb130f4a194584532a3dc3c2e'
  min: 5879
  says: the account sends transactions with its own key (nonce 5,879)
  for:
  - what
- id: own-tx
  tx: '0x0673474eced7a4c4632091c3a2075bf058d50fcefbd022efb7551f489b378d28'
  to: '0x99f5a2e5d81f22ddb130f4a194584532a3dc3c2e'
  ok: true
  says: the account sent a signed call (0xab98c5f8) to itself at block 26,347,828, and it succeeded
  for:
  - evidence-3
  - what
- id: replay
  replay: '0x0673474eced7a4c4632091c3a2075bf058d50fcefbd022efb7551f489b378d28'
  run: eip8151
  ok: true
  says: the same transaction succeeds under EIP-8151 with the delegation in place
  for:
  - evidence-3
  - justification
  - what
- id: caller-gate
  bytecode: '0x36138d8270dc3e22b107a60d134d449a2535a4f7'
  has: 5f33739ccc2f3ecde026230e11a5c8799ac7524f2bb294148015906105535750333014155b1561058a57
  says: 0xab98c5f8 accepts only 0x9ccc2f3e or the account itself as caller
  for:
  - what
- id: self-keep
  bytecode: '0x36138d8270dc3e22b107a60d134d449a2535a4f7'
  has: '309161062991'
  says: 0xab98c5f8 keeps ADDRESS for the comparison at 0x629 before hashing and recovering
  for:
  - evidence-1
  - what
- id: self-compare
  bytecode: '0x36138d8270dc3e22b107a60d134d449a2535a4f7'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff1614610676576040517f37e8456b
  says: the recovered address must equal the account's own address (ADDRESS), else it reverts 0x37e8456b
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wrong-sig
  call: '0x99f5a2e5d81f22ddb130f4a194584532a3dc3c2e'
  data: '0xab98c5f800000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041d47644539acec3da5e3ecf5fe8863c628a9c97e8b71e9ea9167a6f4f83c03c326a4c9d716b06d5025219f8f13041403b03fbb75826cb57f6839ea1db48a9784a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x9ccc2f3ecde026230e11a5c8799ac7524f2bb294'
  reverts_with: '0x37e8456b'
  says: from the allowed caller, a signature by another key reverts 0x37e8456b
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x36138d8270dc3e22b107a60d134d449a2535a4f7'
  has: 1626ba7e
  absent: true
  says: the logic has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: withdraw-gate
  bytecode: '0x36138d8270dc3e22b107a60d134d449a2535a4f7'
  has: 337399f5a2e5d81f22ddb130f4a194584532a3dc3c2e146103e057
  says: withdrawGas requires CALLER to be the account 0x99f5a2e5 itself
  for:
  - action
  - evidence-2
  - what
- id: withdraw-dest
  bytecode: '0x36138d8270dc3e22b107a60d134d449a2535a4f7'
  has: 7399f5a2e5d81f22ddb130f4a194584532a3dc3c2e9083908381818185875af1
  says: withdrawGas sends the ETH to the account 0x99f5a2e5
  for:
  - evidence-2
  - what
  - whose
- id: owner-const
  bytecode: '0x36138d8270dc3e22b107a60d134d449a2535a4f7'
  has: 7399f5a2e5d81f22ddb130f4a194584532a3dc3c2e81
  says: owner() returns the hardcoded account 0x99f5a2e5
  for:
  - whose
- id: owner-call
  call: '0x99f5a2e5d81f22ddb130f4a194584532a3dc3c2e'
  fn: owner()(address)
  is: '0x99f5a2e5d81f22ddb130f4a194584532a3dc3c2e'
  says: the logic's owner is the account itself
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x99f5a2e5d81f22ddb130f4a194584532a3dc3c2e'
  is: '373201905424718'
  says: the account holds 0.000373 ETH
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
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-99f5a2e5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account whose unverified logic runs signed calls only when the signature recovers to
    the account itself; withdrawals need the account as caller, so its ETH would lock if it took the logic as real
    code. PQ-20 INFORMATIONAL candidate. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show the logic compares the recovery with the account's own address and has no 1271; withdrawals need the account as caller; the account's signed call replays fine under EIP-8151 with the delegation. Candidate on bytecode; PQ-20 INFORMATIONAL, funds-locked fits. Trace refused by the gateway; replay record covers it."
  claims: "4a96ee4d5a0250c7656b72d6f3f81e939fd0f28a26d374adccd62af965250d00"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The logic runs its signed call only when the recovery equals the account's own address, and has no ERC-1271 reply. All 16 checks re-ran ok on the node at block 26,438,999."
  claims: "d76a16aa53f34955b8705ed3c6b1fe85cd9d3dfdd4746d5e1828ff3322f9902d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "f28913ad073a6292daa34d51e0a8866835ee4bda1e65d7190aacc92572e1e168"
related: []
---

## What happens

This account sends its own transactions and runs its logic through an EIP-7702 delegation, which keeps working. Its signed call runs only if the signature recovers to the account. As real code it could not sign, its withdrawals need itself as caller, and EIP-3607 stops it sending: its ETH locks.

## Evidence

- The [logic](https://etherscan.io/address/0x36138d8270dc3e22b107a60d134d449a2535a4f7#code) runs its signed call only when the recovery equals the account's own address, and has no ERC-1271 reply.
- The [account](https://etherscan.io/address/0x99f5a2e5d81f22ddb130f4a194584532a3dc3c2e) holds 0.00037 ETH; its logic pays it out only on a call from the account itself.
- The account [sent this signed call](https://etherscan.io/tx/0x0673474eced7a4c4632091c3a2075bf058d50fcefbd022efb7551f489b378d28) to itself; replayed under the change, it still succeeds.

## Reviewer notes

### Mechanism

0x99f5a2e5 is an EOA (nonce 5,879) whose code is the EIP-7702 indicator to 0x36138d82...a4f7 (unverified, 4,313 bytes). Selector 0xab98c5f8 first requires msg.sender to be 0x9ccc2f3e...b294 or the account itself (0x52f-0x58a, else revert 0x82b42900), keeps ADDRESS (0x5c3), hashes an EIP-712 call and recovers the signature through a staticcall to the precompile given GAS (0x932-0x948, no fixed amount), then requires the result to equal ADDRESS (0x629-0x675, else revert 0x37e8456b); only then does it call the fixed contract 0x81d40f21...4b64 with the signed data. withdrawGas (0x91657544) and the token sweep (0x9e281a98) require CALLER to be the hardcoded 0x99f5a2e5 (0x394, 0x4ad) and pay to it; owner() returns that constant. The account's last transaction before the block, 0x0673474e, is such a signed call sent by the account to itself; the study's replay under EIP-8151 succeeds. If the account took this logic as real code, its signature would recover nothing, EIP-3607 stops it sending, and its own code calls itself on no path, so withdrawGas and the sweep could never run: its ETH locks.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: an ERC-1271 or other-key path: neither 0x1626ba7e nor 0x20c13b0b is in the logic's code, and the recovery is compared only with ADDRESS.
- Ruled out: a direct call without a signature: 0xab98c5f8 requires the self-signature even when the account calls itself; the only other state-changing functions (withdrawGas, the token sweep) need the account as caller.
- Ruled out: a break with nobody migrating: the recovery gets all gas (GAS before STATICCALL), and the replay of 0x0673474e under EIP-8151 succeeds (165,800 gas today, 172,200 under the change); the replay with the logic as real code at the account could not run (the sender must be an EOA).
- Ruled out: a rated issue: nobody else holds a signature of this account that it acted on; this is the account's own key.
- Ruled out: the filed cards on accounts delegating to other logic of the same shape (for example contract-cad97616-7702-own-key-only): this logic hardcodes 0x99f5a2e5 as owner and forwards to 0x81d40f21, so this account's card stands on its own reads.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
