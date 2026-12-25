---
id: contract-12bd3764-7702-own-key-only
format: 2
title: Account's signature check stops counting if it takes this logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping its EIP-7702 delegation avoids
  it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x12bd37646d8d0096765c5d9fbe52f281e78ba560'
  code: decompiled
  code_url: code/0xd67053e6c3985094fdaf6a6d7d6a8a8a15dfbdadf909db89762b0ad7cc74756b.sol
  copies: 3
  family: '0x390bac013b2793a06988847690c1fec8b885d163d9f891cf4be9fdb1c8a8a0e4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep this account's EIP-7702 delegation, or move what it holds out, before giving the account real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x12bd37646d8d0096765c5d9fbe52f281e78ba560'
  is: delegation
  target: '0x3117bde7b1f014bc8cc3dfb685a89eaf35bf12b9'
  says: the account's code is an EIP-7702 delegation to 0x3117bde7b1f014bc8cc3dfb685a89eaf35bf12b9
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonce
  nonce: '0x12bd37646d8d0096765c5d9fbe52f281e78ba560'
  is: 5
  says: the account's transaction count is 5
  for:
  - evidence-2
- id: sel1271
  selector: '0x3117bde7b1f014bc8cc3dfb685a89eaf35bf12b9'
  fn: isValidSignature(bytes32,bytes)
  says: the logic's runtime code holds the isValidSignature selector
  for:
  - what
- id: ecrec
  bytecode: '0x3117bde7b1f014bc8cc3dfb685a89eaf35bf12b9'
  has: 60015afa
  says: the logic's runtime code holds a static call to address 1 (ecrecover) with all gas
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0x3117bde7b1f014bc8cc3dfb685a89eaf35bf12b9'
  has: '16301461047257'
  says: the logic's runtime code compares an address with ADDRESS and branches on equality
  for:
  - evidence-1
  - justification
  - what
- id: magic
  bytecode: '0x3117bde7b1f014bc8cc3dfb685a89eaf35bf12b9'
  has: 630b135d3f60e11b
  says: the logic's runtime code builds the ERC-1271 magic value 0x1626ba7e
  for:
  - evidence-1
  - what
- id: gate
  bytecode: '0x3117bde7b1f014bc8cc3dfb685a89eaf35bf12b9'
  has: 7f00000000000000000000000032eb046cf0fb1a9a32978f1fb41c3ab19587f6676001600160a01b0316330361024b57
  says: the logic's runtime code compares CALLER with the constant 0x32eb046cf0fb1a9a32978f1fb41c3ab19587f667
  for:
  - notes
- id: bimpl
  storage: '0x32eb046cf0fb1a9a32978f1fb41c3ab19587f667'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000fd07391c719145962900662e7de065149411bb63'
  says: the EIP-1967 implementation slot of 0x32eb046cf0fb1a9a32978f1fb41c3ab19587f667 holds 0xfd07391c719145962900662e7de065149411bb63
  for:
  - notes
- id: bcall
  bytecode: '0xfd07391c719145962900662e7de065149411bb63'
  has: 635b0e93fb60e11b
  says: the runtime code of 0xfd07391c719145962900662e7de065149411bb63 builds the selector 0xb61d27f6
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x12bd37646d8d0096765c5d9fbe52f281e78ba560'
  is: '3093279463194'
  says: the account's ETH balance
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
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-12bd3764, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-20) candidate on bytecode: 7702 logic accepts ERC-1271 signatures only from
    the account''s own key; liveness, as an operator proxy can still call execute. The refuter agrees.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "490a12e1556f86dd806ca1ab56a1481144bcf1a155ca9fe1c9e89f01ea2d754f"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run ok: 1271 accepts only the account own key; execute only via the fixed bundler proxy (1967 slot read); the card keeps the funds-lock as an open question rather than a claim."
  claims: "c024be2a7b0200703cc9e6ffcc06c7f3a5799c0fcbe0d307ac6830fa64577d78"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run ok: 1271 accepts only the account own key; execute only via the fixed bundler proxy (1967 slot read); the card keeps the funds-lock as an open question rather than a claim."
  claims: "57c5a94e52f98863d5aed30d99b721e00b1feca5df9c469258ccab69a1bf3f70"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 3, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "9babc2638f212109bd32683c5089635ccb6ba829241c69cf4976a449b89330a3"
related: []
---

## What happens

This account delegates by EIP-7702 to logic whose ERC-1271 check accepts only the account's own ECDSA key; the delegation is in place and keeps working. As real code, its own key would stop counting and it could not send transactions.

## Evidence

- The [logic](https://etherscan.io/address/0x3117bde7b1f014bc8cc3dfb685a89eaf35bf12b9#code) recovers a signature with ecrecover and accepts it only if it recovers to the account's own address.
- The [account](https://etherscan.io/address/0x12bd37646d8d0096765c5d9fbe52f281e78ba560) has nonce 5 and its code is an EIP-7702 delegation to that logic.

## Reviewer notes

### Mechanism

The account (nonce 5) holds the EIP-7702 indicator to unverified logic 0x3117bde7b1f014bc8cc3dfb685a89eaf35bf12b9 (1,518 bytes, code hash 0xd67053e6...756b, matching the dossier). Its selectors: isValidSignature 0x1626ba7e, execute(address,uint256,bytes) 0xb61d27f6, BUNDLER() 0x32a49578, and the ERC-721/1155 receiver hooks. isValidSignature parses a 65-byte signature, calls the ecrecover precompile with all gas (one STATICCALL to address 1) and returns the magic value only when the recovered address equals ADDRESS; there is no stored key. execute makes the code's only CALL, and only when CALLER equals the immutable 0x32eb046cf0fb1a9a32978f1fb41c3ab19587f667, an EIP-1967 proxy whose implementation 0xfd07391c719145962900662e7de065149411bb63 builds calls with selector 0xb61d27f6. As a delegation, EIP-8151 still recovers the account. As real code, its own key recovers nothing, so its ERC-1271 replies fail, and EIP-3607 stops it sending; what it holds could then leave only through execute called by 0x32eb046cf0fb1a9a32978f1fb41c3ab19587f667.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 accounts delegate to this code.
- Ruled out: a stored or second signer: the logic has no SSTORE-backed key; the only comparison after ecrecover is with ADDRESS (bytes 0x469-0x46e).
- Ruled out: a signed execute: execute is gated by CALLER == 0x32eb046cf0fb1a9a32978f1fb41c3ab19587f667, not by a signature; the logic has one CALL and no DELEGATECALL.
- Ruled out: funds-locked impact: execute stays callable by 0x32eb046cf0fb1a9a32978f1fb41c3ab19587f667 (an upgradeable proxy whose implementation calls execute), so a lock for the holder is not shown; impact is set to liveness.
- Ruled out: breaks-by-itself: the ecrecover call forwards all gas; no replays are listed and the dossier shows no calls to the account in the 90 days to the block.
- Ruled out: unused-implementation: this row is the account itself (nonce 5, a delegation), not the logic; the four other addresses with this code are their own rows.
- Settled: the controller path survives real code: execute is gated by CALLER == 0x32eb046cf0fb1a9a32978f1fb41c3ab19587f667 alone (no signature in that gate), so whoever controls that proxy can still move what the account holds after a migration; who controls the proxy is not named on chain and the card names no project. The impact stays liveness.
- Settled: last use: the account's nonce is 5 and the study's tables count 0 calls in the 90 days to the block; the card claims nothing about earlier use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed from re-run checks; both questions settled from the card's own reads (see Checks).
- 2026-12-24: copies 5 -> 3, every account on the delegate at block 26,438,999 (#3670).
