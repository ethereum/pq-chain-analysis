---
id: contract-3199173b-fixed-signer
format: 2
title: Red packet claims stop if a packet's signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Each packet's key is fixed when it is made; with real code there, nobody can claim, and the creator takes the rest back.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x3199173b66220032c20cbac139b0f65d64f2ffdf"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3199173b66220032c20cbac139b0f65d64f2ffdf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Sign red packets with a key that never takes real code, and let open packets run out before that key migrates.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a0b8-243a-77bf-84f6-05f764c8126d"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A real claim passes and fails with one signature bit changed; packets 0 to 33 read as the notes say, all expired; the creator's refund needs no signature."
  claims: "632662f9d5c2cfd49cc24b8618cf693663e676fbce8ae9bacf09350a3e39a0a2"
related: []
unfixed: third-party
checks:
- id: claim-tx
  tx: "0x8ca20f3769f9ae4b879bd7b018a0324984459875587669ad0cf75b3b224f5f2d"
  to: "0x3199173b66220032c20cbac139b0f65d64f2ffdf"
  ok: true
  says: a claimer sent the claim of packet 33 itself and was paid
  for:
  - what
  - evidence-1
  - notes
- id: create-tx
  tx: "0x2431e9aec1232be8ed72e5080bd5ed76ee44e4d4fac1f47161a87a7763d7b6b4"
  to: "0x3199173b66220032c20cbac139b0f65d64f2ffdf"
  ok: true
  says: the creator made packet 33 and named its signing key, 0xe43e27b999ef23641eb6dcd5bf2a4f74062bf02a
  for:
  - what
  - evidence-2
  - whose
  - justification
  - notes
- id: refund-tx
  tx: "0xea6b0a998f2aed2bfcf297a8690f9d59ebf47978b8e3dacf8ffb1cc293c9a1a2"
  to: "0x3199173b66220032c20cbac139b0f65d64f2ffdf"
  ok: true
  says: the creator of packet 23 took back its unclaimed rest after expiry with a direct call
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: recovered
  call: "0x3199173b66220032c20cbac139b0f65d64f2ffdf"
  data: "0x97aba7f9225f09565d5e006ff48fee22ee8e3b81eb223c77ae4f4db7a8423aef9602733900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041569c6e9c558347924984f318b04b208aeda39dfa9925d9c527d97f71df96f29269fbf7fa558a4724ded5ef7a6b370c1d4a9ba4e1f26902b1dccbfe3295688fb81c00000000000000000000000000000000000000000000000000000000000000"
  is: "0x000000000000000000000000e43e27b999ef23641eb6dcd5bf2a4f74062bf02a"
  says: the claimer's signature over (packet 33, claimer) recovers to packet 33's key
  for:
  - what
  - evidence-1
  - action
  - notes
- id: claim-altered
  call: "0x3199173b66220032c20cbac139b0f65d64f2ffdf"
  data: "0xad68a843000000000000000000000000000000000000000000000000000000000000002100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000021000000000000000000000000cd3f0ca69721c985a9e21bf654e81b7d85aeaf1500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041569c6e9c558347924984f318b04b208aeda39dfb9925d9c527d97f71df96f29269fbf7fa558a4724ded5ef7a6b370c1d4a9ba4e1f26902b1dccbfe3295688fb81c00000000000000000000000000000000000000000000000000000000000000"
  at: 26640069
  reverts_with: Invalid signature
  from: "0xcd3f0ca69721c985a9e21bf654e81b7d85aeaf15"
  says: the same claim with one bit of the signature changed is refused as invalid
  for:
  - what
  - justification
  - notes
- id: claim-call
  call: "0x3199173b66220032c20cbac139b0f65d64f2ffdf"
  data: "0xad68a843000000000000000000000000000000000000000000000000000000000000002100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000021000000000000000000000000cd3f0ca69721c985a9e21bf654e81b7d85aeaf1500000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041569c6e9c558347924984f318b04b208aeda39dfa9925d9c527d97f71df96f29269fbf7fa558a4724ded5ef7a6b370c1d4a9ba4e1f26902b1dccbfe3295688fb81c00000000000000000000000000000000000000000000000000000000000000"
  at: 26640069
  is: 0x
  from: "0xcd3f0ca69721c985a9e21bf654e81b7d85aeaf15"
  says: the real claim passes one block before it was mined
  for:
  - notes
- id: refund-call
  call: "0x3199173b66220032c20cbac139b0f65d64f2ffdf"
  data: "0x5b7baf64000000000000000000000000000000000000000000000000000000000000001a"
  is: 0x
  from: "0xfe41c979893d29dcb36b2bf9fa01d7168f038c4a"
  says: the creator of the expired packet 26 can take back its rest at the block
  for:
  - what
  - justification
  - notes
- id: refund-other
  call: "0x3199173b66220032c20cbac139b0f65d64f2ffdf"
  data: "0x5b7baf64000000000000000000000000000000000000000000000000000000000000001a"
  reverts_with: Only creator can claim refund
  from: "0xcd3f0ca69721c985a9e21bf654e81b7d85aeaf15"
  says: another address cannot take packet 26's rest
  for:
  - notes
- id: packet-33
  call: "0x3199173b66220032c20cbac139b0f65d64f2ffdf"
  data: "0x8b11470a0000000000000000000000000000000000000000000000000000000000000021"
  is: "0x0000000000000000000000008d071c62f9bcc2714608f6cd95f4a394a22d44c80000000000000000000000006b175474e89094c44da98b954eedeac495271d0f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000057b8a8bc29ac9c000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000057b8a8bc29ac9c000000000000000000000000000000000000000000000000000000006b23475f0000000000000000000000000000000000000000000000000000000000000000"
  says: the last packet, 33, is fully claimed (2 of 2) and expired at 1797474143, before the block
  for:
  - notes
- id: packet-34
  call: "0x3199173b66220032c20cbac139b0f65d64f2ffdf"
  data: "0x8b11470a0000000000000000000000000000000000000000000000000000000000000022"
  is: "0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: no packet 34 exists, so packets 0 to 33 are all there are
  for:
  - notes
- id: no-1271
  bytecode: "0x3199173b66220032c20cbac139b0f65d64f2ffdf"
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: balance-usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args:
  - "0x3199173b66220032c20cbac139b0f65d64f2ffdf"
  is: "216500"
  says: the contract holds 0.2165 USDT, of which 0.216 is the unrefunded rest of the expired packets 26 and 28
  for:
  - whose
  - notes
- id: balance-dai
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: balanceOf(address)(uint256)
  args:
  - "0x3199173b66220032c20cbac139b0f65d64f2ffdf"
  is: "0"
  says: the contract holds no DAI
  for:
  - notes
- id: balance-susde
  call: "0x9d39a5de30e57443bff2a8307a4256c8797a3497"
  fn: balanceOf(address)(uint256)
  args:
  - "0x3199173b66220032c20cbac139b0f65d64f2ffdf"
  is: "0"
  says: the contract holds no sUSDe
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
---

## What happens

A creator puts tokens in a red packet and names a signing key for it. A claimer needs that key's signature on its own address and sends the claim itself. If the key's account takes real code, the claims fail. The creator takes back what is left once the packet expires.

## Evidence

- A [claimer](https://etherscan.io/tx/0x8ca20f3769f9ae4b879bd7b018a0324984459875587669ad0cf75b3b224f5f2d) was paid with a signature that recovers to the packet's key.
- The [creator](https://etherscan.io/tx/0x2431e9aec1232be8ed72e5080bd5ed76ee44e4d4fac1f47161a87a7763d7b6b4) named that key when it made the packet; the code has no function that replaces it.
- A [creator](https://etherscan.io/tx/0xea6b0a998f2aed2bfcf297a8690f9d59ebf47978b8e3dacf8ffb1cc293c9a1a2) took back an expired packet's rest with a direct call.

## Reviewer notes

### Mechanism

The runtime code is the same, byte for byte, as that of the red packet card for 0x8060f351b94c74991267eecf9c8238b858052a5a (code hash 0x266d1a7a6a2b6f918f8197359966922617d68ed9dcbd1c05e35b3147c66a0d00), whose decompiled code was read for this card. 9470eb3f creates a packet: token, kind, count, expiry, total, signing key. ad68a843 is the claim: the caller must not have claimed, the packet must be open, and ecrecover over the EIP-191 hash of (packet id, caller) must give the packet's key; it pays msg.sender. claimRefund (0x5b7baf64) pays the rest to the creator after the expiry, with no signature. A claimer submits a signature that is not its own, so only the key's own code can vouch for it.

### Checks

- eth_getCode at block 26,660,000: 5,445 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0x3199173b66220032c20cbac139b0f65d64f2ffdf: not verified
- value at block 26,660,000: 0.00 ETH + 1 priced token = $0
- Packets 0 to 33 exist, made by 13 creators; each names its own signing key, 34 keys in all. None is open at the block: every one has expired, and the last two, 32 and 33, are fully claimed.
- Packets 2 and 23 were refunded. Packets 26 (0.20 USDT) and 28 (0.016 USDT) expired with their rest unclaimed and unrefunded; their creators can take it back. The 0.2165 USDT held is that rest plus 0.0005 USDT that no packet accounts for; no DAI, sUSDe or ETH.
- Packet 33's claim recovers its key, 0xe43e27b999ef23641eb6dcd5bf2a4f74062bf02a; the same claim with one signature bit changed reverts as invalid, and the real one passes a block before it was mined.
- Ruled out: an ERC-1271 path, a setter for a packet's key, an upgrade, an owner, a refund by anyone but the creator.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: judged for task #4708 from the transactions, the packets' state and the decompiled code of the same runtime code.
- 2026-12-23: confirmed for task #4736 (parithosh:01a25a43-beea): the code is byte for byte that of the confirmed contract-8060f351-fixed-signer; the real claim, the altered one and the refund were re-run.
