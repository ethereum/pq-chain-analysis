---
id: contract-2b4d8a56-rotate-signer-before-migrating
format: 2
title: NAVE claims stop if the attester key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the attester moves its account to real code; the owner can set a new attester first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x2b4d8a562f2fa6dfeb196b354efd2dde74871541"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2b4d8a562f2fa6dfeb196b354efd2dde74871541#code
  proxy_of: "0xc7470b187998f4e05e8182bc8388fc56c488afdf"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x3db3834ca4a05131cc49c6c1368251fb7437d4e3"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new attester with setAttester before the current attester's account takes real code.
evidence_level: trace
checks:
- id: impl-slot
  storage: '0x2b4d8a562f2fa6dfeb196b354efd2dde74871541'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c7470b187998f4e05e8182bc8388fc56c488afdf'
  says: the contract's EIP-1967 slot names the logic 0xc7470b18
  for:
  - what
- id: attester
  call: '0x2b4d8a562f2fa6dfeb196b354efd2dde74871541'
  fn: attester()(address)
  is: '0x344f7814aa88c37ad4aaffe9d62232e83006610c'
  says: the contract stores one attester, 0x344f...610c
  for:
  - what
  - evidence-1
- id: attester-code
  code: '0x344f7814aa88c37ad4aaffe9d62232e83006610c'
  is: empty
  says: the attester is a plain account today
  for:
  - justification
- id: claim-selector
  bytecode: '0xc7470b187998f4e05e8182bc8388fc56c488afdf'
  has: 636cf58383
  says: the logic has the signed claim entry 0x6cf58383
  for:
  - what
- id: claim-tx
  tx: '0x952f101765140f23b02f41fba0c6a2cb890eb739d3d3387c83678fc5ca7cfd51'
  to: '0x2b4d8a562f2fa6dfeb196b354efd2dde74871541'
  ok: true
  says: a claim through 0x6cf58383 succeeded; its trace recovers 0x344f...610c with ecrecover, then moves NAVE
  for:
  - what
  - evidence-1
- id: token
  call: '0x2b4d8a562f2fa6dfeb196b354efd2dde74871541'
  fn: token()(address)
  is: '0xa089cedbef719de2b444f69379678bf998cc4eb8'
  says: the claimed token is NAVE, 0xa089...4eb8
  for:
  - what
  - notes
- id: not-paused
  call: '0x2b4d8a562f2fa6dfeb196b354efd2dde74871541'
  fn: paused()(bool)
  is: false
  says: claims are open at the block
  for:
  - notes
- id: set-attester-owner
  call: '0x2b4d8a562f2fa6dfeb196b354efd2dde74871541'
  fn: setAttester(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x3db3834ca4a05131cc49c6c1368251fb7437d4e3'
  is: []
  says: the owner can call setAttester
  for:
  - justification
  - action
  - evidence-2
- id: set-attester-other
  call: '0x2b4d8a562f2fa6dfeb196b354efd2dde74871541'
  fn: setAttester(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x9fb28bba700cfb50f4f0fb11baedb4f01754137e'
  reverts_with: '0x118cdaa7'
  says: anyone else, the relayer included, is refused
  for:
  - action
  - evidence-2
- id: owner
  call: '0x2b4d8a562f2fa6dfeb196b354efd2dde74871541'
  fn: owner()(address)
  is: '0x3db3834ca4a05131cc49c6c1368251fb7437d4e3'
  says: the owner is 0x3db3...d4e3
  for:
  - evidence-2
- id: upgrade-fn
  selector: '0xc7470b187998f4e05e8182bc8388fc56c488afdf'
  fn: upgradeToAndCall(address,bytes)
  says: the logic has an upgrade entry, upgradeToAndCall
  for:
  - upgradeable
- id: upgrade-gate
  call: '0x2b4d8a562f2fa6dfeb196b354efd2dde74871541'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0xc7470b187998f4e05e8182bc8388fc56c488afdf'
  - 0x
  from: '0x000000000000000000000000000000000000bEEF'
  reverts_with: '0x118cdaa7'
  says: a stranger's upgrade call is refused
  for:
  - upgradeable
- id: upgrade-owner
  call: '0x2b4d8a562f2fa6dfeb196b354efd2dde74871541'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0xc7470b187998f4e05e8182bc8388fc56c488afdf'
  - 0x
  from: '0x3db3834ca4a05131cc49c6c1368251fb7437d4e3'
  is: []
  says: the owner's upgrade call completes
  for:
  - upgradeable
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Upgrade gate read and probed: owner-only upgradeToAndCall; claims, checks and sources match the card."
  claims: "a0f35ffe65c1f350fe717b90a16ab0277f99ad0e78d515d573917057308c799c"
related: []
---

## What happens

This contract pays out NAVE claims that a relayer submits with a signature from one stored attester key, recovered
with ECDSA. If the attester's account takes real code, claims stop until the owner sets another attester. An
EIP-7702 delegation keeps working.

## Evidence

- A [claim](https://etherscan.io/tx/0x952f101765140f23b02f41fba0c6a2cb890eb739d3d3387c83678fc5ca7cfd51) recovers the attester 0x344f...610c with ecrecover before NAVE moves.
- The [contract's code](https://etherscan.io/address/0x2b4d8a562f2fa6dfeb196b354efd2dde74871541#code) lets its owner 0x3db3...d4e3 replace the attester with setAttester; others are refused.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy for unverified logic 0xc7470b18. Selector 0x6cf58383 takes a claim and its
signature, recovers the signer with ecrecover and compares it with the stored attester, then moves NAVE to the
claimant. setAttester is owner-only (OwnableUnauthorizedAccount for anyone else). The logic is upgradeable:
upgradeToAndCall answers only the owner, so the owner can also swap the whole logic. Under EIP-8151 an attester whose
account has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 76 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xc7470b187998f4e05e8182bc8388fc56c488afdf
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0x3db3834ca4a05131cc49c6c1368251fb7437d4e3
- Sourcify/Blockscout for 0x2b4d8a562f2fa6dfeb196b354efd2dde74871541: not verified
- Sourcify/Blockscout for 0xc7470b187998f4e05e8182bc8388fc56c488afdf: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,590,000: not paused, deadline 1,806,623,999 (2027-04-01), remainingLiability about 17.9 million NAVE; attester has no code and nonce 0; relayer 0x9fb2...137e, guardian 0x607a...6470.
- Read from the callTracer trace of 0x952f1017 and the decompiled logic; the decompiled code is not added under code/.
- upgradeToAndCall probes at block 26,590,000: a stranger's call reverts OwnableUnauthorizedAccount(0x...beef); the owner's call, re-targeting the present logic, completes.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode and a trace (task #558, row 164).
- 2026-12-10: confirmed on a second reading; read the owner-gated upgrade path from the logic and probed it at block 26590000 (task #849).
