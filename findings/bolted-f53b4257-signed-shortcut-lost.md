---
id: bolted-f53b4257-signed-shortcut-lost
format: 2
title: BOLTED token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed approval is lost: a holder can still call approve directly, so nothing breaks or
  locks.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf53b42578ac7241b822b5de93f933e293f3c1004'
  name: BOLTED
  code: bytecode
  code_url: https://etherscan.io/address/0xf53b42578ac7241b822b5de93f933e293f3c1004#code
  copies: 2
  family: d1905f145d0a9d9a045a92ed00e04ae7
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Use approve instead of permit for a holder account before it moves to real code; an EIP-7702 delegation
  keeps permit.
evidence_level: bytecode
checks:
- id: name
  call: '0xf53b42578ac7241b822b5de93f933e293f3c1004'
  fn: name()(string)
  is: BOLTED
  says: the token names itself BOLTED on chain
  for:
  - name
- id: sel-permit
  selector: '0xf53b42578ac7241b822b5de93f933e293f3c1004'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - what
- id: permit-ok
  call: '0xf53b42578ac7241b822b5de93f933e293f3c1004'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b434eac03b3aa5fadad09896eca55d0bf3c64f6ac9adb7adb2a9e1e0bb078c59179b26075f56dba7e76f85a89a79682928f6f5c7807e36118cf08e5fd98819ee8'
  is: 0x
  says: a permit signed with ECDSA by its owner's key (a fresh key, nonce 0) is accepted at the block
  for:
  - justification
  - what
- id: permit-wrong-owner
  call: '0xf53b42578ac7241b822b5de93f933e293f3c1004'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b434eac03b3aa5fadad09896eca55d0bf3c64f6ac9adb7adb2a9e1e0bb078c59179b26075f56dba7e76f85a89a79682928f6f5c7807e36118cf08e5fd98819ee8'
  reverts_with: '0x3909d0ee'
  says: 'the same signature for another owner is refused: the recovered address must be the owner'
  for:
  - what
- id: permit-expired
  call: '0xf53b42578ac7241b822b5de93f933e293f3c1004'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b434eac03b3aa5fadad09896eca55d0bf3c64f6ac9adb7adb2a9e1e0bb078c59179b26075f56dba7e76f85a89a79682928f6f5c7807e36118cf08e5fd98819ee8'
  reverts_with: '0x3909d0ee'
  says: a permit past its deadline is refused
  for:
  - what
- id: approve-direct
  call: '0xf53b42578ac7241b822b5de93f933e293f3c1004'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a holder sets an allowance by calling approve directly, with no signature
  for:
  - action
  - justification
  - what
- id: ecrec
  bytecode: '0xf53b42578ac7241b822b5de93f933e293f3c1004'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - action
  - evidence-1
  - what
- id: no-1271
  bytecode: '0xf53b42578ac7241b822b5de93f933e293f3c1004'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - evidence-1
  - what
- id: no-owner
  selector: '0xf53b42578ac7241b822b5de93f933e293f3c1004'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - what
- id: no-pause
  selector: '0xf53b42578ac7241b822b5de93f933e293f3c1004'
  fn: pause()
  absent: true
  says: the code has no pause function
  for:
  - what
- id: no-transfer-ownership
  selector: '0xf53b42578ac7241b822b5de93f933e293f3c1004'
  fn: transferOwnership(address)
  absent: true
  says: the code has no ownership transfer
  for:
  - what
- id: tx-approve
  tx: '0x56fb0da7304969968123a58b8ef6761454843a1bb18920165e048304b0547e2d'
  to: '0xf53b42578ac7241b822b5de93f933e293f3c1004'
  ok: true
  says: the deployer called approve on the token directly, and it succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f53b4257, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified BOLTED token, judged from bytecode: permit accepts only an ECDSA signature, no ERC-1271,
    no owner or pause; a holder whose account takes real code loses permit and keeps approve. INFORMATIONAL PQ-19
    candidate; live. Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok shows ECDSA permit live at the block, approve-direct keeps the same act; no 1271, owner or pause; tx 0x56fb is the deployer's (CREATE nonce 36) approve"
  claims: "94fdc7fa2f09d30b3c98b1a369efe63f4423ab7d177f066f14bdb903138aa122"
related: []
---

## What happens

BOLTED's permit sets an allowance when the holder signs with ECDSA; calling approve directly does the same. Permit is live: it checks only the deadline, nonce and signer, and the code has no owner or pause. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it.

## Evidence

- [The code](https://etherscan.io/address/0xf53b42578ac7241b822b5de93f933e293f3c1004#code) sends the permit signature to the ecrecover precompile and has no ERC-1271 check.
- [Its deployer approved a spender](https://etherscan.io/tx/0x56fb0da7304969968123a58b8ef6761454843a1bb18920165e048304b0547e2d) with a direct approve call, the path that stays open.

## Reviewer notes

### Mechanism

The code is unverified; read from its disassembly and a decompiler's reading. permit (0xd505accf) reverts with error 0x3909d0ee when block.timestamp is past the deadline, builds the EIP-712 digest from the domain separator and the standard Permit typehash with nonces(owner), increments the nonce, calls the ecrecover precompile (PUSH1 0x01 GAS STATICCALL, all gas forwarded), requires a non-zero result equal to owner, then sets allowance and emits Approval. A permit signed by a fresh key with nonce 0 succeeds at the block as an eth_call; the same signature with another owner, or with a past deadline, reverts with 0x3909d0ee. approve (0x095ea7b3) sets the caller's allowance directly. The code has 15 selectors and none for an owner, a pause or an upgrade; it is not a proxy and holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the selector 0x1626ba7e is not in the code, and the only other STATICCALL goes to the fixed external contract in transfer and transferFrom.
- Ruled out: a gas limit on the recovery: the call forwards all gas (GAS before STATICCALL), so nothing breaks under the change by itself.
- Ruled out: an implementation behind a proxy: the address was deployed directly by an EOA, holds its own name, supply and balances, and the study lists no proxy that points at it.
- Ruled out: a signature another party holds and acts on later: permit is used at once by whoever submits it, and the holder can always approve directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
