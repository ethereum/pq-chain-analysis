---
id: contract-bdb59521-rotate-signer-before-migrating
format: 2
title: NFT offer fills stop if the marketplace's oracle key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the oracle key's account takes real code; the owner can set another oracle.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xbdb59521abcaa1e43ae8195cf1f36c689f12db8f"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xbdb59521abcaa1e43ae8195cf1f36c689f12db8f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7245273488c0be09755b24ada3450e79420ddbdb"
value:
  usd: 5
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a fresh oracle with setOracle before the current oracle key's account takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: "0xbdb59521abcaa1e43ae8195cf1f36c689f12db8f"
  has: ff5f9560405194855216868401526040830152606082015282805260015afa
  says: the code lays out a digest, v, r and s and STATICCALLs precompile 1, ecrecover
  for: [what, evidence-1]
- id: fill-tx
  tx: "0x8d22935786e959bc03d883a00d7c777791a45668dbbcbe67401a7ee6d96e76b4"
  to: "0xbdb59521abcaa1e43ae8195cf1f36c689f12db8f"
  ok: true
  says: a real fill (0x47bd6a17) succeeded
  for: [what, evidence-1]
- id: oracle
  call: "0xbdb59521abcaa1e43ae8195cf1f36c689f12db8f"
  fn: oracle()(address)
  is: "0xebf1607c7dc658d55ad0747d09766be84618f581"
  says: the oracle is 0xebf1...f581
  for: [what, evidence-2]
- id: oracle-code
  code: "0xebf1607c7dc658d55ad0747d09766be84618f581"
  is: empty
  says: the oracle is a plain key
  for: [justification]
- id: set-oracle-other
  call: "0xbdb59521abcaa1e43ae8195cf1f36c689f12db8f"
  data: "0x7adbf973000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead"
  says: setOracle is refused to anyone but the owner (OwnableUnauthorizedAccount)
  for: [evidence-2]
- id: set-oracle-owner
  call: "0xbdb59521abcaa1e43ae8195cf1f36c689f12db8f"
  data: "0x7adbf973000000000000000000000000000000000000000000000000000000000000dead"
  from: "0x7245273488c0be09755b24ada3450e79420ddbdb"
  is: "0x"
  says: and accepted from the owner
  for: [justification, action, evidence-2]
- id: owner
  call: "0xbdb59521abcaa1e43ae8195cf1f36c689f12db8f"
  fn: owner()(address)
  is: "0x7245273488c0be09755b24ada3450e79420ddbdb"
  says: the owner is 0x7245...dbdb
  for: [evidence-2]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: fill-maker-code
  tx: "0x4c30e7ed29205b8e9e317f2fa462a8c0b2684acf6e1527d0c985744f3d3de978"
  to: "0xbdb59521abcaa1e43ae8195cf1f36c689f12db8f"
  ok: true
  says: a fill whose maker's account has code succeeded
  for: [notes]
- id: fill-maker-is-contract
  code: "0x6a77be87a05099a66ac2287836d70b921161effa"
  is: delegation
  says: that fill's maker holds code (an EIP-7702 delegation)
  for: [notes]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fills recover oracle and maker signatures with ecrecover (traced), the oracle is a plain key the owner alone can replace, and code-bearing makers are asked via ERC-1271."
  claims: "728a940026eca914efa3e8e6785d62571ba3ffe40624a0e496024e80ccfea7f0"
related: []
---

## What happens

This unverified NFT offer market fills an offer only with two signatures: the offer maker's and the marketplace
oracle's, which the code recovers with ECDSA. If the oracle key's account takes real code, every fill stops until the
owner sets another oracle with setOracle.

## Evidence

- [A real fill](https://etherscan.io/tx/0x8d22935786e959bc03d883a00d7c777791a45668dbbcbe67401a7ee6d96e76b4) recovered
  the oracle's signature with the ecrecover precompile, then the maker's.
- [The market](https://etherscan.io/address/0xbdb59521abcaa1e43ae8195cf1f36c689f12db8f#readContract) names its oracle, a plain key, and an owner who alone can
  replace it.

## Reviewer notes

### Mechanism

The code is unverified. In the real fill cited (0x47bd6a17, 31 such fills since block 26,438,000), the contract
STATICCALLs precompile 1 twice: the first call returns the oracle `0xebf1607c`, the second the offer's maker
`0x3d040a69`; a fill through 0xb63d2870 asked a maker with code through ERC-1271 instead. setOracle is the owner's
(OpenZeppelin Ownable2Step). Under EIP-8151 an oracle whose account has real code is not recovered, so fills stop.
The fill path asks a maker whose account has code through ERC-1271 (`isValidSignature`) instead of ecrecover, so a
maker that takes real code keeps its open offers fillable.

### Checks

- Header facts at block 26,590,000; row 564 of the post-snapshot rows (#465, task #604), family `0xa38940b3`.
- The oracle key has nonce 0; the owner is a plain key with nonce 146. The market holds about $5 in fees.
- Tracing the fills 0x4c30e7ed, 0x7ca2dfa8 and 0x87dda0ff (selector 0xb63d2870) shows `isValidSignature` calls to the
  makers 0x6a77be87 and 0x1f8b4383, both accounts with code (EIP-7702 delegations); the cited fill 0x8d229357 of a
  plain-key maker recovers both signatures with ecrecover, oracle first.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the deployed code (task #604).
- 2026-12-09: confirmed (task #673); the question settled: a maker whose account takes real code keeps its open offers
  — the fill path asks code-bearing makers through ERC-1271, seen in three traced fills.
