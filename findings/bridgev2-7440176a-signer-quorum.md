---
id: bridgev2-7440176a-signer-quorum
format: 2
title: "Token bridge consumes packets on three attestors' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Three forged attestor keys fake a packet that releases tokens; the owner can upgrade the bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7440176a6f367d3fad1754519bd8033eaf173133"
  name: "BridgeV2"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7440176a6f367d3fad1754519bd8033eaf173133#code
  proxy_of: "0x9bdafb24facb9fbd8914bd0c578bd56921f94738"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x5dc9fd2094efa30dea9005d33f7a3e804eb07a60"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum attestor signatures."
evidence_level: source
checks:
- id: "threshold"
  source: "0x9bdafb24facb9fbd8914bd0c578bd56921f94738"
  file: "contracts/base/bridge/ConsumedPacketManagerImpl.sol"
  line: 98
  has: "require(noOfSignatures >= threshold, \"ConsumedPacketManagerImpl: inadequate signatures\");"
  says: "at least the quorum number of signatures is required"
  for:
  - evidence-1
  - what
- id: "recover"
  source: "0x9bdafb24facb9fbd8914bd0c578bd56921f94738"
  file: "contracts/base/bridge/ConsumedPacketManagerImpl.sol"
  line: 52
  has: "return ecrecover(prefixedHash, v, r, s);"
  says: "every attestor signature is recovered with the ecrecover precompile"
  for:
  - evidence-1
  - what
- id: "unknown"
  source: "0x9bdafb24facb9fbd8914bd0c578bd56921f94738"
  file: "contracts/base/bridge/ConsumedPacketManagerImpl.sol"
  line: 109
  has: "require(_validateAttestor(currentAttestor), \"ConsumedPacketManagerImpl: unknown signer\");"
  says: "a recovered address that is not a stored attestor reverts the packet"
  for:
  - evidence-1
- id: "add"
  source: "0x9bdafb24facb9fbd8914bd0c578bd56921f94738"
  file: "contracts/base/bridge/AttestorManagerV2.sol"
  lines: [46, 49]
  has: "function addAttestor(address attestor, uint256 newQuorumRequired) public virtual onlyOwner {"
  says: "the owner can add an attestor and set the quorum"
  for:
  - evidence-2
- id: "remove"
  source: "0x9bdafb24facb9fbd8914bd0c578bd56921f94738"
  file: "contracts/base/bridge/AttestorManagerV2.sol"
  lines: [72, 79]
  has: "function removeAttestor(address attestor, uint256 newQuorumRequired) external virtual onlyOwner {"
  says: "the owner can remove an attestor and set the quorum"
  for:
  - evidence-2
- id: "tokenservice"
  call: "0x7440176a6f367d3fad1754519bd8033eaf173133"
  fn: "tokenServices(address)(bool)"
  args: ["0x28E761500e7Fd17b5B0A21a1eAD29a8E22D73170"]
  is: true
  says: "the token service of the 30 October transaction is registered"
  for:
  - evidence-3
- id: "tx"
  tx: "0x88a08d7578d17256d99334ff1b0746f740ade38920df0f0800c61124a3865d92"
  to: "0x28E761500e7Fd17b5B0A21a1eAD29a8E22D73170"
  ok: true
  says: "the transaction to the token service succeeded"
  for:
  - evidence-3
- id: "log"
  logs: "0x7440176a6f367d3fad1754519bd8033eaf173133"
  topic: "0x34becda61bb85f635633727b86333631320ead15d08be6dc1e8049014f0da149"
  from: 26306436
  to: 26306436
  count: 1
  has: "b4c1868104cc4463ddd4b7011745428332aa3d48631cc78b107b76d840446070000000000000000000000000000000000000000000000000000000000000001"
  says: "the bridge recorded one packet at block 26,306,436, with a YEA vote"
  for:
  - evidence-3
- id: "store"
  source: "0x9bdafb24facb9fbd8914bd0c578bd56921f94738"
  file: "contracts/base/bridge/ConsumedPacketManagerImpl.sol"
  line: 149
  has: "consumedPackets[sequence] = packetHash;"
  says: "the packet hash is stored under its sequence, the last state change of the path"
  for:
  - what
- id: "quorum"
  call: "0x7440176a6f367d3fad1754519bd8033eaf173133"
  fn: "quorumRequired()(uint256)"
  is: 3
  says: "three signatures are required"
  for:
  - what
- id: "count"
  call: "0x7440176a6f367d3fad1754519bd8033eaf173133"
  fn: "attestorCount()(uint8)"
  is: 4
  says: "the attestor count is 4"
  for:
  - what
- id: "owner"
  call: "0x7440176a6f367d3fad1754519bd8033eaf173133"
  fn: "owner()(address)"
  is: "0x5Dc9FD2094eFA30DeA9005D33F7A3e804EB07A60"
  says: "the owner that can add and remove attestors"
  for:
  - justification
  - action
- id: "not-paused"
  call: "0x7440176a6f367d3fad1754519bd8033eaf173133"
  fn: "paused()(bool)"
  is: false
  says: "the bridge is not paused at the block"
  for:
  - notes
- id: "owner-eoa"
  code: "0x5dc9fd2094efa30dea9005d33f7a3e804eb07a60"
  is: empty
  says: "the owner has no code at the block"
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _recover calls ecrecover (line 52), each signer must be an attestor (109) and quorum 3 of 4 is needed (98); not paused; a registered token service consumed a packet in block 26,306,436"
  claims: "ab55dfd5b00d5ef170d7117846245aba7e8bfb1873df19668297c2442819f6ac"
related:
- bridgev2-7440176a-rotate-signer-before-migrating
---

## What happens

This bridge accepts a packet from another chain when three of its four attestors sign it with ECDSA, and token services release tokens on it. A quantum attacker who derives three keys can fake a packet and have tokens released to itself.

## Evidence

- [consume](https://etherscan.io/address/0x9bdafb24facb9fbd8914bd0c578bd56921f94738#code) recovers each signature with ecrecover, requires a stored attestor, and needs at least three signatures.
- [AttestorManagerV2](https://etherscan.io/address/0x9bdafb24facb9fbd8914bd0c578bd56921f94738#code) lets the owner add and remove attestors.
- A token service consumed a packet on 30 October: [transaction](https://etherscan.io/tx/0x88a08d7578d17256d99334ff1b0746f740ade38920df0f0800c61124a3865d92).

## Reviewer notes

### Mechanism

consume (BridgeV2.sol lines 94-100) is the external entry point: whenNotPaused, then require(isRegisteredTokenService(msg.sender)), then _consume(packet.hash(), packet.sourceTokenService.chainId, packet.sequence, signatures, quorumRequired). _consume (ConsumedPacketManagerImpl.sol lines 135-161) refuses a consumed sequence, writes consumedPackets[sequence] = packetHash (line 149), then _checkSignatures (lines 88-124): it splits each 65-byte signature and recovers it twice with _recover (lines 42-53), first as a NAY vote, then as a YEA vote; _recover hashes the packet hash and the vote under the signed-message prefix and calls ecrecover (line 52). Each recovered address must be a stored attestor (line 109, through BridgeV2._validateAttestor line 87 and isAttestor line 40), in ascending order (line 114); at least quorumRequired signatures are needed (line 98), and a YEA result needs yeas > nays and yeas >= threshold (line 118). addAttestor (line 46) and removeAttestor (line 72) are onlyOwner and write the attestors mapping and quorumRequired (lines 57, 74, 97). The bridge is not paused at the block, so the path is live. The owner is one plain account. Rated MEDIUM (exposure rubric, step 3): a contract upgrade.

### Checks

- eth_getCode at block 26,700,000: 177 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x9bdafb24facb9fbd8914bd0c578bd56921f94738
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x5dc9fd2094efa30dea9005d33f7a3e804eb07a60
- the verified source of 0x9bdafb24facb9fbd8914bd0c578bd56921f94738 can upgrade: _authorizeUpgrade in BridgeV2 does not always revert
- Sourcify for 0x7440176a6f367d3fad1754519bd8033eaf173133: verified, name ProxyContract
- Sourcify for 0x9bdafb24facb9fbd8914bd0c578bd56921f94738: verified, name BridgeV2
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: confirmed by a second reader; the pause and the owner's account read.
