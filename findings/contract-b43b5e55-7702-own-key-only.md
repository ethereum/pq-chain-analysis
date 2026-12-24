---
id: contract-b43b5e55-7702-own-key-only
format: 2
title: Delegated account signs only with its own key; real code would block it
status: confirmed
severity: INFORMATIONAL
justification: An EIP-7702 delegation keeps working; with real code the account's own signature stops counting.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb43b5e550e38fc3d5409c0cbe88b11a79195844a'
  code: decompiled
  code_url: code/0x484fd18652ba2bb5ccbcb2ed1abbd2972f8c3db3044f425eee70306b58e190fc.sol
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the account on its EIP-7702 delegation; move its funds out before it takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xb43b5e550e38fc3d5409c0cbe88b11a79195844a'
  is: delegation
  target: '0xc53c781c87cd54875ad7a76f827b491175864091'
  says: the account's code is an EIP-7702 delegation to the batch logic
  for:
  - action
  - justification
  - what
- id: cmp
  bytecode: '0xc53c781c87cd54875ad7a76f827b491175864091'
  has: 01600160a01b03811630146101
  says: the logic masks a recovered address and compares it with ADDRESS, the account itself
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: sig
  call: '0xb43b5e550e38fc3d5409c0cbe88b11a79195844a'
  data: '0x143ca9b0000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000e8eabec7ce9e8bf78a766e8556e542bc2c9446ae0000000000000000000000000000000000000000000000000000b22ee730336100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004123a12662e9cbfaf75c1061515c9bdcd4d8e07c66ea5a044043a40e140cfffa880ca244fdfa60b7a46fdb8fff5d9c2ee324b536c8a97adc2159dffc7d95dd062d1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid signature
  says: a batch with a deadline far ahead and a foreign signature reverts 'Invalid signature'
  for:
  - evidence-1
  - what
- id: auth
  call: '0xb43b5e550e38fc3d5409c0cbe88b11a79195844a'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Invalid authority
  says: the direct function reverts for any caller but the account
  for:
  - action
  - what
- id: self
  call: '0xb43b5e550e38fc3d5409c0cbe88b11a79195844a'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb43b5e550e38fc3d5409c0cbe88b11a79195844a'
  is: 0x
  says: the direct function accepts a call from the account itself
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb43b5e550e38fc3d5409c0cbe88b11a79195844a'
  is: 0
  says: the account holds no ETH
  for:
  - what
- id: tx
  tx: '0x6523f70145daf314a5e54a27681ef6724548d64f539ef46556780480604c1d00'
  to: '0xb43b5e550e38fc3d5409c0cbe88b11a79195844a'
  ok: true
  says: the signed batch function was called once on this account and succeeded
  for:
  - evidence-2
- id: n1
  selector: '0xc53c781c87cd54875ad7a76f827b491175864091'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no final ERC-1271 selector in the logic
  for:
  - what
- id: n2
  selector: '0xc53c781c87cd54875ad7a76f827b491175864091'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: no legacy ERC-1271 selector in the logic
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
- who: r-b43b5e55, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Delegated account signs only with its own key; real code would block it. This account runs batch
    logic through an EIP-7702 delegation and holds no ETH. The logic runs a batch only for the account''s own signature
    or a call from the account. Once the account has real code, its own signature stops recovering; a delegation
    keeps working. Keep the account on its EIP-7702 delegation; move its funds out before it takes real code. INFORMATIONAL
    PQ-20 (candidate), kept from the old entry. Refuter agree.'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate's code compares the recovered signer with its own address and reverts \"Invalid signature\" otherwise. All 9 checks re-ran ok on the node at block 26,438,999."
  claims: "de2b79832592df0ce790d3da696fb86a98db77ca3a2e0cb5bc76eea9915c3749"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (9 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "016843da0a6ab35e40b8787d03cb8a8c89dfb2c79010cf1317d1a385030a2f9b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "d80ad359019853c0164de063d15c4951486c9b67deec3385148bbfa19452ce55"
related: []
---

## What happens

This account runs batch logic through an EIP-7702 delegation and holds no ETH. The logic runs a batch only for the account's own signature or a call from the account. Once the account has real code, its own signature stops recovering; a delegation keeps working.

## Evidence

- [The delegate's code](https://etherscan.io/address/0xc53c781c87cd54875ad7a76f827b491175864091#code) compares the recovered signer with its own address and reverts "Invalid signature" otherwise.
- [Used once in the last 90 days](https://etherscan.io/tx/0x6523f70145daf314a5e54a27681ef6724548d64f539ef46556780480604c1d00): a sponsor sent a batch that passed the account's own-key check.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0xc53c78...4091 (2,557 bytes, unverified; read from bytecode and a decompiler). The signed function (0x143ca9b0) reverts if the deadline passed, hashes the batch with chain id, the account's address and a counter in slot 0, recovers the signer with the ecrecover precompile and requires it to equal ADDRESS (the account running the code), else reverts 'Invalid signature'. The other function (0x3f707e6b) requires CALLER == ADDRESS ('Invalid authority'). The only storage write is the counter. The code has no ERC-1271 selector, no stored key or owner, no delegatecall. The single staticcall forwards all gas.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: ERC-1271: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the delegate's code.
- Ruled out: Stored key or setter: the only storage written is a counter in slot 0; there is no owner or key to replace.
- Ruled out: Direct path: the second function takes only a call from the account itself; a call from another address reverts 'Invalid authority'.
- Ruled out: Fixed gas: the recovery staticcall is preceded by GAS, so it forwards all gas; nothing fails under EIP-8151 alone.
- Ruled out: Value: no ETH at the block; a second address runs the same code and is a row of its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
