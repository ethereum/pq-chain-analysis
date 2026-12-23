---
id: contract-e4d309f3-entry-by-own-signature-only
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
  address: "0xe4d309f33faba7cea58c78d3850cfd5f4a8293d4"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe4d309f33faba7cea58c78d3850cfd5f4a8293d4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6efde4c7dce7538125f747498707cfc1e18397bf"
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
  tx: '0x7baf3ee81e0f70cb22e8c61a21722f36386410efcb815a0a6c0d4c9919fdb48b'
  to: '0xe4d309f33faba7cea58c78d3850cfd5f4a8293d4'
  ok: true
  says: a match of June 2020 went through
  for:
  - evidence-1
  - what
  - notes
- id: relayer
  call: '0xe4d309f33faba7cea58c78d3850cfd5f4a8293d4'
  data: '0x884dad2e000000000000000000000000058e78e4e79093d283fb8a4f8572a9985a689c3d0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000007a1200000000000000000000000000000000000000000000000000000000000014dfc02000011ae7a9cf003e803e800005441eb3d1fcea8f9000000000000000000001c00000000000000000000000000000000000000000000000000000000000000dc30ba4c96684fca3329f21763d0020d89e722319f99ad273af3b32e3ca720824f65b41f381cc809dd896aba18f47c4fd1d0968db7628ae4ecb2ae25373caa3000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000005ef211f58c16b080621e4c5d7c7eed47f103233b000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000006efde4c7dce7538125f747498707cfc1e18397bf0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000058e78e4e79093d283fb8a4f8572a9985a689c3d0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000007a1200000000000000000000000000000000000000000000000000000000000014dfc02010011ae7a9c4003e803e80000315f1746cd13add6000000000000000000001c00000000000000000000000000000000000000000000000000000000000000ba9cee439f9f886c1f69f195f3330c9dcb58ec79d38fb740402bd27f127973fd38db20d7ea7238d6f530efdc93d11d27e4734e29ad7fcf9e0c2a78572db92a9000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x6efde4c7dce7538125f747498707cfc1e18397bf'
  at: 10310192
  is: 0x
  says: the same match, one block earlier, passes when the relayer the orders name sends it
  for:
  - evidence-2
  - what
  - notes
- id: other
  call: '0xe4d309f33faba7cea58c78d3850cfd5f4a8293d4'
  data: '0x884dad2e000000000000000000000000058e78e4e79093d283fb8a4f8572a9985a689c3d0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000007a1200000000000000000000000000000000000000000000000000000000000014dfc02000011ae7a9cf003e803e800005441eb3d1fcea8f9000000000000000000001c00000000000000000000000000000000000000000000000000000000000000dc30ba4c96684fca3329f21763d0020d89e722319f99ad273af3b32e3ca720824f65b41f381cc809dd896aba18f47c4fd1d0968db7628ae4ecb2ae25373caa3000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000005ef211f58c16b080621e4c5d7c7eed47f103233b000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000006efde4c7dce7538125f747498707cfc1e18397bf0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000058e78e4e79093d283fb8a4f8572a9985a689c3d0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000007a1200000000000000000000000000000000000000000000000000000000000014dfc02010011ae7a9c4003e803e80000315f1746cd13add6000000000000000000001c00000000000000000000000000000000000000000000000000000000000000ba9cee439f9f886c1f69f195f3330c9dcb58ec79d38fb740402bd27f127973fd38db20d7ea7238d6f530efdc93d11d27e4734e29ad7fcf9e0c2a78572db92a9000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x000000000000000000000000000000000000beef'
  at: 10310192
  reverts_with: INVALID_SENDER
  says: it reverts when another account sends it
  for:
  - evidence-2
  - what
  - justification
  - notes
- id: own-relayer
  call: '0xe4d309f33faba7cea58c78d3850cfd5f4a8293d4'
  data: '0x884dad2e000000000000000000000000058e78e4e79093d283fb8a4f8572a9985a689c3d0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000007a1200000000000000000000000000000000000000000000000000000000000014dfc02000011ae7a9cf003e803e800005441eb3d1fcea8f9000000000000000000001c00000000000000000000000000000000000000000000000000000000000000dc30ba4c96684fca3329f21763d0020d89e722319f99ad273af3b32e3ca720824f65b41f381cc809dd896aba18f47c4fd1d0968db7628ae4ecb2ae25373caa3000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000002c00000000000000000000000005ef211f58c16b080621e4c5d7c7eed47f103233b000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000058e78e4e79093d283fb8a4f8572a9985a689c3d0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000007a1200000000000000000000000000000000000000000000000000000000000014dfc02010011ae7a9c4003e803e80000315f1746cd13add6000000000000000000001c00000000000000000000000000000000000000000000000000000000000000ba9cee439f9f886c1f69f195f3330c9dcb58ec79d38fb740402bd27f127973fd38db20d7ea7238d6f530efdc93d11d27e4734e29ad7fcf9e0c2a78572db92a9000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x000000000000000000000000000000000000beef'
  at: 10310192
  reverts_with: INVALID_ORDER_SIGNATURE
  says: 'when the sender names itself as relayer, the traders'' signatures no longer fit: they cover the relayer'
  for:
  - evidence-3
  - what
  - justification
  - notes
- id: selector
  selector: '0xe4d309f33faba7cea58c78d3850cfd5f4a8293d4'
  fn: matchOrders((address,uint256,uint256,uint256,bytes32,(bytes32,bytes32,bytes32)),(address,uint256,uint256,uint256,bytes32,(bytes32,bytes32,bytes32))[],uint256[],(address,address,address))
  says: 'matchOrders takes the orders and one set of three addresses for all of them: the two tokens and the relayer'
  for:
  - evidence-3
  - notes
- id: type
  bytecode: '0xe4d309f33faba7cea58c78d3850cfd5f4a8293d4'
  has: 4f726465722861646472657373207472616465722c616464726573732072656c
  says: the code holds the order type text 'Order(address trader,address rel…', so the relayer is part of what a trader signs
  for:
  - notes
  - evidence-3
- id: no1271
  bytecode: '0xe4d309f33faba7cea58c78d3850cfd5f4a8293d4'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - notes
  - justification
- id: proxy
  call: '0xe4d309f33faba7cea58c78d3850cfd5f4a8293d4'
  fn: proxyAddress()(address)
  is: '0x850b42274361f2d9b24799e2547c9bf9955586e2'
  says: the token proxy the exchange moves tokens through
  for:
  - what
  - notes
- id: allowed
  call: '0x850b42274361f2d9b24799e2547c9bf9955586e2'
  fn: whitelist(address)(bool)
  args:
  - '0xe4d309f33faba7cea58c78d3850cfd5f4a8293d4'
  is: true
  says: the token proxy still accepts this exchange at the block
  for:
  - what
  - notes
- id: selcancel
  selector: '0xe4d309f33faba7cea58c78d3850cfd5f4a8293d4'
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
  bytecode: "0xe4d309f33faba7cea58c78d3850cfd5f4a8293d4"
  has: 20c13b0b
  absent: true
  says: the code has no selector of the older ERC-1271 isValidSignature(bytes,bytes) either
  for: [notes, justification]
- id: ethsign
  bytecode: "0xe4d309f33faba7cea58c78d3850cfd5f4a8293d4"
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code holds the Ethereum signed-message prefix its signature check hashes with
  for: [notes]
- id: delegate
  selector: "0xe4d309f33faba7cea58c78d3850cfd5f4a8293d4"
  fn: approveDelegate(address)
  says: a relayer can name a delegate that sends matches for it
  for: [what, notes]
- id: fee
  logs: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 10310193
  to: 10310193
  topics:
  - '0x000000000000000000000000058e78e4e79093d283fb8a4f8572a9985a689c3d'
  - '0x0000000000000000000000006efde4c7dce7538125f747498707cfc1e18397bf'
  has: '000000000000000000000000000000000000000000000000000000000002c308'
  says: in the real match the relayer that sent it received 0.181 USDC from the trader, its fee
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
  claims: "e405cb17869423331872fc2b94377c614ac28793dfe85a38bc72515c7e440b5b"
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the relayer the orders name sends the match and takes its fees (fee), so it calls the trader's wallet first and the wallet vouches (the owner's sender rule, 2026-12-23)."
- who: "skylenet:T-01a2a52c-79ff-745c-9174-f73c9e884fe6, Anthropic Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the replayed match passes only from the orders' relayer (relayer, other) and the real match paid that relayer 0.181 USDC from the trader (fee)"
  claims: "57f8c5ce3b62ec82e36b1cf52c25c0bf5da02eeb459c9e1ae6b9de7ed1231efd"
related: []
---

## What happens

This exchange matches traders' signed orders. Only the orders' relayer or its delegate can send a match, and the relayer takes the fees. For a trader with real code it calls the trader's wallet first, which vouches; without that the match refuses it. The path is open but idle.

## Evidence

- [A match](https://etherscan.io/tx/0x7baf3ee81e0f70cb22e8c61a21722f36386410efcb815a0a6c0d4c9919fdb48b) between signed orders went through in June 2020, sent by the relayer the orders name.
- [Run again](https://etherscan.io/address/0xe4d309f33faba7cea58c78d3850cfd5f4a8293d4#code) one block earlier, that match passes from the relayer and reverts with INVALID_SENDER from another account.
- [With the sender named as relayer](https://etherscan.io/address/0xe4d309f33faba7cea58c78d3850cfd5f4a8293d4#code) instead, it reverts with INVALID_ORDER_SIGNATURE: the traders signed the usual relayer.

## Reviewer notes

### Mechanism

The code is not verified; this reads its bytecode and its replays. matchOrders takes the orders and one set of three addresses for all of them, the relayer among them (`selector`). Replayed one block early, a real match passes from its relayer and reverts with INVALID_SENDER from another account: the sender must be the orders' relayer or its delegate (`selcancel`, `delegate`). Sent with another relayer in that set, it reverts with INVALID_ORDER_SIGNATURE: every order's signature covers the one relayer field, as the order type text says (`type`). The code holds the signed-message prefix for its signature check (`ethsign`) and neither ERC-1271 selector (`no1271`, `no1271old`).

A trader can sign an order that names itself as relayer and send the match, but each other order must then name it too. An order that names the usual relayer cannot be in that match. So the trader's signature is checked in the relayer's transaction, and the relayer takes the fees: in the real match it received 0.181 USDC from the trader (`fee`). A refused match costs it that fee, so it calls the trader's wallet first in the same transaction, and the wallet's vouch holds for the check. Covered, under the owner's sender rule of 2026-12-23.

### Checks

- eth_getCode at block 26,438,999: 16,762 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,438,999: 0x6efde4c7dce7538125f747498707cfc1e18397bf
- Sourcify and Etherscan for 0xe4d309f33faba7cea58c78d3850cfd5f4a8293d4: not verified
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0
- activity (txs_90d=0, last=None) given by the caller
- Use: Seven matches succeeded, from block 10,291,223 to 10,310,193 (June 2020). No call in the 90 days to the block (traces, a lead from XATU).
- Open: the exchange's token proxy still lists it, and nothing was found that pauses it. The replayed orders themselves have expired or are filled at the block.
- Ruled out: an ERC-1271 path: the code has no such selector.
- Ruled out: funds locked: it holds no ETH or priced token, and traders keep their tokens until a match.
- Ruled out: a signature another party relied on: a refused match changes nothing.
- Ruled out: no-vouch (the 2026-12-21 interim): the relayer that sends the match takes its fees, so it loses by a refused match (the owner's sender rule, 2026-12-23).

### History

- 2026-12-22: found by the scan of #4479 for exchanges built on Hydro's match.
- 2026-12-22: confirmed by casparschwa: title, What happens and action limited to trading through the relayer; the question of who runs the exchange is dropped, its team left not established, as on the Zeedex card.
- 2026-12-23: moved to fixed/ under the owner's sender rule (#4933, #4935): the relayer that sends the match takes its fees, so it calls the trader's wallet first; unfixed dropped.
