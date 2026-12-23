---
id: contract-b4601ad7-entry-by-own-signature-only
format: 2
title: NFT sellers whose accounts take real code can no longer sell here
status: confirmed
severity: INFORMATIONAL
justification: Only a seller's own move to real code breaks its orders; the NFTs stay in its account and can be sold elsewhere.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xb4601ad7421d33720ef849bba9220399ce4aad15'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/c41ab619d2446cc54672013a6baed1ea7d3d870f79b1786751f9dc2c7c21eef8.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: '0xb80c2142d161a8bfaddf489c934142abd58a376d'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Tell sellers to sell before their account takes real code, or to move the NFTs to a key account first.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a0e0-ebf1-7244-aad2-20ae168db33c, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The sale recovers the order to its seller and the buyer sends it; no other function places an order, so a seller with code cannot sell here."
  claims: "a77b728b2158e8ebad7ab0f26f22239b00e0d68cc2f227c6b25f16286817306e"
- who: "skylenet:T-01a2a0e0-ebf1-7244-aad2-20ae168db33c, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The sale recovers the order to its seller and the buyer sends it; no other function places an order, so a seller with code cannot sell here."
  claims: "0f85c85317b07538fbde00492c05a46bc456af3b3c88398962af727081953bc8"
related: []
unfixed: no-vouch
checks:
- id: sale
  tx: '0x0bbf3fd97ed3beef0836fb98005ab237d24375a4ec8a57443dbff7da21a4ef38'
  to: '0xb4601ad7421d33720ef849bba9220399ce4aad15'
  ok: true
  says: a buyer bought an NFT with the seller's signed order
  for:
  - what
  - evidence-1
  - notes
  - action
- id: good-key
  call: '0xb4601ad7421d33720ef849bba9220399ce4aad15'
  data: '0x06cff8b100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000001bf250de31de0b89f2ade2b45d71942e84c9bf2eb5580c8b0a04020d20b2254ce1265674459c02ecf8f7ec01f9c8a031ef689835fd700f0053ffff4ea85ff29684000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011111111111111111111111111111111111111220000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000001ee7000000000000000000000000e9477de199815ae4530b8efa7aee45450dbfc0cd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000b1a2bc2ec5000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000342f697066732f516d54635761756a65364d35366335467557596f4b4a4d56695670774e6e63704a50377772756a33346167726734000000000000000000000000'
  reverts: true
  from: '0x1111111111111111111111111111111111111122'
  says: an order that its seller signed gets past the signature check and stops later, because the test seller has no NFT
  for:
  - what
  - evidence-2
  - notes
- id: bad-key
  call: '0xb4601ad7421d33720ef849bba9220399ce4aad15'
  data: '0x06cff8b100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000001bf250de31de1b89f2ade2b45d71942e84c9bf2eb5580c8b0a04020d20b2254ce1265674459c02ecf8f7ec01f9c8a031ef689835fd700f0053ffff4ea85ff29684000000000000000000000000000000000000000000000000000000000000000100000000000000000000000011111111111111111111111111111111111111220000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000001ee7000000000000000000000000e9477de199815ae4530b8efa7aee45450dbfc0cd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000b1a2bc2ec5000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000342f697066732f516d54635761756a65364d35366335467557596f4b4a4d56695670774e6e63704a50377772756a33346167726734000000000000000000000000'
  reverts_with: incorrect signature
  from: '0x1111111111111111111111111111111111111122'
  says: the same order with one digit of the signature changed is refused for its signature
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: open
  call: '0xd7f2435ae22ad394e79f8272c5e553231cd58c95'
  fn: isOperator(address)(bool)
  args:
  - '0xb4601ad7421d33720ef849bba9220399ce4aad15'
  is: 'true'
  says: the transfer contract still lets this exchange move tokens
  for:
  - what
  - notes
- id: proxy
  call: '0xb4601ad7421d33720ef849bba9220399ce4aad15'
  fn: transferProxy()(address)
  is: '0xd7f2435ae22ad394e79f8272c5e553231cd58c95'
  says: the exchange uses that transfer contract
  for:
  - notes
- id: no-cancel
  selector: '0xb4601ad7421d33720ef849bba9220399ce4aad15'
  fn: approveOrder(bytes32)
  absent: true
  says: the code has no function to place an order without a signature
  for:
  - notes
  - action
- id: no-1271
  bytecode: '0xb4601ad7421d33720ef849bba9220399ce4aad15'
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
---

## What happens

On this NFT exchange a seller signs an order and the buyer sends it. If the seller's account takes real code, its orders are refused, and it cannot vouch in the buyer's transaction. The exchange has no other way to offer an NFT. The path is open.

## Evidence

- [A buyer](https://etherscan.io/tx/0x0bbf3fd97ed3beef0836fb98005ab237d24375a4ec8a57443dbff7da21a4ef38) bought an NFT with the seller's signed order.
- The [exchange](https://etherscan.io/address/0xb4601ad7421d33720ef849bba9220399ce4aad15#code) refuses an order whose signature does not recover to its seller, with "incorrect signature"; run as calls at the block.

## Reviewer notes

### Mechanism

The one trading function (0x06cff8b1, payable) takes the order, its signature, an amount and the buyer. It turns the order into a hash in text form (0x0090f95d returns it), adds the Ethereum message prefix, recovers the signer with ecrecover and compares it with the seller named in the order ("incorrect signature"). It then moves the payment and the NFT through transfer contracts. It never checks the caller, but the sender pays, so only a buyer's own transaction makes a sale. The owner can only pass on or give up ownership.

### Checks

- eth_getCode at block 26,660,000: 7,328 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0xb80c2142d161a8bfaddf489c934142abd58a376d
- Sourcify and Etherscan for 0xb4601ad7421d33720ef849bba9220399ce4aad15: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: an ERC-1271 path, an order placed without a signature.

### History

- 2026-12-23: second reader: trimmed notes that no check backed.
- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read the decompiled code and ran the calls for #4702 and filed: the signer is the seller, which loses, and the buyer sends.
