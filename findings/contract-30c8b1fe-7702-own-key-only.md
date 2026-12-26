---
id: contract-30c8b1fe-7702-own-key-only
format: 2
title: Trading account's own-key logic would lock its ETH if it took real code
status: confirmed
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; breaks only if the account itself moves to real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x30c8b1fea3a7778c8700c407b719602b09686844'
  code: bytecode
  code_url: https://etherscan.io/address/0x30c8b1fea3a7778c8700c407b719602b09686844#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the EIP-7702 delegation, or move the ETH out first, before this account takes real code that runs this
  logic.
evidence_level: bytecode
checks:
- id: delegated
  code: '0x30c8b1fea3a7778c8700c407b719602b09686844'
  is: delegation
  target: '0x7a68631b958b8bc6bacc9656ad8b06a71cfdba48'
  says: the account's code is an EIP-7702 delegation to 0x7a68631b958b8bc6bacc9656ad8b06a71cfdba48
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify-required
  bytecode: '0x7a68631b958b8bc6bacc9656ad8b06a71cfdba48'
  has: 5b610953838383610e88565b61098957
  says: the runtime code holds a jump to the internal check at 0x0e88 followed by a conditional jump on its result
  for:
  - what
- id: self-sig
  bytecode: '0x7a68631b958b8bc6bacc9656ad8b06a71cfdba48'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16146110bd57
  says: the runtime code compares a value with ADDRESS (ADDRESS EQ) and jumps on equality
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  bytecode: '0x7a68631b958b8bc6bacc9656ad8b06a71cfdba48'
  has: 5b4282608001351015610f3e57
  says: the runtime code compares TIMESTAMP with a calldata word at offset 0x80 and jumps on the result
  for:
  - what
- id: no-1271
  selector: '0x7a68631b958b8bc6bacc9656ad8b06a71cfdba48'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no isValidSignature(bytes32,bytes) selector
  for:
  - action
  - what
- id: no-1271-legacy
  selector: '0x7a68631b958b8bc6bacc9656ad8b06a71cfdba48'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no isValidSignature(bytes,bytes) selector
  for:
  - notes
- id: no-owner
  selector: '0x7a68631b958b8bc6bacc9656ad8b06a71cfdba48'
  fn: owner()
  absent: true
  says: the runtime code has no owner() selector
  for:
  - notes
- id: nonce-used
  call: '0x30c8b1fea3a7778c8700c407b719602b09686844'
  fn: sigs(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '5'
  says: sigs(0) returns 5
  for:
  - what
- id: last-tx
  tx: '0x58744ca0c3d19a51880bc69cb2db2c6f69955f49fe2d6f959c47ad3900374607'
  to: '0x30c8b1fea3a7778c8700c407b719602b09686844'
  ok: true
  says: a transaction to the account in block 22,883,233 (2025-07-09) succeeded
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x30c8b1fea3a7778c8700c407b719602b09686844'
  is: '188901129343233'
  says: the account holds 188,901,129,343,233 wei of ETH
  for:
  - action
  - what
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x30c8b1fea3a7778c8700c407b719602b09686844'
  is: '0'
  says: the account's WETH balance is 0
  for:
  - notes
- id: stack
  call: '0x6b6ed968c266de0e9b24ed055f5eaf44072c1730'
  fn: balanceOf(address)(uint256)
  args:
  - '0x30c8b1fea3a7778c8700c407b719602b09686844'
  is: '0'
  says: the account's STACK balance is 0
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-30c8b1fe, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-20) candidate on bytecode: 7702 logic runs signed calls only when the signature
    recovers to the account itself, no ERC-1271; funds-locked as the account holds ETH. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "3b648841f5f1448f3f9fe6b518e3f279e9df458caa2ebf46ae43d9e529216cc1"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account delegates to trading logic that compares the recovered signer with its own address. All 12 checks re-ran ok on the node at block 26,438,999."
  claims: "f1d791f7bebfeb7e5e4c9401e840131eeef92f16dc6b24341002599357d15f2d"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (12 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "dd791cac11b841107bf9818d0a7b6ecb6edc7ed7400ba99b0250af55ad4de1bc"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "35df04afddd1774f924b8e579db60895152d1f46b5bffba77fd3aa2d19fe26dc"
related: []
---

## What happens

This account delegates to trading logic that runs swap batches only on its own key's signature. Its batch nonce stands at 5, and a signed batch ran in July 2025. An EIP-7702 delegation keeps working. As real code, this logic would accept no signature, and the account's ETH would be stuck.

## Evidence

- The account [delegates](https://etherscan.io/address/0x30c8b1fea3a7778c8700c407b719602b09686844) to [trading logic](https://etherscan.io/address/0x7a68631b958b8bc6bacc9656ad8b06a71cfdba48#code) that compares the recovered signer with its own address.
- A [signed batch](https://etherscan.io/tx/0x58744ca0c3d19a51880bc69cb2db2c6f69955f49fe2d6f959c47ad3900374607) sent by another address ran through this logic.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0x7a68631b958b8bc6bacc9656ad8b06a71cfdba48 (unverified, 16,179 bytes, code hash 0x2ab05bac…03df as in the dossier). Its batch entry (selector 0xf58b8f78) calls an internal verify (0x0e88) and reverts InvalidSignature() if it fails (0x0948). Verify requires the calls hash to match ('InvalidCallsHash'), the signed deadline to be at or after the block time ('DeadlineExpired', 0x0ef7), hashes the meta fields with the sequential nonce in sigs(0) or a per-signature slot, recovers with OpenZeppelin recover (STATICCALL to 0x01 forwarding all gas, 0x2790) and requires the recovered address to equal ADDRESS (0x1050, 'InvalidSigner'). It then runs swap actions. The V3 swap callbacks check CALLER against transient slot 1, set during the account's own swap (0x03f3). No stored key, owner or ERC-1271 path exists, so with real code at the account nothing could authorise a batch, and EIP-3607 would stop its own transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the logic.
- Ruled out: an owner or admin path that moves funds: no owner() selector; the dispatcher has six selectors (two V3 callbacks, sigs, two other views or helpers, the signed batch).
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS, so nothing breaks under EIP-8151 with nobody migrating; the dossier lists no replays.
- Ruled out: holdings: WETH and STACK, the tokens in the July 2025 batch, read 0 at the block; ETH reads 188,901,129,343,233 wei. Other tokens it may have received were not listed (no transfer table read), so the card makes no claim that it holds nothing else.
- Ruled out: recent use: the dossier lists no call in the 90 days to the block; the last recoveries it lists are at block 22,890,603, so the card does not call the path live.
- Ruled out: other copies: the family has 3 addresses; this card covers this account only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 3 -> 1, every account on the delegate at block 26,438,999 (#3670).
