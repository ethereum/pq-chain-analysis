---
id: contract-8443182b-entry-by-own-signature-only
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
  address: "0x8443182b7eece5614f19967a3288d23afd109019"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x8443182b7eece5614f19967a3288d23afd109019#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0510dde1ed4e5056f7b889679dd19ad557480164"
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
  tx: '0x3112c69acda98c1c1d95ee12de37f8c81ba15ea1b4612d21f08fd8f6c5969daf'
  to: '0x8443182b7eece5614f19967a3288d23afd109019'
  ok: true
  says: a match of June 2021 went through
  for:
  - evidence-1
  - what
  - notes
- id: relayer
  call: '0x8443182b7eece5614f19967a3288d23afd109019'
  data: '0x884dad2e0000000000000000000000000510dde1ed4e5056f7b889679dd19ad5574801640000000000000000000000000000000000000000000000001bc16d674ec800000000000000000000000000000000000000000000000000001bc16d674ec8000000000000000000000000000000000000000000000000000000000068c617140002010011cb3bdfe00064012c000075993082009bcf7a000000000000000000001c0000000000000000000000000000000000000000000000000000000000000083fdad5cbcd59bc211e9c422c60f81904a1e35ff5c81218816b7ea4f85a7e8d67a96aeddb7365fd4b5d04dab7391c936da9c54301ae3ef14d5937015943588d000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000759dadc15ee847bc601f7af50ed4e2e9902afe7a0000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000510dde1ed4e5056f7b889679dd19ad55748016400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000510dde1ed4e5056f7b889679dd19ad5574801640000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000068c617140002000011cb3bded00064012c000070b040616b7b0ad4000000000000000000001b00000000000000000000000000000000000000000000000000000000000000614b204f1f6fba030accfde1549a92084f45e76bfca7aeb639df17c3632fb0f85c1a87408aad6b4dbd34ed3220727827ac76c524374d791fd72a59d7aa72947b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x0510dde1ed4e5056f7b889679dd19ad557480164'
  at: 12575384
  is: 0x
  says: the same match, one block earlier, passes when the relayer the orders name sends it
  for:
  - evidence-2
  - what
  - notes
- id: other
  call: '0x8443182b7eece5614f19967a3288d23afd109019'
  data: '0x884dad2e0000000000000000000000000510dde1ed4e5056f7b889679dd19ad5574801640000000000000000000000000000000000000000000000001bc16d674ec800000000000000000000000000000000000000000000000000001bc16d674ec8000000000000000000000000000000000000000000000000000000000068c617140002010011cb3bdfe00064012c000075993082009bcf7a000000000000000000001c0000000000000000000000000000000000000000000000000000000000000083fdad5cbcd59bc211e9c422c60f81904a1e35ff5c81218816b7ea4f85a7e8d67a96aeddb7365fd4b5d04dab7391c936da9c54301ae3ef14d5937015943588d000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000759dadc15ee847bc601f7af50ed4e2e9902afe7a0000000000000000000000006b175474e89094c44da98b954eedeac495271d0f0000000000000000000000000510dde1ed4e5056f7b889679dd19ad55748016400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000510dde1ed4e5056f7b889679dd19ad5574801640000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000068c617140002000011cb3bded00064012c000070b040616b7b0ad4000000000000000000001b00000000000000000000000000000000000000000000000000000000000000614b204f1f6fba030accfde1549a92084f45e76bfca7aeb639df17c3632fb0f85c1a87408aad6b4dbd34ed3220727827ac76c524374d791fd72a59d7aa72947b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x000000000000000000000000000000000000beef'
  at: 12575384
  reverts_with: INVALID_SENDER
  says: it reverts when another account sends it
  for:
  - evidence-2
  - what
  - justification
  - notes
- id: own-relayer
  call: '0x8443182b7eece5614f19967a3288d23afd109019'
  data: '0x884dad2e0000000000000000000000000510dde1ed4e5056f7b889679dd19ad5574801640000000000000000000000000000000000000000000000001bc16d674ec800000000000000000000000000000000000000000000000000001bc16d674ec8000000000000000000000000000000000000000000000000000000000068c617140002010011cb3bdfe00064012c000075993082009bcf7a000000000000000000001c0000000000000000000000000000000000000000000000000000000000000083fdad5cbcd59bc211e9c422c60f81904a1e35ff5c81218816b7ea4f85a7e8d67a96aeddb7365fd4b5d04dab7391c936da9c54301ae3ef14d5937015943588d000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000002c0000000000000000000000000759dadc15ee847bc601f7af50ed4e2e9902afe7a0000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000510dde1ed4e5056f7b889679dd19ad5574801640000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000de0b6b3a764000000000000000000000000000000000000000000000000000000000068c617140002000011cb3bded00064012c000070b040616b7b0ad4000000000000000000001b00000000000000000000000000000000000000000000000000000000000000614b204f1f6fba030accfde1549a92084f45e76bfca7aeb639df17c3632fb0f85c1a87408aad6b4dbd34ed3220727827ac76c524374d791fd72a59d7aa72947b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x000000000000000000000000000000000000beef'
  at: 12575384
  reverts_with: INVALID_ORDER_SIGNATURE
  says: 'when the sender names itself as relayer, the traders'' signatures no longer fit: they cover the relayer'
  for:
  - evidence-3
  - what
  - justification
  - notes
- id: selector
  selector: '0x8443182b7eece5614f19967a3288d23afd109019'
  fn: matchOrders((address,uint256,uint256,uint256,bytes32,(bytes32,bytes32,bytes32)),(address,uint256,uint256,uint256,bytes32,(bytes32,bytes32,bytes32))[],uint256[],(address,address,address))
  says: 'matchOrders takes the orders and one set of three addresses for all of them: the two tokens and the relayer'
  for:
  - evidence-3
  - notes
- id: type
  bytecode: '0x8443182b7eece5614f19967a3288d23afd109019'
  has: 4f726465722861646472657373207472616465722c616464726573732072656c
  says: the code holds the order type text 'Order(address trader,address rel…', so the relayer is part of what a trader signs
  for:
  - notes
  - evidence-3
- id: no1271
  bytecode: '0x8443182b7eece5614f19967a3288d23afd109019'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
  - justification
- id: proxy
  call: '0x8443182b7eece5614f19967a3288d23afd109019'
  fn: proxyAddress()(address)
  is: '0x8df3a5a9bedcf578b59a9ef27d17a20bd58e9f45'
  says: the token proxy the exchange moves tokens through
  for:
  - what
  - notes
- id: allowed
  call: '0x8df3a5a9bedcf578b59a9ef27d17a20bd58e9f45'
  fn: whitelist(address)(bool)
  args:
  - '0x8443182b7eece5614f19967a3288d23afd109019'
  is: true
  says: the token proxy still accepts this exchange at the block
  for:
  - what
  - notes
- id: selcancel
  selector: '0x8443182b7eece5614f19967a3288d23afd109019'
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
  bytecode: "0x8443182b7eece5614f19967a3288d23afd109019"
  has: 20c13b0b
  absent: true
  says: the code has no selector of the older ERC-1271 isValidSignature(bytes,bytes) either
  for: [notes, justification]
- id: ethsign
  bytecode: "0x8443182b7eece5614f19967a3288d23afd109019"
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code holds the Ethereum signed-message prefix its signature check hashes with
  for: [notes]
- id: delegate
  selector: "0x8443182b7eece5614f19967a3288d23afd109019"
  fn: approveDelegate(address)
  says: a relayer can name a delegate that sends matches for it
  for: [what, notes]
- id: fee
  logs: '0x8443182b7eece5614f19967a3288d23afd109019'
  topic: '0xd3ac06c3b34b93617ba2070b8b7a925029035b3f30fecd2d0fa8e5845724f310'
  from: 12575385
  to: 12575385
  has: '00000000000000000000000000000000000000000000000000038d7ea4c680000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000aa87bee538000'
  says: the real match's event records a maker fee of 0.001 DAI, no rebate and a taker fee of 0.003 DAI, beside the relayer it names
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
  claims: "40858aa9bf8b97e88fcdd5f9b24a6b5c82527c7ecef7f219ac7e3ef8bf7bf7d0"
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the relayer the orders name, or its delegate, sends the match and the orders' fees are the relayer's (fee), so it calls the trader's wallet first and the wallet vouches (the owner's sender rule, 2026-12-23)."
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the replayed match passes only from the orders' relayer (relayer, other) and the real match's event records maker and taker fees beside that relayer (fee)"
  claims: "77f71ecb25d5a6d09d64051afa91a2517c86f6ef8cfb12cbf258eb7d40bea583"
related: []
---

## What happens

This exchange matches traders' signed orders. Only the orders' relayer or its delegate can send a match, and the orders' fees are the relayer's. For a trader with real code it calls the trader's wallet first, which vouches; without that the match refuses it. The path is open but idle.

## Evidence

- [A match](https://etherscan.io/tx/0x3112c69acda98c1c1d95ee12de37f8c81ba15ea1b4612d21f08fd8f6c5969daf) between signed orders went through in June 2021, sent by the relayer the orders name.
- [Run again](https://etherscan.io/address/0x8443182b7eece5614f19967a3288d23afd109019#code) one block earlier, that match passes from the relayer and reverts with INVALID_SENDER from another account.
- [With the sender named as relayer](https://etherscan.io/address/0x8443182b7eece5614f19967a3288d23afd109019#code) instead, it reverts with INVALID_ORDER_SIGNATURE: the traders signed the usual relayer.

## Reviewer notes

### Mechanism

The code is not verified; this reads its bytecode and its replays. matchOrders takes the orders and one set of three addresses for all of them, the relayer among them (`selector`). Replayed one block early, a real match passes from its relayer and reverts with INVALID_SENDER from another account: the sender must be the orders' relayer or its delegate (`selcancel`, `delegate`). Sent with another relayer in that set, it reverts with INVALID_ORDER_SIGNATURE: every order's signature covers the one relayer field, as the order type text says (`type`). The code holds the signed-message prefix for its signature check (`ethsign`) and neither ERC-1271 selector (`no1271`, `no1271old`).

A trader can sign an order that names itself as relayer and send the match, but each other order must then name it too. An order that names the usual relayer cannot be in that match. So the trader's signature is checked in the relayer's transaction, and the fees are the relayer's: the real match recorded a maker fee of 0.001 DAI and a taker fee of 0.003 DAI for the relayer it names (`fee`). A refused match costs the relayer those fees, so it calls the trader's wallet first in the same transaction, and the wallet's vouch holds for the check. Covered, under the owner's sender rule of 2026-12-23.

### Checks

- eth_getCode at block 26,438,999: 16,762 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,438,999: 0x0510dde1ed4e5056f7b889679dd19ad557480164
- Sourcify and Etherscan for 0x8443182b7eece5614f19967a3288d23afd109019: not verified
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0
- activity (txs_90d=0, last=None) given by the caller
- Use: One match succeeded, in block 12,575,385 (June 2021). No call in the 90 days to the block (traces, a lead from XATU).
- Open: the exchange's token proxy still lists it, and nothing was found that pauses it. The replayed orders themselves have expired or are filled at the block.
- Ruled out: an ERC-1271 path: the code has no such selector.
- Ruled out: funds locked: it holds no ETH or priced token, and traders keep their tokens until a match.
- Ruled out: a signature another party relied on: a refused match changes nothing.
- Ruled out: no-vouch (the 2026-12-21 interim): the relayer that sends the match takes its fees, so it loses by a refused match (the owner's sender rule, 2026-12-23).

### History

- 2026-12-22: found by the scan of #4479 for exchanges built on Hydro's match.
- 2026-12-22: confirmed by casparschwa: title, What happens and action limited to trading through the relayer; the question of who runs the exchange is dropped, its team left not established, as on the Zeedex card.
- 2026-12-23: moved to fixed/ under the owner's sender rule (#4933, #4935): the relayer that sends the match takes its fees, so it calls the trader's wallet first; unfixed dropped.
