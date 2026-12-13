---
id: contract-0f88688a-rotate-signer-before-migrating
format: 2
title: NAV oracle's per-token signers stop verifying if their accounts take code
status: confirmed
severity: INFORMATIONAL
justification: Each token's NAV signer is stored and re-keyable by setSigner, so holders rotate before their accounts take code.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0f88688aa618028a09093ed2171e3e859177c8e8"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0f88688aa618028a09093ed2171e3e859177c8e8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xd57258de8e186d779734073dfbe09d23747f2f77"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new per-token signer with setSigner before the signer's account takes code; the owner can do it at once.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0x0f88688aa618028a09093ed2171e3e859177c8e8"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile in the OZ try-recover layout, where the address is pushed 20 bytes before GAS
  for: [what, evidence-1]
- id: nav-shape
  selector: "0x0f88688aa618028a09093ed2171e3e859177c8e8"
  fn: getPriceData(address)
  says: the code serves signed NAV data per token (getNAV, signerOf(address), DeviationTooHigh) with an EIP-712 domain
  for: [what]
- id: rekey
  selector: "0x0f88688aa618028a09093ed2171e3e859177c8e8"
  fn: setSigner(address,address)
  says: the code replaces a token's signer, and removeSigner(address) beside it
  for: [action]
- id: owner
  call: "0x0f88688aa618028a09093ed2171e3e859177c8e8"
  fn: owner()(address)
  is: "0xd57258de8e186d779734073dfbe09d23747f2f77"
  says: the owner at the block
  for: [evidence-2]
- id: token-signer
  call: "0x0f88688aa618028a09093ed2171e3e859177c8e8"
  fn: signerOf(address)(address)
  args: ["0x9726384987b017294e1bc6fa919e3d478ef9ed4f"]
  is: "0xd57258de8e186d779734073dfbe09d23747f2f77"
  says: the token 0x97263849 has a signer set, the owner's own key
  for: [what, notes]
- id: signer-plain
  code: "0xd57258de8e186d779734073dfbe09d23747f2f77"
  is: empty
  says: that key's account has no code today
  for: [justification, notes]
- id: update-ok
  call: "0x0f88688aa618028a09093ed2171e3e859177c8e8"
  data: "0x305ffd2c0000000000000000000000009726384987b017294e1bc6fa919e3d478ef9ed4f0000000000000000000000000000000000000000000000000dfc7fdc1e2dd000000000000000000000000000000000000000000000000000000000006b0566b0000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000415693b083a09e5a88e81b57eed6f67b8abe6709881b60fc40ca2e058e347bbe337b644db19aef2cf8c598fcfb99fd4b9fc5b7ead276dd52a622e295abf7f959831c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  at: 26484423
  is: "0x"
  says: a real signed NAV update (selector 0x305ffd2c, tx 0xa8fd937e at block 26,484,424) runs from any sender a block earlier
  for: [what, notes]
- id: update-badsig
  call: "0x0f88688aa618028a09093ed2171e3e859177c8e8"
  data: "0x305ffd2c0000000000000000000000009726384987b017294e1bc6fa919e3d478ef9ed4f0000000000000000000000000000000000000000000000000dfc7fdc1e2dd000000000000000000000000000000000000000000000000000000000006b0566b00000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000004111111111111111111111111111111111111111111111111111111111111111117b644db19aef2cf8c598fcfb99fd4b9fc5b7ead276dd52a622e295abf7f959831c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000beef"
  at: 26484423
  reverts_with: "0xe74c68bb000000000000000000000000d57258de8e186d779734073dfbe09d23747f2f77"
  says: the same update with its signature's r changed reverts UnauthorizedSigner, so 0x305ffd2c checks the token's signer
  for: [what, notes]
- id: no-pause
  selector: "0x0f88688aa618028a09093ed2171e3e859177c8e8"
  fn: paused()
  absent: true
  says: the code has no pause
  for: [notes]
- id: rekey-owner
  call: "0x0f88688aa618028a09093ed2171e3e859177c8e8"
  fn: setSigner(address,address)()
  args: ["0x000000000000000000000000000000000000dEaD", "0x000000000000000000000000000000000000dEaD"]
  from: "0xd57258de8e186d779734073dfbe09d23747f2f77"
  is: []
  says: the owner can set a token's signer
  for: [action, justification]
- id: rekey-other
  call: "0x0f88688aa618028a09093ed2171e3e859177c8e8"
  fn: setSigner(address,address)()
  args: ["0x000000000000000000000000000000000000dEaD", "0x000000000000000000000000000000000000dEaD"]
  from: "0x000000000000000000000000000000000000bEEF"
  reverts_with: "0x82b42900"
  says: anyone else is refused
  for: [action]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L478
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: update-ok/update-badsig show 0x305ffd2c checks the token's stored signer; rekey checks show only the owner re-keys; owner read; step 6: live, no-pause, updates ran to 26,599,207"
  claims: "710ff913daf4eb92d73b978f7f931c0ef6629b3efedcdc8709852a591c788914"
related: []
---

## What happens

An unverified NAV oracle serves signed price data per token, verified against the signer stored for that token (signerOf) and bounded by a deviation guard. The owner re-keys a token's signer with setSigner.

## Evidence

- The [code](https://etherscan.io/address/0x0f88688aa618028a09093ed2171e3e859177c8e8#code) carries `getNAV(address)`, `getPriceData(address)`, `signerOf(address)`, `setSigner(address,address)`, `removeSigner(address)` and one ecrecover callsite.
- `owner()` reads 0xd57258de…2f77 at block 26,590,000 ([the account](https://etherscan.io/address/0x0f88688aa618028a09093ed2171e3e859177c8e8)).

## Reviewer notes

### Mechanism

The contract is a per-token NAV oracle: each token's data (getPriceData, getNAV with a deviation bound) is signed by the key stored in `signerOf(token)`, recovered with the ecrecover precompile and compared against it (the sweep's eq_storage). setSigner(address, address) is owner-gated; the owner reads a plain-key account at the block. Under EIP-8151 a token signer's account with real code stops that token's NAV updates until re-keyed.

### Checks

- eth_getCode at block 26,590,000: 14,411 bytes; no EIP-7702 designator; not a proxy; Sourcify and Blockscout hold no verified source
- The ecrecover site sits at code offset 0xbab
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Which tokens have signers: at least 0x97263849, whose signer is the owner's own plain key; the update entry point 0x305ffd2c accepts a signed update from any sender and rejects one whose signature does not recover to that signer.
- The signed path is live at the block: there is no pause, and updates ran up to block 26,599,207.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-11: checked by parithosh:01a257b2-46d3 (task #1614): 0x305ffd2c consumes the token signer's signature; the owner re-keys; the path is live; confirmed.
