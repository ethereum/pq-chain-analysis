---
id: contract-830fee9d-entry-by-own-signature-only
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
  address: "0x830fee9d3824e349ab10d036d40dadaa0e01ae0a"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x830fee9d3824e349ab10d036d40dadaa0e01ae0a#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xeb1bf6cac912ef598bf88866f49216832f4280b5"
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
  tx: '0x8e8c09290457962ea264f87f0d1337ba594d3e40eac7b053a7ec91f60d6c676f'
  to: '0x830fee9d3824e349ab10d036d40dadaa0e01ae0a'
  ok: true
  says: a match of September 2023 went through
  for:
  - evidence-1
  - what
  - notes
- id: relayer
  call: '0x830fee9d3824e349ab10d036d40dadaa0e01ae0a'
  data: '0x884dad2e00000000000000000000000048324c119ca4fc4235be9e058c6533862534f21a0000000000000000000000000000000000000000000000001bc16d674ec800000000000000000000000000000000000000000000000000000001902d7bb3800000000000000000000000000000000000000000000000000000000000b2d05e000200001210b77aa0012c00640000706b43084f756024000000000000000000001b0000000000000000000000000000000000000000000000000000000000000018ea83de03025244d97a5ac8c1f477df72254f05db0f14ba7279171cf862a12d66a560e88eed15dadc49b1183857a871176ea9a8d3df2601b66f804653bc411a00000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000003684b581db1f94b721ee0022624329feb16ab653000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000bf52e1c2323e99be4111721f37617cceac4fbb050000000000000000000000000000000000000000000000000000000000000001000000000000000000000000355e1602d223ead302861cef5aeaafa07e6dc3ca0000000000000000000000000000000000000000000000056bc75e2d63100000000000000000000000000000000000000000000000000000004e28e2290f000000000000000000000000000000000000000000000000000000000000b2d05e000201001210b32a30012c006400004604e2c56dfe8ce4000000000000000000001b000000000000000000000000000000000000000000000000000000000000003e18133b4f20ff118e3d2723c7c2e22e2a494f0719021e4041cf8385d36dfa177e99b5ff3ba4a977ed29cb319483189504fdca034cb0ffcbf4338a3025a215bd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000001bc16d674ec80000'
  from: '0xbf52e1c2323e99be4111721f37617cceac4fbb05'
  at: 18223814
  is: 0x
  says: the same match, one block earlier, passes when the relayer the orders name sends it
  for:
  - evidence-2
  - what
  - notes
- id: other
  call: '0x830fee9d3824e349ab10d036d40dadaa0e01ae0a'
  data: '0x884dad2e00000000000000000000000048324c119ca4fc4235be9e058c6533862534f21a0000000000000000000000000000000000000000000000001bc16d674ec800000000000000000000000000000000000000000000000000000001902d7bb3800000000000000000000000000000000000000000000000000000000000b2d05e000200001210b77aa0012c00640000706b43084f756024000000000000000000001b0000000000000000000000000000000000000000000000000000000000000018ea83de03025244d97a5ac8c1f477df72254f05db0f14ba7279171cf862a12d66a560e88eed15dadc49b1183857a871176ea9a8d3df2601b66f804653bc411a00000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000003684b581db1f94b721ee0022624329feb16ab653000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000bf52e1c2323e99be4111721f37617cceac4fbb050000000000000000000000000000000000000000000000000000000000000001000000000000000000000000355e1602d223ead302861cef5aeaafa07e6dc3ca0000000000000000000000000000000000000000000000056bc75e2d63100000000000000000000000000000000000000000000000000000004e28e2290f000000000000000000000000000000000000000000000000000000000000b2d05e000201001210b32a30012c006400004604e2c56dfe8ce4000000000000000000001b000000000000000000000000000000000000000000000000000000000000003e18133b4f20ff118e3d2723c7c2e22e2a494f0719021e4041cf8385d36dfa177e99b5ff3ba4a977ed29cb319483189504fdca034cb0ffcbf4338a3025a215bd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000001bc16d674ec80000'
  from: '0x000000000000000000000000000000000000beef'
  at: 18223814
  reverts_with: INVALID_SENDER
  says: it reverts when another account sends it
  for:
  - evidence-2
  - what
  - justification
  - notes
- id: own-relayer
  call: '0x830fee9d3824e349ab10d036d40dadaa0e01ae0a'
  data: '0x884dad2e00000000000000000000000048324c119ca4fc4235be9e058c6533862534f21a0000000000000000000000000000000000000000000000001bc16d674ec800000000000000000000000000000000000000000000000000000001902d7bb3800000000000000000000000000000000000000000000000000000000000b2d05e000200001210b77aa0012c00640000706b43084f756024000000000000000000001b0000000000000000000000000000000000000000000000000000000000000018ea83de03025244d97a5ac8c1f477df72254f05db0f14ba7279171cf862a12d66a560e88eed15dadc49b1183857a871176ea9a8d3df2601b66f804653bc411a00000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000003684b581db1f94b721ee0022624329feb16ab653000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000355e1602d223ead302861cef5aeaafa07e6dc3ca0000000000000000000000000000000000000000000000056bc75e2d63100000000000000000000000000000000000000000000000000000004e28e2290f000000000000000000000000000000000000000000000000000000000000b2d05e000201001210b32a30012c006400004604e2c56dfe8ce4000000000000000000001b000000000000000000000000000000000000000000000000000000000000003e18133b4f20ff118e3d2723c7c2e22e2a494f0719021e4041cf8385d36dfa177e99b5ff3ba4a977ed29cb319483189504fdca034cb0ffcbf4338a3025a215bd00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000001bc16d674ec80000'
  from: '0x000000000000000000000000000000000000beef'
  at: 18223814
  reverts_with: INVALID_ORDER_SIGNATURE
  says: 'when the sender names itself as relayer, the traders'' signatures no longer fit: they cover the relayer'
  for:
  - evidence-3
  - what
  - justification
  - notes
- id: selector
  selector: '0x830fee9d3824e349ab10d036d40dadaa0e01ae0a'
  fn: matchOrders((address,uint256,uint256,uint256,bytes32,(bytes32,bytes32,bytes32)),(address,uint256,uint256,uint256,bytes32,(bytes32,bytes32,bytes32))[],uint256[],(address,address,address))
  says: 'matchOrders takes the orders and one set of three addresses for all of them: the two tokens and the relayer'
  for:
  - evidence-3
  - notes
- id: type
  bytecode: '0x830fee9d3824e349ab10d036d40dadaa0e01ae0a'
  has: 4f726465722861646472657373207472616465722c616464726573732072656c
  says: the code holds the order type text 'Order(address trader,address rel…', so the relayer is part of what a trader signs
  for:
  - notes
  - evidence-3
- id: no1271
  bytecode: '0x830fee9d3824e349ab10d036d40dadaa0e01ae0a'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
  - justification
- id: proxy
  call: '0x830fee9d3824e349ab10d036d40dadaa0e01ae0a'
  fn: proxyAddress()(address)
  is: '0x0f37f755b1798a0c83b2276fbfc25c53d7b28035'
  says: the token proxy the exchange moves tokens through
  for:
  - what
  - notes
- id: allowed
  call: '0x0f37f755b1798a0c83b2276fbfc25c53d7b28035'
  fn: whitelist(address)(bool)
  args:
  - '0x830fee9d3824e349ab10d036d40dadaa0e01ae0a'
  is: true
  says: the token proxy still accepts this exchange at the block
  for:
  - what
  - notes
- id: selcancel
  selector: '0x830fee9d3824e349ab10d036d40dadaa0e01ae0a'
  fn: canMatchOrdersFrom(address)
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
  bytecode: "0x830fee9d3824e349ab10d036d40dadaa0e01ae0a"
  has: 20c13b0b
  absent: true
  says: the code has no selector of the older ERC-1271 isValidSignature(bytes,bytes) either
  for: [notes, justification]
- id: ethsign
  bytecode: "0x830fee9d3824e349ab10d036d40dadaa0e01ae0a"
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code holds the Ethereum signed-message prefix its signature check hashes with
  for: [notes]
- id: delegate
  selector: "0x830fee9d3824e349ab10d036d40dadaa0e01ae0a"
  fn: approveDelegate(address)
  says: a relayer can name a delegate that sends matches for it
  for: [what, notes]
- id: fee
  logs: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 18223815
  to: 18223815
  topics:
  - '0x00000000000000000000000048324c119ca4fc4235be9e058c6533862534f21a'
  - '0x000000000000000000000000bf52e1c2323e99be4111721f37617cceac4fbb05'
  has: '000000000000000000000000000000000000000000000000000001203e8cdc00'
  says: in the real match the relayer that sent it received 0.000001238 WETH from a trader, its fee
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
  note: "tools/verify_card.py, another model, from --prepare: Replays show only the relayer or its delegate can send (INVALID_SENDER) and that orders sign the one relayer field (INVALID_ORDER_SIGNATURE); no ERC-1271 selector in either form"
  claims: "a5ca94a6f75d542092d9cd2efc2f160052547350eb6a93fbd816fd5f02c724c0"
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the relayer the orders name sends the match and takes its fees (fee), so it calls the trader's wallet first and the wallet vouches (the owner's sender rule, 2026-12-23)."
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the replayed match passes only from the orders' relayer (relayer, other) and the real match paid that relayer WETH from a trader (fee)"
  claims: "1c97931a749eae67bb32da59a89c6d62aa1834c21e737e00372a5629a7b077e0"
related: []
---

## What happens

This exchange matches traders' signed orders. Only the orders' relayer or its delegate can send a match, and the relayer takes the fees. For a trader with real code it calls the trader's wallet first, which vouches; without that the match refuses it. The path is open but idle.

## Evidence

- [A match](https://etherscan.io/tx/0x8e8c09290457962ea264f87f0d1337ba594d3e40eac7b053a7ec91f60d6c676f) between signed orders went through in September 2023, sent by the relayer the orders name.
- [Run again](https://etherscan.io/address/0x830fee9d3824e349ab10d036d40dadaa0e01ae0a#code) one block earlier, that match passes from the relayer and reverts with INVALID_SENDER from another account.
- [With the sender named as relayer](https://etherscan.io/address/0x830fee9d3824e349ab10d036d40dadaa0e01ae0a#code) instead, it reverts with INVALID_ORDER_SIGNATURE: the traders signed the usual relayer.

## Reviewer notes

### Mechanism

The code is not verified; this reads its bytecode and its replays. matchOrders takes the orders and one set of three addresses for all of them, the relayer among them (`selector`). Replayed one block early, a real match passes from its relayer and reverts with INVALID_SENDER from another account: the sender must be the orders' relayer or its delegate (`selcancel`, `delegate`). Sent with another relayer in that set, it reverts with INVALID_ORDER_SIGNATURE: every order's signature covers the one relayer field, as the order type text says (`type`). The code holds the signed-message prefix for its signature check (`ethsign`) and neither ERC-1271 selector (`no1271`, `no1271old`).

A trader can sign an order that names itself as relayer and send the match, but each other order must then name it too. An order that names the usual relayer cannot be in that match. So the trader's signature is checked in the relayer's transaction, and the relayer takes the fees: in the real match it received 0.000001238 WETH from a trader (`fee`). A refused match costs it that fee, so it calls the trader's wallet first in the same transaction, and the wallet's vouch holds for the check. Covered, under the owner's sender rule of 2026-12-23.

### Checks

- eth_getCode at block 26,438,999: 12,714 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,438,999: 0xeb1bf6cac912ef598bf88866f49216832f4280b5
- Sourcify and Etherscan for 0x830fee9d3824e349ab10d036d40dadaa0e01ae0a: not verified
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0
- activity (txs_90d=0, last=None) given by the caller
- Use: Ten matches succeeded, from block 18,169,789 to 18,223,815 (September 2023); an eleventh, in February 2024, failed. No call in the 90 days to the block (traces, a lead from XATU).
- Open: the exchange's token proxy still lists it, and nothing was found that pauses it. The replayed orders themselves have expired or are filled at the block.
- Ruled out: an ERC-1271 path: the code has no such selector.
- Ruled out: funds locked: it holds no ETH or priced token, and traders keep their tokens until a match.
- Ruled out: a signature another party relied on: a refused match changes nothing.
- Ruled out: no-vouch (the 2026-12-21 interim): the relayer that sends the match takes its fees, so it loses by a refused match (the owner's sender rule, 2026-12-23).

### History

- 2026-12-22: found by the scan of #4479 for exchanges built on Hydro's match.
- 2026-12-22: confirmed by casparschwa: title, What happens and action limited to trading through the relayer; the question of who runs the exchange is dropped, its team left not established, as on the Zeedex card.
- 2026-12-23: moved to fixed/ under the owner's sender rule (#4933, #4935): the relayer that sends the match takes its fees, so it calls the trader's wallet first; unfixed dropped.
