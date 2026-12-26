---
id: oftlockboxbridge-f2105688-dvn-escrow
format: 2
title: 'Unwired alETH adapter would trust forgeable DVN signatures if rewired'
status: confirmed
severity: LOW
justification: 'No peer is set, so nothing can be released today; its owner Safe can set one, and forged DVN keys would then release it.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0xf21056882a3cee5b664d2076a518bbb931af0e14"
  name: "OFTLockboxBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf21056882a3cee5b664d2076a518bbb931af0e14#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x9e2b6378ee8ad2a4a95fe481d63caba8fb0ebbf9"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Set no peer on this adapter until its receive config uses DVNs that verify post-quantum signatures, or leave it unwired.'
evidence_level: onchain
checks:
- id: adapter
  call: '0xf21056882a3cee5b664d2076a518bbb931af0e14'
  fn: approvalRequired()(bool)
  is: true
  says: the OApp is an OFT adapter, which holds the token rather than minting it
  for:
  - what
- id: token
  call: '0xf21056882a3cee5b664d2076a518bbb931af0e14'
  fn: token()(address)
  is: '0x0100546f2cd4c9d97f798ffc9755e47865ff7ee6'
  says: the adapter's token is alETH
  for:
  - what
  - evidence-1
- id: held
  call: '0x0100546f2cd4c9d97f798ffc9755e47865ff7ee6'
  fn: balanceOf(address)(uint256)
  args: ['0xf21056882a3cee5b664d2076a518bbb931af0e14']
  is: 145560383037536172
  says: the adapter holds 0.15 alETH
  for:
  - evidence-1
  - whose
- id: receive-lib
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: getReceiveLibrary(address,uint32)(address,bool)
  args: ['0xf21056882a3cee5b664d2076a518bbb931af0e14', 30111]
  is: ['0xc02ab410f0734efa3f14628780e6e695156024c2', false]
  says: the receive library for messages from Optimism
  for:
  - evidence-3
  - notes
- id: dvns
  call: '0xc02ab410f0734efa3f14628780e6e695156024c2'
  data: '0x43ea4fa9000000000000000000000000f21056882a3cee5b664d2076a518bbb931af0e14000000000000000000000000000000000000000000000000000000000000759f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003000000000000000000000000373a6e5c0c4e89e24819f00aa37ea370917aaff4000000000000000000000000589dedbd617e0cbcb916a9223f4d1300c294236b000000000000000000000000a59ba433ac34d2927232918ef5b2eaafcf130ba5'
  says: the ULN config for Optimism needs 0 required DVNs plus 2 of 3 optional DVNs
  for:
  - what
  - evidence-3
  - justification
- id: delegate
  call: '0x1a44076050125825900e736c501f859c50fe728c'
  fn: delegates(address)(address)
  args: ['0xf21056882a3cee5b664d2076a518bbb931af0e14']
  is: '0x9e2b6378ee8ad2a4a95fe481d63caba8fb0ebbf9'
  says: the endpoint delegate that can change the adapter's config
  for:
  - justification
  - action
- id: peer-30110
  call: '0xf21056882a3cee5b664d2076a518bbb931af0e14'
  fn: peers(uint32)(bytes32)
  args: [30110]
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the adapter has no peer for endpoint id 30110
  for:
  - what
  - evidence-2
  - notes
- id: peer-30111
  call: '0xf21056882a3cee5b664d2076a518bbb931af0e14'
  fn: peers(uint32)(bytes32)
  args: [30111]
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the adapter has no peer for endpoint id 30111 (Optimism, the route its receive config below is read for)
  for:
  - what
  - evidence-2
  - justification
- id: peer-30151
  call: '0xf21056882a3cee5b664d2076a518bbb931af0e14'
  fn: peers(uint32)(bytes32)
  args: [30151]
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the adapter has no peer for endpoint id 30151
  for:
  - what
  - evidence-2
  - notes
- id: peer-30183
  call: '0xf21056882a3cee5b664d2076a518bbb931af0e14'
  fn: peers(uint32)(bytes32)
  args: [30183]
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the adapter has no peer for endpoint id 30183
  for:
  - what
  - evidence-2
  - notes
- id: peer-30184
  call: '0xf21056882a3cee5b664d2076a518bbb931af0e14'
  fn: peers(uint32)(bytes32)
  args: [30184]
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the adapter has no peer for endpoint id 30184
  for:
  - what
  - evidence-2
  - notes
- id: peers-zeroed
  logs: '0xf21056882a3cee5b664d2076a518bbb931af0e14'
  topic: '0x238399d427b947898edb290f5ff0f9109849b1c3ba196a42e35f00c50a54b98b'
  from: 26275601
  to: 26275601
  count: 4
  says: the owner set 4 peers in block 26,275,601, every one to zero (the peers() reads show none is set)
  for:
  - what
  - evidence-2
  - notes
- id: zeroing-tx
  tx: '0x11ac712e15a805f91bb515872fdbc9e79dd02fce1d69a8e50173c1236528a425'
  to: '0x9e2b6378ee8ad2a4a95fe481d63caba8fb0ebbf9'
  ok: true
  says: the transaction that zeroed four peers went to the owner Safe and succeeded
  for:
  - evidence-2
  - notes
- id: owner
  call: '0xf21056882a3cee5b664d2076a518bbb931af0e14'
  fn: owner()(address)
  is: '0x9e2b6378ee8ad2a4a95fe481d63caba8fb0ebbf9'
  says: the adapter's owner, the only address that can set a peer
  for:
  - action
  - justification
  - notes
- id: owner-safe
  call: '0x9e2b6378ee8ad2a4a95fe481d63caba8fb0ebbf9'
  fn: getThreshold()(uint256)
  is: 3
  says: the owner is a Safe that needs 3 signatures
  for:
  - what
  - evidence-2
  - notes
- id: set-peer
  source: '0xf21056882a3cee5b664d2076a518bbb931af0e14'
  file: OAppCore.sol
  line: 43
  has: function setPeer(uint32 _eid, bytes32 _peer) public virtual onlyOwner {
  says: setPeer, the only way to set a peer, is owner-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-peer
  source: '0xf21056882a3cee5b664d2076a518bbb931af0e14'
  file: OAppCore.sol
  line: 69
  has: if (peer == bytes32(0)) revert NoPeer(_eid);
  says: a message from an endpoint with no peer reverts
  for:
  - evidence-2
  - what
- id: redemption-supply
  call: '0xf21056882a3cee5b664d2076a518bbb931af0e14'
  fn: totalSupply()(uint256)
  is: 1726352000000000000
  says: 1.73 of the adapter's own redemption tokens exist, more than the alETH it holds
  for:
  - notes
sources:
- who: "parithosh:01a257b2-5f1e"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
related:
- dvn-373a6e5c-dvn-ecdsa-signers
- dvn-589dedbd-ecdsa-signer-quorum
- dvn-a59ba433-dvn-ecdsa-signers
reviews:
- who: "skylenet:T-01a2b168-96db-72f0-b387-4a2e4c8b45e4, DeepSeek"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All five peers are zero at the block; the owner Safe zeroed four at block 26,275,601 and one at 25,904,329, and lzReceive reverts NoPeer, so nothing is released until the owner sets a peer."
  claims: "8e5481b399cc1b0f72232b821d795db255cd3c47b6230fe1ebcb1b98faf2dba0"
---

## What happens

This LayerZero adapter once released alETH on transfers from five pathways. Its owner Safe set all five peers to zero, so it refuses every message; it holds 0.15 alETH. If a peer is set again, its Optimism route needs 2 of 3 DVNs, all checking ECDSA keys, which a quantum computer could forge.

## Evidence

- The [adapter](https://etherscan.io/address/0xf21056882a3cee5b664d2076a518bbb931af0e14#readContract) is an OFT adapter for alETH and holds 0.15 of it.
- Its owner, a Safe that needs 3 signatures, [set four peers to zero in one transaction](https://etherscan.io/tx/0x11ac712e15a805f91bb515872fdbc9e79dd02fce1d69a8e50173c1236528a425) and the fifth earlier; with no peer, [lzReceive reverts](https://etherscan.io/address/0xf21056882a3cee5b664d2076a518bbb931af0e14#code), and only the owner can set one.
- Its [receive library](https://etherscan.io/address/0xc02ab410f0734efa3f14628780e6e695156024c2#readContract) needs 0 required DVNs plus 2 of 3 optional ones for messages from Optimism: the config that applies once a peer is set again.

## Reviewer notes

### Mechanism

An OFT adapter locks the token on send and transfers it out of its balance in lzReceive, which the endpoint calls once the receive library has committed the packet (OFTLockboxBridge._credit, line 122). lzReceive reverts NoPeer when the peer of the source endpoint id is zero (OAppCore._getPeerOrRevert, line 69), and setPeer is onlyOwner (OAppCore line 43). The adapter's PeerSet events name five endpoint ids (30110, 30111, 30151, 30183, 30184). Its owner Safe set the peer of 30184 to zero in block 25,904,329 and the other four in one transaction in block 26,275,601. If a peer were set again, the library 0xc02ab410 (default: false) would require 0 DVNs and 2 of the optional 0x373a6e5c, 0x589dedbd, 0xa59ba433, 5 confirmations; each has a card showing an ECDSA signer quorum, so forging enough keys of any two would verify a packet that transfers the escrow out. The Safe is also the endpoint delegate, so it can switch the DVNs first: the fix is a setting.

### Checks

- eth_getCode at block 26,588,000: 13,160 bytes
- not a proxy: EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- Sourcify/Blockscout: verified, name OFTLockboxBridge
- value at block 26,588,000: 0.00 ETH + 0 priced tokens = $0
- No pathway is live: peers(eid) is zero at the block for each of the five endpoint ids (a check each). They are all the ids in the adapter's PeerSet events, listed from XATU over blocks 19,000,000 to 26,700,000.
- Rating, by AGENTS.md: nothing can be taken through the check today, and one known operator (a team multisig) changes a setting to reopen it: LOW, like its alUSD sibling.
- Not a quantum path: exchange(amount) swaps the adapter's own redemption token (lalETH) for alETH one to one. 1.73 lalETH exist, so their holders can take the 0.15 alETH without a message.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26588000.
- 2026-12-09: judgment written for issue #377; proposed MEDIUM. Read again by CPerezz:01a1f881 the same day.
- 2026-12-26: corrected by parithosh:01a257b2-46d3 (Claude). The card said a forged message releases the escrow today, but every peer was already zero at its block, so MEDIUM became LOW (exposure rubric, step 1).
