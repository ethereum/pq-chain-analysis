---
id: contract-0004fef8-entry-by-own-signature-only
format: 2
title: Traders with real code trade here only through a wallet that vouches
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if a trader with real code does not vouch: the relayer earns the fees, so it calls the wallet first.'
category: migration-notice
pattern: PQ-21
study:
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x0004fef8b471e298d5084c228a1b90556b375a3c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0004fef8b471e298d5084c228a1b90556b375a3c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x19c9ac938ff50a6d840295e6be04b8a768360fb2"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 0
  last:
impact: liveness
action: Call a trader's wallet to vouch before sending a match with its order; an EIP-7702 delegation still signs as before.
evidence_level: executed
checks:
- id: match
  tx: '0x6e3a3e30eb2e9f2266478a9e186a80f8a08ddab37d0c2b217863b5b8f4a7c940'
  to: '0x0004fef8b471e298d5084c228a1b90556b375a3c'
  ok: true
  says: a match of November 2018 went through
  for:
  - evidence-1
  - what
  - notes
- id: relayer
  call: '0x0004fef8b471e298d5084c228a1b90556b375a3c'
  data: '0x8d10883d00000000000000000000000085cf54dd216997bcf324c72aa1c845be2f0592990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016345785d8a0000000000000000000000000000000000000000000000000000001b88957d02600001000102540be3ff006400c8006400000000000dc025000000000000000000001b01000000000000000000000000000000000000000000000000000000000000abd6417c0a6dc937e3e000e03de767d41d8699fb6cd422e2f964c1b49aa8268e53ecd9afb4014b614dff8c408ef792e0cb26d8611bc3694eac8d1e8f7e086a4d00000000000000000000000000000000000000000000000000000000000001800000000000000000000000009af839687f6c94542ac5ece2e317daae355493a1000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000019c9ac938ff50a6d840295e6be04b8a768360fb200000000000000000000000000000000000000000000000000000000000000020000000000000000000000003ae88dfb252fe623a7fb6b4df96d96eb150e830a00000000000000000000000000000000000000000000006c6b935b8bbd40000000000000000000000000000000000000000000000000000000d54e0fd8508000000000000000000000000000000000000000000000000000001b88957d02600001010002540be3ff006400c8006400000000000baebd000000000000000000001c010000000000000000000000000000000000000000000000000000000000004f038083b7478b66527953de742a17e05ed5d3b600f809f9d71d8a5094ce38e95b31f30c65e170c3e837ec6e5a6b048f6eefb89233e5a301579b0128601595d40000000000000000000000003ae88dfb252fe623a7fb6b4df96d96eb150e830a00000000000000000000000000000000000000000000005cce8a21ea487a1c0000000000000000000000000000000000000000000000000000b6a5e6936b8cf4000000000000000000000000000000000000000000000000001b88957d02600001010002540be3ff006400c8006400000000000973f5000000000000000000001b0100000000000000000000000000000000000000000000000000000000000044c060d1239974beaa276c9c56d90c5c4f61f967409d46103132b76b0e4a67c26fe9d847e22b5a8b9a6535589786d3694a57653bffb62f15a70f8b47f855a0fa'
  from: '0x19c9ac938ff50a6d840295e6be04b8a768360fb2'
  at: 6799447
  is: 0x
  says: the same match, one block earlier, passes when the relayer the orders name sends it
  for:
  - evidence-2
  - what
  - notes
- id: other
  call: '0x0004fef8b471e298d5084c228a1b90556b375a3c'
  data: '0x8d10883d00000000000000000000000085cf54dd216997bcf324c72aa1c845be2f0592990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016345785d8a0000000000000000000000000000000000000000000000000000001b88957d02600001000102540be3ff006400c8006400000000000dc025000000000000000000001b01000000000000000000000000000000000000000000000000000000000000abd6417c0a6dc937e3e000e03de767d41d8699fb6cd422e2f964c1b49aa8268e53ecd9afb4014b614dff8c408ef792e0cb26d8611bc3694eac8d1e8f7e086a4d00000000000000000000000000000000000000000000000000000000000001800000000000000000000000009af839687f6c94542ac5ece2e317daae355493a1000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200000000000000000000000019c9ac938ff50a6d840295e6be04b8a768360fb200000000000000000000000000000000000000000000000000000000000000020000000000000000000000003ae88dfb252fe623a7fb6b4df96d96eb150e830a00000000000000000000000000000000000000000000006c6b935b8bbd40000000000000000000000000000000000000000000000000000000d54e0fd8508000000000000000000000000000000000000000000000000000001b88957d02600001010002540be3ff006400c8006400000000000baebd000000000000000000001c010000000000000000000000000000000000000000000000000000000000004f038083b7478b66527953de742a17e05ed5d3b600f809f9d71d8a5094ce38e95b31f30c65e170c3e837ec6e5a6b048f6eefb89233e5a301579b0128601595d40000000000000000000000003ae88dfb252fe623a7fb6b4df96d96eb150e830a00000000000000000000000000000000000000000000005cce8a21ea487a1c0000000000000000000000000000000000000000000000000000b6a5e6936b8cf4000000000000000000000000000000000000000000000000001b88957d02600001010002540be3ff006400c8006400000000000973f5000000000000000000001b0100000000000000000000000000000000000000000000000000000000000044c060d1239974beaa276c9c56d90c5c4f61f967409d46103132b76b0e4a67c26fe9d847e22b5a8b9a6535589786d3694a57653bffb62f15a70f8b47f855a0fa'
  from: '0x000000000000000000000000000000000000beef'
  at: 6799447
  reverts_with: INVALID_SENDER
  says: it reverts when another account sends it
  for:
  - evidence-2
  - what
  - justification
  - notes
- id: own-relayer
  call: '0x0004fef8b471e298d5084c228a1b90556b375a3c'
  data: '0x8d10883d00000000000000000000000085cf54dd216997bcf324c72aa1c845be2f0592990000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016345785d8a0000000000000000000000000000000000000000000000000000001b88957d02600001000102540be3ff006400c8006400000000000dc025000000000000000000001b01000000000000000000000000000000000000000000000000000000000000abd6417c0a6dc937e3e000e03de767d41d8699fb6cd422e2f964c1b49aa8268e53ecd9afb4014b614dff8c408ef792e0cb26d8611bc3694eac8d1e8f7e086a4d00000000000000000000000000000000000000000000000000000000000001800000000000000000000000009af839687f6c94542ac5ece2e317daae355493a1000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000020000000000000000000000003ae88dfb252fe623a7fb6b4df96d96eb150e830a00000000000000000000000000000000000000000000006c6b935b8bbd40000000000000000000000000000000000000000000000000000000d54e0fd8508000000000000000000000000000000000000000000000000000001b88957d02600001010002540be3ff006400c8006400000000000baebd000000000000000000001c010000000000000000000000000000000000000000000000000000000000004f038083b7478b66527953de742a17e05ed5d3b600f809f9d71d8a5094ce38e95b31f30c65e170c3e837ec6e5a6b048f6eefb89233e5a301579b0128601595d40000000000000000000000003ae88dfb252fe623a7fb6b4df96d96eb150e830a00000000000000000000000000000000000000000000005cce8a21ea487a1c0000000000000000000000000000000000000000000000000000b6a5e6936b8cf4000000000000000000000000000000000000000000000000001b88957d02600001010002540be3ff006400c8006400000000000973f5000000000000000000001b0100000000000000000000000000000000000000000000000000000000000044c060d1239974beaa276c9c56d90c5c4f61f967409d46103132b76b0e4a67c26fe9d847e22b5a8b9a6535589786d3694a57653bffb62f15a70f8b47f855a0fa'
  from: '0x000000000000000000000000000000000000beef'
  at: 6799447
  reverts_with: INVALID_ORDER_SIGNATURE
  says: 'when the sender names itself as relayer, the traders'' signatures no longer fit: they cover the relayer'
  for:
  - evidence-3
  - what
  - justification
  - notes
- id: selector
  selector: '0x0004fef8b471e298d5084c228a1b90556b375a3c'
  fn: matchOrders((address,uint256,uint256,uint256,bytes32,(bytes32,bytes32,bytes32)),(address,uint256,uint256,uint256,bytes32,(bytes32,bytes32,bytes32))[],(address,address,address))
  says: 'matchOrders takes the orders and one set of three addresses for all of them: the two tokens and the relayer'
  for:
  - evidence-3
  - notes
- id: type
  bytecode: '0x0004fef8b471e298d5084c228a1b90556b375a3c'
  has: 4f726465722861646472657373207472616465722c616464726573732072656c
  says: the code holds the order type text 'Order(address trader,address rel…', so the relayer is part of what a trader signs
  for:
  - notes
  - evidence-3
- id: no1271
  bytecode: '0x0004fef8b471e298d5084c228a1b90556b375a3c'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
  - justification
- id: proxy
  call: '0x0004fef8b471e298d5084c228a1b90556b375a3c'
  fn: proxyAddress()(address)
  is: '0x3adc78b089f62b0052cd4962706b489e24900e08'
  says: the token proxy the exchange moves tokens through
  for:
  - what
  - notes
- id: allowed
  call: '0x3adc78b089f62b0052cd4962706b489e24900e08'
  fn: whitelist(address)(bool)
  args:
  - '0x0004fef8b471e298d5084c228a1b90556b375a3c'
  is: true
  says: the token proxy still accepts this exchange at the block
  for:
  - what
  - notes
- id: selcancel
  selector: '0x0004fef8b471e298d5084c228a1b90556b375a3c'
  fn: EIP712_ORDER_TYPE()
  says: the code answers the same function as the verified exchanges of this family
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers a 7702 delegation
  for:
  - what
  - justification
  - action
- id: no1271old
  bytecode: "0x0004fef8b471e298d5084c228a1b90556b375a3c"
  has: 20c13b0b
  absent: true
  says: the code has no selector of the older ERC-1271 isValidSignature(bytes,bytes) either
  for: [notes, justification]
- id: ethsign
  bytecode: "0x0004fef8b471e298d5084c228a1b90556b375a3c"
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code holds the Ethereum signed-message prefix its signature check hashes with
  for: [notes]
- id: nodelegate
  selector: "0x0004fef8b471e298d5084c228a1b90556b375a3c"
  fn: approveDelegate(address)
  absent: true
  says: this older code has no way for a relayer to name a delegate
  for: [what, notes]
- id: fee
  logs: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 6799448
  to: 6799448
  topics:
  - '0x00000000000000000000000085cf54dd216997bcf324c72aa1c845be2f059299'
  - '0x00000000000000000000000019c9ac938ff50a6d840295e6be04b8a768360fb2'
  has: '00000000000000000000000000000000000000000000000000534fa697fba000'
  says: in the real match the relayer that sent it received 0.02345 WETH from a trader, its fee
  for:
  - what
  - justification
  - action
  - notes
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Replays show only the named relayer can send (no approveDelegate) (INVALID_SENDER) and that orders sign the one relayer field (INVALID_ORDER_SIGNATURE); no ERC-1271 selector in either form"
  claims: "4091f8ba508329462245494e40cccc41fe95d2b3b5214e0eb66764e69aea9f3d"
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the relayer the orders name sends the match and takes its fees (fee), so it calls the trader's wallet first and the wallet vouches (the owner's sender rule, 2026-12-23)."
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the replayed match passes only from the orders' relayer (relayer, other) and the real match paid that relayer 0.02345 WETH from a trader (fee)"
  claims: "1026ccd22495397b08c88976f44ba4deda362e7b0c6b7fbdeb6097dd95bc9da7"
related: []
---

## What happens

This exchange matches traders' signed orders. Only the relayer the orders name can send a match, and the relayer takes the fees. For a trader with real code it calls the trader's wallet first, which vouches; without that the match refuses it. The path is open but idle.

## Evidence

- [A match](https://etherscan.io/tx/0x6e3a3e30eb2e9f2266478a9e186a80f8a08ddab37d0c2b217863b5b8f4a7c940) between signed orders went through in November 2018, sent by the relayer the orders name.
- [Run again](https://etherscan.io/address/0x0004fef8b471e298d5084c228a1b90556b375a3c#code) one block earlier, that match passes from the relayer and reverts with INVALID_SENDER from another account.
- [With the sender named as relayer](https://etherscan.io/address/0x0004fef8b471e298d5084c228a1b90556b375a3c#code) instead, it reverts with INVALID_ORDER_SIGNATURE: the traders signed the usual relayer.

## Reviewer notes

### Mechanism

The code is not verified; this reads its bytecode and its replays. matchOrders takes the orders and one set of three addresses for all of them, the relayer among them (`selector`). Replayed one block early, a real match passes from its relayer and reverts with INVALID_SENDER from another account: the sender must be the relayer the orders name (no delegate functions: `nodelegate`). Sent with another relayer in that set, it reverts with INVALID_ORDER_SIGNATURE: every order's signature covers the one relayer field, as the order type text says (`type`). The code holds the signed-message prefix for its signature check (`ethsign`) and neither ERC-1271 selector (`no1271`, `no1271old`).

A trader can sign an order that names itself as relayer and send the match, but each other order must then name it too. An order that names the usual relayer cannot be in that match. So the trader's signature is checked in the relayer's transaction, and the relayer takes the fees: in the real match it received 0.02345 WETH from a trader (`fee`). A refused match costs it that fee, so it calls the trader's wallet first in the same transaction, and the wallet's vouch holds for the check. Covered, under the owner's sender rule of 2026-12-23.

### Checks

- eth_getCode at block 26,438,999: 13,027 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,438,999: 0x19c9ac938ff50a6d840295e6be04b8a768360fb2
- Sourcify and Routescan for 0x0004fef8b471e298d5084c228a1b90556b375a3c: not verified
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0
- activity (txs_90d=0, last=None) given by the caller
- Use: Two matches succeeded and three failed, all in November 2018. No call in the 90 days to the block (traces, a lead from XATU).
- Open: the exchange's token proxy still lists it, and nothing was found that pauses it. The replayed orders themselves have expired or are filled at the block.
- Ruled out: an ERC-1271 path: the code has no such selector.
- Ruled out: funds locked: it holds no ETH or priced token, and traders keep their tokens until a match.
- Ruled out: a signature another party relied on: a refused match changes nothing.
- Ruled out: no-vouch (the 2026-12-21 interim): the relayer that sends the match takes its fees, so it loses by a refused match (the owner's sender rule, 2026-12-23).

### History

- 2026-12-22: found by the scan of #4479 for exchanges built on Hydro's match.
- 2026-12-22: confirmed by casparschwa: title, What happens and action limited to trading through the relayer; the question of who runs the exchange is dropped, its team left not established, as on the Zeedex card.
- 2026-12-23: moved to fixed/ under the owner's sender rule (#4933, #4935): the relayer that sends the match takes its fees, so it calls the trader's wallet first; unfixed dropped.
