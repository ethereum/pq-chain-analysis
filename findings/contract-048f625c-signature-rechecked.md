---
id: contract-048f625c-signature-rechecked
format: 2
title: Complaint contract recovers signed complaints and answers when processing
status: confirmed
severity: LOW
justification: A complaint or answer another party relied on is recovered later by ECDSA; one live admin upgrades the proxy, so LOW.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x048f625cd6823ca979ea4c889b7927b6b3341690'
  name:
  project:
  label:
  code: decompiled
  code_url: code/0xcd5dff0f978cd3c9528110f9cee5981062f228c74ba861bcd61f4c755a8ec599.sol
  proxy_of: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the recovery to accept the signer's code, or retire the contract, before a dispute is opened.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x048f625cd6823ca979ea4c889b7927b6b3341690'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  says: the EIP-1967 implementation slot points at the decompiled code
  for:
  - what
- id: admin-slot
  storage: '0x048f625cd6823ca979ea4c889b7927b6b3341690'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  says: the EIP-1967 admin slot holds the account that can upgrade the proxy
  for:
  - notes
- id: complaint
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: 466c6f6f723a2062616420636f6d706c61696e74207369676e6174757265
  says: 'the code holds the text "Floor: bad complaint signature"'
  for:
  - what
  - evidence-1
- id: answer
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: 466c6f6f723a2062616420616e73776572207369676e6174757265
  says: 'the code holds the text "Floor: bad answer signature"'
  for:
  - what
  - evidence-1
- id: recover
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: 7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the contract recovers signatures with ECDSA
  for:
  - what
  - evidence-1
- id: runs
  bytecode: '0xd2184b50c627b860feb21d1319be26b6bbe84c0b'
  has: 7f00000000000000000000000020de5c0c7c74df6cfa04fb263ba53fe3d9f7e02d
  says: its configuration comes from a contract address fixed in the code
  for:
  - what
  - justification
- id: no-init
  logs: '0x048f625cd6823ca979ea4c889b7927b6b3341690'
  topic: '0xc7f505b2f371ae2175ee4913f4499e1f2633a7b5936321eed1cdaeb6115181d2'
  from: 26581762
  to: 26590000
  count: 0
  says: no Initialized event since deployment
  for:
  - justification
- id: admin-nonce
  nonce: '0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c'
  min: 1
  says: the proxy admin has sent transactions, so it can upgrade the proxy
  for:
  - justification
  - action
sources:
- who: parithosh:01a25a43-beea
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the code recovers a complaint and an answer signature with ECDSA and re-reads its runs contract, and the proxy admin is live with nonce 62 so one upgrade fixes it"
  claims: "ae8f78a1d7e9a99043dfc3f6fb4c6710b128d9123bed4d88f51d59aba975879e"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: refuted
  rating: LOW
  note: "not PQ-15: no caller gate on the complaint (0x4ca3b384) or answer (0x0d16f18d) path, and both signatures are recovered by ecrecover in the submitting call, so nothing relied on them before a migrated signer could void them"
related: []
---

## What happens

This contract records complaints by buyers and answers by sellers about runs of a work marketplace, each signed and recovered with ECDSA when it is processed. It has had no transaction since deployment. Whether a migrated signer could void a complaint or an answer is not established.

## Evidence

- The [decompiled code](code/0xcd5dff0f978cd3c9528110f9cee5981062f228c74ba861bcd61f4c755a8ec599.sol) recovers complaint and answer signatures with ECDSA and reverts with "bad complaint signature" or "bad answer signature".

## Reviewer notes

### Mechanism

Functions 4ca3b384 and 0d16f18d reach the one ecrecover. Errors name the buyer, the seat's wallet and the run; a BN254 ecMul ("FloorKeys") checks keys on the curve. It reads runs from 0x20de5c0c (an ERC1967Proxy by the same deployer, never called). Transparent proxy, admin 0x42166ee1 (live, about 60 transactions). Since deployment at block 26,581,762 it emitted only Upgraded and AdminChanged; no initialiser marker (Initializable errors) is in the code.

### Checks

- eth_getCode at block 26,590,000: 794 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xd2184b50c627b860feb21d1319be26b6bbe84c0b
- EIP-1967 admin slot at block 26,590,000: 0x42166ee1e6bf0e65fe47a0cff1c330d07c1b740c
- Sourcify/Blockscout for 0x048f625cd6823ca979ea4c889b7927b6b3341690: not verified
- Sourcify/Blockscout for 0xd2184b50c627b860feb21d1319be26b6bbe84c0b: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Holdings: none on Blockscout.
- Ruled out an ERC-1271 path: no isValidSignature selector in the implementation.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judgment written from decompiled code, disassembly and Blockscout reads for issue #562.
- 2026-12-09: rated and confirmed at block 26,590,000: the ECDSA recovery re-checks a signature another party relied on, so a migrated signer voids it; the proxy admin 0x42166ee1 is live (nonce 62), so one upgrade fixes it — LOW, funds-loss.
