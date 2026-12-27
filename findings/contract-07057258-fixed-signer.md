---
id: contract-07057258-fixed-signer
format: 2
title: Users who paid in cannot claim once the fixed signing key has real code
status: confirmed
severity: HIGH
justification: A claim needs one fixed key's signature; with real code there it is refused; users can't vouch for it or replace it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: '0x070572580f13761121bbca49f32811e71fd1ccc8'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/66435c841724e722ca3489cb021da3ccff8c75d5cb404d9c2dfb680350441600.sol
  proxy_of: '0x0553dc50c7006f0c9fba0b5ac6f045b5b3718cf1'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0x05f520adffd0370a8ac6515a4bd0cadbbbfc18f2'
value:
  usd: 6
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Before the signing key's account takes real code, upgrade the contract to a new key and pay out open claims.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a1ca-9322-725e-96ea-38c8283c4753, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: selfCash mints only on the constant key's signature: the claim and prior USDT payment check out, one altered byte reverts, and only an upgrade changes the key; the claiming user cannot make it vouch."
  claims: "644e5c48fc0a4e90d3e7efaa0375be50bcca9a360351201a0f2f8789657a7c4b"
- who: "siriusthemaster:reader-5514, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 8 checks re-ran ok at block 26680000 (1 written-record checks skipped): claim needs one fixed signing key's ECDSA signature, users submit it and cannot vouch, only an upgrade names another key."
  claims: "d6550641e26e89bda3b8735d99a827444484879af7ed571fe88ae908acb68728"
related: []
unfixed: third-party
checks:
- id: claimed
  tx: '0xc26de57554791e0e498e7ea08fe21c39572199cd9bf1374b53b89a3d7c9d537d'
  to: '0x070572580f13761121bbca49f32811e71fd1ccc8'
  ok: true
  says: a user sent a claim with the key's signature and received the tokens
  for:
  - what
  - evidence-1
  - notes
- id: claim-real
  call: '0x070572580f13761121bbca49f32811e71fd1ccc8'
  data: '0x99d1d8050000000000000000000000000000000000000000000000000000002c3ce1ec00000000000000000000000000000000000000000000000000000000006b10faf7000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000415f42abce09b61abef8dc08d0c1275eef2783be2fde0aedc325775a606d515b787cbb4325f490d295830bf3ac623a44225854228006c98721e14bc0d7286fae521c00000000000000000000000000000000000000000000000000000000000000'
  at: 26547450
  is: 0x
  from: '0xd4179fde23aac42caa32fb27ba2e377c991a844d'
  says: the same call passes one block earlier
  for:
  - what
  - evidence-1
  - notes
- id: claim-changed
  call: '0x070572580f13761121bbca49f32811e71fd1ccc8'
  data: '0x99d1d8050000000000000000000000000000000000000000000000000000002c3ce1ec00000000000000000000000000000000000000000000000000000000006b10faf7000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000415f42abce09b610bef8dc08d0c1275eef2783be2fde0aedc325775a606d515b787cbb4325f490d295830bf3ac623a44225854228006c98721e14bc0d7286fae521c00000000000000000000000000000000000000000000000000000000000000'
  at: 26547450
  reverts: true
  from: '0xd4179fde23aac42caa32fb27ba2e377c991a844d'
  says: with one digit of the signature changed it is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: claim-other
  call: '0x070572580f13761121bbca49f32811e71fd1ccc8'
  data: '0x99d1d8050000000000000000000000000000000000000000000000000000002c3ce1ec00000000000000000000000000000000000000000000000000000000006b10faf7000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000415f42abce09b61abef8dc08d0c1275eef2783be2fde0aedc325775a606d515b787cbb4325f490d295830bf3ac623a44225854228006c98721e14bc0d7286fae521c00000000000000000000000000000000000000000000000000000000000000'
  at: 26547450
  reverts: true
  from: '0x1111111111111111111111111111111111111122'
  says: another account cannot use it
  for:
  - notes
- id: paid-in
  tx: '0x1a857a759ea2aa856d2e5c06926a2b1d5bcfd83ee365f3631525f9ade2527467'
  to: '0x070572580f13761121bbca49f32811e71fd1ccc8'
  ok: true
  says: the same user paid USDT in before
  for:
  - what
  - evidence-2
  - notes
- id: signer
  bytecode: '0x0553dc50c7006f0c9fba0b5ac6f045b5b3718cf1'
  has: 730aa3f528c107f052b1cd1a60991074ed18cc3ce2
  says: the signing key is written into the code
  for:
  - what
  - evidence-3
  - justification
  - action
  - notes
- id: impl
  storage: '0x070572580f13761121bbca49f32811e71fd1ccc8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000553dc50c7006f0c9fba0b5ac6f045b5b3718cf1'
  says: the proxy runs the implementation that was read
  for:
  - notes
- id: no-1271
  bytecode: '0x0553dc50c7006f0c9fba0b5ac6f045b5b3718cf1'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
---

## What happens

Users pay stablecoins into this contract and claim its token with a message signed by one key, written into its code. If that key's account takes real code, every claim is refused. The user sends the claim and cannot make the key vouch. Only an upgrade of the contract names another key.

## Evidence

- [A user](https://etherscan.io/tx/0xc26de57554791e0e498e7ea08fe21c39572199cd9bf1374b53b89a3d7c9d537d) claimed tokens with the key's signature; with one digit of it changed, the same call is refused.
- [The same user](https://etherscan.io/tx/0x1a857a759ea2aa856d2e5c06926a2b1d5bcfd83ee365f3631525f9ade2527467) had paid USDT into the contract before.
- The [decompiled code](code/66435c841724e722ca3489cb021da3ccff8c75d5cb404d9c2dfb680350441600.sol) compares the signer with one [constant address](https://etherscan.io/address/0x0aa3f528c107f052b1cd1a60991074ed18cc3ce2).

## Reviewer notes

### Mechanism

stake (0xadc9772e) takes a stablecoin from its sender. selfCash (0x99d1d805: amount, deadline, signature) recovers a signature over the sender, the amount and the deadline, compares the signer with the constant 0x0aa3f528c107f052b1cd1a60991074ed18cc3ce2, marks the signature as used and mints the token to the sender. The signer's account can also pay a user itself with bCash (0x5f2f537b), which refuses others; that depends on the operator, not on the user. The proxy's admin can upgrade the implementation, and the constant with it.

### Checks

- eth_getCode at block 26,680,000: 1,741 bytes
- EIP-1967 implementation slot at block 26,680,000: 0x0553dc50c7006f0c9fba0b5ac6f045b5b3718cf1
- EIP-1967 admin slot at block 26,680,000: 0x05f520adffd0370a8ac6515a4bd0cadbbbfc18f2
- Sourcify and Routescan for 0x070572580f13761121bbca49f32811e71fd1ccc8: not verified
- Sourcify and Routescan for 0x0553dc50c7006f0c9fba0b5ac6f045b5b3718cf1: not verified
- value at block 26,680,000: 0.00 ETH + 3 priced tokens = $6
- Three accounts have claimed with selfCash and five have paid in; the operator's account sent every bCash.
- Set aside in #4674 as a call only the operator sends, and because its token looks like an imitation of another project's. The first does not hold: users send selfCash. The second does not change what the check does.
- Ruled out: an ERC-1271 path; a function that replaces the key.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: read for #4768, a second reading of the rows #4674 set aside: every signed function, its caller gate, and calls at the block. Filed: users send the key's signature and lose without it.
- 2026-12-26: INFORMATIONAL to HIGH (R4; the owner, 2026-12-26, #5325): users lose if a signer migrates first, and the contract's own team can upgrade it.
