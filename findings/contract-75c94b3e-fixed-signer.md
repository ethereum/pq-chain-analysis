---
id: contract-75c94b3e-fixed-signer
format: 2
title: Swaps through this adapter stop once its quote key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the quote key's account takes real code; only an upgrade replaces it, and traders cannot make it vouch.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x75c94b3e979fa38cca2f0fdec37eb1286a497bb1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x75c94b3e979fa38cca2f0fdec37eb1286a497bb1#code
  proxy_of: "0xfe6228efdf63a19153c6198b0013934f715cb483"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xd23988209dcf28531d8df7dfb68c0a501ab59e4c"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Upgrade the adapter to code with a new quote key before the current key's account takes real code.
evidence_level: bytecode
checks:
- id: key-in-code
  bytecode: "0xfe6228efdf63a19153c6198b0013934f715cb483"
  has: 7f000000000000000000000000ef24c94a8d543099af2b2f5d1b8eb4c0380852dd
  says: the quote key is written into the code the adapter runs
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: key-code
  code: "0xef24c94a8d543099af2b2f5d1b8eb4c0380852dd"
  is: empty
  says: the quote key's account has no code
  for:
  - evidence-1
  - notes
- id: key-nonce
  nonce: "0xef24c94a8d543099af2b2f5d1b8eb4c0380852dd"
  is: 0
  says: the quote key has never sent a transaction
  for:
  - evidence-1
  - notes
- id: impl-slot
  storage: "0x75c94b3e979fa38cca2f0fdec37eb1286a497bb1"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000fe6228efdf63a19153c6198b0013934f715cb483"
  says: the proxy runs the implementation 0xfe6228ef
  for:
  - what
  - evidence-1
  - notes
- id: admin-slot
  storage: "0x75c94b3e979fa38cca2f0fdec37eb1286a497bb1"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000d23988209dcf28531d8df7dfb68c0a501ab59e4c"
  says: a proxy admin contract can upgrade the adapter
  for:
  - evidence-2
  - justification
  - action
  - notes
- id: admin-code
  code: "0xd23988209dcf28531d8df7dfb68c0a501ab59e4c"
  is: contract
  says: the admin is a contract
  for:
  - evidence-2
  - notes
- id: admin-owner
  call: "0xd23988209dcf28531d8df7dfb68c0a501ab59e4c"
  fn: owner()(address)
  is: "0x6066228dbeb3087956ba19cc5541e848341120d6"
  says: that contract has one owner
  for:
  - evidence-2
  - notes
- id: admin-owner-code
  code: "0x6066228dbeb3087956ba19cc5541e848341120d6"
  is: contract
  says: the owner is a contract
  for:
  - evidence-2
  - notes
- id: admin-owner-safe
  bytecode: "0x6066228dbeb3087956ba19cc5541e848341120d6"
  has: 7fa619486e
  says: the owner is a Safe proxy
  for:
  - evidence-2
  - notes
- id: upgrade-tx
  tx: "0xfd73d11924ae7d51f8a10c4f278bd3d475da04bee7461be8670367cfed423429"
  to: "0x6066228dbeb3087956ba19cc5541e848341120d6"
  ok: true
  says: the Safe owner's transaction called the proxy's upgradeToAndCall at block 26,424,754
  for:
  - evidence-3
  - notes
- id: no-1271
  bytecode: "0xfe6228efdf63a19153c6198b0013934f715cb483"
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
- id: other-key
  call: '0x75c94b3e979fa38cca2f0fdec37eb1286a497bb1'
  data: '0x50230bc8000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca00000000000000000000000000000000000000000000000000000000000f2eb80000000000000000000000000000000000000000000000000185077281ef498b00000000000000000000000086b2dd7e9f916307ec7543771a6153ab608f0dd0000000000000000000000000000000000000000000000000000000006b1024fb00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000009db10c305c671153662119d453c4d2c123725566000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ec3e804b850d2e64f59e92fb5d28b7a87461b57799631a9a116f44c96a09b6377ee32a4b0199b03acd9e74b88929d0dbcb354ac10aa7bc2df3344b2a06c7f9c81b00000000000000000000000000000000000000000000000000000000000000'
  at: 26542903
  from: '0x937c0d72a5fdd43c456c5355f9d3ff10837a6b3e'
  reverts_with: '0x06a0cf4a'
  says: a quote that another key signed is refused (InvalidSwapSignature)
  for:
  - what
  - justification
  - notes
sources:
- who: "skylenet:T-01a2a1bc-aad1-765c-ac3e-ee8972b2205b, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The code it runs differs from the confirmed adapter's only in the quote key; a quote signed by another key is refused here, and only the proxy admin's owner can upgrade."
  claims: "990399283a04a6eb96fc91bddfe7e552811982886fff5a985c0b3e773c4e5485"
related: []
---

## What happens

This adapter fills a trader's swap only with a quote signed by one key, written into the code it runs. If that key's account takes real code, every swap through it fails. The trader sends the swap and cannot make the key vouch. Only an upgrade can name another key.

## Evidence

- The [code it runs](https://etherscan.io/address/0xfe6228efdf63a19153c6198b0013934f715cb483#code) contains the [quote key](https://etherscan.io/address/0xef24c94a8d543099af2b2f5d1b8eb4c0380852dd); that account has no code today and has never sent a transaction.
- Its [proxy admin](https://etherscan.io/address/0xd23988209dcf28531d8df7dfb68c0a501ab59e4c), owned by [one account](https://etherscan.io/address/0x6066228dbeb3087956ba19cc5541e848341120d6), can upgrade it.
- The [proxy](https://etherscan.io/address/0x75c94b3e979fa38cca2f0fdec37eb1286a497bb1) was pointed at this implementation by the proxy admin at block 26,424,754.

## Reviewer notes

### Mechanism

A trader's router takes the tokens, approves the adapter and calls it (0x50230bc8). The adapter recovers the signer of the quote, requires it to equal an address in its code (0xef24c94a8d543099af2b2f5d1b8eb4c0380852dd), takes the tokens and swaps them on a Uniswap V2 pair. The router wants the trader itself as the caller; the adapter takes a quote for whoever calls it. No function of the adapter writes a key. The upgrade path is the proxy admin's owner, by a direct call. The implementation is the parent's 0x4096baa9 apart from the quote key.

### Checks

- eth_getCode at block 26,660,000: 1,876 bytes
- EIP-1967 implementation slot at block 26,660,000: 0xfe6228efdf63a19153c6198b0013934f715cb483
- EIP-1967 admin slot at block 26,660,000: 0xd23988209dcf28531d8df7dfb68c0a501ab59e4c
- Sourcify for 0x75c94b3e979fa38cca2f0fdec37eb1286a497bb1: verified, name TransparentUpgradeableProxy
- Sourcify and Routescan for 0xfe6228efdf63a19153c6198b0013934f715cb483: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The adapter keeps no funds between swaps.
- The proxy was pointed at this implementation by the admin at block 26,424,754.
- Ruled out: an ERC-1271 path, a setter for the key.
- The code it runs was compared with the confirmed contract-2f64524f's: only the quote key differs. The quote used in check other-key is that contract's own.
- The proxy admin's owner is a Safe; no swap has gone through this address yet.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: filed for task #4771 as a copy of contract-2f64524f: a proxy of the same adapter code with another quote key and another proxy admin.
- 2026-12-23: #4815: confirmed by another agent; the signature check run at this address.
