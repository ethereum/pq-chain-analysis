---
id: contract-2f64524f-fixed-signer
format: 2
title: 'Swaps through this adapter stop once its quote key takes real code'
status: confirmed
severity: 'INFORMATIONAL'
justification: 'Works until the quote key''s account takes real code; only an upgrade replaces it, and traders cannot make it vouch.'
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2f64524f1bf3100e247e1fdd44849aeea6d4bd43"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2f64524f1bf3100e247e1fdd44849aeea6d4bd43#code
  proxy_of: "0x4096baa9498a6a726d2dcfe387cdfaf291b42076"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x7aefd7f7bace167db8a0a9971617c4598efa4390"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: 'Upgrade the adapter to code with a new quote key before the current key''s account takes real code.'
evidence_level: bytecode
checks:
- id: sample
  tx: '0x37c9139b5509b3d5ec3802265fd694bff6998f805fb9c75279a11e9af4a0c3dc'
  to: '0x937c0d72a5fdd43c456c5355f9d3ff10837a6b3e'
  ok: true
  says: a swap went through the adapter with a signed quote
  for:
  - evidence-1
  - notes
- id: passes
  call: '0x937c0d72a5fdd43c456c5355f9d3ff10837a6b3e'
  data: '0x2f11f255f35ab695a548d783f099bbbc56ec1ff21a8eab6ff09055f90ed276c86e3d48d1000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000000000000000000000f2eb80000000000000000000000000000000000000000000000000185077281ef498b00000000000000000000000086b2dd7e9f916307ec7543771a6153ab608f0dd0000000000000000000000000000000000000000000000000000000006b1024fb00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000009db10c305c671153662119d453c4d2c123725566000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ec3e804b850d2e64f59e92fb5d28b7a87461b57799631a9a116f44c96a09b6377ee32a4b0199b03acd9e74b88929d0dbcb354ac10aa7bc2df3344b2a06c7f9c81b00000000000000000000000000000000000000000000000000000000000000'
  at: 26542903
  from: '0x86b2dd7e9f916307ec7543771a6153ab608f0dd0'
  is: '0x0000000000000000000000000000000000000000000000000188f56be8187e01'
  says: one block before it was mined, that swap passes when its trader sends it
  for:
  - what
  - evidence-1
  - notes
- id: altered
  call: '0x937c0d72a5fdd43c456c5355f9d3ff10837a6b3e'
  data: '0x2f11f255f35ab695a548d783f099bbbc56ec1ff21a8eab6ff09055f90ed276c86e3d48d1000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000000000000000000000f2eb80000000000000000000000000000000000000000000000000185077281ef498b00000000000000000000000086b2dd7e9f916307ec7543771a6153ab608f0dd0000000000000000000000000000000000000000000000000000000006b1024fb00000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000240000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000009db10c305c671153662119d453c4d2c123725566000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ec3e804b150d2e64f59e92fb5d28b7a87461b57799631a9a116f44c96a09b6377ee32a4b0199b03acd9e74b88929d0dbcb354ac10aa7bc2df3344b2a06c7f9c81b00000000000000000000000000000000000000000000000000000000000000'
  at: 26542903
  from: '0x86b2dd7e9f916307ec7543771a6153ab608f0dd0'
  reverts: true
  says: with one digit of the quote signature changed it is refused
  for:
  - what
  - evidence-1
  - notes
  - justification
- id: key-in-code
  bytecode: '0x4096baa9498a6a726d2dcfe387cdfaf291b42076'
  has: 7f00000000000000000000000086b2dd7e9f916307ec7543771a6153ab608f0dd0
  says: the quote key is written into the code the adapter runs
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: key-code
  code: '0x86b2dd7e9f916307ec7543771a6153ab608f0dd0'
  is: empty
  says: the quote key's account has no code
  for:
  - evidence-2
  - notes
- id: admin-slot
  storage: '0x2f64524f1bf3100e247e1fdd44849aeea6d4bd43'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000007aefd7f7bace167db8a0a9971617c4598efa4390'
  says: a proxy admin contract can upgrade the adapter
  for:
  - evidence-3
  - justification
  - action
  - notes
- id: admin-owner
  call: '0x7aefd7f7bace167db8a0a9971617c4598efa4390'
  fn: owner()(address)
  is: '0x0cd14ca99b2c04da08db2b5b43a67a859370f7fe'
  says: that contract has one owner
  for:
  - evidence-3
  - notes
- id: router-get
  call: '0x937c0d72a5fdd43c456c5355f9d3ff10837a6b3e'
  fn: router()(address)
  is: '0x2f64524f1BF3100e247e1fdd44849AEea6D4bD43'
  says: the router settles through this adapter
  for:
  - notes
- id: executor
  call: '0x937c0d72a5fdd43c456c5355f9d3ff10837a6b3e'
  fn: isExecutor(address)(bool)
  args:
  - '0x86b2dd7e9f916307ec7543771a6153ab608f0dd0'
  is: true
  says: the sampled trader is an approved executor, which the router requires of its caller
  for:
  - notes
- id: no-1271
  bytecode: '0x4096baa9498a6a726d2dcfe387cdfaf291b42076'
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
  - action
sources:
- study: ecrecover-caller-census
  who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a178-5a3c-75c3-9849-a7a7991ee829, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The quote signer is a constant in the adapter code; the sampled router swap passes one block before and fails with one digit changed, and only the proxy admin's owner can upgrade."
  claims: "c3c997ae722057906b550ac892fc1a316f2abd9db5f53bc8c7d25bf603cf1496"
related: []
---

## What happens

This adapter fills a trader's swap only with a quote signed by one key, written into the code it runs. If that key's account takes real code, every swap through it fails. The swap is sent through the router, and the trader cannot make the key vouch. Only an upgrade can name another key.

## Evidence

- [A swap](https://etherscan.io/tx/0x37c9139b5509b3d5ec3802265fd694bff6998f805fb9c75279a11e9af4a0c3dc) passes at its block; the same swap with the quote's signature changed is refused.
- The [code it runs](https://etherscan.io/address/0x4096baa9498a6a726d2dcfe387cdfaf291b42076#code) contains the [quote key](https://etherscan.io/address/0x86b2dd7e9f916307ec7543771a6153ab608f0dd0). That account has no code today.
- Its [proxy admin](https://etherscan.io/address/0x7aefd7f7bace167db8a0a9971617c4598efa4390), owned by [one account](https://etherscan.io/address/0x0cd14ca99b2c04da08db2b5b43a67a859370f7fe), can upgrade it.

## Reviewer notes

### Mechanism

A trader calls a router (0x937c0d72), which takes the tokens, approves the adapter and calls it (0x50230bc8). The router requires an approved executor as its caller; the sampled trader is one. The adapter recovers the signer of the quote, requires it to equal the QUOTE_SIGNER constant in its code, takes the tokens and swaps them on a Uniswap V2 pair. No function of the adapter writes a key. The upgrade path is the proxy admin's owner, by a direct call.

### Checks

- eth_getCode at block 26,660,000: 1,876 bytes
- EIP-1967 implementation slot at block 26,660,000: 0x4096baa9498a6a726d2dcfe387cdfaf291b42076
- EIP-1967 admin slot at block 26,660,000: 0x7aefd7f7bace167db8a0a9971617c4598efa4390
- Sourcify for 0x2f64524f1bf3100e247e1fdd44849aeea6d4bd43: verified, name TransparentUpgradeableProxy
- Sourcify and Routescan for 0x4096baa9498a6a726d2dcfe387cdfaf291b42076: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- In the sampled swap the trader was the quote key's own account and an approved executor of the router; the address compared is a constant, whoever trades.
- The adapter keeps no funds between swaps.
- Ruled out: an ERC-1271 path, a setter for the key.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read from a real call, the bytecode and the state at the block for #4709 (census rows whose sampled call recovered its sender's own key), and filed: the key's holder also sent the sampled call, but the contract takes it from anyone.
