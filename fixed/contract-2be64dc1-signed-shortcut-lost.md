---
id: contract-2be64dc1-signed-shortcut-lost
format: 2
title: Safe owner loses relayed signed transactions once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves to real code; it can still approve or send transactions itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2be64dc1f7e5fa51df8ea34eae455bc172c9fd84'
  name: "Proxy"
  code: verified
  code_url: https://etherscan.io/address/0x2be64dc1f7e5fa51df8ea34eae455bc172c9fd84#code
  copies: 15
  family: 853c89cb8f6964ae0b43f3fba0d409b2
value:
  usd: 72
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Send or approve transactions from the owner account itself (approveHash) after it takes real code; relayed
  signatures stop counting.
evidence_level: bytecode
checks:
- id: version
  call: '0x2be64dc1f7e5fa51df8ea34eae455bc172c9fd84'
  fn: VERSION()(string)
  is: 1.2.0
  says: the wallet reports Safe version 1.2.0
  for:
  - what
- id: owners
  call: '0x2be64dc1f7e5fa51df8ea34eae455bc172c9fd84'
  fn: getOwners()(address[])
  is:
  - '0x6e813581579f45c323fdea6ff0f063439b647bd8'
  says: the wallet has one owner
  for:
  - justification
  - what
- id: threshold
  call: '0x2be64dc1f7e5fa51df8ea34eae455bc172c9fd84'
  fn: getThreshold()(uint256)
  is: '1'
  says: one signature suffices
  for:
  - what
- id: ownercode
  code: '0x6e813581579f45c323fdea6ff0f063439b647bd8'
  is: empty
  says: the owner's account has no code at the block
  for:
  - notes
- id: relayed
  tx: '0xe7a6c56a109285706d97a48a1ef0c172672c1eee771a70540dafe3d0da364b12'
  to: '0x2be64dc1f7e5fa51df8ea34eae455bc172c9fd84'
  ok: true
  says: a relayer's execTransaction to this wallet succeeded
  for:
  - evidence-1
  - what
- id: approve
  bytecode: '0xe2fecb6dd19594f7e827a9d9b13068b413c908b8'
  has: 4f6e6c79206f776e6572732063616e20617070726f766520612068617368
  says: the Safe code has approveHash for owners ('Only owners can approve a hash')
  for:
  - action
  - evidence-2
  - justification
  - what
- id: notapproved
  bytecode: '0xe2fecb6dd19594f7e827a9d9b13068b413c908b8'
  has: 4861736820686173206e6f74206265656e20617070726f766564
  says: execTransaction accepts an owner's on-chain approval ('Hash has not been approved')
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2be64dc1, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: One-owner Gnosis Safe 1.2.0-style wallet (unverified implementation 0xe2fecb6d, read from bytecode
    and a decompile): a relayed transaction checks the owner''s ECDSA signature, but the owner can approve the hash
    with approveHash or call execTransaction itself, so a migrating owner loses only the signed shortcut. Moved
    to signed-shortcut-lost, INFORMATIONAL PQ-19 (was LOW PQ-17); stays a candidate on unverified code. The refuter
    agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds at the block (Safe 1.2.0, one owner with no code, threshold 1, a relayed execTransaction, approveHash in the singleton), and a Safe owner who keeps approveHash beside the relayed signature is PQ-19, INFORMATIONAL, exactly as the rules' pattern choice names it."
  claims: "bc3c9775c9266b8629c517d474a43488b5fdf438873c621e4d374615df8f8284"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the one code-less owner's relayed signature path (a real tx) and the on-chain approveHash alternative in the Safe code are checked at the block"
  claims: "8dde6771795755f9000aa1ea493095a72699946ddc9e3250d6976dddc4129c4e"
related: []
---

## What happens

This Gnosis Safe 1.2.0 wallet has one owner and a threshold of one, and runs transactions that a relayer submits with the owner's ECDSA signature. If the owner's account takes real code, that signature stops counting; the owner can still approve a transaction on chain or send it itself.

## Evidence

- [A relayed transaction](https://etherscan.io/tx/0xe7a6c56a109285706d97a48a1ef0c172672c1eee771a70540dafe3d0da364b12) ran execTransaction on this wallet with the owner's signature.
- The [Safe code](https://etherscan.io/address/0xe2fecb6dd19594f7e827a9d9b13068b413c908b8#code) lets an owner approve a hash on chain (approveHash) instead of signing.

## Reviewer notes

### Mechanism

The address is a proxy whose slot 0 holds 0xe2fecb6d..., code that reports NAME Gnosis Safe and VERSION 1.2.0. execTransaction checks signatures: v=0 asks a contract owner through the legacy isValidSignature(bytes,bytes) (0x20c13b0b), v=1 accepts an owner that is the sender or that approved the hash with approveHash (revert text 'Hash has not been approved'), other v values recover the owner with ecrecover. The one owner 0x6e81... is an account without code that has sent no transaction; the wallet's transactions were relayed with its signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: breaks-by-itself: the recovery gets all gas in Safe 1.2.0 code; no replay is listed for this family.
- Ruled out: key-state: the owner has no code and is the one owner, threshold 1.
- Ruled out: A subscription module is enabled; it moves funds without the owner's signature and does not change the owner's path.

### Questions

- Who runs the relayer that submitted the owner's signed transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
