---
id: contract-56f6c7b7-fixed-signer
format: 2
title: Artvatars signed mint stops once its fixed signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the signed mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56f6c7b757848333be411a911784facea7a75607'
  code: decompiled
  code_url: code/0x6f4ce350fa7c972d4b0c980805477cd14e2ab6ad7114d80908dc54dc58f5abb0.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xa1a1c7f5317b2db95c5198c5f7c461f8b901c89c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 14
impact: liveness
unfixed: third-party
action: Before signer 0xd3fb1747... takes real code, sell new series by public mint or deploy a new contract with
  a new signer.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0x56f6c7b757848333be411a911784facea7a75607'
  has: 73d3fb1747ed59135a827974af416fb31e0518b063
  says: the signer address is a constant in the runtime code
  for:
  - evidence-1
  - justification
  - what
- id: signed-sel
  bytecode: '0x56f6c7b757848333be411a911784facea7a75607'
  has: 634f658406
  says: the signed mint function 0x4f658406 is in the dispatcher
  for:
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0xd3fb1747ed59135a827974af416fb31e0518b063'
  is: empty
  says: the signer has no code today
  for:
  - justification
  - what
- id: supply
  call: '0x56f6c7b757848333be411a911784facea7a75607'
  fn: totalSupply()(uint256)
  is: '500'
  says: 500 tokens are minted
  for:
  - what
- id: series1
  call: '0x56f6c7b757848333be411a911784facea7a75607'
  data: '0x62277ba80000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000001f40000000000000000000000000000000000000000000000000214e8348c4f0000000000000000000000000000000000000000000000000000000000000000000c4a61766965722041727265730000000000000000000000000000000000000000'
  says: series 1 has a cap of 500 (0x1f4) and 500 minted
  for:
  - what
- id: owner
  call: '0x56f6c7b757848333be411a911784facea7a75607'
  fn: owner()(address)
  is: '0xa1a1c7f5317b2db95c5198c5f7c461f8b901c89c'
  says: the owner is 0xa1a1c7f5...
  for:
  - action
  - what
- id: owner-live
  nonce: '0xa1a1c7f5317b2db95c5198c5f7c461f8b901c89c'
  min: 18
  says: the owner is a live account
  for:
  - action
  - what
- id: create-gate
  call: '0x56f6c7b757848333be411a911784facea7a75607'
  fn: createSeries(string,uint256,uint256,uint256,uint256)()
  args:
  - x
  - '1'
  - '1'
  - '1'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: createSeries exists and only the owner may call it
  for:
  - action
  - what
- id: toggle-gate
  call: '0x56f6c7b757848333be411a911784facea7a75607'
  fn: togglePublicMint(uint256)()
  args:
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner opens a series' public mint
  for:
  - action
- id: "who-sends"
  tx: "0xbd5ed0ad4d42820c383a952a71da5c859d312c40e66c8b94a3d3c5cf70587381"
  to: "0x56f6c7b757848333be411a911784facea7a75607"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-56f6c7b7, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Artvatars: the signed mint compares against a fixed signer; series 1 is sold out but
    the live owner can open a new series with createSeries (dormant, not closed): a migration notice. Re-rated MEDIUM
    to INFORMATIONAL, PQ-17 (candidate: the series id reading is from the decompiler). Refuter agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters hold the key's signature and lose the signed mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "122c7bb2baefc69fda82e3584554371e733ff65898d1419055e0b1943ee11ba1"
related: []
---

## What happens

The Artvatars NFT's signed mint accepts only signatures that recover to a signer fixed in the code; a signer with real code is refused. Minters cannot make it vouch. It is dormant: its only series is sold out at 500, but the live owner can create a new series and reopen it.

## Evidence

- The [runtime code](https://etherscan.io/address/0x56f6c7b757848333be411a911784facea7a75607#code) holds signer 0xd3fb1747... as a constant beside the signed mint.

## Reviewer notes

### Mechanism

Unverified ERC721 with series. The signed mint 0x4f658406 (used in 2022, e.g. tx 0x217685f7...) recovers an EIP-191 signature and compares it with the PUSH20 constant 0xd3fb1747...; no function writes a signer. The public mint 0x19438d24 needs no signature but a series flag only the owner sets (togglePublicMint 0x93464ab3). createSeries 0xb2ec80fc is owner-only; the owner 0xa1a1c7f5... is a plain account with 18 transactions. Series 1 has cap 500 and 500 minted; the contract holds no ETH (public-mint payments go out by transfer). Amended text: minters send the key's signature and lose the signed mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovered address is compared only with the constant.
- Ruled out: a direct path for the signer: the public mint needs the owner to open it; the signer cannot mint for buyers by calling.
- Ruled out: closed for good: series 1 is sold out, but the live owner can call createSeries.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
