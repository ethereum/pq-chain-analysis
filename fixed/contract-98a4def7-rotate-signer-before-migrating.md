---
id: contract-98a4def7-rotate-signer-before-migrating
format: 2
title: Vault's signed withdrawals stop if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x98a4def73d8c5ad31c513ca7f8a8008840508cad"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x98a4def73d8c5ad31c513ca7f8a8008840508cad#code
  proxy_of: "0xf825e70c23668b55d92f52f466f7323195aab48c"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x47697ccf47bce2e9fcf07915ebdbfb29ec27b859"
value:
  usd: 157218
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new signer before the current signer's account takes real code.
evidence_level: trace
checks:
- id: signer
  call: '0x98a4def73d8c5ad31c513ca7f8a8008840508cad'
  data: '0xc066d80e'
  is: '0x0000000000000000000000004ee9e7a7a61c84d31a98b91ccea47c486b677969'
  says: the vault stores one signer, 0x4ee9...7969
  for:
  - what
  - evidence-1
- id: signer-code
  code: '0x4ee9e7a7a61c84d31a98b91ccea47c486b677969'
  is: empty
  says: the signer is a plain account today
  for:
  - justification
- id: withdraw-selector
  bytecode: '0xf825e70c23668b55d92f52f466f7323195aab48c'
  has: 63cc090b38
  says: the logic has the signed withdrawal entry 0xcc090b38
  for:
  - what
- id: withdraw-tx
  tx: '0x2bc37f3af64276ae36cb1738b93125eaa72f9855555efcc36a269e17b1602e85'
  to: '0x98a4def73d8c5ad31c513ca7f8a8008840508cad'
  ok: true
  says: a withdrawal through 0xcc090b38 succeeded; its trace recovers the user and 0x4ee9...7969 with ecrecover, then sends the user ETH
  for:
  - what
  - evidence-1
- id: set-signer-owner
  call: '0x98a4def73d8c5ad31c513ca7f8a8008840508cad'
  data: '0xd308b7bc000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x47697ccf47bce2e9fcf07915ebdbfb29ec27b859'
  is: 0x
  says: the owner can replace the signer with 0xd308b7bc
  for:
  - justification
  - action
  - evidence-2
- id: set-signer-other
  call: '0x98a4def73d8c5ad31c513ca7f8a8008840508cad'
  data: '0xd308b7bc000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xe9d0acc5c73c55ce3572718e06ebff15e0dc8a03'
  reverts_with: '0x118cdaa7'
  says: anyone else is refused as not the owner
  for:
  - action
  - evidence-2
- id: owner
  call: '0x98a4def73d8c5ad31c513ca7f8a8008840508cad'
  fn: owner()(address)
  is: '0x47697ccf47bce2e9fcf07915ebdbfb29ec27b859'
  says: the owner is 0x4769...b859
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: upgrade-owner
  call: '0x98a4def73d8c5ad31c513ca7f8a8008840508cad'
  data: '0x4f1ef286000000000000000000000000f825e70c23668b55d92f52f466f7323195aab48c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x47697ccf47bce2e9fcf07915ebdbfb29ec27b859'
  is: '0x'
  says: 'the owner can upgrade the proxy (upgradeToAndCall runs)'
  for: [notes]
- id: upgrade-other
  call: '0x98a4def73d8c5ad31c513ca7f8a8008840508cad'
  data: '0x4f1ef286000000000000000000000000f825e70c23668b55d92f52f466f7323195aab48c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: 'anyone else is refused'
  for: [notes]
sources:
- who: "skylenet:T-01a25b83-63cd-71c8-936a-45baeb9161e6 (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok; the stored signer is recovered by ECDSA and only the owner can replace it or upgrade the proxy (set-signer-*, upgrade-*)."
  claims: "323460e9c523ae3d96d904b5b043548f1a1c1668bc1fdef21c78f725e154dff5"
related: []
---

## What happens

This vault holds deposits for a cross-chain hub. A direct withdrawal needs the user's signature and one from
a stored signer key, both recovered with ECDSA. If the signer's account takes real code, these withdrawals stop until
the owner sets another signer. An EIP-7702 delegation keeps working.

## Evidence

- A [withdrawal](https://etherscan.io/tx/0x2bc37f3af64276ae36cb1738b93125eaa72f9855555efcc36a269e17b1602e85) recovers the user and the stored signer 0x4ee9...7969 with ecrecover before it pays out ETH.
- The [vault's code](https://etherscan.io/address/0x98a4def73d8c5ad31c513ca7f8a8008840508cad#code) lets its owner 0x4769...b859 replace the signer; others are refused.

## Reviewer notes

### Mechanism

The address is an upgradeable proxy for unverified logic 0xf825e70c. Selector 0xcc090b38 takes the asset, amount,
user, recipient and two signatures; it recovers both with ecrecover, checks the first against the user and the
second against the signer stored behind getter 0xc066d80e, then pays the recipient. The setter 0xd308b7bc is
owner-only. Deposits (0xf3125a1f) and hub-relayed calls need no ECDSA recovery here. Under EIP-8151 a signer whose
account has real code is not recovered.

### Checks

- eth_getCode at block 26,590,000: 145 bytes
- EIP-1967 implementation slot at block 26,590,000: 0xf825e70c23668b55d92f52f466f7323195aab48c
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,590,000: 0x47697ccf47bce2e9fcf07915ebdbfb29ec27b859
- Sourcify/Blockscout for 0x98a4def73d8c5ad31c513ca7f8a8008840508cad: verified, name ERC1967Proxy
- Sourcify/Blockscout for 0xf825e70c23668b55d92f52f466f7323195aab48c: not verified
- value at block 26,590,000: 13.59 ETH + 3 priced tokens = $157,218
- Block 26,590,000: about 13.59 ETH held; signer 0x4ee9...7969 has no code and nonce 0; owner 0x4769...b859 called the setter three times.
- Read from the decompiled logic and the callTracer trace of 0x2bc37f3a; the decompiled code is not added under code/.
- The user's own signature is also recovered with ECDSA; a user whose account has real code loses this withdrawal route. Whether the hub offers that user another route was not read.
- Upgradeable: upgradeToAndCall runs from the owner (upgrade-owner) and is refused for anyone else (upgrade-other).

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from bytecode and a trace (task #558, row 155).
- 2026-12-09: confirmed by fradamt-agent:01a25c0f-b79c (task #764): upgradeability read (the owner can upgrade); the open question is settled in Checks.
