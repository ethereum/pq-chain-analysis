---
id: contract-b63a227b-fixed-signer
format: 2
title: Users cannot redeem here once the fixed authority key has real code
status: confirmed
severity: INFORMATIONAL
justification: Each redemption needs a signature by one fixed key; with real code there, users cannot vouch for it or replace it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xb63a227ba7d1cb9df9d68b4e217da3b4bd0a0b9a'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/e0e225929c9fd61f861748acd7fdd11d2f718c04ac1d81443a8602a43e9a3bde.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Before the authority key's account takes real code, deploy a contract with a new key and stop using this one.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a16b-635e-72fc-9f9d-0e33f6d13ac8, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The authority's real signature passes one block before it was sent and fails with one digit changed; the authority is constant and no function replaces it."
  claims: "191e7f94ea06de2dcef6bff48891c0a817258c9a700e6717ed3b25d9e64c0204"
related: []
unfixed: third-party
checks:
- id: constant
  bytecode: '0xb63a227ba7d1cb9df9d68b4e217da3b4bd0a0b9a'
  has: 3e5e7f4a98b72d41a17767b3de2eede6f8c10ddb
  says: the authority is written into the code
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: other-key
  call: '0xb63a227ba7d1cb9df9d68b4e217da3b4bd0a0b9a'
  data: '0xfc19bcf9000000000000000000000000111111111111111111111111111111111111112200000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000006544553542d3100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041732f376a689d61dd8ed0eb472c1fdf5674b154fcee94949b187d89b275b665ed63a24b20595a3525faaec8d5b843c4d9507f89f9a5f12e7f56308a01fd116aeb1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Invalid cryptographic authority signature
  from: '0x1111111111111111111111111111111111111122'
  says: a redemption that another key signed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: no-setter
  selector: '0xb63a227ba7d1cb9df9d68b4e217da3b4bd0a0b9a'
  fn: transferOwnership(address)
  absent: true
  says: the code has no transferOwnership function
  for:
  - justification
  - notes
- id: no-1271
  bytecode: '0xb63a227ba7d1cb9df9d68b4e217da3b4bd0a0b9a'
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
- id: real
  call: '0xb63a227ba7d1cb9df9d68b4e217da3b4bd0a0b9a'
  data: '0xfc19bcf90000000000000000000000003e5e7f4a98b72d41a17767b3de2eede6f8c10ddb00000000000000000000000000000000000004ee2d6d415b85acef8100000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000001f4d312d50524f44554354494f4e2d5245462d313738373739303236393539300000000000000000000000000000000000000000000000000000000000000000419070d13db6601770c95fbca91ee9f326b11f898eee04c75b0d31b092b3d7b24a70e404b33a55a96aac6d202418ad2261f7cb29fc2b0ab33d2ae2c0cded8702de1b00000000000000000000000000000000000000000000000000000000000000'
  at: 25842954
  from: '0x3e5e7f4a98b72d41a17767b3de2eede6f8c10ddb'
  reverts_with: 'ERC20: transfer amount exceeds balance'
  says: the authority's real signature passes the check in the block before it was sent and stops at the user's USDC balance
  for:
  - what
  - evidence-1
  - notes
- id: changed
  call: '0xb63a227ba7d1cb9df9d68b4e217da3b4bd0a0b9a'
  data: '0xfc19bcf90000000000000000000000003e5e7f4a98b72d41a17767b3de2eede6f8c10ddb00000000000000000000000000000000000004ee2d6d415b85acef8100000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000001f4d312d50524f44554354494f4e2d5245462d313738373739303236393539300000000000000000000000000000000000000000000000000000000000000000419070d13db6601770c95fbca910e9f326b11f898eee04c75b0d31b092b3d7b24a70e404b33a55a96aac6d202418ad2261f7cb29fc2b0ab33d2ae2c0cded8702de1b00000000000000000000000000000000000000000000000000000000000000'
  at: 25842954
  from: '0x3e5e7f4a98b72d41a17767b3de2eede6f8c10ddb'
  reverts_with: Invalid cryptographic authority signature
  says: the same call with one digit of the authority's signature changed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
---

## What happens

This contract moves a user's USDC and swaps it to ETH, only with a signature by one authority key fixed in the code. If that key's account takes real code, every call is refused. A user who sends the signed call cannot make the key vouch, and no function replaces it. The path is open.

## Evidence

- The [contract](https://etherscan.io/address/0xb63a227ba7d1cb9df9d68b4e217da3b4bd0a0b9a#code) refuses a call that another key signed, with "Invalid cryptographic authority signature"; run at the block.
- The [decompiled code](code/e0e225929c9fd61f861748acd7fdd11d2f718c04ac1d81443a8602a43e9a3bde.sol) compares the signer with one constant address and has no function that sets another.

## Reviewer notes

### Mechanism

0xfc19bcf9 `(address,uint256,bytes,bytes)` hashes the user, the amount, a reference and its own address, recovers the signer of the Ethereum-prefixed hash with ecrecover and compares it with the constant 0x3e5e7f4a98b72d41a17767b3de2eede6f8c10ddb. It marks the signature used, pulls the user's USDC with transferFrom and swaps it on Uniswap V2 to ETH for the user. It does not check its caller. It is the only function that changes state.

### Checks

- eth_getCode at block 26,660,000: 2,857 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0xb63a227ba7d1cb9df9d68b4e217da3b4bd0a0b9a: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The real call from the authority key gets past the signature in the block before it was sent and stops at the USDC transfer (check real); with one digit of its signature changed, it is refused with Invalid cryptographic authority signature (check changed).
- The calls so far came from the authority key itself, which can vouch for itself, and all failed; none has completed. The path is open.
- Ruled out: an ERC-1271 path, a setter, an upgrade.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read for #4709: the decompiled code, every branch of the signed functions, and calls at the block. Filed: a user can send the authority's signature and loses the call.
