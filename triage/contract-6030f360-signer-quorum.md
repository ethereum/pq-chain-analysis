---
id: contract-6030f360-signer-quorum
format: 2
title: "Subnet bridge mints wrapped TAO on two relayers' ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Two forged relayer keys mint wrapped TAO, up to its caps; the owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x6030f3608fed39feb1f49701e0a5e22b14a5de6c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x6030f3608fed39feb1f49701e0a5e22b14a5de6c#code
  proxy_of: "0x55de401bfd279b84b23d73fc26c9a55836faa6de"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x201b88408a94bfbe3aeb5504c148f9bd64771a3e"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum relayer signatures."
evidence_level: onchain
checks:
- id: "real"
  call: "0x6030f3608fed39feb1f49701e0a5e22b14a5de6c"
  data: "0x605158b4f6fca8e8ec2fd03ffad30ff11aa45744f90d12741405fbedd77bf501f750b3dd000000000000000000000000fb1da9cb55d3d43787f7204b5da363faae723a9b0000000000000000000000000000000000000000000000000000000000b71b00000000000000000000000000000000000000000000000000000000006ac2f5aa00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000410239dfea980a7914b875af279e6ce2e318b1b579caecc39e975bc06604cf2d5e1c25bee1648ae2f0ee5acd518073606cf355804b1df73924855bd5a1d57750421c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004195225fcc88a0fe7db649dc0107c786d5de1c3d0660d00ed4178974b7e4439e5b2144a93cff44b63933dff336d7a40707275d7594475c1ff652787fa3cceeee961c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fa3a4349f9686393bad94309cc526ebd0af0db37ecb98568b80ae1c7f10c60916e56ab8feb33410c1d5cdb68e6819c69dc45142c9112a728f33e45c846bd1bb81c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7f562675b3470f7ce260532b4e2a80ebce7bdbe3"
  is: "0x"
  at: 26122420
  says: "a real mint, run again just before its block, succeeds"
  for:
  - what
  - evidence-1
- id: "altered"
  call: "0x6030f3608fed39feb1f49701e0a5e22b14a5de6c"
  data: "0x605158b4f6fca8e8ec2fd03ffad30ff11aa45744f90d12741405fbedd77bf501f750b3dd000000000000000000000000fb1da9cb55d3d43787f7204b5da363faae723a9b0000000000000000000000000000000000000000000000000000000000b71b00000000000000000000000000000000000000000000000000000000006ac2f5aa00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000410239dfea981a7914b875af279e6ce2e318b1b579caecc39e975bc06604cf2d5e1c25bee1648ae2f0ee5acd518073606cf355804b1df73924855bd5a1d57750421c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004195225fcc88a0fe7db649dc0107c786d5de1c3d0660d00ed4178974b7e4439e5b2144a93cff44b63933dff336d7a40707275d7594475c1ff652787fa3cceeee961c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041fa3a4349f9686393bad94309cc526ebd0af0db37ecb98568b80ae1c7f10c60916e56ab8feb33410c1d5cdb68e6819c69dc45142c9112a728f33e45c846bd1bb81c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x7f562675b3470f7ce260532b4e2a80ebce7bdbe3"
  reverts: true
  at: 26122420
  says: "with one digit of a signature changed, the same call reverts"
  for:
  - what
  - evidence-1
- id: "real-tx"
  tx: "0x47d8397250ccbcbeaee6d0f098844a0b5a85234f92f54857e985d0f27675b497"
  to: "0x6030f3608fed39feb1f49701e0a5e22b14a5de6c"
  ok: true
  says: "the call succeeded on chain"
  for:
  - what
  - evidence-1
- id: "need"
  call: "0x6030f3608fed39feb1f49701e0a5e22b14a5de6c"
  fn: "threshold()(uint256)"
  is: 2
  says: "two signatures are needed"
  for:
  - what
  - evidence-2
- id: "relayers"
  call: "0x6030f3608fed39feb1f49701e0a5e22b14a5de6c"
  fn: "getRoleMemberCount(bytes32)(uint256)"
  args: ["0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4"]
  is: 3
  says: "three accounts hold the relayer role"
  for:
  - what
  - evidence-2
- id: "token"
  call: "0x6f368cd7c0054c92a7d7530b236d9c006e718625"
  fn: "symbol()(string)"
  is: "WTAO"
  says: "the token it mints"
  for:
  - what
  - notes
- id: "owner"
  call: "0x6030f3608fed39feb1f49701e0a5e22b14a5de6c"
  fn: "owner()(address)"
  is: "0x201b88408a94bfbe3aeb5504c148f9bd64771a3e"
  says: "the owner, a contract"
  for:
  - justification
  - action
  - notes
- id: "upgrade"
  selector: "0x55de401bfd279b84b23d73fc26c9a55836faa6de"
  fn: "proposeUpgrade(address)"
  says: "an upgrade is proposed first and applied later"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This bridge mints a wrapped TAO token on Ethereum when two of its three relayers have signed a deposit on the other chain with ECDSA. A quantum attacker who derives two keys can mint wrapped TAO with nothing behind it, up to the bridge's caps.

## Evidence

- [A real mint](https://etherscan.io/tx/0x47d8397250ccbcbeaee6d0f098844a0b5a85234f92f54857e985d0f27675b497) on relayers' signatures succeeds; with one digit of one changed it reverts.
- The bridge has [three relayers](https://etherscan.io/address/0x6030f3608fed39feb1f49701e0a5e22b14a5de6c) and needs two signatures.

## Reviewer notes

### Mechanism

Unverified code behind a proxy, named SubnetBridge in its strings; read from a decompilation and calls. 0x605158b4 takes a deposit id, receiver, amounts and signatures, recovers each relayer over an EIP-712 hash, needs threshold() of them and mints at once or, above a limit, after a delay. The owner proposes an upgrade and applies it after a delay. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the owner.

### Checks

- eth_getCode at block 26,700,000: 130 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x55de401bfd279b84b23d73fc26c9a55836faa6de
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x201b88408a94bfbe3aeb5504c148f9bd64771a3e
- Etherscan for 0x6030f3608fed39feb1f49701e0a5e22b14a5de6c: verified, name ERC1967Proxy
- Sourcify and Etherscan for 0x55de401bfd279b84b23d73fc26c9a55836faa6de: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the keys.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

### Questions

- Is the implementation 0x55de401bfd279b84b23d73fc26c9a55836faa6de upgradeable? The tool did not follow its upgrade path (its source is not verified); upgradeable says yes until a person reads it.
